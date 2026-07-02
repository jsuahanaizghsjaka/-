#!/usr/bin/env python3
"""Подготовка данных заказчика (xlsx с пометкой import) к загрузке в БД.

Читает исходные Excel-файлы, выполняет очистку данных и формирует
sql/02_data.sql со всеми INSERT в порядке зависимостей таблиц.

Выполненные исправления исходных данных:
  * артикул "O43COU8" в заказе № 7 -> "O43COU" (такого артикула нет в
    справочнике товаров, лишний символ);
  * несуществующая дата заказа "30.02.2025" (заказ № 7) -> 28.02.2025;
  * статус "Новый " (с хвостовым пробелом) -> "Новый";
  * поле "Артикул заказа" вида "ART1, qty1, ART2, qty2" разобрано в
    отдельные строки таблицы order_item;
  * адрес пункта выдачи разобран на индекс/город/улицу/дом;
  * пункт выдачи в заказе указан порядковым номером строки файла
    "Пункты выдачи_import.xlsx" — используется как pickup_point_id;
  * клиент в заказе указан ФИО — сопоставляется с пользователем,
    имеющим роль "Авторизированный клиент".

Использование:
    python3 scripts/prepare_import.py <каталог_с_xlsx> [выходной_sql]
"""

import re
import sys
from datetime import date, datetime
from pathlib import Path

import openpyxl

SRC = Path(sys.argv[1] if len(sys.argv) > 1 else "data/import")
OUT = Path(sys.argv[2] if len(sys.argv) > 2 else "sql/02_data.sql")

# Замены заведомо ошибочных значений исходных файлов
ARTICLE_FIXES = {"O43COU8": "O43COU"}
DATE_FIXES = {"30.02.2025": date(2025, 2, 28)}


def q(value):
    """Экранирование значения для SQL-литерала."""
    if value is None:
        return "NULL"
    if isinstance(value, (int, float)):
        return str(value)
    if isinstance(value, (date, datetime)):
        return f"'{value:%Y-%m-%d}'"
    return "'" + str(value).replace("'", "''") + "'"


def rows_of(filename):
    ws = openpyxl.load_workbook(SRC / filename).active
    return [r for r in ws.iter_rows(values_only=True) if any(v is not None for v in r)]


def parse_date(value):
    if isinstance(value, (date, datetime)):
        return value if isinstance(value, date) else value.date()
    text = str(value).strip()
    if text in DATE_FIXES:
        return DATE_FIXES[text]
    return datetime.strptime(text, "%d.%m.%Y").date()


def main():
    lines = [
        "-- Данные подготовлены скриптом scripts/prepare_import.py",
        "-- из файлов заказчика (Приложение 2, файлы с пометкой import).",
        "BEGIN;",
        "",
    ]

    # ------------------------------------------------------------------ users
    user_rows = rows_of("user_import.xlsx")[1:]
    roles = {}
    for role_name, *_ in user_rows:
        roles.setdefault(role_name.strip(), len(roles) + 1)
    lines.append("-- Роли пользователей")
    for name, rid in roles.items():
        lines.append(f"INSERT INTO role (role_id, role_name) VALUES ({rid}, {q(name)});")

    lines.append("\n-- Пользователи")
    clients = {}  # ФИО клиента -> user_id
    for uid, (role_name, full_name, login, password) in enumerate(user_rows, start=1):
        rid = roles[role_name.strip()]
        lines.append(
            "INSERT INTO app_user (user_id, role_id, full_name, login, password) "
            f"VALUES ({uid}, {rid}, {q(full_name.strip())}, {q(login.strip())}, {q(password.strip())});"
        )
        if role_name.strip() == "Авторизированный клиент":
            clients[full_name.strip()] = uid

    # --------------------------------------------------------------- products
    product_rows = rows_of("Tovar.xlsx")[1:]
    units, categories, suppliers, manufacturers = {}, {}, {}, {}
    for _, _, unit, _, sup, man, cat, *_ in product_rows:
        units.setdefault(unit.strip(), len(units) + 1)
        categories.setdefault(cat.strip(), len(categories) + 1)
        suppliers.setdefault(sup.strip(), len(suppliers) + 1)
        manufacturers.setdefault(man.strip(), len(manufacturers) + 1)

    for title, table, col, data in (
        ("Единицы измерения", "unit", "unit_name", units),
        ("Категории товаров", "product_category", "category_name", categories),
        ("Поставщики", "supplier", "supplier_name", suppliers),
        ("Производители", "manufacturer", "manufacturer_name", manufacturers),
    ):
        lines.append(f"\n-- {title}")
        pk = table + "_id" if table != "product_category" else "category_id"
        for name, ident in data.items():
            lines.append(f"INSERT INTO {table} ({pk}, {col}) VALUES ({ident}, {q(name)});")

    lines.append("\n-- Товары")
    known_articles = set()
    for art, name, unit, price, sup, man, cat, disc, stock, descr, photo in product_rows:
        art = str(art).strip()
        known_articles.add(art)
        lines.append(
            "INSERT INTO product (product_article, product_name, unit_id, price, "
            "supplier_id, manufacturer_id, category_id, discount, stock_quantity, "
            "description, photo) VALUES ("
            f"{q(art)}, {q(name.strip())}, {units[unit.strip()]}, {price}, "
            f"{suppliers[sup.strip()]}, {manufacturers[man.strip()]}, "
            f"{categories[cat.strip()]}, {disc}, {stock}, {q(descr)}, {q(photo)});"
        )

    # ---------------------------------------------------------- pickup points
    lines.append("\n-- Пункты выдачи")
    point_rows = rows_of("Пункты выдачи_import.xlsx")
    # Допускаются отклонения исходных данных: пропущенная запятая после
    # города и отсутствующий номер дома.
    addr_re = re.compile(r"^(\d{6}),\s*(г\.\s*[^,]+?),?\s*(ул\.\s*.+?)(?:,\s*(\S+))?$")
    for pid, (address,) in enumerate(point_rows, start=1):
        m = addr_re.match(address.strip())
        if not m:
            raise ValueError(f"Не удалось разобрать адрес: {address!r}")
        postcode, city, street, house = m.groups()
        lines.append(
            "INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) "
            f"VALUES ({pid}, {q(postcode)}, {q(city)}, {q(street)}, {q(house)});"
        )

    # ----------------------------------------------------------------- orders
    order_rows = rows_of("Заказ_import.xlsx")[1:]
    statuses = {}
    for row in order_rows:
        statuses.setdefault(str(row[7]).strip(), len(statuses) + 1)
    lines.append("\n-- Статусы заказов")
    for name, sid in statuses.items():
        lines.append(f"INSERT INTO order_status (status_id, status_name) VALUES ({sid}, {q(name)});")

    lines.append("\n-- Заказы")
    item_lines = ["\n-- Состав заказов"]
    for num, items, odate, ddate, point, client, code, status in (r[:8] for r in order_rows):
        client_id = clients[client.strip()]
        lines.append(
            "INSERT INTO customer_order (order_id, order_date, delivery_date, "
            "pickup_point_id, client_id, receive_code, status_id) VALUES ("
            f"{num}, {q(parse_date(odate))}, {q(parse_date(ddate))}, {point}, "
            f"{client_id}, {code}, {statuses[str(status).strip()]});"
        )
        parts = [p.strip() for p in str(items).split(",")]
        for art, qty in zip(parts[0::2], parts[1::2]):
            art = ARTICLE_FIXES.get(art, art)
            if art not in known_articles:
                raise ValueError(f"Заказ {num}: неизвестный артикул {art!r}")
            item_lines.append(
                "INSERT INTO order_item (order_id, product_article, quantity) "
                f"VALUES ({num}, {q(art)}, {qty});"
            )
    lines += item_lines

    lines += [
        "",
        "-- Синхронизация последовательностей после явной вставки ключей",
        "SELECT setval('role_role_id_seq', (SELECT max(role_id) FROM role));",
        "SELECT setval('app_user_user_id_seq', (SELECT max(user_id) FROM app_user));",
        "SELECT setval('unit_unit_id_seq', (SELECT max(unit_id) FROM unit));",
        "SELECT setval('product_category_category_id_seq', (SELECT max(category_id) FROM product_category));",
        "SELECT setval('supplier_supplier_id_seq', (SELECT max(supplier_id) FROM supplier));",
        "SELECT setval('manufacturer_manufacturer_id_seq', (SELECT max(manufacturer_id) FROM manufacturer));",
        "SELECT setval('pickup_point_pickup_point_id_seq', (SELECT max(pickup_point_id) FROM pickup_point));",
        "SELECT setval('order_status_status_id_seq', (SELECT max(status_id) FROM order_status));",
        "COMMIT;",
        "",
    ]

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(lines), encoding="utf-8")
    print(f"Сформирован {OUT}")


if __name__ == "__main__":
    main()
