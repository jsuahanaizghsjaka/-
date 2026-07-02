-- =============================================================================
-- База данных "Продажа строительных материалов" (stroymarket)
-- СУБД: PostgreSQL 16
-- Схема в 3-й нормальной форме с обеспечением ссылочной целостности.
-- Схема именования: snake_case, имена таблиц в единственном числе,
-- первичные ключи вида <таблица>_id, внешние ключи повторяют имя PK.
-- =============================================================================

-- --------------------------------------------------------------
-- Справочник ролей пользователей
-- --------------------------------------------------------------
CREATE TABLE role (
    role_id     serial       NOT NULL,
    role_name   varchar(50)  NOT NULL,
    CONSTRAINT pk_role PRIMARY KEY (role_id),
    CONSTRAINT uq_role_role_name UNIQUE (role_name)
);

-- --------------------------------------------------------------
-- Пользователи системы (сотрудники и авторизованные клиенты)
-- --------------------------------------------------------------
CREATE TABLE app_user (
    user_id     serial        NOT NULL,
    role_id     integer       NOT NULL,
    full_name   varchar(150)  NOT NULL,
    login       varchar(100)  NOT NULL,
    password    varchar(100)  NOT NULL,
    CONSTRAINT pk_app_user PRIMARY KEY (user_id),
    CONSTRAINT uq_app_user_login UNIQUE (login),
    CONSTRAINT fk_app_user_role FOREIGN KEY (role_id)
        REFERENCES role (role_id) ON UPDATE CASCADE ON DELETE RESTRICT
);

-- --------------------------------------------------------------
-- Справочник единиц измерения
-- --------------------------------------------------------------
CREATE TABLE unit (
    unit_id     serial       NOT NULL,
    unit_name   varchar(20)  NOT NULL,
    CONSTRAINT pk_unit PRIMARY KEY (unit_id),
    CONSTRAINT uq_unit_unit_name UNIQUE (unit_name)
);

-- --------------------------------------------------------------
-- Справочник категорий товаров
-- --------------------------------------------------------------
CREATE TABLE product_category (
    category_id     serial        NOT NULL,
    category_name   varchar(100)  NOT NULL,
    CONSTRAINT pk_product_category PRIMARY KEY (category_id),
    CONSTRAINT uq_product_category_category_name UNIQUE (category_name)
);

-- --------------------------------------------------------------
-- Справочник поставщиков
-- --------------------------------------------------------------
CREATE TABLE supplier (
    supplier_id     serial        NOT NULL,
    supplier_name   varchar(100)  NOT NULL,
    CONSTRAINT pk_supplier PRIMARY KEY (supplier_id),
    CONSTRAINT uq_supplier_supplier_name UNIQUE (supplier_name)
);

-- --------------------------------------------------------------
-- Справочник производителей
-- --------------------------------------------------------------
CREATE TABLE manufacturer (
    manufacturer_id     serial        NOT NULL,
    manufacturer_name   varchar(100)  NOT NULL,
    CONSTRAINT pk_manufacturer PRIMARY KEY (manufacturer_id),
    CONSTRAINT uq_manufacturer_manufacturer_name UNIQUE (manufacturer_name)
);

-- --------------------------------------------------------------
-- Товары. Естественный первичный ключ — артикул.
-- stock_quantity — актуальный остаток товара на складе.
-- --------------------------------------------------------------
CREATE TABLE product (
    product_article   varchar(20)    NOT NULL,
    product_name      varchar(150)   NOT NULL,
    unit_id           integer        NOT NULL,
    price             numeric(10,2)  NOT NULL,
    supplier_id       integer        NOT NULL,
    manufacturer_id   integer        NOT NULL,
    category_id       integer        NOT NULL,
    discount          integer        NOT NULL DEFAULT 0,
    stock_quantity    integer        NOT NULL DEFAULT 0,
    description       text           NULL,
    photo             varchar(100)   NULL,
    CONSTRAINT pk_product PRIMARY KEY (product_article),
    CONSTRAINT fk_product_unit FOREIGN KEY (unit_id)
        REFERENCES unit (unit_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_product_supplier FOREIGN KEY (supplier_id)
        REFERENCES supplier (supplier_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_product_manufacturer FOREIGN KEY (manufacturer_id)
        REFERENCES manufacturer (manufacturer_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_product_product_category FOREIGN KEY (category_id)
        REFERENCES product_category (category_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT ch_product_price CHECK (price >= 0),
    CONSTRAINT ch_product_discount CHECK (discount BETWEEN 0 AND 100),
    CONSTRAINT ch_product_stock_quantity CHECK (stock_quantity >= 0)
);

-- --------------------------------------------------------------
-- Пункты выдачи заказов (адрес разобран на атомарные поля)
-- --------------------------------------------------------------
CREATE TABLE pickup_point (
    pickup_point_id   serial       NOT NULL,
    postcode          char(6)      NOT NULL,
    city              varchar(50)  NOT NULL,
    street            varchar(100) NOT NULL,
    house             varchar(10)  NULL, -- в исходных данных встречаются адреса без номера дома
    CONSTRAINT pk_pickup_point PRIMARY KEY (pickup_point_id)
);

-- --------------------------------------------------------------
-- Справочник статусов заказа
-- --------------------------------------------------------------
CREATE TABLE order_status (
    status_id     serial       NOT NULL,
    status_name   varchar(50)  NOT NULL,
    CONSTRAINT pk_order_status PRIMARY KEY (status_id),
    CONSTRAINT uq_order_status_status_name UNIQUE (status_name)
);

-- --------------------------------------------------------------
-- Заказы клиентов
-- --------------------------------------------------------------
CREATE TABLE customer_order (
    order_id          integer   NOT NULL,
    order_date        date      NOT NULL,
    delivery_date     date      NULL,
    pickup_point_id   integer   NOT NULL,
    client_id         integer   NOT NULL,
    receive_code      integer   NOT NULL,
    status_id         integer   NOT NULL,
    CONSTRAINT pk_customer_order PRIMARY KEY (order_id),
    CONSTRAINT fk_customer_order_pickup_point FOREIGN KEY (pickup_point_id)
        REFERENCES pickup_point (pickup_point_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_customer_order_app_user FOREIGN KEY (client_id)
        REFERENCES app_user (user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_customer_order_order_status FOREIGN KEY (status_id)
        REFERENCES order_status (status_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT ch_customer_order_dates CHECK (delivery_date IS NULL OR delivery_date >= order_date)
);

-- --------------------------------------------------------------
-- Состав заказа (связь "многие-ко-многим" заказ <-> товар)
-- --------------------------------------------------------------
CREATE TABLE order_item (
    order_id          integer      NOT NULL,
    product_article   varchar(20)  NOT NULL,
    quantity          integer      NOT NULL,
    CONSTRAINT pk_order_item PRIMARY KEY (order_id, product_article),
    CONSTRAINT fk_order_item_customer_order FOREIGN KEY (order_id)
        REFERENCES customer_order (order_id) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_order_item_product FOREIGN KEY (product_article)
        REFERENCES product (product_article) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT ch_order_item_quantity CHECK (quantity > 0)
);

COMMENT ON TABLE role             IS 'Роли пользователей системы';
COMMENT ON TABLE app_user         IS 'Пользователи (сотрудники и авторизованные клиенты)';
COMMENT ON TABLE unit             IS 'Единицы измерения товара';
COMMENT ON TABLE product_category IS 'Категории товаров';
COMMENT ON TABLE supplier         IS 'Поставщики товаров';
COMMENT ON TABLE manufacturer     IS 'Производители товаров';
COMMENT ON TABLE product          IS 'Товары (стройматериалы), включая актуальный остаток на складе';
COMMENT ON TABLE pickup_point     IS 'Пункты выдачи заказов';
COMMENT ON TABLE order_status     IS 'Статусы заказа';
COMMENT ON TABLE customer_order   IS 'Заказы клиентов';
COMMENT ON TABLE order_item       IS 'Состав заказа: товары и количество';
