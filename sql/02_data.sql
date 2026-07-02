-- Данные подготовлены скриптом scripts/prepare_import.py
-- из файлов заказчика (Приложение 2, файлы с пометкой import).
BEGIN;

-- Роли пользователей
INSERT INTO role (role_id, role_name) VALUES (1, 'Администратор');
INSERT INTO role (role_id, role_name) VALUES (2, 'Менеджер');
INSERT INTO role (role_id, role_name) VALUES (3, 'Авторизированный клиент');

-- Пользователи
INSERT INTO app_user (user_id, role_id, full_name, login, password) VALUES (1, 1, 'Ворсин Петр Евгеньевич', '94d5ous@gmail.com', 'uzWC67');
INSERT INTO app_user (user_id, role_id, full_name, login, password) VALUES (2, 1, 'Старикова Елена Павловна', 'uth4iz@mail.com', '2L6KZG');
INSERT INTO app_user (user_id, role_id, full_name, login, password) VALUES (3, 1, 'Одинцов Серафим Артёмович', 'yzls62@outlook.com', 'JlFRCZ');
INSERT INTO app_user (user_id, role_id, full_name, login, password) VALUES (4, 2, 'Степанов Михаил Артёмович', '1diph5e@tutanota.com', '8ntwUp');
INSERT INTO app_user (user_id, role_id, full_name, login, password) VALUES (5, 2, 'Ворсин Петр Евгеньевич', 'tjde7c@yahoo.com', 'YOyhfR');
INSERT INTO app_user (user_id, role_id, full_name, login, password) VALUES (6, 2, 'Старикова Елена Павловна', 'wpmrc3do@tutanota.com', 'RSbvHv');
INSERT INTO app_user (user_id, role_id, full_name, login, password) VALUES (7, 3, 'Михайлюк Анна Вячеславовна', '5d4zbu@tutanota.com', 'rwVDh9');
INSERT INTO app_user (user_id, role_id, full_name, login, password) VALUES (8, 3, 'Ситдикова Елена Анатольевна', 'ptec8ym@yahoo.com', 'LdNyos');
INSERT INTO app_user (user_id, role_id, full_name, login, password) VALUES (9, 3, 'Никифорова Весения Николаевна', '1qz4kw@mail.com', 'gynQMT');
INSERT INTO app_user (user_id, role_id, full_name, login, password) VALUES (10, 3, 'Сазонов Руслан Германович', '4np6se@mail.com', 'AtnDjr');

-- Единицы измерения
INSERT INTO unit (unit_id, unit_name) VALUES (1, 'шт.');

-- Категории товаров
INSERT INTO product_category (category_id, category_name) VALUES (1, 'Общестроительные материалы');
INSERT INTO product_category (category_id, category_name) VALUES (2, 'Стеновые и фасадные материалы');
INSERT INTO product_category (category_id, category_name) VALUES (3, 'Сухие строительные смеси и гидроизоляция');
INSERT INTO product_category (category_id, category_name) VALUES (4, 'Ручной инструмент');
INSERT INTO product_category (category_id, category_name) VALUES (5, 'Защита лица, глаз, головы');

-- Поставщики
INSERT INTO supplier (supplier_id, supplier_name) VALUES (1, 'М500');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (2, 'Изостронг');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (3, 'Knauf');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (4, 'MixMaster');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (5, 'ЛСР');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (6, 'ВОЛМА');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (7, 'Vinylon');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (8, 'Павловский завод');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (9, 'Weber');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (10, 'Hesler');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (11, 'Armero');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (12, 'Wenzo Roma');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (13, 'KILIMGRIN');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (14, 'Исток');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (15, 'RUIZ');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (16, 'Husqvarna');
INSERT INTO supplier (supplier_id, supplier_name) VALUES (17, 'Delta');

-- Производители
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (1, 'М500');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (2, 'Изостронг');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (3, 'Knauf');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (4, 'MixMaster');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (5, 'ЛСР');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (6, 'ВОЛМА');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (7, 'Vinylon');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (8, 'Павловский завод');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (9, 'Weber');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (10, 'Hesler');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (11, 'Armero');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (12, 'Wenzo Roma');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (13, 'KILIMGRIN');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (14, 'Исток');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (15, 'RUIZ');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (16, 'Husqvarna');
INSERT INTO manufacturer (manufacturer_id, manufacturer_name) VALUES (17, 'Delta');

-- Товары
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('PMEZMH', 'Цемент', 1, 440, 1, 1, 1, 8, 34, 'Цемент Евроцемент М500 Д0 ЦЕМ I 42,5 50 кг', 'PMEZMH.jpg');
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('BPV4MM', 'Пленка техническая', 1, 8, 2, 2, 1, 8, 2, 'Пленка техническая полиэтиленовая Изостронг 60 мк 3 м рукав 1,5 м, пог.м', 'BPV4MM.jpg');
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('JVL42J', 'Пленка техническая', 1, 13, 2, 2, 1, 4, 34, 'Пленка техническая полиэтиленовая Изостронг 100 мк 3 м рукав 1,5 м, пог.м', 'JVL42J.jpg');
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('F895RB', 'Песок строительный', 1, 102, 3, 3, 1, 6, 7, 'Песок строительный 50 кг', 'F895RB.jpg');
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('3XBOTN', 'Керамзит фракция', 1, 110, 4, 4, 1, 5, 21, 'Керамзит фракция 10-20 мм 0,05 куб.м', '3XBOTN.jpg');
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('3L7RCZ', 'Газобетон', 1, 7400, 5, 5, 2, 2, 20, 'Газобетон ЛСР 100х250х625 мм D400', '3L7RCZ.jpg');
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('S72AM3', 'Пазогребневая плита', 1, 500, 6, 6, 2, 5, 35, 'Пазогребневая плита ВОЛМА Гидро 667х500х80 мм полнотелая', 'S72AM3.jpg');
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('2G3280', 'Угол наружный', 1, 795, 7, 7, 2, 9, 20, 'Угол наружный Vinylon 3050 мм серо-голубой', '2G3280.jpg');
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('MIO8YV', 'Кирпич', 1, 30, 6, 6, 2, 9, 31, 'Кирпич рядовой Боровичи полнотелый М150 250х120х65 мм 1NF', 'MIO8YV.jpg');
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('UER2QD', 'Скоба для пазогребневой плиты', 1, 25, 3, 3, 2, 8, 27, 'Скоба для пазогребневой плиты Knauf С1 120х100 мм', 'UER2QD.jpg');
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('ZR70B4', 'Кирпич', 1, 16, 8, 8, 2, 3, 0, 'Кирпич рядовой силикатный Павловский завод полнотелый М200 250х120х65 мм 1NF', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('LPDDM4', 'Штукатурка гипсовая', 1, 500, 3, 3, 3, 6, 38, 'Штукатурка гипсовая Knauf Ротбанд 30 кг', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('LQ48MW', 'Штукатурка гипсовая', 1, 462, 9, 9, 3, 6, 33, 'Штукатурка гипсовая Knauf МП-75 машинная 30 кг', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('O43COU', 'Шпаклевка', 1, 750, 6, 6, 3, 1, 16, 'Шпаклевка полимерная Weber.vetonit LR + для сухих помещений белая 20 кг', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('M26EXW', 'Клей для плитки, керамогранита и камня', 1, 340, 3, 3, 3, 8, 0, 'Клей для плитки, керамогранита и камня Крепс Усиленный серый (класс С1) 25 кг', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('K0YACK', 'Смесь цементно-песчаная', 1, 160, 4, 4, 3, 8, 19, 'Смесь цементно-песчаная (ЦПС) 300 по ТУ MixMaster Универсал 25 кг', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('ASPXSG', 'Ровнитель', 1, 711, 9, 9, 3, 10, 20, 'Ровнитель (наливной пол) финишный Weber.vetonit 4100 самовыравнивающийся высокопрочный 20 кг', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('ZKQ5FF', 'Лезвие для ножа', 1, 65, 10, 10, 4, 6, 6, 'Лезвие для ножа Hesler 18 мм прямое (10 шт.)', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('4WZEOT', 'Лезвие для ножа', 1, 110, 11, 11, 4, 6, 17, 'Лезвие для ножа Armero 18 мм прямое (10 шт.)', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('4JR1HN', 'Шпатель', 1, 26, 10, 10, 4, 6, 7, 'Шпатель малярный 100 мм с пластиковой ручкой', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('Z3XFSP', 'Нож строительный', 1, 63, 10, 10, 4, 8, 5, 'Нож строительный Hesler 18 мм с ломающимся лезвием пластиковый корпус', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('I6MH89', 'Валик', 1, 326, 12, 12, 4, 12, 3, 'Валик Wenzo Roma полиакрил 250 мм ворс 18 мм для красок грунтов и антисептиков на водной основе с рукояткой', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('83M5ME', 'Кисть', 1, 122, 11, 11, 4, 9, 26, 'Кисть плоская смешанная щетина 100х12 мм для красок и антисептиков на водной основе', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('61PGH3', 'Очки защитные', 1, 184, 13, 13, 5, 6, 25, 'Очки защитные Delta Plus KILIMANDJARO (KILIMGRIN) открытые с прозрачными линзами', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('GN6ICZ', 'Каска защитная', 1, 154, 14, 14, 5, 15, 8, 'Каска защитная Исток (КАС001О) оранжевая', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('Z3LO0U', 'Очки защитные', 1, 228, 15, 15, 5, 9, 11, 'Очки защитные Delta Plus RUIZ (RUIZ1VI) закрытые с прозрачными линзами', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('QHNOKR', 'Маска защитная', 1, 251, 14, 14, 5, 2, 22, 'Маска защитная Исток (ЩИТ001) ударопрочная и термостойкая', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('EQ6RKO', 'Подшлемник', 1, 36, 16, 16, 5, 17, 22, 'Подшлемник для каски одноразовый', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('81F1WG', 'Каска защитная', 1, 1500, 17, 17, 5, 2, 13, 'Каска защитная Delta Plus BASEBALL DIAMOND V UP (DIAM5UPBCFLBS) белая', NULL);
INSERT INTO product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) VALUES ('0YGHZ7', 'Очки защитные', 1, 700, 16, 16, 5, 9, 36, 'Очки защитные Husqvarna Clear (5449638-01) открытые с прозрачными линзами', NULL);

-- Пункты выдачи
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (1, '420151', 'г. Лесной', 'ул. Вишневая', '32');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (2, '125061', 'г. Лесной', 'ул. Подгорная', '8');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (3, '630370', 'г. Лесной', 'ул. Шоссейная', '24');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (4, '400562', 'г. Лесной', 'ул. Зеленая', '32');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (5, '614510', 'г. Лесной', 'ул. Маяковского', '47');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (6, '410542', 'г. Лесной', 'ул. Светлая', '46');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (7, '620839', 'г. Лесной', 'ул. Цветочная', '8');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (8, '443890', 'г. Лесной', 'ул. Коммунистическая', '1');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (9, '603379', 'г. Лесной', 'ул. Спортивная', '46');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (10, '603721', 'г. Лесной', 'ул. Гоголя', '41');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (11, '410172', 'г. Лесной', 'ул. Северная', '13');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (12, '614611', 'г. Лесной', 'ул. Молодежная', '50');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (13, '454311', 'г.Лесной', 'ул. Новая', '19');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (14, '660007', 'г.Лесной', 'ул. Октябрьская', '19');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (15, '603036', 'г. Лесной', 'ул. Садовая', '4');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (16, '394060', 'г.Лесной', 'ул. Фрунзе', '43');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (17, '410661', 'г. Лесной', 'ул. Школьная', '50');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (18, '625590', 'г. Лесной', 'ул. Коммунистическая', '20');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (19, '625683', 'г. Лесной', 'ул. 8 Марта', NULL);
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (20, '450983', 'г.Лесной', 'ул. Комсомольская', '26');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (21, '394782', 'г. Лесной', 'ул. Чехова', '3');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (22, '603002', 'г. Лесной', 'ул. Дзержинского', '28');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (23, '450558', 'г. Лесной', 'ул. Набережная', '30');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (24, '344288', 'г. Лесной', 'ул. Чехова', '1');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (25, '614164', 'г.Лесной', 'ул. Степная', '30');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (26, '394242', 'г. Лесной', 'ул. Коммунистическая', '43');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (27, '660540', 'г. Лесной', 'ул. Солнечная', '25');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (28, '125837', 'г. Лесной', 'ул. Шоссейная', '40');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (29, '125703', 'г. Лесной', 'ул. Партизанская', '49');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (30, '625283', 'г. Лесной', 'ул. Победы', '46');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (31, '614753', 'г. Лесной', 'ул. Полевая', '35');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (32, '426030', 'г. Лесной', 'ул. Маяковского', '44');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (33, '450375', 'г. Лесной', 'ул. Клубная', '44');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (34, '625560', 'г. Лесной', 'ул. Некрасова', '12');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (35, '630201', 'г. Лесной', 'ул. Комсомольская', '17');
INSERT INTO pickup_point (pickup_point_id, postcode, city, street, house) VALUES (36, '190949', 'г. Лесной', 'ул. Мичурина', '26');

-- Статусы заказов
INSERT INTO order_status (status_id, status_name) VALUES (1, 'Завершен');
INSERT INTO order_status (status_id, status_name) VALUES (2, 'Новый');

-- Заказы
INSERT INTO customer_order (order_id, order_date, delivery_date, pickup_point_id, client_id, receive_code, status_id) VALUES (1, '2025-02-27', '2025-04-20', 1, 7, 901, 1);
INSERT INTO customer_order (order_id, order_date, delivery_date, pickup_point_id, client_id, receive_code, status_id) VALUES (2, '2024-09-28', '2025-04-21', 11, 8, 902, 1);
INSERT INTO customer_order (order_id, order_date, delivery_date, pickup_point_id, client_id, receive_code, status_id) VALUES (3, '2025-03-21', '2025-04-22', 2, 9, 903, 1);
INSERT INTO customer_order (order_id, order_date, delivery_date, pickup_point_id, client_id, receive_code, status_id) VALUES (4, '2025-02-20', '2025-04-23', 11, 10, 904, 1);
INSERT INTO customer_order (order_id, order_date, delivery_date, pickup_point_id, client_id, receive_code, status_id) VALUES (5, '2025-03-17', '2025-04-24', 2, 7, 905, 1);
INSERT INTO customer_order (order_id, order_date, delivery_date, pickup_point_id, client_id, receive_code, status_id) VALUES (6, '2025-03-01', '2025-04-25', 15, 8, 906, 1);
INSERT INTO customer_order (order_id, order_date, delivery_date, pickup_point_id, client_id, receive_code, status_id) VALUES (7, '2025-02-28', '2025-04-26', 3, 9, 907, 1);
INSERT INTO customer_order (order_id, order_date, delivery_date, pickup_point_id, client_id, receive_code, status_id) VALUES (8, '2025-03-31', '2025-04-27', 19, 10, 908, 2);
INSERT INTO customer_order (order_id, order_date, delivery_date, pickup_point_id, client_id, receive_code, status_id) VALUES (9, '2025-04-02', '2025-04-28', 5, 9, 909, 2);
INSERT INTO customer_order (order_id, order_date, delivery_date, pickup_point_id, client_id, receive_code, status_id) VALUES (10, '2025-04-03', '2025-04-29', 19, 10, 910, 2);

-- Состав заказов
INSERT INTO order_item (order_id, product_article, quantity) VALUES (1, 'PMEZMH', 2);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (1, 'BPV4MM', 2);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (2, 'JVL42J', 1);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (2, 'F895RB', 1);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (3, '3XBOTN', 10);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (3, '3L7RCZ', 10);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (4, 'S72AM3', 5);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (4, '2G3280', 4);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (5, 'MIO8YV', 2);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (5, 'UER2QD', 2);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (6, 'ZR70B4', 1);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (6, 'LPDDM4', 1);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (7, 'LQ48MW', 10);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (7, 'O43COU', 10);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (8, 'M26EXW', 5);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (8, 'K0YACK', 4);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (9, 'ASPXSG', 5);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (9, 'ZKQ5FF', 1);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (10, '4WZEOT', 5);
INSERT INTO order_item (order_id, product_article, quantity) VALUES (10, '4JR1HN', 5);

-- Синхронизация последовательностей после явной вставки ключей
SELECT setval('role_role_id_seq', (SELECT max(role_id) FROM role));
SELECT setval('app_user_user_id_seq', (SELECT max(user_id) FROM app_user));
SELECT setval('unit_unit_id_seq', (SELECT max(unit_id) FROM unit));
SELECT setval('product_category_category_id_seq', (SELECT max(category_id) FROM product_category));
SELECT setval('supplier_supplier_id_seq', (SELECT max(supplier_id) FROM supplier));
SELECT setval('manufacturer_manufacturer_id_seq', (SELECT max(manufacturer_id) FROM manufacturer));
SELECT setval('pickup_point_pickup_point_id_seq', (SELECT max(pickup_point_id) FROM pickup_point));
SELECT setval('order_status_status_id_seq', (SELECT max(status_id) FROM order_status));
COMMIT;
