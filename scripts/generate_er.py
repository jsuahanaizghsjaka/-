#!/usr/bin/env python3
"""Построение ER-диаграммы средствами СУБД PostgreSQL.

Структура (таблицы, атрибуты, первичные и внешние ключи) читается из
системного каталога БД (pg_catalog / information_schema), диаграмма
рендерится Graphviz в PDF.

Использование (от пользователя с доступом к БД):
    python3 scripts/generate_er.py <имя_бд> <выходной_pdf>
"""

import subprocess
import sys

DB = sys.argv[1] if len(sys.argv) > 1 else "stroymarket"
OUT = sys.argv[2] if len(sys.argv) > 2 else "er/er_diagram.pdf"

COLUMNS_SQL = """
SELECT c.relname,
       a.attname,
       COALESCE(bool_or(con.contype = 'p'), false) AS is_pk,
       COALESCE(bool_or(con.contype = 'f'), false) AS is_fk
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
JOIN pg_attribute a ON a.attrelid = c.oid AND a.attnum > 0 AND NOT a.attisdropped
LEFT JOIN pg_constraint con
       ON con.conrelid = c.oid AND a.attnum = ANY (con.conkey)
      AND con.contype IN ('p', 'f')
WHERE n.nspname = 'public' AND c.relkind = 'r'
GROUP BY c.relname, a.attname, a.attnum
ORDER BY c.relname, a.attnum;
"""

FKEYS_SQL = """
SELECT src.relname, dst.relname
FROM pg_constraint con
JOIN pg_class src ON src.oid = con.conrelid
JOIN pg_class dst ON dst.oid = con.confrelid
WHERE con.contype = 'f'
ORDER BY 1, 2;
"""


def psql(sql):
    res = subprocess.run(
        ["psql", "-d", DB, "-At", "-F", "\t", "-c", sql],
        check=True, capture_output=True, text=True,
    )
    return [line.split("\t") for line in res.stdout.splitlines()]


def main():
    tables = {}
    for rel, col, is_pk, is_fk in psql(COLUMNS_SQL):
        tables.setdefault(rel, []).append((col, is_pk == "t", is_fk == "t"))
    fkeys = psql(FKEYS_SQL)

    dot = [
        "digraph er {",
        '  graph [rankdir=LR, splines=ortho, nodesep=0.6, ranksep=1.1,'
        '         label="ER-диаграмма БД stroymarket (продажа строительных материалов)\\n'
        'PK — первичный ключ, FK — внешний ключ", labelloc=t, fontsize=20,'
        '         fontname="DejaVu Sans"];',
        '  node [shape=plain, fontname="DejaVu Sans", fontsize=11];',
        '  edge [arrowhead=crow, arrowtail=none, dir=both, color="#555555"];',
    ]
    for rel, cols in sorted(tables.items()):
        rows = []
        for col, is_pk, is_fk in cols:
            marks = " ".join(m for m, f in (("PK", is_pk), ("FK", is_fk)) if f)
            name = f"<u>{col}</u>" if is_pk else col
            marks_cell = (
                f'<font color="#8a2d2d"><b>{marks}</b></font>' if marks else " "
            )
            rows.append(
                f'<tr><td align="left" port="{col}">{name}</td>'
                f'<td align="left">{marks_cell}</td></tr>'
            )
        dot.append(
            f'  "{rel}" [label=<<table border="1" cellborder="0" cellspacing="0" cellpadding="3">'
            f'<tr><td colspan="2" bgcolor="#dbe7f5" align="center"><b>{rel}</b></td></tr>'
            + "".join(rows) + "</table>>];"
        )
    for src, dst in fkeys:
        dot.append(f'  "{dst}" -> "{src}";')
    dot.append("}")

    subprocess.run(
        ["dot", "-Tpdf", "-o", OUT],
        input="\n".join(dot), check=True, text=True,
    )
    print(f"Сформирована ER-диаграмма: {OUT}")


if __name__ == "__main__":
    main()
