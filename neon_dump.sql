--
-- PostgreSQL database dump
--

\restrict D1Txysh8awC0req5saTdLIwIewkjqxLhQH1EhuNnH7HcWzcsLCd0t0F4oUjyZvg

-- Dumped from database version 18.7 (3190d2f)
-- Dumped by pg_dump version 18.7

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- Name: Comments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Comments" (
    id integer NOT NULL,
    "photoId" integer NOT NULL,
    "userId" integer NOT NULL,
    text text NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


--
-- Name: Comments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Comments_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Comments_id_seq" OWNED BY public."Comments".id;


--
-- Name: PhotoLikes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."PhotoLikes" (
    id integer NOT NULL,
    "photoId" integer NOT NULL,
    "userId" integer NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


--
-- Name: PhotoLikes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."PhotoLikes_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: PhotoLikes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."PhotoLikes_id_seq" OWNED BY public."PhotoLikes".id;


--
-- Name: Photos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Photos" (
    id integer NOT NULL,
    title character varying(255),
    "imageUrl" character varying(255),
    filter character varying(255),
    album character varying(255),
    likes integer,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


--
-- Name: Photos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Photos_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Photos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Photos_id_seq" OWNED BY public."Photos".id;


--
-- Name: SequelizeMeta; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."SequelizeMeta" (
    name character varying(255) NOT NULL
);


--
-- Name: Users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Users" (
    id integer NOT NULL,
    email character varying(255),
    "passwordHash" character varying(255),
    role character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


--
-- Name: Users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Users_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Users_id_seq" OWNED BY public."Users".id;


--
-- Name: Comments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Comments" ALTER COLUMN id SET DEFAULT nextval('public."Comments_id_seq"'::regclass);


--
-- Name: PhotoLikes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PhotoLikes" ALTER COLUMN id SET DEFAULT nextval('public."PhotoLikes_id_seq"'::regclass);


--
-- Name: Photos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Photos" ALTER COLUMN id SET DEFAULT nextval('public."Photos_id_seq"'::regclass);


--
-- Name: Users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Users" ALTER COLUMN id SET DEFAULT nextval('public."Users_id_seq"'::regclass);


--
-- Data for Name: Comments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Comments" (id, "photoId", "userId", text, "createdAt", "updatedAt") FROM stdin;
1	7	4	хахахахахах, у меня тоже	2026-11-20 20:05:34.253+00	2026-11-20 20:05:34.253+00
3	7	3	жиза	2026-11-20 20:08:01.751+00	2026-11-20 20:08:01.751+00
4	8	4	красивая собачка	2026-11-27 14:51:05.225+00	2026-11-27 14:51:05.225+00
\.


--
-- Data for Name: PhotoLikes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."PhotoLikes" (id, "photoId", "userId", "createdAt", "updatedAt") FROM stdin;
2	11	3	2026-11-20 20:04:06.575+00	2026-11-20 20:04:06.575+00
3	15	3	2026-11-20 20:04:26.614+00	2026-11-20 20:04:26.614+00
4	15	4	2026-11-20 20:05:03.605+00	2026-11-20 20:05:03.605+00
5	7	4	2026-11-20 20:05:14.31+00	2026-11-20 20:05:14.31+00
7	8	4	2026-11-27 14:50:55.415+00	2026-11-27 14:50:55.415+00
8	14	4	2026-11-27 14:51:13.469+00	2026-11-27 14:51:13.469+00
\.


--
-- Data for Name: Photos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Photos" (id, title, "imageUrl", filter, album, likes, "createdAt", "updatedAt") FROM stdin;
8	Dog in the mirror	https://i.pinimg.com/736x/79/98/ee/7998eef2c00e2c71999538ea7471253a.jpg	cool	Животные	8	2026-10-28 20:41:54.698+00	2026-11-27 14:50:55.498+00
3	Mountains in winter	https://img.magnific.com/free-photo/beautiful-shot-mountains-trees-covered-snow-fog_181624-17590.jpg?semt=ais_hybrid&w=740&q=80	warm	Путешествия	67	2026-09-17 11:08:13.882+00	2026-10-28 19:56:51.97+00
2	Coffee in the city	https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZdduN4rshXLcQfFOhrvy5KU45xgz3Br-Ss92wyHWpTK1p0Pq51cMd2k1Z&s=10	sepia	Повседневность	18	2026-09-17 11:08:13.882+00	2026-10-28 19:57:01.939+00
1	Sunset at sea	https://img.magnific.com/free-photo/beautiful-shot-colorful-sunset-beach_181624-27368.jpg?semt=ais_hybrid&w=740&q=80	vintage	Путешествия	42	2026-09-17 11:08:13.882+00	2026-10-28 19:57:13.888+00
14	flowers in the sunset	https://i.pinimg.com/736x/bf/ab/d1/bfabd193e0136d60d371527aa2aa3cfa.jpg	warm	Природа	750	2026-10-28 21:28:37.126+00	2026-11-27 14:51:13.525+00
9	Pants	https://i.pinimg.com/1200x/35/7d/dd/357ddd0f3258278b9e1699154f27f467.jpg	none	Разное	12	2026-10-28 21:11:50.232+00	2026-10-28 21:13:43.155+00
10	tennis ball	https://i.pinimg.com/736x/45/a4/f1/45a4f12cebca4ab459d1c4aaefdffaf6.jpg	vintage	Спорт	34	2026-10-28 21:15:36.372+00	2026-10-28 21:15:36.372+00
18	Faty MeiMei	https://i.pinimg.com/736x/0c/3f/dc/0c3fdc3a234d0b2dab0aa12828ed38f1.jpg	none	Животные	157894365	2026-11-27 15:00:24.259+00	2026-11-27 15:00:24.259+00
13	Sky	https://i.pinimg.com/736x/37/de/67/37de67a10cc1beea9f16e8a89bd3cd2b.jpg	cool	Ночь	32	2026-10-28 21:25:34.762+00	2026-10-28 21:25:34.762+00
17	Building	https://i.pinimg.com/1200x/c4/ff/d5/c4ffd53e9999cf39dd9f7e38c7545c6c.jpg	none	Архитектура	8276	2026-10-28 21:35:14.23+00	2026-10-28 21:35:14.23+00
16	Vibe in the mountains	https://i.pinimg.com/736x/83/15/ba/8315bae62525355e893d02469ba54904.jpg	none	Природа	1	2026-10-28 21:32:55.13+00	2026-10-28 21:32:55.13+00
12	Nature	https://i.pinimg.com/736x/d6/6e/a4/d66ea4eb57a848916ab4ae1f24844c7b.jpg	none	Природа	45	2026-10-28 21:23:54.889+00	2026-10-28 21:23:54.889+00
11	Grandparents	https://i.pinimg.com/736x/9c/88/ae/9c88aead15d900702cc89d478683ca81.jpg	grayscale	Люди	908	2026-10-28 21:23:06.113+00	2026-11-20 20:04:06.603+00
15	Picnic	https://i.pinimg.com/736x/a6/b5/0d/a6b50d1f0911e0981ec29b3e7205fa6e.jpg	cool	Путешествия	91	2026-10-28 21:29:14.066+00	2026-11-20 20:05:03.634+00
7	beay horsiii	https://i.pinimg.com/736x/04/2c/5b/042c5bd6a0d4e763c65976ff034d3c13.jpg	none	Животные	235	2026-10-28 19:56:36.123+00	2026-11-20 20:05:14.347+00
\.


--
-- Data for Name: SequelizeMeta; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."SequelizeMeta" (name) FROM stdin;
20260917105831-create-photo.js
20260929170011-create-user.js
20261120120000-create-comments-and-likes.js
\.


--
-- Data for Name: Users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public."Users" (id, email, "passwordHash", role, "createdAt", "updatedAt") FROM stdin;
3	admin@example.com	$2b$10$vhAQl.sE2pLwvIpDqmWYde3RuvH.JiqSda/10qudTndC6fqXjNKf2	admin	2026-10-28 19:53:32.84+00	2026-10-28 19:53:32.84+00
4	pulmandara@gmail.com	$2b$10$61bERv6Cdw2VJlF55CiNBeFmpEYuXwMZgDQWAyiUJzAFW/xlOSbvu	user	2026-11-20 20:04:56.998+00	2026-11-20 20:04:56.998+00
\.


--
-- Name: Comments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Comments_id_seq"', 4, true);


--
-- Name: PhotoLikes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."PhotoLikes_id_seq"', 8, true);


--
-- Name: Photos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Photos_id_seq"', 18, true);


--
-- Name: Users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Users_id_seq"', 4, true);


--
-- Name: Comments Comments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Comments"
    ADD CONSTRAINT "Comments_pkey" PRIMARY KEY (id);


--
-- Name: PhotoLikes PhotoLikes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PhotoLikes"
    ADD CONSTRAINT "PhotoLikes_pkey" PRIMARY KEY (id);


--
-- Name: Photos Photos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Photos"
    ADD CONSTRAINT "Photos_pkey" PRIMARY KEY (id);


--
-- Name: SequelizeMeta SequelizeMeta_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SequelizeMeta"
    ADD CONSTRAINT "SequelizeMeta_pkey" PRIMARY KEY (name);


--
-- Name: Users Users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "Users_pkey" PRIMARY KEY (id);


--
-- Name: comments_photo_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX comments_photo_id ON public."Comments" USING btree ("photoId");


--
-- Name: photolikes_photo_user_unique; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX photolikes_photo_user_unique ON public."PhotoLikes" USING btree ("photoId", "userId");


--
-- Name: Comments Comments_photoId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Comments"
    ADD CONSTRAINT "Comments_photoId_fkey" FOREIGN KEY ("photoId") REFERENCES public."Photos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Comments Comments_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Comments"
    ADD CONSTRAINT "Comments_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."Users"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PhotoLikes PhotoLikes_photoId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PhotoLikes"
    ADD CONSTRAINT "PhotoLikes_photoId_fkey" FOREIGN KEY ("photoId") REFERENCES public."Photos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PhotoLikes PhotoLikes_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PhotoLikes"
    ADD CONSTRAINT "PhotoLikes_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."Users"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict D1Txysh8awC0req5saTdLIwIewkjqxLhQH1EhuNnH7HcWzcsLCd0t0F4oUjyZvg

