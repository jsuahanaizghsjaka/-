--
-- PostgreSQL database dump
--

\restrict ZM0gMdiQ32yOTAP9vqeJlKbxYURlrGMbAytpUBzTT2SBnZ7RFenc87bdPVYfPbz

-- Dumped from database version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: app_user; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.app_user (
    user_id integer NOT NULL,
    role_id integer NOT NULL,
    full_name character varying(150) NOT NULL,
    login character varying(100) NOT NULL,
    password character varying(100) NOT NULL
);


--
-- Name: TABLE app_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.app_user IS 'Пользователи (сотрудники и авторизованные клиенты)';


--
-- Name: app_user_user_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.app_user_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: app_user_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.app_user_user_id_seq OWNED BY public.app_user.user_id;


--
-- Name: customer_order; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customer_order (
    order_id integer NOT NULL,
    order_date date NOT NULL,
    delivery_date date,
    pickup_point_id integer NOT NULL,
    client_id integer NOT NULL,
    receive_code integer NOT NULL,
    status_id integer NOT NULL,
    CONSTRAINT ch_customer_order_dates CHECK (((delivery_date IS NULL) OR (delivery_date >= order_date)))
);


--
-- Name: TABLE customer_order; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.customer_order IS 'Заказы клиентов';


--
-- Name: manufacturer; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.manufacturer (
    manufacturer_id integer NOT NULL,
    manufacturer_name character varying(100) NOT NULL
);


--
-- Name: TABLE manufacturer; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.manufacturer IS 'Производители товаров';


--
-- Name: manufacturer_manufacturer_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.manufacturer_manufacturer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: manufacturer_manufacturer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.manufacturer_manufacturer_id_seq OWNED BY public.manufacturer.manufacturer_id;


--
-- Name: order_item; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_item (
    order_id integer NOT NULL,
    product_article character varying(20) NOT NULL,
    quantity integer NOT NULL,
    CONSTRAINT ch_order_item_quantity CHECK ((quantity > 0))
);


--
-- Name: TABLE order_item; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.order_item IS 'Состав заказа: товары и количество';


--
-- Name: order_status; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_status (
    status_id integer NOT NULL,
    status_name character varying(50) NOT NULL
);


--
-- Name: TABLE order_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.order_status IS 'Статусы заказа';


--
-- Name: order_status_status_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.order_status_status_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: order_status_status_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.order_status_status_id_seq OWNED BY public.order_status.status_id;


--
-- Name: pickup_point; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pickup_point (
    pickup_point_id integer NOT NULL,
    postcode character(6) NOT NULL,
    city character varying(50) NOT NULL,
    street character varying(100) NOT NULL,
    house character varying(10)
);


--
-- Name: TABLE pickup_point; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.pickup_point IS 'Пункты выдачи заказов';


--
-- Name: pickup_point_pickup_point_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pickup_point_pickup_point_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pickup_point_pickup_point_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pickup_point_pickup_point_id_seq OWNED BY public.pickup_point.pickup_point_id;


--
-- Name: product; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product (
    product_article character varying(20) NOT NULL,
    product_name character varying(150) NOT NULL,
    unit_id integer NOT NULL,
    price numeric(10,2) NOT NULL,
    supplier_id integer NOT NULL,
    manufacturer_id integer NOT NULL,
    category_id integer NOT NULL,
    discount integer DEFAULT 0 NOT NULL,
    stock_quantity integer DEFAULT 0 NOT NULL,
    description text,
    photo character varying(100),
    CONSTRAINT ch_product_discount CHECK (((discount >= 0) AND (discount <= 100))),
    CONSTRAINT ch_product_price CHECK ((price >= (0)::numeric)),
    CONSTRAINT ch_product_stock_quantity CHECK ((stock_quantity >= 0))
);


--
-- Name: TABLE product; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.product IS 'Товары (стройматериалы), включая актуальный остаток на складе';


--
-- Name: product_category; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product_category (
    category_id integer NOT NULL,
    category_name character varying(100) NOT NULL
);


--
-- Name: TABLE product_category; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.product_category IS 'Категории товаров';


--
-- Name: product_category_category_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.product_category_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: product_category_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.product_category_category_id_seq OWNED BY public.product_category.category_id;


--
-- Name: role; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.role (
    role_id integer NOT NULL,
    role_name character varying(50) NOT NULL
);


--
-- Name: TABLE role; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.role IS 'Роли пользователей системы';


--
-- Name: role_role_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.role_role_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: role_role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.role_role_id_seq OWNED BY public.role.role_id;


--
-- Name: supplier; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.supplier (
    supplier_id integer NOT NULL,
    supplier_name character varying(100) NOT NULL
);


--
-- Name: TABLE supplier; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.supplier IS 'Поставщики товаров';


--
-- Name: supplier_supplier_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.supplier_supplier_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: supplier_supplier_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.supplier_supplier_id_seq OWNED BY public.supplier.supplier_id;


--
-- Name: unit; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.unit (
    unit_id integer NOT NULL,
    unit_name character varying(20) NOT NULL
);


--
-- Name: TABLE unit; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.unit IS 'Единицы измерения товара';


--
-- Name: unit_unit_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.unit_unit_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: unit_unit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.unit_unit_id_seq OWNED BY public.unit.unit_id;


--
-- Name: app_user user_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_user ALTER COLUMN user_id SET DEFAULT nextval('public.app_user_user_id_seq'::regclass);


--
-- Name: manufacturer manufacturer_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.manufacturer ALTER COLUMN manufacturer_id SET DEFAULT nextval('public.manufacturer_manufacturer_id_seq'::regclass);


--
-- Name: order_status status_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_status ALTER COLUMN status_id SET DEFAULT nextval('public.order_status_status_id_seq'::regclass);


--
-- Name: pickup_point pickup_point_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pickup_point ALTER COLUMN pickup_point_id SET DEFAULT nextval('public.pickup_point_pickup_point_id_seq'::regclass);


--
-- Name: product_category category_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_category ALTER COLUMN category_id SET DEFAULT nextval('public.product_category_category_id_seq'::regclass);


--
-- Name: role role_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role ALTER COLUMN role_id SET DEFAULT nextval('public.role_role_id_seq'::regclass);


--
-- Name: supplier supplier_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier ALTER COLUMN supplier_id SET DEFAULT nextval('public.supplier_supplier_id_seq'::regclass);


--
-- Name: unit unit_id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.unit ALTER COLUMN unit_id SET DEFAULT nextval('public.unit_unit_id_seq'::regclass);


--
-- Data for Name: app_user; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.app_user (user_id, role_id, full_name, login, password) FROM stdin;
1	1	Ворсин Петр Евгеньевич	94d5ous@gmail.com	uzWC67
2	1	Старикова Елена Павловна	uth4iz@mail.com	2L6KZG
3	1	Одинцов Серафим Артёмович	yzls62@outlook.com	JlFRCZ
4	2	Степанов Михаил Артёмович	1diph5e@tutanota.com	8ntwUp
5	2	Ворсин Петр Евгеньевич	tjde7c@yahoo.com	YOyhfR
6	2	Старикова Елена Павловна	wpmrc3do@tutanota.com	RSbvHv
7	3	Михайлюк Анна Вячеславовна	5d4zbu@tutanota.com	rwVDh9
8	3	Ситдикова Елена Анатольевна	ptec8ym@yahoo.com	LdNyos
9	3	Никифорова Весения Николаевна	1qz4kw@mail.com	gynQMT
10	3	Сазонов Руслан Германович	4np6se@mail.com	AtnDjr
\.


--
-- Data for Name: customer_order; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.customer_order (order_id, order_date, delivery_date, pickup_point_id, client_id, receive_code, status_id) FROM stdin;
1	2025-02-27	2025-04-20	1	7	901	1
2	2024-09-28	2025-04-21	11	8	902	1
3	2025-03-21	2025-04-22	2	9	903	1
4	2025-02-20	2025-04-23	11	10	904	1
5	2025-03-17	2025-04-24	2	7	905	1
6	2025-03-01	2025-04-25	15	8	906	1
7	2025-02-28	2025-04-26	3	9	907	1
8	2025-03-31	2025-04-27	19	10	908	2
9	2025-04-02	2025-04-28	5	9	909	2
10	2025-04-03	2025-04-29	19	10	910	2
\.


--
-- Data for Name: manufacturer; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.manufacturer (manufacturer_id, manufacturer_name) FROM stdin;
1	М500
2	Изостронг
3	Knauf
4	MixMaster
5	ЛСР
6	ВОЛМА
7	Vinylon
8	Павловский завод
9	Weber
10	Hesler
11	Armero
12	Wenzo Roma
13	KILIMGRIN
14	Исток
15	RUIZ
16	Husqvarna
17	Delta
\.


--
-- Data for Name: order_item; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.order_item (order_id, product_article, quantity) FROM stdin;
1	PMEZMH	2
1	BPV4MM	2
2	JVL42J	1
2	F895RB	1
3	3XBOTN	10
3	3L7RCZ	10
4	S72AM3	5
4	2G3280	4
5	MIO8YV	2
5	UER2QD	2
6	ZR70B4	1
6	LPDDM4	1
7	LQ48MW	10
7	O43COU	10
8	M26EXW	5
8	K0YACK	4
9	ASPXSG	5
9	ZKQ5FF	1
10	4WZEOT	5
10	4JR1HN	5
\.


--
-- Data for Name: order_status; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.order_status (status_id, status_name) FROM stdin;
1	Завершен
2	Новый
\.


--
-- Data for Name: pickup_point; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.pickup_point (pickup_point_id, postcode, city, street, house) FROM stdin;
1	420151	г. Лесной	ул. Вишневая	32
2	125061	г. Лесной	ул. Подгорная	8
3	630370	г. Лесной	ул. Шоссейная	24
4	400562	г. Лесной	ул. Зеленая	32
5	614510	г. Лесной	ул. Маяковского	47
6	410542	г. Лесной	ул. Светлая	46
7	620839	г. Лесной	ул. Цветочная	8
8	443890	г. Лесной	ул. Коммунистическая	1
9	603379	г. Лесной	ул. Спортивная	46
10	603721	г. Лесной	ул. Гоголя	41
11	410172	г. Лесной	ул. Северная	13
12	614611	г. Лесной	ул. Молодежная	50
13	454311	г.Лесной	ул. Новая	19
14	660007	г.Лесной	ул. Октябрьская	19
15	603036	г. Лесной	ул. Садовая	4
16	394060	г.Лесной	ул. Фрунзе	43
17	410661	г. Лесной	ул. Школьная	50
18	625590	г. Лесной	ул. Коммунистическая	20
19	625683	г. Лесной	ул. 8 Марта	\N
20	450983	г.Лесной	ул. Комсомольская	26
21	394782	г. Лесной	ул. Чехова	3
22	603002	г. Лесной	ул. Дзержинского	28
23	450558	г. Лесной	ул. Набережная	30
24	344288	г. Лесной	ул. Чехова	1
25	614164	г.Лесной	ул. Степная	30
26	394242	г. Лесной	ул. Коммунистическая	43
27	660540	г. Лесной	ул. Солнечная	25
28	125837	г. Лесной	ул. Шоссейная	40
29	125703	г. Лесной	ул. Партизанская	49
30	625283	г. Лесной	ул. Победы	46
31	614753	г. Лесной	ул. Полевая	35
32	426030	г. Лесной	ул. Маяковского	44
33	450375	г. Лесной	ул. Клубная	44
34	625560	г. Лесной	ул. Некрасова	12
35	630201	г. Лесной	ул. Комсомольская	17
36	190949	г. Лесной	ул. Мичурина	26
\.


--
-- Data for Name: product; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.product (product_article, product_name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) FROM stdin;
PMEZMH	Цемент	1	440.00	1	1	1	8	34	Цемент Евроцемент М500 Д0 ЦЕМ I 42,5 50 кг	PMEZMH.jpg
BPV4MM	Пленка техническая	1	8.00	2	2	1	8	2	Пленка техническая полиэтиленовая Изостронг 60 мк 3 м рукав 1,5 м, пог.м	BPV4MM.jpg
JVL42J	Пленка техническая	1	13.00	2	2	1	4	34	Пленка техническая полиэтиленовая Изостронг 100 мк 3 м рукав 1,5 м, пог.м	JVL42J.jpg
F895RB	Песок строительный	1	102.00	3	3	1	6	7	Песок строительный 50 кг	F895RB.jpg
3XBOTN	Керамзит фракция	1	110.00	4	4	1	5	21	Керамзит фракция 10-20 мм 0,05 куб.м	3XBOTN.jpg
3L7RCZ	Газобетон	1	7400.00	5	5	2	2	20	Газобетон ЛСР 100х250х625 мм D400	3L7RCZ.jpg
S72AM3	Пазогребневая плита	1	500.00	6	6	2	5	35	Пазогребневая плита ВОЛМА Гидро 667х500х80 мм полнотелая	S72AM3.jpg
2G3280	Угол наружный	1	795.00	7	7	2	9	20	Угол наружный Vinylon 3050 мм серо-голубой	2G3280.jpg
MIO8YV	Кирпич	1	30.00	6	6	2	9	31	Кирпич рядовой Боровичи полнотелый М150 250х120х65 мм 1NF	MIO8YV.jpg
UER2QD	Скоба для пазогребневой плиты	1	25.00	3	3	2	8	27	Скоба для пазогребневой плиты Knauf С1 120х100 мм	UER2QD.jpg
ZR70B4	Кирпич	1	16.00	8	8	2	3	0	Кирпич рядовой силикатный Павловский завод полнотелый М200 250х120х65 мм 1NF	\N
LPDDM4	Штукатурка гипсовая	1	500.00	3	3	3	6	38	Штукатурка гипсовая Knauf Ротбанд 30 кг	\N
LQ48MW	Штукатурка гипсовая	1	462.00	9	9	3	6	33	Штукатурка гипсовая Knauf МП-75 машинная 30 кг	\N
O43COU	Шпаклевка	1	750.00	6	6	3	1	16	Шпаклевка полимерная Weber.vetonit LR + для сухих помещений белая 20 кг	\N
M26EXW	Клей для плитки, керамогранита и камня	1	340.00	3	3	3	8	0	Клей для плитки, керамогранита и камня Крепс Усиленный серый (класс С1) 25 кг	\N
K0YACK	Смесь цементно-песчаная	1	160.00	4	4	3	8	19	Смесь цементно-песчаная (ЦПС) 300 по ТУ MixMaster Универсал 25 кг	\N
ASPXSG	Ровнитель	1	711.00	9	9	3	10	20	Ровнитель (наливной пол) финишный Weber.vetonit 4100 самовыравнивающийся высокопрочный 20 кг	\N
ZKQ5FF	Лезвие для ножа	1	65.00	10	10	4	6	6	Лезвие для ножа Hesler 18 мм прямое (10 шт.)	\N
4WZEOT	Лезвие для ножа	1	110.00	11	11	4	6	17	Лезвие для ножа Armero 18 мм прямое (10 шт.)	\N
4JR1HN	Шпатель	1	26.00	10	10	4	6	7	Шпатель малярный 100 мм с пластиковой ручкой	\N
Z3XFSP	Нож строительный	1	63.00	10	10	4	8	5	Нож строительный Hesler 18 мм с ломающимся лезвием пластиковый корпус	\N
I6MH89	Валик	1	326.00	12	12	4	12	3	Валик Wenzo Roma полиакрил 250 мм ворс 18 мм для красок грунтов и антисептиков на водной основе с рукояткой	\N
83M5ME	Кисть	1	122.00	11	11	4	9	26	Кисть плоская смешанная щетина 100х12 мм для красок и антисептиков на водной основе	\N
61PGH3	Очки защитные	1	184.00	13	13	5	6	25	Очки защитные Delta Plus KILIMANDJARO (KILIMGRIN) открытые с прозрачными линзами	\N
GN6ICZ	Каска защитная	1	154.00	14	14	5	15	8	Каска защитная Исток (КАС001О) оранжевая	\N
Z3LO0U	Очки защитные	1	228.00	15	15	5	9	11	Очки защитные Delta Plus RUIZ (RUIZ1VI) закрытые с прозрачными линзами	\N
QHNOKR	Маска защитная	1	251.00	14	14	5	2	22	Маска защитная Исток (ЩИТ001) ударопрочная и термостойкая	\N
EQ6RKO	Подшлемник	1	36.00	16	16	5	17	22	Подшлемник для каски одноразовый	\N
81F1WG	Каска защитная	1	1500.00	17	17	5	2	13	Каска защитная Delta Plus BASEBALL DIAMOND V UP (DIAM5UPBCFLBS) белая	\N
0YGHZ7	Очки защитные	1	700.00	16	16	5	9	36	Очки защитные Husqvarna Clear (5449638-01) открытые с прозрачными линзами	\N
\.


--
-- Data for Name: product_category; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.product_category (category_id, category_name) FROM stdin;
1	Общестроительные материалы
2	Стеновые и фасадные материалы
3	Сухие строительные смеси и гидроизоляция
4	Ручной инструмент
5	Защита лица, глаз, головы
\.


--
-- Data for Name: role; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.role (role_id, role_name) FROM stdin;
1	Администратор
2	Менеджер
3	Авторизированный клиент
\.


--
-- Data for Name: supplier; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.supplier (supplier_id, supplier_name) FROM stdin;
1	М500
2	Изостронг
3	Knauf
4	MixMaster
5	ЛСР
6	ВОЛМА
7	Vinylon
8	Павловский завод
9	Weber
10	Hesler
11	Armero
12	Wenzo Roma
13	KILIMGRIN
14	Исток
15	RUIZ
16	Husqvarna
17	Delta
\.


--
-- Data for Name: unit; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.unit (unit_id, unit_name) FROM stdin;
1	шт.
\.


--
-- Name: app_user_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.app_user_user_id_seq', 10, true);


--
-- Name: manufacturer_manufacturer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.manufacturer_manufacturer_id_seq', 17, true);


--
-- Name: order_status_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.order_status_status_id_seq', 2, true);


--
-- Name: pickup_point_pickup_point_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pickup_point_pickup_point_id_seq', 36, true);


--
-- Name: product_category_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.product_category_category_id_seq', 5, true);


--
-- Name: role_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.role_role_id_seq', 3, true);


--
-- Name: supplier_supplier_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.supplier_supplier_id_seq', 17, true);


--
-- Name: unit_unit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.unit_unit_id_seq', 1, true);


--
-- Name: app_user pk_app_user; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_user
    ADD CONSTRAINT pk_app_user PRIMARY KEY (user_id);


--
-- Name: customer_order pk_customer_order; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_order
    ADD CONSTRAINT pk_customer_order PRIMARY KEY (order_id);


--
-- Name: manufacturer pk_manufacturer; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.manufacturer
    ADD CONSTRAINT pk_manufacturer PRIMARY KEY (manufacturer_id);


--
-- Name: order_item pk_order_item; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT pk_order_item PRIMARY KEY (order_id, product_article);


--
-- Name: order_status pk_order_status; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_status
    ADD CONSTRAINT pk_order_status PRIMARY KEY (status_id);


--
-- Name: pickup_point pk_pickup_point; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pickup_point
    ADD CONSTRAINT pk_pickup_point PRIMARY KEY (pickup_point_id);


--
-- Name: product pk_product; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT pk_product PRIMARY KEY (product_article);


--
-- Name: product_category pk_product_category; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_category
    ADD CONSTRAINT pk_product_category PRIMARY KEY (category_id);


--
-- Name: role pk_role; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role
    ADD CONSTRAINT pk_role PRIMARY KEY (role_id);


--
-- Name: supplier pk_supplier; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier
    ADD CONSTRAINT pk_supplier PRIMARY KEY (supplier_id);


--
-- Name: unit pk_unit; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.unit
    ADD CONSTRAINT pk_unit PRIMARY KEY (unit_id);


--
-- Name: app_user uq_app_user_login; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_user
    ADD CONSTRAINT uq_app_user_login UNIQUE (login);


--
-- Name: manufacturer uq_manufacturer_manufacturer_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.manufacturer
    ADD CONSTRAINT uq_manufacturer_manufacturer_name UNIQUE (manufacturer_name);


--
-- Name: order_status uq_order_status_status_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_status
    ADD CONSTRAINT uq_order_status_status_name UNIQUE (status_name);


--
-- Name: product_category uq_product_category_category_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product_category
    ADD CONSTRAINT uq_product_category_category_name UNIQUE (category_name);


--
-- Name: role uq_role_role_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role
    ADD CONSTRAINT uq_role_role_name UNIQUE (role_name);


--
-- Name: supplier uq_supplier_supplier_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.supplier
    ADD CONSTRAINT uq_supplier_supplier_name UNIQUE (supplier_name);


--
-- Name: unit uq_unit_unit_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.unit
    ADD CONSTRAINT uq_unit_unit_name UNIQUE (unit_name);


--
-- Name: app_user fk_app_user_role; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_user
    ADD CONSTRAINT fk_app_user_role FOREIGN KEY (role_id) REFERENCES public.role(role_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: customer_order fk_customer_order_app_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_order
    ADD CONSTRAINT fk_customer_order_app_user FOREIGN KEY (client_id) REFERENCES public.app_user(user_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: customer_order fk_customer_order_order_status; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_order
    ADD CONSTRAINT fk_customer_order_order_status FOREIGN KEY (status_id) REFERENCES public.order_status(status_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: customer_order fk_customer_order_pickup_point; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_order
    ADD CONSTRAINT fk_customer_order_pickup_point FOREIGN KEY (pickup_point_id) REFERENCES public.pickup_point(pickup_point_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: order_item fk_order_item_customer_order; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT fk_order_item_customer_order FOREIGN KEY (order_id) REFERENCES public.customer_order(order_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: order_item fk_order_item_product; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT fk_order_item_product FOREIGN KEY (product_article) REFERENCES public.product(product_article) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: product fk_product_manufacturer; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT fk_product_manufacturer FOREIGN KEY (manufacturer_id) REFERENCES public.manufacturer(manufacturer_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: product fk_product_product_category; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT fk_product_product_category FOREIGN KEY (category_id) REFERENCES public.product_category(category_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: product fk_product_supplier; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT fk_product_supplier FOREIGN KEY (supplier_id) REFERENCES public.supplier(supplier_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: product fk_product_unit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT fk_product_unit FOREIGN KEY (unit_id) REFERENCES public.unit(unit_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict ZM0gMdiQ32yOTAP9vqeJlKbxYURlrGMbAytpUBzTT2SBnZ7RFenc87bdPVYfPbz

