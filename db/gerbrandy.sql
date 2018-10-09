--
-- PostgreSQL database dump
--

CREATE DATABASE gerbrandy;
SET statement_timeout = 0;
SET client_encoding = 'SQL_ASCII';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET client_min_messages = warning;

SET search_path = public, pg_catalog;


--
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- CREATE SCHEMA public;


-- ALTER SCHEMA public OWNER TO postgres;

--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA public IS 'standard public schema';


--
-- Name: plpgsql; Type: EXTENSION; Schema: -; Owner:
--

CREATE EXTENSION IF NOT EXISTS plpgsql WITH SCHEMA pg_catalog;


--
-- Name: EXTENSION plpgsql; Type: COMMENT; Schema: -; Owner:
--

COMMENT ON EXTENSION plpgsql IS 'PL/pgSQL procedural language';


SET search_path = public, pg_catalog;

SET default_tablespace = '';

SET default_with_oids = false;

--
-- Name: auth_group; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE auth_group (
    id integer NOT NULL,
    name character varying(80) NOT NULL
);


-- ALTER TABLE public.auth_group OWNER TO gerbrandy;

--
-- Name: auth_group_id_seq; Type: SEQUENCE; Schema: public; Owner: gerbrandy
--

CREATE SEQUENCE auth_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- ALTER TABLE public.auth_group_id_seq OWNER TO gerbrandy;

--
-- Name: auth_group_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gerbrandy
--

ALTER SEQUENCE auth_group_id_seq OWNED BY auth_group.id;


--
-- Name: auth_group_permissions; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE auth_group_permissions (
    id integer NOT NULL,
    group_id integer NOT NULL,
    permission_id integer NOT NULL
);


-- ALTER TABLE public.auth_group_permissions OWNER TO gerbrandy;

--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: gerbrandy
--

CREATE SEQUENCE auth_group_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- ALTER TABLE public.auth_group_permissions_id_seq OWNER TO gerbrandy;

--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gerbrandy
--

ALTER SEQUENCE auth_group_permissions_id_seq OWNED BY auth_group_permissions.id;


--
-- Name: auth_permission; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE auth_permission (
    id integer NOT NULL,
    name character varying(50) NOT NULL,
    content_type_id integer NOT NULL,
    codename character varying(100) NOT NULL
);


-- ALTER TABLE public.auth_permission OWNER TO gerbrandy;

--
-- Name: auth_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: gerbrandy
--

CREATE SEQUENCE auth_permission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- ALTER TABLE public.auth_permission_id_seq OWNER TO gerbrandy;

--
-- Name: auth_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gerbrandy
--

ALTER SEQUENCE auth_permission_id_seq OWNED BY auth_permission.id;


--
-- Name: auth_user; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE auth_user (
    id integer NOT NULL,
    password character varying(128) NOT NULL,
    last_login timestamp with time zone NOT NULL,
    is_superuser boolean NOT NULL,
    username character varying(30) NOT NULL,
    first_name character varying(30) NOT NULL,
    last_name character varying(30) NOT NULL,
    email character varying(75) NOT NULL,
    is_staff boolean NOT NULL,
    is_active boolean NOT NULL,
    date_joined timestamp with time zone NOT NULL
);


-- ALTER TABLE public.auth_user OWNER TO gerbrandy;

--
-- Name: auth_user_groups; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE auth_user_groups (
    id integer NOT NULL,
    user_id integer NOT NULL,
    group_id integer NOT NULL
);


-- ALTER TABLE public.auth_user_groups OWNER TO gerbrandy;

--
-- Name: auth_user_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: gerbrandy
--

CREATE SEQUENCE auth_user_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- ALTER TABLE public.auth_user_groups_id_seq OWNER TO gerbrandy;

--
-- Name: auth_user_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gerbrandy
--

ALTER SEQUENCE auth_user_groups_id_seq OWNED BY auth_user_groups.id;


--
-- Name: auth_user_id_seq; Type: SEQUENCE; Schema: public; Owner: gerbrandy
--

CREATE SEQUENCE auth_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- ALTER TABLE public.auth_user_id_seq OWNER TO gerbrandy;

--
-- Name: auth_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gerbrandy
--

ALTER SEQUENCE auth_user_id_seq OWNED BY auth_user.id;


--
-- Name: auth_user_user_permissions; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE auth_user_user_permissions (
    id integer NOT NULL,
    user_id integer NOT NULL,
    permission_id integer NOT NULL
);


-- ALTER TABLE public.auth_user_user_permissions OWNER TO gerbrandy;

--
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: gerbrandy
--

CREATE SEQUENCE auth_user_user_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- ALTER TABLE public.auth_user_user_permissions_id_seq OWNER TO gerbrandy;

--
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gerbrandy
--

ALTER SEQUENCE auth_user_user_permissions_id_seq OWNED BY auth_user_user_permissions.id;


--
-- Name: django_admin_log; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE django_admin_log (
    id integer NOT NULL,
    action_time timestamp with time zone NOT NULL,
    object_id text,
    object_repr character varying(200) NOT NULL,
    action_flag smallint NOT NULL,
    change_message text NOT NULL,
    content_type_id integer,
    user_id integer NOT NULL,
    CONSTRAINT django_admin_log_action_flag_check CHECK ((action_flag >= 0))
);


-- ALTER TABLE public.django_admin_log OWNER TO gerbrandy;

--
-- Name: django_admin_log_id_seq; Type: SEQUENCE; Schema: public; Owner: gerbrandy
--

CREATE SEQUENCE django_admin_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- ALTER TABLE public.django_admin_log_id_seq OWNER TO gerbrandy;

--
-- Name: django_admin_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gerbrandy
--

ALTER SEQUENCE django_admin_log_id_seq OWNED BY django_admin_log.id;


--
-- Name: django_content_type; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE django_content_type (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    app_label character varying(100) NOT NULL,
    model character varying(100) NOT NULL
);


-- ALTER TABLE public.django_content_type OWNER TO gerbrandy;

--
-- Name: django_content_type_id_seq; Type: SEQUENCE; Schema: public; Owner: gerbrandy
--

CREATE SEQUENCE django_content_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- ALTER TABLE public.django_content_type_id_seq OWNER TO gerbrandy;

--
-- Name: django_content_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gerbrandy
--

ALTER SEQUENCE django_content_type_id_seq OWNED BY django_content_type.id;


--
-- Name: django_migrations; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE django_migrations (
    id integer NOT NULL,
    app character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    applied timestamp with time zone NOT NULL
);


-- ALTER TABLE public.django_migrations OWNER TO gerbrandy;

--
-- Name: django_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: gerbrandy
--

CREATE SEQUENCE django_migrations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- ALTER TABLE public.django_migrations_id_seq OWNER TO gerbrandy;

--
-- Name: django_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gerbrandy
--

ALTER SEQUENCE django_migrations_id_seq OWNED BY django_migrations.id;


--
-- Name: django_session; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE django_session (
    session_key character varying(40) NOT NULL,
    session_data text NOT NULL,
    expire_date timestamp with time zone NOT NULL
);


-- ALTER TABLE public.django_session OWNER TO gerbrandy;

--
-- Name: gerbrandy_page; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE gerbrandy_page (
    id integer NOT NULL,
    title character varying(255) NOT NULL,
    content text NOT NULL,
    slug character varying(100) NOT NULL,
    image character varying(100) NOT NULL,
    subtitle character varying(255) NOT NULL,
    content_en text,
    content_it text,
    title_en character varying(255),
    title_it character varying(255),
    subtitle_en character varying(255),
    subtitle_it character varying(255),
    priority integer
);


-- ALTER TABLE public.gerbrandy_page OWNER TO gerbrandy;

--
-- Name: gerbrandy_page_id_seq; Type: SEQUENCE; Schema: public; Owner: gerbrandy
--

CREATE SEQUENCE gerbrandy_page_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- ALTER TABLE public.gerbrandy_page_id_seq OWNER TO gerbrandy;

--
-- Name: gerbrandy_page_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gerbrandy
--

ALTER SEQUENCE gerbrandy_page_id_seq OWNED BY gerbrandy_page.id;


--
-- Name: gerbrandy_page_tags; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE gerbrandy_page_tags (
    id integer NOT NULL,
    page_id integer NOT NULL,
    tag_id integer NOT NULL
);


-- ALTER TABLE public.gerbrandy_page_tags OWNER TO gerbrandy;

--
-- Name: gerbrandy_page_tags_id_seq; Type: SEQUENCE; Schema: public; Owner: gerbrandy
--

CREATE SEQUENCE gerbrandy_page_tags_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- ALTER TABLE public.gerbrandy_page_tags_id_seq OWNER TO gerbrandy;

--
-- Name: gerbrandy_page_tags_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gerbrandy
--

ALTER SEQUENCE gerbrandy_page_tags_id_seq OWNED BY gerbrandy_page_tags.id;


--
-- Name: gerbrandy_tag; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE gerbrandy_tag (
    id integer NOT NULL,
    name character varying(255) NOT NULL
);


-- ALTER TABLE public.gerbrandy_tag OWNER TO gerbrandy;

--
-- Name: gerbrandy_tag_id_seq; Type: SEQUENCE; Schema: public; Owner: gerbrandy
--

CREATE SEQUENCE gerbrandy_tag_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


-- ALTER TABLE public.gerbrandy_tag_id_seq OWNER TO gerbrandy;

--
-- Name: gerbrandy_tag_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: gerbrandy
--

ALTER SEQUENCE gerbrandy_tag_id_seq OWNED BY gerbrandy_tag.id;


--
-- Name: thumbnail_kvstore; Type: TABLE; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE TABLE thumbnail_kvstore (
    key character varying(200) NOT NULL,
    value text NOT NULL
);


-- ALTER TABLE public.thumbnail_kvstore OWNER TO gerbrandy;

--
-- Name: id; Type: DEFAULT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_group ALTER COLUMN id SET DEFAULT nextval('auth_group_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_group_permissions ALTER COLUMN id SET DEFAULT nextval('auth_group_permissions_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_permission ALTER COLUMN id SET DEFAULT nextval('auth_permission_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_user ALTER COLUMN id SET DEFAULT nextval('auth_user_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_user_groups ALTER COLUMN id SET DEFAULT nextval('auth_user_groups_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_user_user_permissions ALTER COLUMN id SET DEFAULT nextval('auth_user_user_permissions_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY django_admin_log ALTER COLUMN id SET DEFAULT nextval('django_admin_log_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY django_content_type ALTER COLUMN id SET DEFAULT nextval('django_content_type_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY django_migrations ALTER COLUMN id SET DEFAULT nextval('django_migrations_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY gerbrandy_page ALTER COLUMN id SET DEFAULT nextval('gerbrandy_page_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY gerbrandy_page_tags ALTER COLUMN id SET DEFAULT nextval('gerbrandy_page_tags_id_seq'::regclass);


--
-- Name: id; Type: DEFAULT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY gerbrandy_tag ALTER COLUMN id SET DEFAULT nextval('gerbrandy_tag_id_seq'::regclass);


--
-- Data for Name: auth_group; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY auth_group (id, name) FROM stdin;
\.


--
-- Name: auth_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gerbrandy
--

SELECT pg_catalog.setval('auth_group_id_seq', 1, false);


--
-- Data for Name: auth_group_permissions; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY auth_group_permissions (id, group_id, permission_id) FROM stdin;
\.


--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gerbrandy
--

SELECT pg_catalog.setval('auth_group_permissions_id_seq', 1, false);


--
-- Data for Name: auth_permission; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY auth_permission (id, name, content_type_id, codename) FROM stdin;
1	Can add Page	1	add_page
2	Can change Page	1	change_page
3	Can delete Page	1	delete_page
4	Can add tag	2	add_tag
5	Can change tag	2	change_tag
6	Can delete tag	2	delete_tag
7	Can add log entry	3	add_logentry
8	Can change log entry	3	change_logentry
9	Can delete log entry	3	delete_logentry
10	Can add permission	4	add_permission
11	Can change permission	4	change_permission
12	Can delete permission	4	delete_permission
13	Can add group	5	add_group
14	Can change group	5	change_group
15	Can delete group	5	delete_group
16	Can add user	6	add_user
17	Can change user	6	change_user
18	Can delete user	6	delete_user
19	Can add content type	7	add_contenttype
20	Can change content type	7	change_contenttype
21	Can delete content type	7	delete_contenttype
22	Can add session	8	add_session
23	Can change session	8	change_session
24	Can delete session	8	delete_session
25	Can add kv store	9	add_kvstore
26	Can change kv store	9	change_kvstore
27	Can delete kv store	9	delete_kvstore
\.


--
-- Name: auth_permission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gerbrandy
--

SELECT pg_catalog.setval('auth_permission_id_seq', 30, true);


--
-- Data for Name: auth_user; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY auth_user (id, password, last_login, is_superuser, username, first_name, last_name, email, is_staff, is_active, date_joined) FROM stdin;
2	pbkdf2_sha256$15000$6fXMOyDq1m8R$j8NpGLw8FFKxUHva3ttO8R6J+1uzeZYUymFDZNG4zOQ=	2015-04-07 21:13:22.523139+02	t	jelle2				t	t	2015-04-07 21:13:16.726016+02
1	pbkdf2_sha256$15000$kN371YP40J5Q$k8z6DjNeU+tpLpIVLA4Ag0ATGK7/eQE4Kslqix5ihn4=	2018-09-18 16:57:30.517383+02	t	jelle				t	t	2015-03-07 11:26:05.84395+01
\.


--
-- Data for Name: auth_user_groups; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY auth_user_groups (id, user_id, group_id) FROM stdin;
\.


--
-- Name: auth_user_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gerbrandy
--

SELECT pg_catalog.setval('auth_user_groups_id_seq', 1, false);


--
-- Name: auth_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gerbrandy
--

SELECT pg_catalog.setval('auth_user_id_seq', 2, true);


--
-- Data for Name: auth_user_user_permissions; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY auth_user_user_permissions (id, user_id, permission_id) FROM stdin;
\.


--
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gerbrandy
--

SELECT pg_catalog.setval('auth_user_user_permissions_id_seq', 1, false);


--
-- Data for Name: django_admin_log; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY django_admin_log (id, action_time, object_id, object_repr, action_flag, change_message, content_type_id, user_id) FROM stdin;
1	2015-03-07 11:28:33.661672+01	1	Tag object	1		2	1
2	2015-03-07 11:29:44.070595+01	1	<Page  - DottCom>	1		1	1
3	2015-03-07 11:30:41.850952+01	1	<Page dottcom - DottCom>	2	No fields changed.	1	1
4	2015-03-07 11:31:50.220953+01	2	<Page home - Home>	1		1	1
5	2015-03-07 11:44:45.555409+01	1	<Page dottcom - DottCom>	2	Changed subtitle.	1	1
6	2015-03-07 14:02:15.825089+01	1	<Page dottcom - DottCom>	2	Changed image.	1	1
7	2015-03-07 16:20:33.029175+01	1	<Page dottcom - DottCom>	2	Changed title_en.	1	1
8	2015-03-07 16:20:49.288622+01	1	<Page dottcom - DottCom>	2	Changed subtitle_en.	1	1
9	2015-03-07 16:27:50.083469+01	1	<Page dottcom - DottCom>	2	Changed subtitle_it, content_en and content_it.	1	1
10	2015-03-07 17:02:23.954515+01	1	<Page dottcom - DottCom>	2	No fields changed.	1	1
11	2015-03-07 17:02:54.11197+01	3	<Page data - Data>	1		1	1
12	2015-03-07 17:03:33.114997+01	3	<Page data - Data>	2	Changed subtitle_en and content_en.	1	1
13	2015-03-07 17:03:40.969235+01	3	<Page data - Data>	2	Changed subtitle_en.	1	1
14	2015-03-07 17:04:10.955934+01	2	Tag "service"	1		2	1
15	2015-03-07 17:04:20.92009+01	3	<Page data - Data>	2	Changed tags.	1	1
16	2015-03-07 17:05:03.465255+01	3	<Page data - Data>	2	No fields changed.	1	1
17	2015-03-07 17:05:11.093353+01	4	<Page web - Web>	1		1	1
18	2015-03-07 17:05:20.79683+01	4	<Page web - Web>	2	Changed tags.	1	1
19	2015-03-07 17:05:22.391314+01	4	<Page web - Web>	2	No fields changed.	1	1
20	2015-03-07 17:05:45.171284+01	5	<Page digitisation - Digitisation>	1		1	1
21	2015-03-07 17:05:49.726374+01	5	<Page digitisation - Digitisation>	2	Changed tags.	1	1
22	2015-03-07 17:09:00.706448+01	5	<Page digitisation - Digitisation>	2	Changed title_it, subtitle_en and subtitle_it.	1	1
23	2015-03-07 17:17:05.33568+01	6	<Page biographic-portal-of-the-netherlands - Biographic Portal of the Netherlands>	1		1	1
24	2015-03-07 17:17:14.145498+01	6	<Page biographic-portal-of-the-netherlands - Biographic Portal of the Netherlands>	2	Changed tags.	1	1
25	2015-03-07 17:17:48.073336+01	6	<Page biographic-portal-of-the-netherlands - Biographic Portal of the Netherlands>	2	Changed image.	1	1
26	2015-03-07 17:18:05.163756+01	6	<Page biographic-portal-of-the-netherlands - Biographic Portal of the Netherlands>	2	Changed title_it.	1	1
27	2015-03-07 17:20:00.362493+01	6	<Page biographic-portal-of-the-netherlands - Biographic Portal of the Netherlands>	2	Changed image.	1	1
28	2015-03-07 17:20:27.469639+01	6	<Page biographic-portal-of-the-netherlands - Biographic Portal of the Netherlands>	2	Changed subtitle_en and subtitle_it.	1	1
29	2015-03-07 17:20:53.390202+01	6	<Page biographic-portal-of-the-netherlands - Biographic Portal of the Netherlands>	2	Changed subtitle_it.	1	1
30	2015-03-07 17:24:29.448034+01	7	<Page pagebrowser - PageBrowser>	1		1	1
31	2015-03-07 17:26:15.655437+01	7	<Page pagebrowser - PageBrowser>	2	Changed content_nl.	1	1
32	2015-03-07 17:26:21.907592+01	7	<Page pagebrowser - PageBrowser>	2	Changed tags.	1	1
33	2015-03-07 17:26:40.557101+01	7	<Page pagebrowser - PageBrowser>	2	No fields changed.	1	1
34	2015-03-07 17:27:46.122496+01	7	<Page pagebrowser - PageBrowser>	2	Changed image.	1	1
35	2015-03-08 20:48:05.027541+01	8	ASP Piemonte [asp-piemonte]	1		1	1
36	2015-03-08 20:48:29.745617+01	8	ASP Piemonte [asp-piemonte]	2	Changed content_it.	1	1
37	2015-03-08 20:56:22.290709+01	10	Dutch-Asiatic Shipping [dutch-asiatic-shipping]	1		1	1
38	2015-03-08 20:56:56.633451+01	10	Dutch-Asiatic Shipping [dutch-asiatic-shipping]	2	Changed tags and image.	1	1
39	2015-03-08 20:57:59.039588+01	10	Dutch-Asiatic Shipping [dutch-asiatic-shipping]	2	Changed content_it.	1	1
40	2015-03-08 20:58:40.264338+01	10	Dutch-Asiatic Shipping [dutch-asiatic-shipping]	2	No fields changed.	1	1
41	2015-03-08 20:59:25.3276+01	11	Biographic Dictionary of Gelderla [biographic-dictionary-of-gelderla]	1		1	1
42	2015-03-08 21:00:01.174119+01	11	Biographic Dictionary of Gelderland [biographic-dictionary-of-gelderla]	2	Changed title_en and subtitle_en.	1	1
43	2015-03-08 21:01:36.884699+01	11	Biographic Dictionary Gelderland [biographic-dictionary-of-gelderla]	2	Changed title_en, title_it, subtitle_it and content_it.	1	1
44	2015-03-08 21:02:27.91764+01	11	Biographic Dictionary Gelderland [biographic-dictionary-of-gelderla]	2	Changed subtitle_en.	1	1
45	2015-03-08 21:03:11.795611+01	6	Biographic Portal  [biographic-portal-of-the-netherlands]	2	Changed title_en and subtitle_en.	1	1
46	2015-03-08 21:03:32.004073+01	6	Biographic Portal  [biographic-portal-of-the-netherlands]	2	Changed subtitle_en.	1	1
47	2015-03-08 21:03:57.228438+01	10	Dutch-Asiatic Shipping [dutch-asiatic-shipping]	2	Changed subtitle_en.	1	1
48	2015-03-08 21:04:37.184578+01	10	Dutch-Asiatic Shipping [dutch-asiatic-shipping]	2	No fields changed.	1	1
49	2015-03-08 21:05:25.291299+01	12	Onderzoeksgids Oorlogsgetroffenen [onderzoeksgids-oorlogsgetroffenen]	1		1	1
50	2015-03-08 21:05:53.618114+01	12	Onderzoeksgids Oorlogsgetroffenen [onderzoeksgids-oorlogsgetroffenen]	2	Changed tags and image.	1	1
51	2015-03-08 21:06:22.135581+01	12	Onderzoeksgids Oorlogsgetroffenen [onderzoeksgids-oorlogsgetroffenen]	2	No fields changed.	1	1
52	2015-03-08 21:06:25.016158+01	12	Onderzoeksgids Oorlogsgetroffenen [onderzoeksgids-oorlogsgetroffenen]	2	No fields changed.	1	1
53	2015-03-08 21:07:02.838798+01	13	Sejarah Nusantara [sejarah-nusantara]	1		1	1
54	2015-03-08 21:12:08.719618+01	13	Sejarah Nusantara [sejarah-nusantara]	2	Changed tags and image.	1	1
55	2015-03-08 21:13:04.685743+01	12	Oorlogsgetroffenen [onderzoeksgids-oorlogsgetroffenen]	2	Changed title_en, title_nl, subtitle_en and subtitle_nl.	1	1
56	2015-03-08 21:13:39.374482+01	12	Oorlogsgetroffenen [onderzoeksgids-oorlogsgetroffenen]	2	No fields changed.	1	1
57	2015-03-08 21:14:08.580974+01	14	Repository [repository]	1		1	1
58	2015-03-12 20:52:57.941514+01	2	Tag "service"	3		2	1
59	2015-03-12 20:53:42.724368+01	4	Web [web]	2	Changed subtitle_en.	1	1
60	2015-03-12 20:54:55.929988+01	5	Digitisation [digitisation]	2	Changed subtitle_en.	1	1
61	2015-03-12 21:02:49.962011+01	15	Provincial Finances [provincial-finances]	1		1	1
62	2015-03-12 21:12:03.878132+01	15	Provincial Finances [provincial-finances]	2	Changed title_it, subtitle_en and subtitle_it.	1	1
63	2015-03-12 21:12:16.709512+01	15	Provincial Finances [provincial-finances]	2	Changed subtitle_en.	1	1
64	2015-03-12 21:12:36.305622+01	15	Provincial Finances [provincial-finances]	2	No fields changed.	1	1
65	2015-03-12 21:15:10.731854+01	16	A REST Repository [a-rest-repository]	1		1	1
66	2015-03-12 21:16:04.688774+01	16	A REST Repository [a-rest-repository]	2	Changed subtitle_en.	1	1
67	2015-04-07 21:13:39.592269+02	1	jelle	2	Changed password.	6	2
68	2015-04-08 11:09:21.753078+02	16	A REST Repository [a-rest-repository]	2	Changed content_en.	1	2
69	2015-04-08 11:10:01.284508+02	16	A REST Repository [a-rest-repository]	2	Changed content_en.	1	2
70	2015-04-08 11:10:16.121196+02	16	A REST Repository [a-rest-repository]	2	Changed content_en.	1	2
71	2015-04-08 11:11:31.588157+02	16	A REST Repository [a-rest-repository]	2	Changed subtitle_it.	1	2
72	2015-04-08 11:14:49.068529+02	16	A REST Repository [a-rest-repository]	2	Changed content_en.	1	2
73	2015-04-08 11:19:56.409541+02	16	A REST Repository [a-rest-repository]	2	Changed content_en.	1	2
74	2015-04-08 12:24:33.310977+02	17	Configurator [configurator]	1		1	2
75	2015-04-08 12:52:04.269874+02	17	Configurator [configurator]	2	Changed content_en.	1	2
76	2015-04-08 12:52:25.274871+02	17	Configurator [configurator]	2	Changed content_en.	1	2
77	2015-04-11 14:33:09.888812+02	17	Configurator [configurator]	2	Changed priority.	1	1
78	2015-04-11 14:33:35.948423+02	1	DottCom [dottcom]	2	Changed priority.	1	1
79	2015-04-11 14:33:50.770153+02	6	Biographic Portal  [biographic-portal-of-the-netherlands]	2	Changed priority.	1	1
80	2015-04-11 14:34:03.196401+02	14	Repository [repository]	2	Changed priority.	1	1
81	2015-04-11 14:37:37.666773+02	17	Configurator [configurator]	2	Changed subtitle_en, subtitle_it and content_en.	1	1
82	2015-04-11 14:40:03.923355+02	18	Your Project [your-project]	1		1	1
83	2015-04-11 14:45:31.939614+02	18	Your Project [your-project]	3		1	1
84	2015-04-11 15:02:27.892238+02	16	A REST Repository [rest-repository]	2	Changed slug.	1	1
85	2015-04-11 15:06:32.274572+02	4	Web [web]	2	Changed subtitle_en, content_en and content_it.	1	1
86	2015-04-11 20:21:16.909323+02	4	Web [web]	2	Changed content_it.	1	1
87	2015-04-11 20:21:17.965735+02	4	Web [web]	2	No fields changed.	1	1
88	2015-04-11 20:21:34.385603+02	4	Web [web]	2	Changed content_it.	1	1
89	2015-04-11 20:28:39.354446+02	3	Data [data]	2	Changed subtitle_en, content_en and content_it.	1	1
90	2015-04-11 20:29:31.124292+02	3	Data [data]	2	Changed content_it.	1	1
91	2015-04-11 20:29:48.985894+02	3	Data [data]	2	Changed content_it.	1	1
92	2015-04-11 20:30:22.126343+02	17	Configuratore [configurator]	2	subtitle_it modificato/a.	1	1
93	2015-04-11 20:32:52.756295+02	17	Configuratore [configurator]	2	content_en modificato/a.	1	1
94	2015-04-11 20:35:40.333015+02	1	DottCom [dottcom]	2	Changed content_en and content_it.	1	1
95	2015-04-11 20:37:40.155968+02	1	DottCom [dottcom]	2	Changed content_en and content_it.	1	1
96	2015-04-11 20:37:50.786518+02	1	DottCom [dottcom]	2	Changed content_it.	1	1
97	2015-04-11 20:38:42.831216+02	1	DottCom [dottcom]	2	Changed content_it.	1	1
98	2015-04-11 20:38:53.643053+02	1	DottCom [dottcom]	2	Changed content_it.	1	1
99	2015-04-11 20:39:07.992462+02	1	DottCom [dottcom]	2	Changed content_it.	1	1
100	2015-04-11 20:57:42.940386+02	1	DottCom [dottcom]	2	Changed title_it, content_en and content_it.	1	1
101	2015-04-11 20:58:20.331492+02	1	DottCom [dottcom]	2	Changed content_en and content_it.	1	1
102	2015-04-11 20:58:43.155139+02	1	DottCom [dottcom]	2	Changed content_en.	1	1
103	2015-04-11 20:59:06.519508+02	1	DottCom [dottcom]	2	Changed content_en.	1	1
104	2015-04-11 21:59:02.662457+02	1	DottCom [dottcom]	2	Changed content_it.	1	1
105	2015-04-11 22:00:19.773665+02	1	DottCom [dottcom]	2	Changed content_it.	1	1
106	2015-04-11 22:01:07.710825+02	1	DottCom [dottcom]	2	Changed content_it.	1	1
107	2015-04-11 22:01:35.742235+02	1	DottCom [dottcom]	2	Changed content_it.	1	1
108	2015-04-11 22:02:00.71641+02	1	DottCom [dottcom]	2	Changed content_it.	1	1
109	2015-04-11 22:02:21.369072+02	1	DottCom [dottcom]	2	Changed content_en.	1	1
110	2015-04-11 22:02:51.077078+02	1	DottCom [dottcom]	2	Changed content_en.	1	1
111	2015-04-11 22:04:48.515922+02	6	Biographic Portal  [biographic-portal-of-the-netherlands]	2	Changed content_en.	1	1
112	2015-04-11 22:05:03.908045+02	6	Biographic Portal  [biographic-portal-of-the-netherlands]	2	Changed content_en and content_it.	1	1
113	2015-04-11 22:05:37.744679+02	6	Biographic Portal  [biographic-portal-of-the-netherlands]	2	Changed content_en and content_it.	1	1
114	2015-04-11 22:06:21.438977+02	6	Biographic Portal  [biographic-portal-of-the-netherlands]	2	Changed content_en.	1	1
115	2015-04-11 22:07:56.65848+02	6	Biographic Portal  [biographic-portal-of-the-netherlands]	2	Changed content_en and content_it.	1	1
116	2015-04-11 22:08:35.996701+02	6	Biographic Portal  [biographic-portal-of-the-netherlands]	2	Changed content_en and content_it.	1	1
117	2015-04-13 15:56:31.548736+02	12	Oorlogsgetroffenen [onderzoeksgids-oorlogsgetroffenen]	2	Changed content_en.	1	1
118	2015-04-13 15:57:48.590446+02	12	Oorlogsgetroffenen [onderzoeksgids-oorlogsgetroffenen]	2	Changed content_it.	1	1
119	2015-04-13 15:59:51.975818+02	11	Biographic Dictionary Gelderland [biographic-dictionary-of-gelderla]	2	Changed content_en and content_it.	1	1
120	2015-04-13 16:00:08.400039+02	11	Biographic Dictionary Gelderland [biographic-dictionary-of-gelderla]	2	Changed content_en.	1	1
121	2015-04-14 13:50:26.365962+02	3	Tag "partner"	1		2	1
122	2015-04-14 13:51:02.903941+02	19	Andrea Carraro [andrea-carraro]	1		1	1
123	2015-04-14 13:52:46.232092+02	19	Andrea Carraro [andrea-carraro]	2	Changed image.	1	1
124	2015-04-14 13:57:15.239267+02	20	Calvone Projects [calvone-projects]	1		1	1
125	2015-04-14 13:58:43.094494+02	19	Andrea Carraro [andrea-carraro]	2	Changed subtitle_en.	1	1
126	2015-04-14 14:12:39.221798+02	19	Andrea Carraro [andrea-carraro]	2	No fields changed.	1	1
127	2015-04-14 14:23:04.102153+02	21	Apunto [apunto]	1		1	1
128	2015-04-14 14:23:09.84729+02	21	Apunto [apunto]	2	Changed priority.	1	1
129	2015-04-14 14:29:16.617546+02	20	Calvone Projects [calvone-projects]	2	Changed image and priority.	1	1
130	2015-04-14 14:29:49.412103+02	20	Calvone Projects [calvone-projects]	2	Changed subtitle_en.	1	1
131	2015-04-14 14:33:58.86562+02	20	Calvone Projects [calvone-projects]	2	No fields changed.	1	1
132	2015-04-14 14:34:17.393417+02	22	Silvio Tomatis [silvio-tomatis]	1		1	1
133	2015-04-14 14:35:20.03938+02	22	Silvio Tomatis [silvio-tomatis]	2	Changed subtitle_en.	1	1
134	2015-04-14 14:39:37.597682+02	22	Silvio Tomatis [silvio-tomatis]	2	No fields changed.	1	1
135	2015-04-14 14:39:40.259395+02	22	Silvio Tomatis [silvio-tomatis]	2	No fields changed.	1	1
136	2015-04-14 14:40:40.820064+02	24	Giampaola Rodolà [giampaola-rodolà]	1		1	1
137	2015-04-14 14:40:56.67935+02	24	Giampaola Rodolà [giampaola-rodolà]	2	Changed tags.	1	1
138	2015-04-14 14:41:18.639516+02	24	Giampaola Rodolà [giampaola-rodolà]	2	Changed image.	1	1
139	2015-04-14 14:45:04.633854+02	25	Marco Chiruzzi [marco-chiruzzi]	1		1	1
140	2015-04-14 14:45:33.379063+02	24	Giampaolo Rodolà [giampaolo-rodola]	2	Changed title_en and slug.	1	1
141	2015-04-14 14:48:37.43519+02	25	Marco Chiruzzi [marco-chiruzzi]	2	No fields changed.	1	1
142	2015-04-14 14:49:08.973341+02	26	Jelle Gerbrandy [jelle-gerbrandy]	1		1	1
143	2015-04-14 14:50:56.957839+02	27	Our Office [our-office]	1		1	1
144	2015-04-14 14:51:30.083644+02	27	Our Office [our-office]	2	Changed subtitle_en and subtitle_it.	1	1
145	2015-04-14 14:52:14.423802+02	27	Our Office [our-office]	2	Changed priority.	1	1
146	2015-04-14 14:52:25.973948+02	8	ASP Piemonte [asp-piemonte]	2	Changed priority.	1	1
147	2015-04-14 14:52:42.144771+02	24	Giampaolo Rodolà [giampaolo-rodola]	2	Changed priority.	1	1
148	2015-04-14 14:52:59.065975+02	25	Marco Chiruzzi [marco-chiruzzi]	2	Changed priority.	1	1
149	2015-04-14 14:53:08.78893+02	26	Jelle Gerbrandy [jelle-gerbrandy]	2	Changed priority.	1	1
150	2015-04-14 14:53:20.116322+02	20	Calvone Projects [calvone-projects]	2	Changed priority.	1	1
151	2015-04-14 15:13:39.387927+02	20	Calvone Projects [calvone-projects]	2	No fields changed.	1	1
152	2015-04-14 15:18:19.166694+02	16	A REST Repository [rest-repository]	2	Changed priority.	1	1
153	2015-04-14 15:18:45.08101+02	7	PageBrowser [pagebrowser]	2	Changed priority.	1	1
154	2015-04-14 15:19:05.723763+02	12	Oorlogsgetroffenen [onderzoeksgids-oorlogsgetroffenen]	2	Changed priority.	1	1
155	2015-04-14 15:19:15.556702+02	13	Sejarah Nusantara [sejarah-nusantara]	2	Changed priority.	1	1
156	2015-04-14 15:29:30.881226+02	5	Digitisation [digitisation]	2	Changed subtitle_en, subtitle_it, content_en and content_it.	1	1
157	2015-04-15 09:10:00.224302+02	25	Marco Chiruzzi [marco-chiruzzi]	2	Changed subtitle_en.	1	1
158	2015-04-15 09:24:38.998733+02	25	Marco Chiruzzi [marco-chiruzzi]	2	Changed image.	1	1
159	2015-04-15 09:28:42.628312+02	26	Jelle Gerbrandy [jelle-gerbrandy]	2	Changed subtitle_en.	1	1
160	2015-04-15 12:17:43.912559+02	4	Tag "personal"	1		2	1
161	2015-04-15 12:17:46.647194+02	28	Jelle Gerbrandy [jelle-gerbrandy]	1		1	1
162	2015-04-15 12:18:11.209714+02	28	Jelle Gerbrandy [science]	2	Changed slug.	1	1
166	2015-04-15 14:39:31.709601+02	28	Jelle Gerbrandy [science]	2	Changed content_en.	1	1
167	2015-04-15 14:40:19.150023+02	28	Jelle Gerbrandy [science]	2	Changed content_en.	1	1
168	2015-04-15 14:40:53.267562+02	28	Jelle Gerbrandy [science]	2	No fields changed.	1	1
169	2015-04-15 14:41:32.843431+02	29	papers [papers]	1		1	1
170	2015-04-15 14:41:38.935562+02	29	papers [papers]	2	Changed content_en.	1	1
171	2015-04-15 14:45:51.28899+02	28	Jelle Gerbrandy [science]	2	Changed content_en.	1	1
172	2015-04-15 14:48:23.114136+02	28	Jelle Gerbrandy [science]	2	Changed content_en.	1	1
173	2015-04-15 14:48:55.110496+02	28	Jelle Gerbrandy [science]	2	Changed content_en.	1	1
174	2015-04-15 14:50:00.238149+02	28	Jelle Gerbrandy [science]	2	Changed content_en.	1	1
175	2015-04-15 14:50:56.699561+02	28	Jelle Gerbrandy [science]	2	Changed content_en.	1	1
176	2015-04-15 14:54:07.058303+02	29	papers [papers]	2	Changed content_en.	1	1
177	2015-04-18 09:20:06.205194+02	5	Digitisation [digitisation]	2	Changed content_en.	1	1
178	2015-04-18 09:20:25.553381+02	3	Data [data]	2	Changed content_en.	1	1
179	2015-04-18 09:20:40.517602+02	3	Data [data]	2	Changed content_en.	1	1
180	2015-04-20 12:59:09.208818+02	17	Configuratore [configurator]	2	content_en modificato/a.	1	1
181	2015-04-20 14:58:07.579688+02	3	Dati [data]	2	content_it modificato/a.	1	1
182	2015-04-20 14:59:53.526613+02	7	PageBrowser [pagebrowser]	2	content_en e content_it modificato/a.	1	1
183	2015-04-20 15:00:05.894678+02	7	PageBrowser [pagebrowser]	2	content_it modificato/a.	1	1
184	2015-04-20 15:00:18.736084+02	7	PageBrowser [pagebrowser]	2	content_it modificato/a.	1	1
185	2015-04-20 15:01:59.040364+02	17	Configurator [configurator]	2	Changed image.	1	1
186	2015-04-20 15:02:45.908159+02	20	Mauro Calvone [calvone-projects]	2	Changed title_en.	1	1
187	2015-04-20 15:05:29.837269+02	20	Mauro Calvone [calvone-projects]	2	Changed subtitle_it.	1	1
188	2015-04-20 15:11:40.484119+02	17	Configuratore [configurator]	2	content_it modificato/a.	1	1
189	2015-04-21 11:12:45.178313+02	17	Configurator [configurator]	2	Changed content_it.	1	1
190	2015-04-21 11:13:10.675085+02	17	Configurator [configurator]	2	Changed content_it.	1	1
191	2015-04-21 11:13:18.718414+02	17	Configurator [configurator]	2	Changed content_it.	1	1
192	2015-04-21 11:16:35.669539+02	17	Configuratore [configurator]	2	Nessun campo modificato.	1	1
193	2015-04-21 11:57:56.267044+02	7	PageBrowser [pagebrowser]	2	subtitle_it e content_en modificato/a.	1	1
194	2015-04-21 12:04:37.84482+02	16	A REST Repository [rest-repository]	2	Changed content_en.	1	1
195	2015-04-21 12:29:04.009678+02	16	A REST Repository [rest-repository]	2	Changed content_en and content_it.	1	1
196	2015-04-21 12:29:14.810692+02	16	A REST Repository [rest-repository]	2	Changed content_it.	1	1
197	2015-09-23 12:48:13.374652+02	30	1148363163.html [1148363163.html]	1		1	1
198	2015-09-23 12:48:54.79174+02	30	1148363163.html [c74987b1abbe191f96b3c27b2385eaff.html]	2	Changed slug.	1	1
199	2015-09-23 12:49:40.409361+02	30	1148363163.html [c74987b1abbe191f96b3c27b2385eaff.html]	2	Changed content_en.	1	1
200	2015-09-23 12:53:25.800942+02	30	2772780.html [Validation content="c74987b1abbe191f96b3c27b2385eaff"]	2	Changed title_en, content_en and slug.	1	1
201	2015-09-23 13:05:41.23203+02	30	2772780.html [2772780.html]	2	Changed slug.	1	1
202	2015-09-23 13:14:35.637334+02	30	2772780.html [2772780.html]	3		1	1
203	2016-01-31 21:03:21.914427+01	29	papers [papers]	2	Changed content_en.	1	1
204	2016-01-31 21:03:47.675832+01	29	Publications [papers]	2	Changed title_en and content_en.	1	1
205	2016-01-31 21:07:07.099693+01	29	Publications [papers]	2	Changed content_en.	1	1
206	2016-01-31 21:08:41.165634+01	29	Publications [papers]	2	Changed content_en.	1	1
207	2016-01-31 21:10:12.018137+01	29	Publications [papers]	2	Changed content_en.	1	1
208	2016-01-31 21:10:29.232978+01	29	Publications [papers]	2	Changed content_en.	1	1
209	2016-01-31 21:18:03.758421+01	29	Publications [papers]	2	Changed content_en.	1	1
210	2016-01-31 21:35:11.921749+01	31	Jelle Gerbrandy [me]	1		1	1
211	2016-01-31 21:43:29.390135+01	31	Jelle Gerbrandy [me]	2	Changed content_en.	1	1
212	2016-01-31 21:44:26.432038+01	31	Jelle Gerbrandy [me]	2	Changed content_en.	1	1
213	2016-01-31 21:46:53.603783+01	31	Jelle Gerbrandy [me]	2	Changed content_en.	1	1
214	2016-01-31 21:52:48.169761+01	31	Jelle Gerbrandy [me]	2	Changed content_en.	1	1
215	2016-01-31 22:00:12.316376+01	31	Jelle Gerbrandy [me]	2	Changed content_en.	1	1
216	2016-01-31 22:00:46.898597+01	31	Jelle Gerbrandy [me]	2	No fields changed.	1	1
217	2016-02-01 09:06:16.364654+01	31	Jelle Gerbrandy [me]	2	Changed content_en.	1	1
218	2016-02-01 09:13:43.750929+01	31	Jelle Gerbrandy [me]	2	Changed content_en.	1	1
219	2016-02-01 09:22:50.917284+01	31	Jelle Gerbrandy [me]	2	Changed content_en.	1	1
220	2016-02-01 09:23:49.402154+01	31	Jelle Gerbrandy [me]	2	Changed content_en.	1	1
221	2016-02-01 09:24:53.579297+01	31	Jelle Gerbrandy [me]	2	Changed content_en.	1	1
222	2016-02-01 09:25:34.759785+01	31	Jelle Gerbrandy [me]	2	Changed content_en.	1	1
223	2016-02-01 09:27:41.063089+01	26	Jelle Gerbrandy [jelle-gerbrandy]	2	Changed subtitle_en.	1	1
224	2016-02-01 11:37:19.260945+01	31	Jelle Gerbrandy [me]	2	Changed content_en.	1	1
225	2016-02-01 17:36:00.497428+01	5	Digitalizzazione [digitisation]	2	content_it modificato/a.	1	1
226	2016-02-02 11:45:40.575286+01	4	Web [web]	2	content_en e content_it modificato/a.	1	1
227	2016-02-02 17:42:17.907823+01	32	google35d94a3383fc3faf.html [google35d94a3383fc3faf.html]	1		1	1
228	2016-02-02 17:45:12.658672+01	4	Web [web]	2	content_it modificato/a.	1	1
\.


--
-- Name: django_admin_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gerbrandy
--

SELECT pg_catalog.setval('django_admin_log_id_seq', 228, true);


--
-- Data for Name: django_content_type; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY django_content_type (id, name, app_label, model) FROM stdin;
1	Page	gerbrandy	page
2	tag	gerbrandy	tag
3	log entry	admin	logentry
4	permission	auth	permission
5	group	auth	group
6	user	auth	user
7	content type	contenttypes	contenttype
8	session	sessions	session
9	kv store	thumbnail	kvstore
\.


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gerbrandy
--

SELECT pg_catalog.setval('django_content_type_id_seq', 10, true);


--
-- Data for Name: django_migrations; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY django_migrations (id, app, name, applied) FROM stdin;
1	contenttypes	0001_initial	2015-03-07 11:25:55.550344+01
2	auth	0001_initial	2015-03-07 11:25:55.974235+01
3	admin	0001_initial	2015-03-07 11:25:56.105572+01
4	gerbrandy	0001_initial	2015-03-07 11:25:56.25525+01
5	sessions	0001_initial	2015-03-07 11:25:56.345466+01
6	gerbrandy	0002_auto_20150307_1043	2015-03-07 11:43:46.836751+01
7	gerbrandy	0003_auto_20150307_1519	2015-03-07 16:19:53.268204+01
8	gerbrandy	0004_auto_20150307_1520	2015-03-07 16:20:11.610731+01
9	gerbrandy	0005_auto_20150307_1625	2015-03-07 17:25:16.200813+01
10	gerbrandy	0006_auto_20150308_1956	2015-03-08 20:56:16.759924+01
11	gerbrandy	0007_auto_20150411_1232	2015-04-11 14:32:28.789416+02
12	gerbrandy	0008_auto_20150415_1230	2015-04-15 14:30:53.58618+02
13	gerbrandy	0009_delete_document	2015-04-15 14:38:57.017931+02
\.


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gerbrandy
--

SELECT pg_catalog.setval('django_migrations_id_seq', 13, true);


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY django_session (session_key, session_data, expire_date) FROM stdin;
\.


--
-- Data for Name: gerbrandy_page; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY gerbrandy_page (id, title, content, slug, image, subtitle, content_en, content_it, title_en, title_it, subtitle_en, subtitle_it, priority) FROM stdin;
2	Home		home			\N	\N	\N	\N	\N	\N	\N
8	ASP Piemonte	<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">Unhappy with their existing website and the difficulty of updating its contents, the&nbsp;<a style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.asp.torino.it/">Associazione per la Promozione dello Sviluppo Scientifico e Tecnologico del Piemonte</a>decided to create a new website&nbsp;<em style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">ex nuovo</em>&nbsp;and migrate their existing contents to it.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">We did the development of the site (in Plone), and are responsible for the hosting of the site as well. The graphical design is by Catia de Bacca from&nbsp;<a style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.espressione.it/">Espressione Creativa</a>.</p>	asp-piemonte	./Asp__ASP_Piemonte_1275167463232.png	Website and CMS	<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">Unhappy with their existing website and the difficulty of updating its contents, the&nbsp;<a style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.asp.torino.it/">Associazione per la Promozione dello Sviluppo Scientifico e Tecnologico del Piemonte</a>decided to create a new website&nbsp;<em style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">ex nuovo</em>&nbsp;and migrate their existing contents to it.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">We did the development of the site (in Plone), and are responsible for the hosting of the site as well. The graphical design is by Catia de Bacca from&nbsp;<a style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.espressione.it/">Espressione Creativa</a>.</p>	<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">Non contenti del sito esistente e della difficolt&agrave; di aggiornarne i contenuti, l'<a style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.asp.torino.it/">Associazione per la Promozione dello Sviluppo Scientifico e Tecnologico del Piemonte</a>&nbsp;ha deciso di creare un nuovo sito&nbsp;<em style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">ex nuovo</em>e di migrarvi i contenuti esistenti.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;Ci siamo occupati dello sviluppo del sito (con Plone) e siamo anche responsabili per l'hosting. Il design grafico &egrave; di&nbsp;Catia de Bacca di&nbsp;<a style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.espressione.it/">Espressione Creativa</a>.</p>	ASP Piemonte	ASP Piemonte	Website and CMS	Sito Web e CMS	10
10	Dutch-Asiatic Shipping	<p class="documentDescription" style="margin: 0em 0em 0.5em; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; font-weight: bold; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;"><span id="parent-fieldname-description" class=" kssattr-atfieldname-description kssattr-templateId-widgets/textarea kssattr-macro-textarea-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Between 1595 and 1795 the Dutch East India Company (VOC) and its predecessors before 1602 equipped more than 4,700 ships to sail from the shores of the Netherlands bound for Asia. More than 3,400 ships made the return voyage home. The reference work Dutch-Asiatic Shipping has classified these voyages on which Dutch trade between Europe and Asia was founded in a systematic survey.</span></p>\r\n<div id="parent-fieldname-text" class=" kssattr-atfieldname-text kssattr-templateId-widgets/rich kssattr-macro-rich-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; line-height: 13.199999809265137px; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Records were kept of the key aspects of every voyage: ship's name; captain's name; ship's tonnage; year and shipyard in which the ship was built; the VOC chamber on behalf of which the ship was transporting merchandise; departure dates, any stopovers the ship made on the journey (on the Cape of Good Hope) and its arrival date; crew (divided into different categories); value of the return load and any unusual incidents that occurred during the voyage, such as a mutiny or shipwreck; and, the name of the commander of the homeward bound fleet.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;" align="left"><img class="image-right" style="border: 1px solid black; vertical-align: baseline; margin: 0.5em; padding: 0px; outline: 0px; font-size: 13px; float: right; clear: both; background: transparent;" src="http://www.gerbrandy.com/media/TheDutchEastIndiaCompanysshippingbetweentheNetherlandsandAsia15951795_1275236745777.png/image_preview" alt="DAS Screenshot" /></p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">This material was on of the most difficult data conversion projects we have done. The only available source material consisted of 2 volumes containing tabular data that was printed over two different pages. OCR software gave some results, but they needed a lot of re-interpretation, that could only partially be done automatically. In the end, we managed to create a clean and usable database that is one of the most popular parts of the site of the Institute of Dutch History.</p>\r\n</div>	dutch-asiatic-shipping	./De_VOC._Scheepvaart_tussen_Nederland_en_Azië_1595-1795_1275236646995.png	Voyages between Holland and Indonesia	<p class="documentDescription" style="margin: 0em 0em 0.5em; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; font-weight: bold; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;"><span id="parent-fieldname-description" class=" kssattr-atfieldname-description kssattr-templateId-widgets/textarea kssattr-macro-textarea-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Between 1595 and 1795 the Dutch East India Company (VOC) and its predecessors before 1602 equipped more than 4,700 ships to sail from the shores of the Netherlands bound for Asia. More than 3,400 ships made the return voyage home. The reference work Dutch-Asiatic Shipping has classified these voyages on which Dutch trade between Europe and Asia was founded in a systematic survey.</span></p>\r\n<div id="parent-fieldname-text" class=" kssattr-atfieldname-text kssattr-templateId-widgets/rich kssattr-macro-rich-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; line-height: 13.199999809265137px; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Records were kept of the key aspects of every voyage: ship's name; captain's name; ship's tonnage; year and shipyard in which the ship was built; the VOC chamber on behalf of which the ship was transporting merchandise; departure dates, any stopovers the ship made on the journey (on the Cape of Good Hope) and its arrival date; crew (divided into different categories); value of the return load and any unusual incidents that occurred during the voyage, such as a mutiny or shipwreck; and, the name of the commander of the homeward bound fleet.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;" align="left"><img class="image-right" style="border: 1px solid black; vertical-align: baseline; margin: 0.5em; padding: 0px; outline: 0px; font-size: 13px; float: right; clear: both; background: transparent;" src="http://www.gerbrandy.com/media/TheDutchEastIndiaCompanysshippingbetweentheNetherlandsandAsia15951795_1275236745777.png/image_preview" alt="DAS Screenshot" /></p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">This material was on of the most difficult data conversion projects we have done. The only available source material consisted of 2 volumes containing tabular data that was printed over two different pages. OCR software gave some results, but they needed a lot of re-interpretation, that could only partially be done automatically. In the end, we managed to create a clean and usable database that is one of the most popular parts of the site of the Institute of Dutch History.</p>\r\n</div>	<p class="documentDescription" style="margin: 0em 0em 0.5em; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; font-weight: bold; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;"><span id="parent-fieldname-description" class=" kssattr-atfieldname-description kssattr-templateId-widgets/textarea kssattr-macro-textarea-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Tra il 1595 e il 1795 la Compagnia delle Indie Olandesi (VOC) e sue predecessori prima del 1602 armarono oltre 4.700 navi per salpare dalle coste olandesi in direzione Asia. Pi&ugrave; di 3.400 di queste navi fecero ritorno nei Paesi Bassi. Il progetto Dutch-Asiatic Shipping &egrave; una sistematica e comprensiva classificazione di questi viaggi.</span></p>\r\n<div id="parent-fieldname-text" class=" kssattr-atfieldname-text kssattr-templateId-widgets/rich kssattr-macro-rich-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; line-height: 13.199999809265137px; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;" align="left"><img class="image-right" style="border: 1px solid black; vertical-align: baseline; margin: 0.5em; padding: 0px; outline: 0px; font-size: 13px; float: right; clear: both; background: transparent;" src="http://www.gerbrandy.com/media/TheDutchEastIndiaCompanysshippingbetweentheNetherlandsandAsia15951795_1275236745777.png/image_preview" alt="DAS Screenshot" /></p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">The source material for this survey was pulled together from the logbooks kept at the VOC archive. Records were kept of the key aspects of every voyage: ship's name; captain's name; ship's tonnage; year and shipyard in which the ship was built; the VOC chamber on behalf of which the ship was transporting merchandise; departure dates, any stopovers the ship made on the journey (on the Cape of Good Hope) and its arrival date; crew (divided into different categories); value of the return load and any unusual incidents that occurred during the voyage, such as a mutiny or shipwreck; and, the name of the commander of the homeward bound fleet.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">These details can be found in Volumes II (Outward Voyages) and III (Homeward Voyages) of&nbsp;<em style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Dutch Asiatic Shipping</em>. Volume I consists of a 200-page introduction that briefly analyses different aspects of the VOC's shipping industry, such as the type of ships used and how they were built, the duration of the voyage and its inherent risks, and how the crew were recruited and their fate. This volume also contains a survey of sources and a bibliography.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;"><em style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Dutch Asiatic Shipping</em>&nbsp;provides a good foundation for any systematic study into voyages made on behalf of the VOC. An electronic edition of&nbsp;<em style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Dutch-Asiatic Shipping</em>&nbsp;is available on this website: it offers better search facilities than the printed edition and also features an&nbsp;<a style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.inghist.nl/Onderzoek/Projecten/DAS/EnglishIntro">English introduction</a>.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">The DAS database has two access points:</p>\r\n<ul style="line-height: 1.5em; padding: 0px; margin: 0.5em 0px 0px 1.5em; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; list-style: square url('http://www.gerbrandy.com/bullet.gif'); background: transparent;">\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;"><a style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.inghist.nl/Onderzoek/Projecten/DAS/voyages">Survey of the voyages</a></li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;"><a style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.inghist.nl/Onderzoek/Projecten/DAS/search">Navigation page</a></li>\r\n</ul>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">To facilitate research in the VOC's archives, an online&nbsp;<a style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.inghist.nl/Onderzoek/Projecten/DAS/VocGlossarium">general VOC glossary</a>&nbsp;has been compiled based on separate glossaries (explanation of terms) that were published in the series Rijks Geschiedkundige Publicaties (RGP).</p>\r\n</div>	Dutch-Asiatic Shipping		Voyages between Holland and Indonesia		\N
12	Oorlogsgetroffenen	<p>\r\nThe Research Guide Victims WWII is a collection of texts and descriptions of archives of organizations that in some way or other were connected with victims of the second world war.\r\n</p>\r\n<p><a  href="http://www.oorlogsgetroffenen.nl/">This research project</a>&nbsp;is the result of a collaboration between the Nederlands Instituut voor Oorlogsdocumentatie and the Institute for Dutch History. Five researchers were involved in the creation of the content.</p>\r\n\r\n<p >The content of the website consists of a number of texts, together with detailed descriptions of almost 500 archives.&nbsp;</p>\r\n<p >&nbsp;</p>\r\n<p >The design of the website is by Catia de Bacco of<a  href="http://www.espressione.it/">Espressione</a>.</p>\r\n</div>	onderzoeksgids-oorlogsgetroffenen	./Onderzoeksgids_Oorlogsgetroffenen_WO2_-_1269806955132.png	A Research Guide	<p>\r\nThe Research Guide Victims WWII is a collection of texts and descriptions of archives of organizations that in some way or other were connected with victims of the second world war.\r\n</p>\r\n<p><a  href="http://www.oorlogsgetroffenen.nl/">This research project</a>&nbsp;is the result of a collaboration between the Nederlands Instituut voor Oorlogsdocumentatie and the Institute for Dutch History. Five researchers were involved in the creation of the content.</p>\r\n\r\n<p >The content of the website consists of a number of texts, together with detailed descriptions of almost 500 archives.&nbsp;</p>\r\n<p >&nbsp;</p>\r\n<p >The design of the website is by Catia de Bacco of<a  href="http://www.espressione.it/">Espressione</a>.</p>\r\n</div>	<p ><span id="parent-fieldname-description" class=" kssattr-atfieldname-description kssattr-templateId-widgets/textarea kssattr-macro-textarea-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Questa guida alle ricerche riguardante le vittime della Seconda Guerra Mondiale &egrave; una collezione di testi e archivi di organizzazioni collegati in qualche modo alle vittime della guerra.</span></p>\r\n\r\n<p ><a href="http://www.oorlogsgetroffenen.nl/">This research project</a>&nbsp;is the result of a collaboration between the Nederlands Instituut voor Oorlogsdocumentatie and the Institute for Dutch History. Five researchers were involved in the creation of the content.</p>\r\n\r\n<p >The content of the website consists of a number of texts, together with detailed descriptions of almost 500 archives.&nbsp;</p>\r\n\r\n<p >The design of the website is by Catia de Bacco of<a class="external-link" href="http://www.espressione.it/">Espressione</a>.</p>\r\n</div>	Oorlogsgetroffenen		A Research Guide		6
14	Repository		repository		A REST repository for Scans and Metadata			Repository		A REST repository for Scans and Metadata		4
13	Sejarah Nusantara		sejarah-nusantara	./Treasures_from_the_the_17th_and_18th_VOC_archive____Sejarah_Nusantara.png	Digitising the VOC Archives			Sejarah Nusantara	Sejarah Nusantara	Digitising the VOC Archives		7
3	Dati	Se i vostri dati sono incasinati, possiamo fare ordine.\r\nSe non sono nel formato giusto, li possiamo convertire.\r\nSe sono lenti, possiamo renderli più veloci.\r\nE se non trovi quello che cerchi, possiamo aiutarti a trovarlo.	data			If your data is messy, we can clean it up.\r\nIf it is in the wrong format, we can convert it. \r\nIf it is slow, we can make it faster.\r\nIf you cannot find it, we can make it accessible.	Se i vostri dati sono incasinati, possiamo fare ordine.\r\nSe non sono nel formato giusto, li possiamo convertire.\r\nSe sono lenti, possiamo renderli più veloci.\r\nE se non trovi quello che cerchi, possiamo aiutarti a trovarlo.	Data	Dati			\N
7	PageBrowser	<p><b>Un prodotto software per pubblicare libri digitalizzati, manoscritti e collezioni di documenti sul web.</b></p>\r\n\r\n<p>Il &ldquo;PageBrowser&rdquo; &egrave; un applicativo web per pubblicare libri stampati online.&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Partendo dalle pagine di un libro (nella forma di un file PDF o in un insieme di immagini o file), il PageBrowser trasforma il materiale originale in una pubblicazione per il web innovativa. Lo pu&ograve; fare con un minimo input dell&rsquo;utente, rendendo il processo di pubblicare materiale digitalizzato online una questione di pochi, semplici passi.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Il software comprende strumenti per l&rsquo;assegnazione di numeri a ogni pagina, ordinando la pagine. Genera automaticamente una visualizzazione dei thumbnails e una ricerca a tutto testo.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Sono possibili altri modi di accedere al contenuto del libro &ndash; ad esempio utilizzare una tabella dei contenuti &ndash; fornendo direttamente file di testo in XML.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Una delle principali funzionalit&agrave; del software &ndash; e il principale motivo di sviluppare un PageBrowser &ndash; &egrave; la possibilit&agrave; di aggiungere "accessori" specifici su misura. Questi accessori consentono di ricercare o indicizzare i contenuti dei libri in modo personalizzato.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Ad esempio, il&nbsp;<span class="Apple-style-span" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;"><a class="external-link" style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.inghist.nl/retroboeken/nnbw/">Nuovo Dizionario Biografico dei Paesi Bassi</a></span>&nbsp;contiene un indice di ricerca con i 20.000 nomi di persone e una lista di autori con funzionalit&agrave; di ricerca, mentre la&nbsp;<a class="external-link" style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.inghist.nl/retroboeken/huygens">Correspondenza di Huygens</a>&nbsp;contiene un indice delle lettere che si pu&ograve; ricercare per autore e per data.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Abbiamo per ora digitalizzato e pubblicato pi&ugrave; di 300 volumi utilizzando questo software.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<ul style="line-height: 1.5em; padding: 0px; margin: 0.5em 0px 0px 1.5em; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; list-style: square url('http://www.gerbrandy.com/bullet.gif'); background: transparent;">\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Pubblicazione di materiale digitalizzato in pochi semplici passi</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Indicizzazione automatica per la ricerca su tutto il testo</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Generazione automatica di una visualizzazione dei thumbnail</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Pubblicazione di file PDF o immagini</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Ordine e numerazione delle pagine</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Aggiunta di Tavola dei Contenuti o Indice tramite creazione di file XML</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Possibilit&agrave; di aggiungere modalit&agrave; personalizzate di accedere al materiale</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Applicativo web veloce ed efficace</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Tutte le pagine sono indicizzabili (bookmarked)</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Scritto in Python, Zope e Dojo.</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Open Source</p>\r\n</li>\r\n</ul>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Lo sviluppo del PageBrowser &egrave; stato finanziato dall&rsquo;Istituto di Storia Olandese. Il software &egrave; sviluppato in Python e Zope.&nbsp;L&rsquo;applicativo web del PageBrowser &egrave; caratterizzato da un front-end decisamente ottimizzato, sviluppato utilizzando Dojo.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Per maggiori informazioni, contattateci su&nbsp;<span style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: underline; background: transparent;"><a style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="mailto:info@gerbrandy.com">info@gerbrandy.com</a></span>.</p>\r\n</div>	pagebrowser	./Dagboek_van_Willem_de_Clercq_1811-1830_1281344476324.png	Per pubblicare i tuoi documenti online	<p>The "Page Browser" &nbsp;is a web application for publishing printed books online.&nbsp;</p>\r\n\r\n<p>Given images of the pages of a book (either in the form of a PDF file or a set of images or files), the PageBrowser transforms the source material in a state-of-the-art web publication. It can do so with a minimum of user input, making the process of publishing digitized material on-line a matter of a few simple steps.</p>\r\n\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">The software includes tools for assigning numbers to each of the pages, ordering the pages. It automatically generates a thumbnails view and full-text search.&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">Other ways of accessing the content of the book - for example using a table of contents - can be added by providing strightforward text files in XML.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">One of the main features of the software - and the main reason for developing the PageBrowser in the first place - is the possibility to add highly customized "accessors". Accessors allow for customized ways of searching or indexing the content of the books.&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">For example, the&nbsp;<a class="external-link" style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.inghist.nl/retroboeken/nnbw/">New Dutch Biographical Dictionary</a>&nbsp;contains a searchable index with the 20.000 names of persons and a searchable list of authors, while the&nbsp;<a class="external-link" style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.inghist.nl/retroboeken/huygens">Correspondence of Huygens</a>&nbsp;contains an index of letters that is searchable by author and date.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">At the moment, more than 300 volumes have been digitized and published using this software.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">The development of the PageBrowser was financed by the&nbsp;<a class="external-link" style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.inghist.nl/">Institute for Dutch History</a>. The software was developed in Python and Zope.&nbsp;The web application of the PageBrowser is characterized by a highly optimized AJAX front end that was written using Dojo.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<ul style="line-height: 1.5em; padding: 0px; margin: 0.5em 0px 0px 1.5em; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; list-style: square url('http://www.gerbrandy.com/bullet.gif'); color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Publish digitized material in a few simple steps</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Automatic indexing for full-text search</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Automatic generation of thumbnail view</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Publishes PDF files or images</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Order and number pages</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Add Table of Contents or Index by creating XML files</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Possibility to add custom ways of accessing the material</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Fast en responsive web application</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">All pages have a unique URL and are bookmarkable</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Written in Python, Zope and Dojo.</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Open Source</li>\r\n</ul>\r\n<div style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; line-height: 13.199999809265137px; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</div>\r\n<div style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; line-height: 13.199999809265137px; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">For more information, please contact us at info@gerbrandy.com.</div>	<p><b>Un prodotto software per pubblicare libri digitalizzati, manoscritti e collezioni di documenti sul web.</b></p>\r\n\r\n<p>Il &ldquo;PageBrowser&rdquo; &egrave; un applicativo web per pubblicare libri stampati online.&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Partendo dalle pagine di un libro (nella forma di un file PDF o in un insieme di immagini o file), il PageBrowser trasforma il materiale originale in una pubblicazione per il web innovativa. Lo pu&ograve; fare con un minimo input dell&rsquo;utente, rendendo il processo di pubblicare materiale digitalizzato online una questione di pochi, semplici passi.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Il software comprende strumenti per l&rsquo;assegnazione di numeri a ogni pagina, ordinando la pagine. Genera automaticamente una visualizzazione dei thumbnails e una ricerca a tutto testo.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Sono possibili altri modi di accedere al contenuto del libro &ndash; ad esempio utilizzare una tabella dei contenuti &ndash; fornendo direttamente file di testo in XML.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Una delle principali funzionalit&agrave; del software &ndash; e il principale motivo di sviluppare un PageBrowser &ndash; &egrave; la possibilit&agrave; di aggiungere "accessori" specifici su misura. Questi accessori consentono di ricercare o indicizzare i contenuti dei libri in modo personalizzato.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Ad esempio, il&nbsp;<span class="Apple-style-span" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;"><a class="external-link" style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.inghist.nl/retroboeken/nnbw/">Nuovo Dizionario Biografico dei Paesi Bassi</a></span>&nbsp;contiene un indice di ricerca con i 20.000 nomi di persone e una lista di autori con funzionalit&agrave; di ricerca, mentre la&nbsp;<a class="external-link" style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="http://www.inghist.nl/retroboeken/huygens">Correspondenza di Huygens</a>&nbsp;contiene un indice delle lettere che si pu&ograve; ricercare per autore e per data.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Abbiamo per ora digitalizzato e pubblicato pi&ugrave; di 300 volumi utilizzando questo software.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<ul style="line-height: 1.5em; padding: 0px; margin: 0.5em 0px 0px 1.5em; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; list-style: square url('http://www.gerbrandy.com/bullet.gif'); background: transparent;">\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Pubblicazione di materiale digitalizzato in pochi semplici passi</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Indicizzazione automatica per la ricerca su tutto il testo</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Generazione automatica di una visualizzazione dei thumbnail</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Pubblicazione di file PDF o immagini</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Ordine e numerazione delle pagine</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Aggiunta di Tavola dei Contenuti o Indice tramite creazione di file XML</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Possibilit&agrave; di aggiungere modalit&agrave; personalizzate di accedere al materiale</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Applicativo web veloce ed efficace</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Tutte le pagine sono indicizzabili (bookmarked)</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Scritto in Python, Zope e Dojo.</p>\r\n</li>\r\n<li style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Open Source</p>\r\n</li>\r\n</ul>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Lo sviluppo del PageBrowser &egrave; stato finanziato dall&rsquo;Istituto di Storia Olandese. Il software &egrave; sviluppato in Python e Zope.&nbsp;L&rsquo;applicativo web del PageBrowser &egrave; caratterizzato da un front-end decisamente ottimizzato, sviluppato utilizzando Dojo.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Per maggiori informazioni, contattateci su&nbsp;<span style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: underline; background: transparent;"><a style="color: purple; margin: 0px; padding: 0px; border-width: 0px 0px 1px; border-bottom-style: solid; border-bottom-color: #cccccc; outline: 0px; font-size: 13px; vertical-align: baseline; text-decoration: none; background: transparent;" href="mailto:info@gerbrandy.com">info@gerbrandy.com</a></span>.</p>\r\n</div>	PageBrowser	PageBrowser	Publish your digitised documents online	Per pubblicare i tuoi documenti online	6
20	Mauro Calvone		calvone-projects	./mauro.jpg	<a href="http://www.maurocalvone.com/">Marketing and Comunication</a>			Mauro Calvone		<a href="http://www.maurocalvone.com/">Marketing and Comunication</a>	<a href="http://www.maurocalvone.com/">Marketing e communicazione</a>	115
5	Digitalizzazione	Abbiamo esperienza con tutto il processo di digitalizzazione - dalla scansione dei documenti cartacei originali, la loro conversione in testo elettronica, e nel rendere il risultato accessibile e ricercabile.	digitisation			We have experience with the whole "digitisation pipeline" - from scanning the original paper documents, converting these to digital text, and making the result accessabile. 	Abbiamo esperienza con tutto il processo di digitalizzazione - dalla scansione dei documenti cartacei originali, la loro conversione in testo elettronica, e nel rendere il risultato accessibile e ricercabile.	Digitisation	Digitalizzazione			\N
4	Web	Siti, CMS, E-commerce, SEO. Abbiamo  abbiamo esperienza su tutti i passi necessari: vi possiamo aiutare a formulare le prime idee, implementare una soluzione, mettere il sito onine, e rendere il vostro sito un successo.	web			Websites, content management systems, e-commerce, SEO. We have experience with the whole trajectory, from helping you formulate your first ideas, implementing a solution, and deploying the results online, and making your website a success.	Siti, CMS, E-commerce, SEO. Abbiamo  abbiamo esperienza su tutti i passi necessari: vi possiamo aiutare a formulare le prime idee, implementare una soluzione, mettere il sito onine, e rendere il vostro sito un successo.	Web	Web			\N
15	Provincial Finances	<p class="documentDescription" style="margin: 0em 0em 0.5em; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; font-weight: bold; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;"><span id="parent-fieldname-description" class=" kssattr-atfieldname-description kssattr-templateId-widgets/textarea kssattr-macro-textarea-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">This project releases the major key figures regarding public financing in the Netherlands prior to 1795. Quantitative data have been made avaible for the provinces Overijssel, Drenthe, Groningen, Holland, Utrecht, Friesland and Zeeland.</span></p>\r\n<div id="parent-fieldname-text" class=" kssattr-atfieldname-text kssattr-templateId-widgets/rich kssattr-macro-rich-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; line-height: 13.199999809265137px; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;"><span class="Apple-style-span" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">The data-sets for each of the provinces were created over a long period (of over ten years) by different researchers, and were initially not planned to be incorporated in a single internet publication. Unsurprisingly, they differed in the way that data was structured and categorized, and it took some work to reach a satisfactory compromise.&nbsp;</span></p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">The user can search for amounts per year for revenue and expenditure items as they appear in the preserved sources for the various provinces. Moreover, the user can make selections of subsets of data. All of the data can be exported in CSV files.</p>\r\n</div>	provincial-finances	./Vergelijkendoverzichtmeerdereposten_1274703935664.png	Lots of figures	<p class="documentDescription" style="margin: 0em 0em 0.5em; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; font-weight: bold; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;"><span id="parent-fieldname-description" class=" kssattr-atfieldname-description kssattr-templateId-widgets/textarea kssattr-macro-textarea-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">This project releases the major key figures regarding public financing in the Netherlands prior to 1795. Quantitative data have been made avaible for the provinces Overijssel, Drenthe, Groningen, Holland, Utrecht, Friesland and Zeeland.</span></p>\r\n<div id="parent-fieldname-text" class=" kssattr-atfieldname-text kssattr-templateId-widgets/rich kssattr-macro-rich-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; line-height: 13.199999809265137px; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;"><span class="Apple-style-span" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">The data-sets for each of the provinces were created over a long period (of over ten years) by different researchers, and were initially not planned to be incorporated in a single internet publication. Unsurprisingly, they differed in the way that data was structured and categorized, and it took some work to reach a satisfactory compromise.&nbsp;</span></p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">The user can search for amounts per year for revenue and expenditure items as they appear in the preserved sources for the various provinces. Moreover, the user can make selections of subsets of data. All of the data can be exported in CSV files.</p>\r\n</div>	<p><span style="color: #58585a; font-family: 'trebuchet MS'; font-size: 13px; font-weight: bold; line-height: 19.799999237060547px;">Questo progetto riguarda dati chiave principali relativi alla finanza pubblica nei Paesi Bassi prima del 1795. Dati quantitativi sono stati messi a disposizione per le province Overijssel, Drenthe, Groningen, Holland, Utrecht, Friesland e Zeeland.</span></p>	Provincial Finances	Finanza delle Province Olandesi	Lots of figures	Tanti numeri	\N
11	Biographic Dictionary Gelderland	<p>\r\n<b>\r\nThis website is the on-line version of a biographical dictionary that was published in seven volumes between 1998 and 2009.\r\n</b></p>\r\n\r\n<p>The idea for this website came  after the biographic dictionary had been published in printed form. Therefore, the content was not available in structured form - only the proofs of the books were available in PDF.&nbsp;</p>\r\n<p>We extracted the text and images from the PDF files. The resulting text was annotated by hand in XML: title, author, profession, and the text itself was marked as such. These XML files serve as the basis for the web publication.&nbsp;</p>\r\n\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">The website is searchable by title, author and profession, and, of course, also contains a full-text search option.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">The conversion scripts (for text extraction etc) were written in python; the website was implemented in Zope.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">The graphical design was done by ourself</p>\r\n</div>	biographic-dictionary-of-gelderla	./Het_Biografisch_Woordenboek_Gelderland_1275151008856_8eG3nch.png	Online Biographies	<p>\r\n<b>\r\nThis website is the on-line version of a biographical dictionary that was published in seven volumes between 1998 and 2009.\r\n</b></p>\r\n\r\n<p>The idea for this website came  after the biographic dictionary had been published in printed form. Therefore, the content was not available in structured form - only the proofs of the books were available in PDF.&nbsp;</p>\r\n<p>We extracted the text and images from the PDF files. The resulting text was annotated by hand in XML: title, author, profession, and the text itself was marked as such. These XML files serve as the basis for the web publication.&nbsp;</p>\r\n\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">The website is searchable by title, author and profession, and, of course, also contains a full-text search option.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">The conversion scripts (for text extraction etc) were written in python; the website was implemented in Zope.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">The graphical design was done by ourself</p>\r\n</div>	<p class="documentDescription" style="margin: 0em 0em 0.5em; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; font-weight: bold; background: transparent;"><span id="parent-fieldname-description" class=" kssattr-atfieldname-description kssattr-templateId-widgets/textarea kssattr-macro-textarea-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">Questo sito web &egrave; la versione online di un dizionario biografico pubblicato in sette volumi tra il 1998 e il 2009.</span></p>\r\n<div id="parent-fieldname-text" class=" kssattr-atfieldname-text kssattr-templateId-widgets/rich kssattr-macro-rich-field-view" style="margin: 0px; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; background: transparent;">\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">The idea for this website came only after the biographic dictionary had been published in printed form. Therefore, the content was not available in structured form - only the proofs of the books were available in PDF.&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">We extracted the text and images from the PDF files. The resulting text was annotated by hand in XML: title, author, profession, and the text itself was marked as such. These XML files serve as the basis for the web publication.&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">The website is searchable by title, author and profession, and, of course, also contains a full-text search option.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">The conversion scripts (for text extraction etc) were written in python; the website was implemented in Zope.</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">&nbsp;</p>\r\n<p style="margin: 0px; line-height: 1.5em; padding: 0px; border: 0px; outline: 0px; font-size: 13px; vertical-align: baseline; color: #58585a; font-family: 'trebuchet MS'; background-image: initial; background-attachment: initial; background-size: initial; background-origin: initial; background-clip: initial; background-position: initial; background-repeat: initial;">The graphical design was done by ourself.&nbsp;</p>\r\n<p>&nbsp;</p>\r\n</div>	Biographic Dictionary Gelderland	Dizionario Biografico Gelderland	Online Biographies	Dizionario biografico della regione Gelderland	\N
1	DottCom	<p><a>Dottcom</a> is a communication platform for dentists</p>\r\n<p>\r\nFrom <a href="http://www.dottcom.org/">the website</a>:\r\n</p>\r\n<p>\r\n<i class="fa fa-quote-left fa-5x pull-left"></i>\r\n<strong>THE WEBSITE - for comunication online.</strong></p>\r\n<p><strong>&gt; CONTENTS</strong>: we write them for you.</p>\r\n<p><strong>&gt; IT'S EASY TO USE</strong> thanks to a practical content management system you can easily change the home page, add new pages, write on the blog, or add fotos and video.</p>\r\n<p><strong>&gt; SEARCH ENGINE OPTIMIZATION (SEO)</strong> is included in the fee.</p>\r\n<p>&nbsp;</p>\r\n<p><strong>COMMERCIAL CAMPAINS - to comunicate in traditional media</strong></p>\r\n<p><strong>&gt; CREATIVE IDEAS</strong> to comunicate in journals, specialized magazines or posters, or inside your practice, in the waiting room or in the operating rooms\r\n</p>\r\n<p>\r\n<strong>&gt; PERSONALIZATION</strong>&nbsp; of our ideas for publicity campaigns with the data of your studio is included in the price.</p>\r\n<p>&nbsp;</p>\r\n<p><strong><strong>A GRAPHICAL IDENTITY - To define your brand.</strong>&nbsp;</strong></p>\r\n<p><strong>&gt; PRINTED MATERIAL</strong> such as visiting cards, paper headings, appointment notes: we provide you with everything to comunicate with your patients, old or new.</p>\r\n	dottcom	./iltuosito.png	Communication for Dentists	<p><a>Dottcom</a> is a communication platform for dentists</p>\r\n<p>\r\nFrom <a href="http://www.dottcom.org/">the website</a>:\r\n</p>\r\n<p>\r\n<i class="fa fa-quote-left fa-5x pull-left"></i>\r\n<strong>THE WEBSITE - for comunication online.</strong></p>\r\n<p><strong>&gt; CONTENTS</strong>: we write them for you.</p>\r\n<p><strong>&gt; IT'S EASY TO USE</strong> thanks to a practical content management system you can easily change the home page, add new pages, write on the blog, or add fotos and video.</p>\r\n<p><strong>&gt; SEARCH ENGINE OPTIMIZATION (SEO)</strong> is included in the fee.</p>\r\n<p>&nbsp;</p>\r\n<p><strong>COMMERCIAL CAMPAINS - to comunicate in traditional media</strong></p>\r\n<p><strong>&gt; CREATIVE IDEAS</strong> to comunicate in journals, specialized magazines or posters, or inside your practice, in the waiting room or in the operating rooms\r\n</p>\r\n<p>\r\n<strong>&gt; PERSONALIZATION</strong>&nbsp; of our ideas for publicity campaigns with the data of your studio is included in the price.</p>\r\n<p>&nbsp;</p>\r\n<p><strong><strong>A GRAPHICAL IDENTITY - To define your brand.</strong>&nbsp;</strong></p>\r\n<p><strong>&gt; PRINTED MATERIAL</strong> such as visiting cards, paper headings, appointment notes: we provide you with everything to comunicate with your patients, old or new.</p>\r\n	\r\n<p><a>Dottcom</a> &egrave; una piattaforma di comunicazione specializzata in ambito medico odontoiatrico</p>\r\n<p>\r\nDal <a href="http://www.dottcom.org/">sito</a>:\r\n</p>\r\n\r\n<p><i class="fa fa-quote-left fa-5x pull-left"></i>\r\n<strong>IL SITO WEB&nbsp;-&nbsp;Per comunicare online.</strong></p>\r\n<p><strong><strong>&gt; I CONTENUTI</strong>&nbsp;</strong>li scriviamo noi per te.</p>\r\n<p><strong><strong>&gt; E' FACILE DA USARE</strong>&nbsp;</strong>perchè grazie al pratico sistema di gestione puoi facilmente modificare la home, aggiungere nuove pagine, scrivere sul blog, caricare foto e video.&nbsp;</p>\r\n<p><strong><strong>&gt; L’OTTIMIZZAZIONE SUI MOTORI DI RICERCA</strong>&nbsp;</strong>è compresa nell’abbonamento.</p>\r\n<p>&nbsp;</p>\r\n<p><strong>LE CAMPAGNE STAMPA&nbsp;-&nbsp;Per comunicare sui media tradizionali.</strong></p>\r\n<p><strong>&gt; IDEE CREATIVE</strong>&nbsp;per comunicare su quotidiani, periodici o affissioni, oppure internamente al tuo studio, come in sala d’attesa o nelle aree operative.&nbsp;<strong>&gt; LA PERSONALIZZAZIONE</strong>&nbsp;delle nostre idee di campagna coi dati del tuo studio è compresa nell’abbonamento.</p>\r\n<p>&nbsp;</p>\r\n<p><strong><strong>L'IDENTITA' GRAFICA&nbsp;-&nbsp;</strong><strong>Per definire il tuo brand.</strong>&nbsp;</strong></p>\r\n<p><strong>&gt; IL MATERIALE CARTACEO</strong>&nbsp;come biglietti da visita, carta intenstata, biglietti appuntamenti o cartelline porta documenti: ti forniamo tutto ciò che serve per comunicare coi tuoi pazienti, vecchi e nuovi.<i class="fa fa-quote-right fa-5x"></i></p>\r\n                            \r\n	DottCom	DottCom	Communication for Dentists	Comunicazione per Dentisti	2
6	Biographic Portal 	<p>\r\nThe&nbsp;<a href="http://www.biografischportaal.nl/">Biographic Portal</a>&nbsp; aims to become <b>the</b> point of reference for biographical information about people from the Netherlands. It indexes existing biographical information that can be found on the internet, and digitizes and indexes printed works that are not yet available on line. At the moment, it contains information from 12 sources.</p>\r\n<p>We have been involved in the development of the portal from the beginning, co-writing project proposals to obtain funding. We developed almost all of the technical aspects of the portal - from defining the data model and the format in which data are interchanged (an XML format called&nbsp;<a title="BioDes" href="http://www.gerbrandy.com/en/portfolio/biodes">BioDes</a>) up to and including the development of the website itself, which contains modules for data entry and the identification of persons, and a rather sophisticated search algorithm for searching for names in the collection.</p>\r\n<p>\r\nThe graphical design was done by&nbsp;<a href="http://www.trilobiet.nl/">Trilobiet</a></p>\r\n<p>One of the strengths of the website is the&nbsp;search technology&nbsp;used. In Dutch, names of people are not always spelled consistently or even predictably. Therefore, search engine creates, for each name in the database, a number of phonetic representations that are particularly tweaked for Dutch personal names. Search queries are transformed in a similar way. In this way, a search for, e.g., "Uil" will automatically return results such as "Uyl".&nbsp;</p>\r\n<p>An important part in the development of the website was the "back end" with which the biographical data are edited. Basically, the editors face two different but related tasks: that of adding and correcting&nbsp;meta-data, such as date and place of birth and death, and that of&nbsp;identifying&nbsp;different biographies of a single person. For the latter task, we created an algorithm that searches in the database for possible matching biographies, and presents the possible candidates for identification to the editor.</p>\r\n	biographic-portal-of-the-netherlands	./Het_Biografisch_Portaal_van_Nederland_1269807021252.png	Biographic Portal of the Netherlands	<p>\r\nThe&nbsp;<a href="http://www.biografischportaal.nl/">Biographic Portal</a>&nbsp; aims to become <b>the</b> point of reference for biographical information about people from the Netherlands. It indexes existing biographical information that can be found on the internet, and digitizes and indexes printed works that are not yet available on line. At the moment, it contains information from 12 sources.</p>\r\n<p>We have been involved in the development of the portal from the beginning, co-writing project proposals to obtain funding. We developed almost all of the technical aspects of the portal - from defining the data model and the format in which data are interchanged (an XML format called&nbsp;<a title="BioDes" href="http://www.gerbrandy.com/en/portfolio/biodes">BioDes</a>) up to and including the development of the website itself, which contains modules for data entry and the identification of persons, and a rather sophisticated search algorithm for searching for names in the collection.</p>\r\n<p>\r\nThe graphical design was done by&nbsp;<a href="http://www.trilobiet.nl/">Trilobiet</a></p>\r\n<p>One of the strengths of the website is the&nbsp;search technology&nbsp;used. In Dutch, names of people are not always spelled consistently or even predictably. Therefore, search engine creates, for each name in the database, a number of phonetic representations that are particularly tweaked for Dutch personal names. Search queries are transformed in a similar way. In this way, a search for, e.g., "Uil" will automatically return results such as "Uyl".&nbsp;</p>\r\n<p>An important part in the development of the website was the "back end" with which the biographical data are edited. Basically, the editors face two different but related tasks: that of adding and correcting&nbsp;meta-data, such as date and place of birth and death, and that of&nbsp;identifying&nbsp;different biographies of a single person. For the latter task, we created an algorithm that searches in the database for possible matching biographies, and presents the possible candidates for identification to the editor.</p>\r\n	\r\n<p>Il Portale Biografico dei Paesi Bassi &egrave; un sito web che si propone di essere un unico punto di partenza per reperire informazioni biografiche nei Paesi Bassi. Contiene riferimenti a pi&ugrave; di 50.000 biografie di oltre 40.000 diverse persone.</p>\r\n<p>Il Portale Biografico indicizza informazioni biografiche esistenti che possono essere trovate su internet, digitalizza e indicizza testi stampati che non sono ancora disponibili on-line.&nbsp;</p>\r\n<p>Siamo coinvolti nello sviluppo di questo portale fin dall&rsquo;inizio, dalle prime proposte di progetto per ottenere dei fondi. Abbiamo sviluppato quasi tutti gli aspetti tecnici del portale &ndash; dalla definizione del modello di dati e del formato in cui i dati sono scambiati (un formato XML chiamato BioDes) allo sviluppo del sito stesso, un sito che contiene moduli per l&rsquo;inserimento di dati e l&rsquo;identificazione delle persone. L&rsquo;algoritmo di ricerca sviluppato per il portale &egrave; molto sofisticato: consente di ricercare i nomi nella collezione in modo molto efficace.</p>\r\n<p>La grafica del sito &egrave; stata realizzata da&nbsp;<a href="http://www.trilobiet.nl/">Trilobiet</a></p>\r\n<p>Uno dei punti di forza del sito web &egrave; la&nbsp;tecnologia di ricerca&nbsp;utilizzata. Nella lingua olandese, i nomi delle persone non sono sempre scritti in modo consistente e neanche prevedibile. Per questo motivo, il motore di ricerca crea, per ogni nome nel database, un numero di rappresentazioni fonetiche che sono particolarmente comuni per i nomi di persona olandesi. Le istanze di ricerca sono trasformate in modo analogo. In questo modo, la ricerca di, ad esempio, &ldquo;Uil&rdquo;, dar&agrave; automaticamente come risultato anche &ldquo;Uyl&rdquo;.</p>\r\n	Biographic Portal 	Portale Biografico dei Paesi Bassi	Biographic Portal of the Netherlands	tutte le biografie Olandesi su un sito	3
19	Andrea Carraro		andrea-carraro	./andrea.jpg	<a href="http://www.toomuchdesign.net/">Frontend Development</a>			Andrea Carraro		<a href="http://www.toomuchdesign.net/">Frontend Development</a>		101
21	Apunto		apunto	./apunto_logo.png	<a href="http://apunto.it/">3D Visuals</a>			Apunto		<a href="http://apunto.it/">3D Visuals</a>		103
22	Silvio Tomatis		silvio-tomatis	./silvio.jpg	<a href="https://github.com/silviot">Great Programming</a>			Silvio Tomatis		<a href="https://github.com/silviot">Great Programming</a>		102
27	Our Office		our-office	./office-interior-square.jpg	is where we work			Our Office	Nostro Ufficio	is where we work	è dove lavoriamo	140
24	Giampaolo Rodolà		giampaolo-rodola	./giampaolo.jpg	<a href="https://www.linkedin.com/in/grodola">fine programming</a>			Giampaolo Rodolà		<a href="https://www.linkedin.com/in/grodola">fine programming</a>		104
28	Jelle Gerbrandy	<div >\r\n<p> I am doing research at the <a href="http://www.di.unito.it">Dipartimento di Informatica in Turin</a>. \r\nResearch interests include modal logic, and in particular dynamic and epistemic logic, and game theory. Here's my scientific <a href="/media/science/cv.pdf">curriculum</a> and a <a href="/papers">list of publications</a>.</p>\r\n<p>\r\nFrom 1994 to 1999  I was a Ph.D. student and later, a researcher, at the \r\n<a href="http://www.illc.uva.nl">Institute of Logic, Language and Computationmedia/science/papers/index.html</a> at the University of Amsterdam. \r\nThe main theme of my Ph.D. thesis <a href="/media/science/papers/DS-1999-01.text.pdf">Bisimulations on Planet Kripke</a> is that of dynamic epistemic semantics: roughly, the study of information change\r\nin a multi-agent framework. \r\nIt touches upon some related subjects as well, such as distributed knowledge, bisimulation, non-well-founded set theory, and some epistemic puzzles.</p>\r\n<p>\r\n\r\nMy thesis won  the <a href="http://folli.loria.fr/content/beth.php">Beth dissertation award</a> for outstanding dissertations in the fields of Logic, Language and Information from the Association of Logic, Language and Information, while according to the  \r\n<a href="http://www.philosophersannual.org/">Philosopher's Annual</a> I wrote (together with Willem Groeneveld) \r\n<a href="/media/science//raic.pdf">\r\none of the ten best articles to appear in the field of philosophy in 1997</a>.</p>\r\n<p>\r\nFrom 2000 onwards, I have been working as a  one-man <a href="/">software company conveniently called Gerbrandy Software</a> specializing in "data" - mostly creating or advising on databases and database-driven \r\ninternet applications.</p>\r\n<p>In 2004 I have returned to doing research again, first as a <a href="http://www.progettolagrange.it">Langrange Fellow</a>, later as a researcher.</p>\r\n<h1>Research</h1>\r\n<p>\r\nMy research interests can be roughly divided in the following themes.\r\nIf you are looking for a spefic paper, then go to the \r\n<a href="papers">publication list</a>.</p>\r\n<h2>Dynamic Epistemic Logic</h2>\r\n<p>I had the pleasure to co-invent the field of Dynamic Epistemic Logic in my Ph.D. thesis <a href="/media/science/papers/DS-1999-01.text.pdf">Bisimulations on Planet Kripke</a> and the related /media/science/papers <a href="/media/science/papers/del.pdf">Dynamic Epistemic Logic</a> and <a href="/media/science/papers/raic.pdf">Reasoning about information change</a>.\r\nDEL has now become a mature field,\r\nwith an extended literature, research done all over the world, and even an overpriced <a href="http://www.springer.com/west/home?SGWID=4-102-22-173713777-0">text book</a> published by Springer.</p>\r\n<p> More recent contributions include a   <a href="/media/science/papers/mffi.pdf">paper</a> on the relationship  between dynamic epistemic logic and epistemic temporal logic of interpreted systems. This is joint work with <a href="http://staff.science.uva.nl/~johan/">Johan van Benthem</a> and <a href="http://staff.science.uva.nl/~epacuit/">Eric Pacuit</a>. \r\nAn <a href="/media/science/papers/PP-2007-08.text.pdf">extended version</a> is available as an ILLC preprint.</p>\r\n<p>\r\nAnother topic is the logic of probabilistic information change. \r\nIn the paper <a href="/media/science/papers/duwp.pdf">Dynamic update with probabilities</a>, which was written with  <a href="http://staff.science.uva.nl/~johan/">Johan van Benthem</a> and <a href="http://www.philos.rug.nl/~barteld/">Barteld Kooi</a>, we develop a formal model of "dynamic epistemic probabilistic logic" and prove completeness results.</p>\r\n<p>\r\n\r\nAn article on the <a href="/media/science/papers/surprise.pdf">surprise exam paradox</a> \r\nis a more philosophically oriented application of DEL to a classical problem.</p>\r\n<h2>Game theory and Communication</h2>\r\n<p>\r\nA paper  on <a href="/media/science/papers/csig.pdf">communication strategies in games</a> was published in the Journal of Applied Non-Classical Logics. It explores the idea that the effect of communication can be modeled as a change the informational structure of a game, and how that may lead to a pragmatic theory of dialogue based on game theory.</p>\r\n<p>\r\nTogether with <a href="http://www.di.unito.it/~guido/">Guido Boella</a> and\r\n<a href="http://staff.feweb.vu.nl/jhulstijn/">Joris Hulstijn</a> we worked on the idea that it might be possible to formally prove (using tools from game theory and mechanism design) that if you know something about what participants in a dialogue game <em>want</em>, one needs to be less explicit about the rules that guide them. \r\nWe presented a <a href="/media/science/papers/afmfdd.pdf">A flexible method for dialogue design</a> at the TARK conference that develops this idea in a precise way.</p>\r\n<h2>Action logics and Game Logics</h2>\r\n<p>\r\n"Game Logics" such as ATL (Alternating time temporal logics) are a fascinating topic. With \r\nwith \r\n<a href="http://www.csc.liv.ac.uk/~wiebe/">Wiebe van der Hoek</a>, \r\n<a href="http://people.na.infn.it/~sauro/">Luigi Sauro</a> and \r\n<a href="http://www.csc.liv.ac.uk/~mjw/">Michael Wooldridge</a> \r\nwe explore some of the issues related to planning and action languages in a paper called <a href="/media/science/papers/raaac.pdf">Reasoning about Action and Cooperation</a>. Luigi and me continued with this work in a paper titled <a href="/media/science/papers/picl.pdf">Plans in Cooperation Logic</a>.</p>\r\n<p>\r\nA related topic is that of <a href="/media/science/papers/clpc.pdf">Logics of Propositional Control</a> -- modal logics to reason about a specific type of game in which players control certain decision variables.</p>\r\n<h2>Natural Language Semantics</h2>\r\n<p>\r\nThe papers <a href="/media/science/papers/iies.pdf">identity in epistemic semantics</a> and <a href="/media/science/papers/qoi.pdf">Questions of Identity</a> explore the issue of de re and de dicto identity in epistemic contexts, and develop a formal framework for understanding certain problems here.</p>\r\n<p>\r\nIn <a href="/media/science/papers/qidts.pdf">Quantifiers in Dependency Tree Semantics</a>, with <a href="http://www.di.unito.it/~robaldo">Livio Robaldo</a> and <a href="http://www.di.unito.it/~lesmo">Leonardo Lesmo</a>, we reconsider the question of quantifier scope of generalized quantifiers in the light of a new syntactic theory. This is mostly Livio's work, but I helped enough with the semantics of the scope of generalized quantifiers to be mentioned as a co-author.</p>\r\n<p>\r\nIn <a href="/media/science/papers/ccg.pdf">Changing the common ground</a> I tried to prove that it is impossible to capture all subtleties of individual information change using a single model of the common ground.</p>\r\n<h2>Varia</h2>\r\n<p>\r\nA paper on about the role of <a href="/media/science/papers/bisimulation_10page.pdf"> bisimulation and epistemic equivalence</a>.</p>\r\n<h2>List</h2>\r\n<a href="/papers">Here's a publication list</a> with the more finished articles.\r\n <a href="mailto:jelle@gerbrandy.com">jelle@gerbrandy.com</a>\r\n<p>\r\n<span style="text-align: right;"><em>last updated on june 30, 2007</em> \r\n</span></p>\r\n</div>\r\n	science			<div >\r\n<p> I am doing research at the <a href="http://www.di.unito.it">Dipartimento di Informatica in Turin</a>. \r\nResearch interests include modal logic, and in particular dynamic and epistemic logic, and game theory. Here's my scientific <a href="/media/science/cv.pdf">curriculum</a> and a <a href="/papers">list of publications</a>.</p>\r\n<p>\r\nFrom 1994 to 1999  I was a Ph.D. student and later, a researcher, at the \r\n<a href="http://www.illc.uva.nl">Institute of Logic, Language and Computationmedia/science/papers/index.html</a> at the University of Amsterdam. \r\nThe main theme of my Ph.D. thesis <a href="/media/science/papers/DS-1999-01.text.pdf">Bisimulations on Planet Kripke</a> is that of dynamic epistemic semantics: roughly, the study of information change\r\nin a multi-agent framework. \r\nIt touches upon some related subjects as well, such as distributed knowledge, bisimulation, non-well-founded set theory, and some epistemic puzzles.</p>\r\n<p>\r\n\r\nMy thesis won  the <a href="http://folli.loria.fr/content/beth.php">Beth dissertation award</a> for outstanding dissertations in the fields of Logic, Language and Information from the Association of Logic, Language and Information, while according to the  \r\n<a href="http://www.philosophersannual.org/">Philosopher's Annual</a> I wrote (together with Willem Groeneveld) \r\n<a href="/media/science//raic.pdf">\r\none of the ten best articles to appear in the field of philosophy in 1997</a>.</p>\r\n<p>\r\nFrom 2000 onwards, I have been working as a  one-man <a href="/">software company conveniently called Gerbrandy Software</a> specializing in "data" - mostly creating or advising on databases and database-driven \r\ninternet applications.</p>\r\n<p>In 2004 I have returned to doing research again, first as a <a href="http://www.progettolagrange.it">Langrange Fellow</a>, later as a researcher.</p>\r\n<h1>Research</h1>\r\n<p>\r\nMy research interests can be roughly divided in the following themes.\r\nIf you are looking for a spefic paper, then go to the \r\n<a href="papers">publication list</a>.</p>\r\n<h2>Dynamic Epistemic Logic</h2>\r\n<p>I had the pleasure to co-invent the field of Dynamic Epistemic Logic in my Ph.D. thesis <a href="/media/science/papers/DS-1999-01.text.pdf">Bisimulations on Planet Kripke</a> and the related /media/science/papers <a href="/media/science/papers/del.pdf">Dynamic Epistemic Logic</a> and <a href="/media/science/papers/raic.pdf">Reasoning about information change</a>.\r\nDEL has now become a mature field,\r\nwith an extended literature, research done all over the world, and even an overpriced <a href="http://www.springer.com/west/home?SGWID=4-102-22-173713777-0">text book</a> published by Springer.</p>\r\n<p> More recent contributions include a   <a href="/media/science/papers/mffi.pdf">paper</a> on the relationship  between dynamic epistemic logic and epistemic temporal logic of interpreted systems. This is joint work with <a href="http://staff.science.uva.nl/~johan/">Johan van Benthem</a> and <a href="http://staff.science.uva.nl/~epacuit/">Eric Pacuit</a>. \r\nAn <a href="/media/science/papers/PP-2007-08.text.pdf">extended version</a> is available as an ILLC preprint.</p>\r\n<p>\r\nAnother topic is the logic of probabilistic information change. \r\nIn the paper <a href="/media/science/papers/duwp.pdf">Dynamic update with probabilities</a>, which was written with  <a href="http://staff.science.uva.nl/~johan/">Johan van Benthem</a> and <a href="http://www.philos.rug.nl/~barteld/">Barteld Kooi</a>, we develop a formal model of "dynamic epistemic probabilistic logic" and prove completeness results.</p>\r\n<p>\r\n\r\nAn article on the <a href="/media/science/papers/surprise.pdf">surprise exam paradox</a> \r\nis a more philosophically oriented application of DEL to a classical problem.</p>\r\n<h2>Game theory and Communication</h2>\r\n<p>\r\nA paper  on <a href="/media/science/papers/csig.pdf">communication strategies in games</a> was published in the Journal of Applied Non-Classical Logics. It explores the idea that the effect of communication can be modeled as a change the informational structure of a game, and how that may lead to a pragmatic theory of dialogue based on game theory.</p>\r\n<p>\r\nTogether with <a href="http://www.di.unito.it/~guido/">Guido Boella</a> and\r\n<a href="http://staff.feweb.vu.nl/jhulstijn/">Joris Hulstijn</a> we worked on the idea that it might be possible to formally prove (using tools from game theory and mechanism design) that if you know something about what participants in a dialogue game <em>want</em>, one needs to be less explicit about the rules that guide them. \r\nWe presented a <a href="/media/science/papers/afmfdd.pdf">A flexible method for dialogue design</a> at the TARK conference that develops this idea in a precise way.</p>\r\n<h2>Action logics and Game Logics</h2>\r\n<p>\r\n"Game Logics" such as ATL (Alternating time temporal logics) are a fascinating topic. With \r\nwith \r\n<a href="http://www.csc.liv.ac.uk/~wiebe/">Wiebe van der Hoek</a>, \r\n<a href="http://people.na.infn.it/~sauro/">Luigi Sauro</a> and \r\n<a href="http://www.csc.liv.ac.uk/~mjw/">Michael Wooldridge</a> \r\nwe explore some of the issues related to planning and action languages in a paper called <a href="/media/science/papers/raaac.pdf">Reasoning about Action and Cooperation</a>. Luigi and me continued with this work in a paper titled <a href="/media/science/papers/picl.pdf">Plans in Cooperation Logic</a>.</p>\r\n<p>\r\nA related topic is that of <a href="/media/science/papers/clpc.pdf">Logics of Propositional Control</a> -- modal logics to reason about a specific type of game in which players control certain decision variables.</p>\r\n<h2>Natural Language Semantics</h2>\r\n<p>\r\nThe papers <a href="/media/science/papers/iies.pdf">identity in epistemic semantics</a> and <a href="/media/science/papers/qoi.pdf">Questions of Identity</a> explore the issue of de re and de dicto identity in epistemic contexts, and develop a formal framework for understanding certain problems here.</p>\r\n<p>\r\nIn <a href="/media/science/papers/qidts.pdf">Quantifiers in Dependency Tree Semantics</a>, with <a href="http://www.di.unito.it/~robaldo">Livio Robaldo</a> and <a href="http://www.di.unito.it/~lesmo">Leonardo Lesmo</a>, we reconsider the question of quantifier scope of generalized quantifiers in the light of a new syntactic theory. This is mostly Livio's work, but I helped enough with the semantics of the scope of generalized quantifiers to be mentioned as a co-author.</p>\r\n<p>\r\nIn <a href="/media/science/papers/ccg.pdf">Changing the common ground</a> I tried to prove that it is impossible to capture all subtleties of individual information change using a single model of the common ground.</p>\r\n<h2>Varia</h2>\r\n<p>\r\nA paper on about the role of <a href="/media/science/papers/bisimulation_10page.pdf"> bisimulation and epistemic equivalence</a>.</p>\r\n<h2>List</h2>\r\n<a href="/papers">Here's a publication list</a> with the more finished articles.\r\n <a href="mailto:jelle@gerbrandy.com">jelle@gerbrandy.com</a>\r\n<p>\r\n<span style="text-align: right;"><em>last updated on june 30, 2007</em> \r\n</span></p>\r\n</div>\r\n		Jelle Gerbrandy				\N
25	Marco Chiruzzi		marco-chiruzzi	./superman.jpg	<a href="">Software Development</a>			Marco Chiruzzi		<a href="">Software Development</a>		105
17	Configuratore	<p>Un configuratore per sedie d'ufficio</p>\r\n<ul>\r\n<li>più di 500.000 configurazioni diversi</li>\r\n<li>architettura intelligente </li>\r\n<li>un URL per ogni prodotto</li>\r\n<li>facile da integrare nel tuo sito usando solo poche righe di javascript</li>\r\n<li>algoritmi intelligenti per inserire i tuoi dati</li>\r\n</ul>\r\n<p>\r\nIl prodotto finale è <a href="http://www.icf-office.it/configurator.html?product=1&code=3694802&materials_code=230_100">qua</a>.\r\n</p>	configurator	./configurator_RLQEZ5Y.png	Un configuratore per sedie	<p>A configurator for office chairs</p>\r\n<ul>\r\n<li>more than 500.000 different configurations</li>\r\n<li>unique URLs for each product (for indexing by search engines and referrals)</li>\r\n<li>smart data-driven architecture</li>\r\n<li>easy integration in your site using just a few lines of javascript</li>\r\n<li>smart algorithms for inserting your data and linking images</li>\r\n<li>rendering done by us</li>\r\n</ul>\r\n<p>\r\nFor example, see <a href="http://www.icf-office.it/configurator.html?product=1&code=3694802&materials_code=230_100">this configurator for chairs</a>\r\n</p>	<p>Un configuratore per sedie d'ufficio</p>\r\n<ul>\r\n<li>più di 500.000 configurazioni diversi</li>\r\n<li>architettura intelligente </li>\r\n<li>un URL per ogni prodotto</li>\r\n<li>facile da integrare nel tuo sito usando solo poche righe di javascript</li>\r\n<li>algoritmi intelligenti per inserire i tuoi dati</li>\r\n</ul>\r\n<p>\r\nIl prodotto finale è <a href="http://www.icf-office.it/configurator.html?product=1&code=3694802&materials_code=230_100">qua</a>.\r\n</p>	Configurator	Configuratore	A product configurator	Un configuratore per sedie	1
16	A REST Repository	<p>This product is a repository for storing scans and data about scans.\r\n<p>The repository also accepts and parses EAD (<a href="http://www.loc.gov/ead/">Encoded Archival Description</a>) files\r\n<p> The repository is accessed via a REST interface. \r\n<p>Different client applications use this interface to interact with these data. There is, for example, a client for editing the data, which subsequentely are published in <a href="/pagebrowser">our platform</a>, which takes its data directly from the repository</p>\r\n<p>At the moment of writing, the repository contains about 250.000 objects and about 500G of data, and is expected to grow much bigger in the future.</p>\r\n<p>The repository is developed in <a href="http://www.pylonsproject.org/">Pyramid</a>, using Postgresql for persistence and Solr for fast access.</p>	rest-repository	./EAD__DASA_ATCHA_Repository_0.9_documentation.png	Access millions of documents	<p>This product is a repository for storing scans and data about scans.\r\n<p>The repository also accepts and parses EAD (<a href="http://www.loc.gov/ead/">Encoded Archival Description</a>) files\r\n<p> The repository is accessed via a REST interface. \r\n<p>Different client applications use this interface to interact with these data. There is, for example, a client for editing the data, which subsequentely are published in <a href="/pagebrowser">our platform</a>, which takes its data directly from the repository</p>\r\n<p>At the moment of writing, the repository contains about 250.000 objects and about 500G of data, and is expected to grow much bigger in the future.</p>\r\n<p>The repository is developed in <a href="http://www.pylonsproject.org/">Pyramid</a>, using Postgresql for persistence and Solr for fast access.</p>	<p>Questo prodotto è un repository per salvare scansioni e data di scansioni\r\n<p> Il repository è accessibile via un interfaccia REST. \r\n<p>Il repository accetta e parsa anche dei file EAD (<a href="http://www.loc.gov/ead/">Encoded Archival Description</a>)\r\n<p>Diversi applicazioni <em>client</em> usano questa interfaccie per interagire con i dati. Per esempio, un applicazione web per modificare i dati nel repository, che poi sono pubblicati sul sito e sulla <a href="/it/pagebrowser">nostra piattaforma</a>, che prende i dati direttamente dal repository.\r\n\r\n<p>Al momento, il repository contiene più di 250.000 oggetti e 500GB di dati, e continuerà a crescere nel futuro.\r\n<p>Il software è stato sviluppato in <a href="http://www.pylonsproject.org/">Pyramid</a>, usando Postgresql per persistenza e SORL per accedere velocemente ai dati.	A REST Repository	Una Repository REST	Access millions of documents	Accesso a millioni di documenti	4
29	Publications	<p>\r\nAlessandro Mazzei, Luca Anselma, Franco De Michieli, Andrea Bolioli, Matteo Casu, Jelle Gerbrandy, Ivan Lunardi (2015)\r\n<a href="">Mobile Computing and Artificial Intelligence for Diet Management.</a> ICIAP Workshops 2015: 342-349\r\n</p>\r\n\r\n<p>\r\nJelle Gerbrandy and Els Kloek (2011) <a href="#">The Biographical Portal of the Netherlands: Experiences in collecting and curating data from the web and elsewhere</a>  Inf. Services and Use 31(3-4): 293-299 \r\n</p>\r\n<p>\r\nJohan van Benthem, Jelle Gerbrandy, Barteld Kooi (2009) <a href="/media/science/papers/duwp.pdf">Dynamic Update with Probabilities</a>, Studia Logica 93(1): 67-96.  An earlier version appeared in the Proceedings of 7th Conference on Logic and the Foundations of Game and Decision Theory (LOFT 2006).  A much longer version is available as <a href="/media/science/papers/PP-2006-21.text.pdf">ILLC Preprint PP-2006-21</a>.</p>\r\n\r\n<p>\r\nJohan van Benthem, Jelle Gerbrandy, Eric Pacuit (2009) <a href="/media/science/papers/mffi.pdf">Merging Frameworks for Interaction: DEL and ETL</a>,  J. Philosophical Logic 38(5): 491-526. Earlier version in Dov Samet (ed.), Proceedings of TARK  11, pages 72-82. An extended version was published as <a href="/media/science/papers/PP-2007-08.text.pdf">ILLC Preprint PP-2007-08</a>\r\n</p>\r\n\r\n<p>\r\nJelle Gerbrandy (2007)\r\n<a href="#">Communication strategies in games</a>\r\n Journal of Applied Non-Classical Logics 17(2): 197-211 (2007)\r\n</p>\r\n\r\n<p> Guido Boella, Jelle Gerbrandy, Joris Hulstijn  (2007) <a href="/media/science/papers/afmfdd.pdf">A flexible method for dialogue design</a>, in: Dov Samet (ed.), Proceedings of TARK  11, pages 160-169.</p>\r\n<p> Jelle Gerbrandy (2007) <a href="/media/science/papers/csig.pdf">Communication Strategies in Games</a> <a href="http://www.irit.fr/JANCL/">Journal of Applied Non-Classical Logics</a>, volume 17, number 2.</p>\r\n<p>\r\nJelle Gerbrandy (2007) <a href="/media/science/papers/surprise.pdf">The Surprise Examination</a>, Synthese, volume 155, number 1, pages 21-33.</p>\r\n<p>Jelle Gerbrandy and Luigi Sauro (2007) <a href="/media/science/papers/picl.pdf">Plans in Cooperation Logic: A modular approach</a>, Proceedings of the Workshop on Non-monotonic reasoning, action and change, IJCAI-07.</p>\r\n<p>Jelle Gerbrandy (2006) <a href="/media/science/papers/clpc.pdf">Logics of Propositional Control</a>\r\nin: Proceedings of the fifth international joint conference on Autonomous agents and multiagent systems (AAMAS), pages: 193 - 200.</p>\r\n<p>\r\nLuigi Sauro, Jelle Gerbrandy, Wiebe van der Hoek, Michael Wooldridge (2006)\r\n\r\n<a href="/media/science/papers/raaac.pdf">Reasoning about Action and Cooperation</a> \r\nProceedings of the fifth international joint conference on Autonomous agents and multiagent systems (AAMAS), \r\npages 185 - 192</p>\r\n<p>\r\nLeonardo Lesmo, Livio Robaldo, Jelle Gerbrandy (2006) <a href="/media/science/papers/qidts.pdf">Quantifiers in Dependency Tree Semantics</a>, Proceedings of  <a href="http://www.cs.man.ac.uk/~ipratt/ICoS-5/">Inference in Computational Semantics (ICOS-05)</a></p>\r\n<p>&nbsp;</p>\r\n<p>\r\nJelle Gerbrandy (2005) <a href="/media/science/papers/Esslli05Gerbrandy.pdf">Communication Strategies in Games</a>, presented at the <a href="http://www.irit.fr/~Andreas.Herzig/Esslli05/">workshop Belief revision and dynamic logic</a> of the <a href="/media/science/papers/http://www.macs.hw.ac.uk/esslli05/">European Summer School of Logic, Language and Information</a> \r\n<!-- (on how to `plug in' theories of dynamic epistemic semantics into the standard model of game theory to obtain a \r\ntheory of communication in games)\r\n--></p>\r\n<p>\r\nJelle Gerbrandy (2005) <a href="/media/science/papers/bisimulation_10page.pdf">Epistemic Equivalence and Bisimulation</a> \r\n<!-- \r\n(on whether the `accepted view' that bisimilar Kripke models can be considered equivalent makes sense for epistemic semantics)\r\n--></p>\r\n<p>\r\nJelle Gerbrandy (1999). <a href="/media/science/papers/del.pdf">Dynamic epistemic logic</a>. In: Lawrence S. Moss,\r\nJonathan Ginzburg, and Maarten de Rijke, editors, "Logic, Language and\r\nComputation: vol.2, pages 67--84." CSLI Publications, Stanford.\r\n<!-- \r\n<br>\r\n(a paper presenting my version of dynamic epistemic logic)\r\n--></p>\r\n<p>\r\n\r\nJelle Gerbrandy and Anne-Marie Mineur (1999) \r\n<a href="http://www.illc.uva.nl/j50/contribs/gerbrandymineur/index.html">Logici, een nieuwe mensensoort.\r\nEen interview met Johan van Benthem</a>, in J. Gerbrandy, M. Marx, M. de Rijke &amp;\r\nY. Venema, eds, "JFAK. Essays dedicated to Johan van Benthem on the\r\noccasion of his 50th birthday', Vossiuspers AUP.</p>\r\n<p>\r\nJelle Gerbrandy and Anne-Marie Mineur (1999) `\r\n<a href="http://www.let.uu.nl/~Anne-Marie.Mineur/personal/Ta/Gabbay.html">I am a logic. Interview with Dov\r\nGabbay</a>', in H. J. Ohlbach &amp; U. Reyle, eds, `Logic Language and Reasoning',\r\nKluwer Academic Publishers.</p>\r\n<p>\r\nJelle Gerbrandy, Maarten Marx, Maarten de Rijke &amp; Yde Venema, eds. (1999)\r\n<a href="http://www.illc.uva.nl/j50/">JFAK. Essays dedicated to Johan van Benthem on the occasion of his 50th\r\nbirthday</a>, Vossiuspers AUP.\r\n<br />\r\n(published as a site and a CD-ROM)</p>\r\n<p>\r\nJelle Gerbrandy (1999) <a href="/media/science/papers/DS-1999-01.text.pdf">Bisimulations on Planet Kripke</a>. Ph. D. Thesis, University\r\nof Amsterdam (ILLC Dissertation series DS-1999-01)\r\n<!-- <br>\r\n(my dissertation is about non-well-founded set theory, epistemic semantics, and dynamic semantics)\r\n--></p>\r\n<p>\r\n\r\nJelle Gerbrandy (1998) Public Announcements and Common Knowledge.\r\nPresented at a workshop on Common Ground and Public Information at the\r\nESSLI X Conference\r\n<!-- <br>\r\n(I am curious to know what this was about; if anyone has a copy...)\r\n--></p>\r\n<p>\r\nJelle Gerbrandy (1998) <a href="/media/science/papers/iies.pdf">Identity in Epistemic Semantics"</a> in: "Proceedings of the\r\nthird Conference on Information Theoretic Approaches to Logic, Language and\r\nComputation."\r\n<!--\r\n<br>\r\n(this a follow-up  on `Questions of Identity'; it is about how playing with the notion of transworld \r\nidentity provides one with a tool to model context-dependence of the meaning of classes of \r\nwh-questions and of {\\em de re} knowledge ascriptions)\r\n--></p>\r\n<p>\r\nJelle Gerbrandy (1998) <a href="/media/science/papers/distributed_knowledge.pdf">Distributed Knowledge</a>\r\n In: Joris Hulstijn and Anton\r\nNijholt, eds. (1998) "Twendial'98: Formal Semantics and Pragmatics of Dialogue,"\r\nTWLT 13, pages 111--124. Universiteit Twente, Enschede.\r\n<!--\r\n<br>\r\n(in this paper some resuls regarding different definitions for distributed knowledge in multi-agent systems \r\nare collected, extended, and discussed)\r\n--></p>\r\n<p>\r\nJelle Gerbrandy <a href="/media/science/papers/qoi.pdf">Questions of Identity</a> (1997) in: P. Dekker et al (eds),\r\nIn the Proceedings of the Eleventh Amsterdam Colloquium, ILLC/University of\r\nAmsterdam.\r\n<!-- <br>\r\n(this is a short paper about how one can use identity relations \r\nbetween objects in possible worlds to model the "ambiguity"  of \r\nquestions (a question may, in different contexts, have different appropriate \r\nanswers)\r\n--></p>\r\n<p>\r\nJelle Gerbrandy and Willem Groeneveld (1997) <a href="/media/science/papers/raic.pdf">Reasoning about Information\r\nChange</a>. Journal of Logic, Language, and Information, 6:147-169. Reprinted in:\r\n"The Philosopher's Annual", Volume XX - 1997</p>\r\n<p>\r\nJelle Gerbrandy (1997) <a href="/media/science/papers/babb.pdf"> Bisimulation and Bounded Bisimulation</a> ILLC Research\r\nReport LP--1997--05.\r\n<!-- <br>\r\nBisimulation and Bounded Bisimulation </i> is a collection of rather \r\ntechnical results about bisimulation (which is relation between Kripke \r\nmodels) and approaches to bisimulation, and its relationship with models \r\nfor epistemic logic that use non-well-founded set-theory, and  with \r\nknowledge structures.\r\n--></p>\r\n<p>\r\nJelle Gerbrandy (1997) <a href="/media/science/papers/ccg.pdf"> Changing the Common Ground</a> In: Anton Benz and\r\nGerhard Jäger, eds. (1997) "Proceedings of the Munich Workshop on Formal\r\nSemantics and Pragmatics of Dialogue", pages 40--58. CIS, München.\r\n></p>\r\n<p>\r\n<span style="text-align: right;"><em>last updated on june 30, 2007</em> \r\n\r\n</span></p>\r\n	papers			<p>\r\nAlessandro Mazzei, Luca Anselma, Franco De Michieli, Andrea Bolioli, Matteo Casu, Jelle Gerbrandy, Ivan Lunardi (2015)\r\n<a href="">Mobile Computing and Artificial Intelligence for Diet Management.</a> ICIAP Workshops 2015: 342-349\r\n</p>\r\n\r\n<p>\r\nJelle Gerbrandy and Els Kloek (2011) <a href="#">The Biographical Portal of the Netherlands: Experiences in collecting and curating data from the web and elsewhere</a>  Inf. Services and Use 31(3-4): 293-299 \r\n</p>\r\n<p>\r\nJohan van Benthem, Jelle Gerbrandy, Barteld Kooi (2009) <a href="/media/science/papers/duwp.pdf">Dynamic Update with Probabilities</a>, Studia Logica 93(1): 67-96.  An earlier version appeared in the Proceedings of 7th Conference on Logic and the Foundations of Game and Decision Theory (LOFT 2006).  A much longer version is available as <a href="/media/science/papers/PP-2006-21.text.pdf">ILLC Preprint PP-2006-21</a>.</p>\r\n\r\n<p>\r\nJohan van Benthem, Jelle Gerbrandy, Eric Pacuit (2009) <a href="/media/science/papers/mffi.pdf">Merging Frameworks for Interaction: DEL and ETL</a>,  J. Philosophical Logic 38(5): 491-526. Earlier version in Dov Samet (ed.), Proceedings of TARK  11, pages 72-82. An extended version was published as <a href="/media/science/papers/PP-2007-08.text.pdf">ILLC Preprint PP-2007-08</a>\r\n</p>\r\n\r\n<p>\r\nJelle Gerbrandy (2007)\r\n<a href="#">Communication strategies in games</a>\r\n Journal of Applied Non-Classical Logics 17(2): 197-211 (2007)\r\n</p>\r\n\r\n<p> Guido Boella, Jelle Gerbrandy, Joris Hulstijn  (2007) <a href="/media/science/papers/afmfdd.pdf">A flexible method for dialogue design</a>, in: Dov Samet (ed.), Proceedings of TARK  11, pages 160-169.</p>\r\n<p> Jelle Gerbrandy (2007) <a href="/media/science/papers/csig.pdf">Communication Strategies in Games</a> <a href="http://www.irit.fr/JANCL/">Journal of Applied Non-Classical Logics</a>, volume 17, number 2.</p>\r\n<p>\r\nJelle Gerbrandy (2007) <a href="/media/science/papers/surprise.pdf">The Surprise Examination</a>, Synthese, volume 155, number 1, pages 21-33.</p>\r\n<p>Jelle Gerbrandy and Luigi Sauro (2007) <a href="/media/science/papers/picl.pdf">Plans in Cooperation Logic: A modular approach</a>, Proceedings of the Workshop on Non-monotonic reasoning, action and change, IJCAI-07.</p>\r\n<p>Jelle Gerbrandy (2006) <a href="/media/science/papers/clpc.pdf">Logics of Propositional Control</a>\r\nin: Proceedings of the fifth international joint conference on Autonomous agents and multiagent systems (AAMAS), pages: 193 - 200.</p>\r\n<p>\r\nLuigi Sauro, Jelle Gerbrandy, Wiebe van der Hoek, Michael Wooldridge (2006)\r\n\r\n<a href="/media/science/papers/raaac.pdf">Reasoning about Action and Cooperation</a> \r\nProceedings of the fifth international joint conference on Autonomous agents and multiagent systems (AAMAS), \r\npages 185 - 192</p>\r\n<p>\r\nLeonardo Lesmo, Livio Robaldo, Jelle Gerbrandy (2006) <a href="/media/science/papers/qidts.pdf">Quantifiers in Dependency Tree Semantics</a>, Proceedings of  <a href="http://www.cs.man.ac.uk/~ipratt/ICoS-5/">Inference in Computational Semantics (ICOS-05)</a></p>\r\n<p>&nbsp;</p>\r\n<p>\r\nJelle Gerbrandy (2005) <a href="/media/science/papers/Esslli05Gerbrandy.pdf">Communication Strategies in Games</a>, presented at the <a href="http://www.irit.fr/~Andreas.Herzig/Esslli05/">workshop Belief revision and dynamic logic</a> of the <a href="/media/science/papers/http://www.macs.hw.ac.uk/esslli05/">European Summer School of Logic, Language and Information</a> \r\n<!-- (on how to `plug in' theories of dynamic epistemic semantics into the standard model of game theory to obtain a \r\ntheory of communication in games)\r\n--></p>\r\n<p>\r\nJelle Gerbrandy (2005) <a href="/media/science/papers/bisimulation_10page.pdf">Epistemic Equivalence and Bisimulation</a> \r\n<!-- \r\n(on whether the `accepted view' that bisimilar Kripke models can be considered equivalent makes sense for epistemic semantics)\r\n--></p>\r\n<p>\r\nJelle Gerbrandy (1999). <a href="/media/science/papers/del.pdf">Dynamic epistemic logic</a>. In: Lawrence S. Moss,\r\nJonathan Ginzburg, and Maarten de Rijke, editors, "Logic, Language and\r\nComputation: vol.2, pages 67--84." CSLI Publications, Stanford.\r\n<!-- \r\n<br>\r\n(a paper presenting my version of dynamic epistemic logic)\r\n--></p>\r\n<p>\r\n\r\nJelle Gerbrandy and Anne-Marie Mineur (1999) \r\n<a href="http://www.illc.uva.nl/j50/contribs/gerbrandymineur/index.html">Logici, een nieuwe mensensoort.\r\nEen interview met Johan van Benthem</a>, in J. Gerbrandy, M. Marx, M. de Rijke &amp;\r\nY. Venema, eds, "JFAK. Essays dedicated to Johan van Benthem on the\r\noccasion of his 50th birthday', Vossiuspers AUP.</p>\r\n<p>\r\nJelle Gerbrandy and Anne-Marie Mineur (1999) `\r\n<a href="http://www.let.uu.nl/~Anne-Marie.Mineur/personal/Ta/Gabbay.html">I am a logic. Interview with Dov\r\nGabbay</a>', in H. J. Ohlbach &amp; U. Reyle, eds, `Logic Language and Reasoning',\r\nKluwer Academic Publishers.</p>\r\n<p>\r\nJelle Gerbrandy, Maarten Marx, Maarten de Rijke &amp; Yde Venema, eds. (1999)\r\n<a href="http://www.illc.uva.nl/j50/">JFAK. Essays dedicated to Johan van Benthem on the occasion of his 50th\r\nbirthday</a>, Vossiuspers AUP.\r\n<br />\r\n(published as a site and a CD-ROM)</p>\r\n<p>\r\nJelle Gerbrandy (1999) <a href="/media/science/papers/DS-1999-01.text.pdf">Bisimulations on Planet Kripke</a>. Ph. D. Thesis, University\r\nof Amsterdam (ILLC Dissertation series DS-1999-01)\r\n<!-- <br>\r\n(my dissertation is about non-well-founded set theory, epistemic semantics, and dynamic semantics)\r\n--></p>\r\n<p>\r\n\r\nJelle Gerbrandy (1998) Public Announcements and Common Knowledge.\r\nPresented at a workshop on Common Ground and Public Information at the\r\nESSLI X Conference\r\n<!-- <br>\r\n(I am curious to know what this was about; if anyone has a copy...)\r\n--></p>\r\n<p>\r\nJelle Gerbrandy (1998) <a href="/media/science/papers/iies.pdf">Identity in Epistemic Semantics"</a> in: "Proceedings of the\r\nthird Conference on Information Theoretic Approaches to Logic, Language and\r\nComputation."\r\n<!--\r\n<br>\r\n(this a follow-up  on `Questions of Identity'; it is about how playing with the notion of transworld \r\nidentity provides one with a tool to model context-dependence of the meaning of classes of \r\nwh-questions and of {\\em de re} knowledge ascriptions)\r\n--></p>\r\n<p>\r\nJelle Gerbrandy (1998) <a href="/media/science/papers/distributed_knowledge.pdf">Distributed Knowledge</a>\r\n In: Joris Hulstijn and Anton\r\nNijholt, eds. (1998) "Twendial'98: Formal Semantics and Pragmatics of Dialogue,"\r\nTWLT 13, pages 111--124. Universiteit Twente, Enschede.\r\n<!--\r\n<br>\r\n(in this paper some resuls regarding different definitions for distributed knowledge in multi-agent systems \r\nare collected, extended, and discussed)\r\n--></p>\r\n<p>\r\nJelle Gerbrandy <a href="/media/science/papers/qoi.pdf">Questions of Identity</a> (1997) in: P. Dekker et al (eds),\r\nIn the Proceedings of the Eleventh Amsterdam Colloquium, ILLC/University of\r\nAmsterdam.\r\n<!-- <br>\r\n(this is a short paper about how one can use identity relations \r\nbetween objects in possible worlds to model the "ambiguity"  of \r\nquestions (a question may, in different contexts, have different appropriate \r\nanswers)\r\n--></p>\r\n<p>\r\nJelle Gerbrandy and Willem Groeneveld (1997) <a href="/media/science/papers/raic.pdf">Reasoning about Information\r\nChange</a>. Journal of Logic, Language, and Information, 6:147-169. Reprinted in:\r\n"The Philosopher's Annual", Volume XX - 1997</p>\r\n<p>\r\nJelle Gerbrandy (1997) <a href="/media/science/papers/babb.pdf"> Bisimulation and Bounded Bisimulation</a> ILLC Research\r\nReport LP--1997--05.\r\n<!-- <br>\r\nBisimulation and Bounded Bisimulation </i> is a collection of rather \r\ntechnical results about bisimulation (which is relation between Kripke \r\nmodels) and approaches to bisimulation, and its relationship with models \r\nfor epistemic logic that use non-well-founded set-theory, and  with \r\nknowledge structures.\r\n--></p>\r\n<p>\r\nJelle Gerbrandy (1997) <a href="/media/science/papers/ccg.pdf"> Changing the Common Ground</a> In: Anton Benz and\r\nGerhard Jäger, eds. (1997) "Proceedings of the Munich Workshop on Formal\r\nSemantics and Pragmatics of Dialogue", pages 40--58. CIS, München.\r\n></p>\r\n<p>\r\n<span style="text-align: right;"><em>last updated on june 30, 2007</em> \r\n\r\n</span></p>\r\n		Publications				\N
26	Jelle Gerbrandy		jelle-gerbrandy	./jelle-square.jpg	<a href="/me">about me</a>			Jelle Gerbrandy		<a href="/me">about me</a>		105
31	Jelle Gerbrandy	<p>\r\nI studied philosophy, logic and mathematics at the Institute of Logic, Language and Computation at the University Amsterdam, and have a <b>Ph.D. in Logic</b>.\r\nI also worked at the as a <b>researcher</b> at various academic institutions, and taught several courses.\r\n<p>\r\nAs a <b>software developer</b>, I have more than 10 years experience working for a <a href="http://www.gerbrandy.com/#portfolio">varied set of clients and projects</a>. I have experience with all layers of the "full stack" of web development, from system administration (in Linux), database development (in mySQL, postgres, couchdb, sqlite, etc), web server frameworks in Python (pyramid, zope, plone, Django) and front-end development. \r\n<p>\r\nAs a <b>project manager and ICT architect</b>, I have managed small development teams, and know the value of test-driven development and continuous integration. I also know how to analyze data, how to write specifications, and how to write a plan to get financing.\r\n<p>\r\nAt the moment, I am <b>interested</b> in boxing, blockchain technology and making a good mapo tofu.\r\n<p>\r\nThe expectations for a CV in academia are different than those in ICT. So there are two: <a href="/media/science/cv.pdf">a curriculum that lists my academic achievements</a> and <a href="/media/cv-ict.pdf">one that lists my ICT experience</a>.\r\n</p>	me	./DSCN0176.JPG		<p>\r\nI studied philosophy, logic and mathematics at the Institute of Logic, Language and Computation at the University Amsterdam, and have a <b>Ph.D. in Logic</b>.\r\nI also worked at the as a <b>researcher</b> at various academic institutions, and taught several courses.\r\n<p>\r\nAs a <b>software developer</b>, I have more than 10 years experience working for a <a href="http://www.gerbrandy.com/#portfolio">varied set of clients and projects</a>. I have experience with all layers of the "full stack" of web development, from system administration (in Linux), database development (in mySQL, postgres, couchdb, sqlite, etc), web server frameworks in Python (pyramid, zope, plone, Django) and front-end development. \r\n<p>\r\nAs a <b>project manager and ICT architect</b>, I have managed small development teams, and know the value of test-driven development and continuous integration. I also know how to analyze data, how to write specifications, and how to write a plan to get financing.\r\n<p>\r\nAt the moment, I am <b>interested</b> in boxing, blockchain technology and making a good mapo tofu.\r\n<p>\r\nThe expectations for a CV in academia are different than those in ICT. So there are two: <a href="/media/science/cv.pdf">a curriculum that lists my academic achievements</a> and <a href="/media/cv-ict.pdf">one that lists my ICT experience</a>.\r\n</p>		Jelle Gerbrandy				\N
32	google35d94a3383fc3faf.html	google-site-verification: google35d94a3383fc3faf.html	google35d94a3383fc3faf.html			google-site-verification: google35d94a3383fc3faf.html	google-site-verification: google35d94a3383fc3faf.html	google35d94a3383fc3faf.html				\N
\.


--
-- Name: gerbrandy_page_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gerbrandy
--

SELECT pg_catalog.setval('gerbrandy_page_id_seq', 32, true);


--
-- Data for Name: gerbrandy_page_tags; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY gerbrandy_page_tags (id, page_id, tag_id) FROM stdin;
82	1	1
88	6	1
92	11	1
97	19	3
99	21	3
106	22	3
36	10	1
46	15	1
115	27	3
116	8	1
117	24	3
124	12	1
125	13	1
127	25	3
140	28	4
148	20	3
153	17	1
154	7	1
157	16	1
164	29	4
178	26	3
179	31	4
\.


--
-- Name: gerbrandy_page_tags_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gerbrandy
--

SELECT pg_catalog.setval('gerbrandy_page_tags_id_seq', 179, true);


--
-- Data for Name: gerbrandy_tag; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY gerbrandy_tag (id, name) FROM stdin;
1	portfolio
3	partner
4	personal
\.


--
-- Name: gerbrandy_tag_id_seq; Type: SEQUENCE SET; Schema: public; Owner: gerbrandy
--

SELECT pg_catalog.setval('gerbrandy_tag_id_seq', 4, true);


--
-- Data for Name: thumbnail_kvstore; Type: TABLE DATA; Schema: public; Owner: gerbrandy
--

COPY thumbnail_kvstore (key, value) FROM stdin;
sorl-thumbnail||image||fa81ad72cf008a4dd57c58bf39d954c5	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./Treasures_from_the_the_17th_and_18th_VOC_archive____Sejarah_Nusantara.png", "size": [1899, 962]}
sorl-thumbnail||image||07d1bd066835db4b00bde83c4e941132	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/5d/3e/5d3e23801b65535d00fdba096596b8e5.jpg", "size": [720, 365]}
sorl-thumbnail||thumbnails||fa81ad72cf008a4dd57c58bf39d954c5	["07d1bd066835db4b00bde83c4e941132"]
sorl-thumbnail||image||3e6c38995c71b53d591fec5aef9b7d1f	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./Het_Biografisch_Woordenboek_Gelderland_1275151008856_8eG3nch.png", "size": [824, 799]}
sorl-thumbnail||image||7d16efb474cf56920000b8a043908321	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/28/8c/288c1cfe9af27318f0fda37420a851af.jpg", "size": [720, 698]}
sorl-thumbnail||thumbnails||3e6c38995c71b53d591fec5aef9b7d1f	["7d16efb474cf56920000b8a043908321"]
sorl-thumbnail||image||b5a9aaf47fd21e46b87f03c80fa44bd3	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./Het_Biografisch_Portaal_van_Nederland_1269807021252.png", "size": [1081, 765]}
sorl-thumbnail||image||6422af42d529fce6b5c0785d54ece945	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/43/71/43716b78e3d63e6f469a1291a544e092.jpg", "size": [720, 510]}
sorl-thumbnail||thumbnails||b5a9aaf47fd21e46b87f03c80fa44bd3	["6422af42d529fce6b5c0785d54ece945"]
sorl-thumbnail||image||81d74a4171b8fa24ff5a5538eb1206b5	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./Asp__ASP_Piemonte_1275167463232.png", "size": [853, 690]}
sorl-thumbnail||image||3e7627025b8d076dc65f0bab3834b7c2	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/03/62/0362981f975ff81ceed565fdc19c2782.jpg", "size": [719, 582]}
sorl-thumbnail||thumbnails||81d74a4171b8fa24ff5a5538eb1206b5	["3e7627025b8d076dc65f0bab3834b7c2"]
sorl-thumbnail||image||4e74a102560fb9d6918799c18748a4b0	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./configurator_RLQEZ5Y.png", "size": [752, 888]}
sorl-thumbnail||image||f3e0d6b6ffe17b407086b6b7803d22c0	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/87/99/87996616443ec36b974801df2141fc11.jpg", "size": [360, 260]}
sorl-thumbnail||thumbnails||4e74a102560fb9d6918799c18748a4b0	["f3e0d6b6ffe17b407086b6b7803d22c0"]
sorl-thumbnail||image||dd263f9c032c984438bb5876f569c3ad	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./iltuosito.png", "size": [1243, 1402]}
sorl-thumbnail||image||9a81ad3bb17991871aa70dfb2b94512f	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/49/8d/498d49417f7f34e7682a865a909134db.jpg", "size": [360, 260]}
sorl-thumbnail||thumbnails||dd263f9c032c984438bb5876f569c3ad	["9a81ad3bb17991871aa70dfb2b94512f"]
sorl-thumbnail||image||bde48742ac9560fe5bc6ad6b4311f482	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/16/5e/165e927e45e64ecc5d43b9137fc3ea4a.jpg", "size": [360, 260]}
sorl-thumbnail||image||f0d113021e99b393af34796d1bd93586	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./EAD__DASA_ATCHA_Repository_0.9_documentation.png", "size": [1232, 772]}
sorl-thumbnail||image||685c1e34c9f58a7d46b9e106bccfe04d	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/0a/fc/0afcc886599ebcb3210e5530668be2ae.jpg", "size": [360, 260]}
sorl-thumbnail||thumbnails||f0d113021e99b393af34796d1bd93586	["685c1e34c9f58a7d46b9e106bccfe04d"]
sorl-thumbnail||image||2c339781587aadee62c9b964f87ce20e	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./Onderzoeksgids_Oorlogsgetroffenen_WO2_-_1269806955132.png", "size": [983, 620]}
sorl-thumbnail||image||653eb44a7898477ea9322b2675b6785e	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/06/80/06807469025168cfa9d5b31cf839aa08.jpg", "size": [360, 260]}
sorl-thumbnail||thumbnails||2c339781587aadee62c9b964f87ce20e	["653eb44a7898477ea9322b2675b6785e"]
sorl-thumbnail||image||66d7b2364d2d230adbd787970ce399ab	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./Dagboek_van_Willem_de_Clercq_1811-1830_1281344476324.png", "size": [1210, 760]}
sorl-thumbnail||image||13625ee2042db7e70e22c35d8ab4a5d8	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/8d/52/8d52e4e99ae9324ded31a5446a202380.jpg", "size": [360, 260]}
sorl-thumbnail||thumbnails||66d7b2364d2d230adbd787970ce399ab	["13625ee2042db7e70e22c35d8ab4a5d8"]
sorl-thumbnail||image||f54cc2640fb23b441fd05001a04c84df	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/a2/14/a214abba3fe4a7f4181adc25d496779d.jpg", "size": [360, 260]}
sorl-thumbnail||image||d111ab7f1b10969447167bcff6dc9f8c	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/e4/99/e499799e8513e77c7f1de65cec3733fe.jpg", "size": [360, 260]}
sorl-thumbnail||image||6d62a81476dc5f289bcc2e0b47edf62d	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/48/0b/480bd8bfb8f18dfbc16582331e6037ae.jpg", "size": [360, 260]}
sorl-thumbnail||image||ba06ec2aa8355e8b433c0da1be3bc3bc	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./Vergelijkendoverzichtmeerdereposten_1274703935664.png", "size": [1009, 617]}
sorl-thumbnail||image||2307d5c0a7331e4727cfd20722ca8686	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/95/ed/95ed128c9d3bb8b688ab40b2d1cd4a09.jpg", "size": [360, 260]}
sorl-thumbnail||thumbnails||ba06ec2aa8355e8b433c0da1be3bc3bc	["2307d5c0a7331e4727cfd20722ca8686"]
sorl-thumbnail||image||9903ffe7722a8b356eca8a0a73a9e564	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./andrea.jpg", "size": [180, 180]}
sorl-thumbnail||image||f280f54d56a193dadd9930c77ca602ba	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/89/7f/897fba164f572494ef1f66580738c371.png", "size": [200, 200]}
sorl-thumbnail||thumbnails||9903ffe7722a8b356eca8a0a73a9e564	["f280f54d56a193dadd9930c77ca602ba"]
sorl-thumbnail||image||b2d332dd0bb329527bc08563ad3f76ad	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./silvio.jpg", "size": [1920, 1200]}
sorl-thumbnail||image||a89bc0d35d947b48ef4390421fd5ec5b	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/4f/29/4f294d25aceb69749333fc9a0c0a5119.png", "size": [200, 200]}
sorl-thumbnail||thumbnails||b2d332dd0bb329527bc08563ad3f76ad	["a89bc0d35d947b48ef4390421fd5ec5b"]
sorl-thumbnail||image||f21ce309dad63b2e932fda884254d819	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./apunto_logo.png", "size": [119, 119]}
sorl-thumbnail||image||0e6f69220a1c5781127830c7feb9701f	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/94/a6/94a6c2975479003f5a3c41881595bde8.png", "size": [200, 200]}
sorl-thumbnail||thumbnails||f21ce309dad63b2e932fda884254d819	["0e6f69220a1c5781127830c7feb9701f"]
sorl-thumbnail||image||5c47a3b3fdb2f01a94197e2285e4995c	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./giampaolo.jpg", "size": [160, 160]}
sorl-thumbnail||image||1ba5e8babc47455eb6935ad85a89cebd	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/81/39/813909587b9316ca1cb3b75f6c7c87de.png", "size": [200, 200]}
sorl-thumbnail||thumbnails||5c47a3b3fdb2f01a94197e2285e4995c	["1ba5e8babc47455eb6935ad85a89cebd"]
sorl-thumbnail||image||cc080558b7742ad74747786d89731cde	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./jelle-square.jpg", "size": [3360, 3360]}
sorl-thumbnail||image||095d83610604f7adec3adfad6a712cb0	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/0d/eb/0debd8fa9b4067efeb8478e6a74caac0.png", "size": [200, 200]}
sorl-thumbnail||thumbnails||cc080558b7742ad74747786d89731cde	["095d83610604f7adec3adfad6a712cb0"]
sorl-thumbnail||image||d4ddd096e8c5a36531a5f95b981bc903	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./superman.jpg", "size": [225, 225]}
sorl-thumbnail||image||2f26e8992c942d93ae3d61f90e0d56db	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/20/ef/20ef6c9a1e22cc474f48f8e906431f50.png", "size": [200, 200]}
sorl-thumbnail||thumbnails||d4ddd096e8c5a36531a5f95b981bc903	["2f26e8992c942d93ae3d61f90e0d56db"]
sorl-thumbnail||image||154e226e63c48e4eff4b4c191a0ac9f7	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./mauro.jpg", "size": [225, 225]}
sorl-thumbnail||image||7e67d72f0036b6393fda30acf83a4ae4	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/c0/3c/c03c1c9d6cf1cf0e0b7f2c1bfa27b67d.png", "size": [200, 200]}
sorl-thumbnail||thumbnails||154e226e63c48e4eff4b4c191a0ac9f7	["7e67d72f0036b6393fda30acf83a4ae4"]
sorl-thumbnail||image||f5a070a60fe0222323623f6c65d83b68	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./office-interior-square.jpg", "size": [464, 463]}
sorl-thumbnail||image||66b0b8c1db1352620dda543b9ef462db	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/be/a5/bea5ac5199ac36e11f5a500f07fe98b1.png", "size": [200, 200]}
sorl-thumbnail||thumbnails||f5a070a60fe0222323623f6c65d83b68	["66b0b8c1db1352620dda543b9ef462db"]
sorl-thumbnail||image||fa2b546539f603ffac77ac12a584e371	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/85/06/85069821c92efb0ecbdb42347305fd17.jpg", "size": [720, 850]}
sorl-thumbnail||image||2733ab23bfca2e20333358772ac15530	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/34/f6/34f604a55f6d8f26c21b976fabd1e535.jpg", "size": [720, 451]}
sorl-thumbnail||image||f73c86240728f80f621d4037c7935041	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/10/cb/10cb2d1015664673435b1abffe19f252.jpg", "size": [720, 440]}
sorl-thumbnail||image||fafe9d50f43075a009c5f543ca4b5eb6	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/2c/ce/2cce16e986245d87b76896c5eb474f9d.jpg", "size": [720, 454]}
sorl-thumbnail||image||87fb7c52f6edf3fa2cda35f22cc7d424	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/50/35/5035068979182c120025c8d50e3cc4c5.jpg", "size": [720, 812]}
sorl-thumbnail||image||79494811466d4666abf3dba3dd48890f	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/37/bd/37bd1a82cfae6c5dba479d11ebf2aad0.jpg", "size": [720, 452]}
sorl-thumbnail||image||8d0cd2d2479c97a920f061c01116755d	{"storage": "django.core.files.storage.FileSystemStorage", "name": "./DSCN0176.JPG", "size": [4608, 3456]}
sorl-thumbnail||image||12607c0adfd50d6881e7502bcb8830c1	{"storage": "django.core.files.storage.FileSystemStorage", "name": "cache/7c/49/7c4977e9bf3b357ab4bd20ab01dd5712.jpg", "size": [720, 540]}
sorl-thumbnail||thumbnails||8d0cd2d2479c97a920f061c01116755d	["12607c0adfd50d6881e7502bcb8830c1"]
\.


--
-- Name: auth_group_name_key; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY auth_group
    ADD CONSTRAINT auth_group_name_key UNIQUE (name);


--
-- Name: auth_group_permissions_group_id_permission_id_key; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_permission_id_key UNIQUE (group_id, permission_id);


--
-- Name: auth_group_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_pkey PRIMARY KEY (id);


--
-- Name: auth_group_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY auth_group
    ADD CONSTRAINT auth_group_pkey PRIMARY KEY (id);


--
-- Name: auth_permission_content_type_id_codename_key; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_codename_key UNIQUE (content_type_id, codename);


--
-- Name: auth_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY auth_permission
    ADD CONSTRAINT auth_permission_pkey PRIMARY KEY (id);


--
-- Name: auth_user_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY auth_user_groups
    ADD CONSTRAINT auth_user_groups_pkey PRIMARY KEY (id);


--
-- Name: auth_user_groups_user_id_group_id_key; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY auth_user_groups
    ADD CONSTRAINT auth_user_groups_user_id_group_id_key UNIQUE (user_id, group_id);


--
-- Name: auth_user_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY auth_user
    ADD CONSTRAINT auth_user_pkey PRIMARY KEY (id);


--
-- Name: auth_user_user_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_pkey PRIMARY KEY (id);


--
-- Name: auth_user_user_permissions_user_id_permission_id_key; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_user_id_permission_id_key UNIQUE (user_id, permission_id);


--
-- Name: auth_user_username_key; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY auth_user
    ADD CONSTRAINT auth_user_username_key UNIQUE (username);


--
-- Name: django_admin_log_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY django_admin_log
    ADD CONSTRAINT django_admin_log_pkey PRIMARY KEY (id);


--
-- Name: django_content_type_app_label_45f3b1d93ec8c61c_uniq; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY django_content_type
    ADD CONSTRAINT django_content_type_app_label_45f3b1d93ec8c61c_uniq UNIQUE (app_label, model);


--
-- Name: django_content_type_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY django_content_type
    ADD CONSTRAINT django_content_type_pkey PRIMARY KEY (id);


--
-- Name: django_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY django_migrations
    ADD CONSTRAINT django_migrations_pkey PRIMARY KEY (id);


--
-- Name: django_session_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY django_session
    ADD CONSTRAINT django_session_pkey PRIMARY KEY (session_key);


--
-- Name: gerbrandy_page_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY gerbrandy_page
    ADD CONSTRAINT gerbrandy_page_pkey PRIMARY KEY (id);


--
-- Name: gerbrandy_page_tags_page_id_tag_id_key; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY gerbrandy_page_tags
    ADD CONSTRAINT gerbrandy_page_tags_page_id_tag_id_key UNIQUE (page_id, tag_id);


--
-- Name: gerbrandy_page_tags_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY gerbrandy_page_tags
    ADD CONSTRAINT gerbrandy_page_tags_pkey PRIMARY KEY (id);


--
-- Name: gerbrandy_tag_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY gerbrandy_tag
    ADD CONSTRAINT gerbrandy_tag_pkey PRIMARY KEY (id);


--
-- Name: thumbnail_kvstore_pkey; Type: CONSTRAINT; Schema: public; Owner: gerbrandy; Tablespace:
--

ALTER TABLE ONLY thumbnail_kvstore
    ADD CONSTRAINT thumbnail_kvstore_pkey PRIMARY KEY (key);


--
-- Name: auth_group_name_253ae2a6331666e8_like; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX auth_group_name_253ae2a6331666e8_like ON auth_group USING btree (name varchar_pattern_ops);


--
-- Name: auth_group_permissions_0e939a4f; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX auth_group_permissions_0e939a4f ON auth_group_permissions USING btree (group_id);


--
-- Name: auth_group_permissions_8373b171; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX auth_group_permissions_8373b171 ON auth_group_permissions USING btree (permission_id);


--
-- Name: auth_permission_417f1b1c; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX auth_permission_417f1b1c ON auth_permission USING btree (content_type_id);


--
-- Name: auth_user_groups_0e939a4f; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX auth_user_groups_0e939a4f ON auth_user_groups USING btree (group_id);


--
-- Name: auth_user_groups_e8701ad4; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX auth_user_groups_e8701ad4 ON auth_user_groups USING btree (user_id);


--
-- Name: auth_user_user_permissions_8373b171; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX auth_user_user_permissions_8373b171 ON auth_user_user_permissions USING btree (permission_id);


--
-- Name: auth_user_user_permissions_e8701ad4; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX auth_user_user_permissions_e8701ad4 ON auth_user_user_permissions USING btree (user_id);


--
-- Name: auth_user_username_51b3b110094b8aae_like; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX auth_user_username_51b3b110094b8aae_like ON auth_user USING btree (username varchar_pattern_ops);


--
-- Name: django_admin_log_417f1b1c; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX django_admin_log_417f1b1c ON django_admin_log USING btree (content_type_id);


--
-- Name: django_admin_log_e8701ad4; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX django_admin_log_e8701ad4 ON django_admin_log USING btree (user_id);


--
-- Name: django_session_de54fa62; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX django_session_de54fa62 ON django_session USING btree (expire_date);


--
-- Name: django_session_session_key_461cfeaa630ca218_like; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX django_session_session_key_461cfeaa630ca218_like ON django_session USING btree (session_key varchar_pattern_ops);


--
-- Name: gerbrandy_page_tags_1a63c800; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX gerbrandy_page_tags_1a63c800 ON gerbrandy_page_tags USING btree (page_id);


--
-- Name: gerbrandy_page_tags_76f094bc; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX gerbrandy_page_tags_76f094bc ON gerbrandy_page_tags USING btree (tag_id);


--
-- Name: thumbnail_kvstore_key_like; Type: INDEX; Schema: public; Owner: gerbrandy; Tablespace:
--

CREATE INDEX thumbnail_kvstore_key_like ON thumbnail_kvstore USING btree (key varchar_pattern_ops);


--
-- Name: auth_content_type_id_508cf46651277a81_fk_django_content_type_id; Type: FK CONSTRAINT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_permission
    ADD CONSTRAINT auth_content_type_id_508cf46651277a81_fk_django_content_type_id FOREIGN KEY (content_type_id) REFERENCES django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permissio_group_id_689710a9a73b7457_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_group_permissions
    ADD CONSTRAINT auth_group_permissio_group_id_689710a9a73b7457_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permission_id_1f49ccbbdc69d2fc_fk_auth_permission_id; Type: FK CONSTRAINT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_group_permissions
    ADD CONSTRAINT auth_group_permission_id_1f49ccbbdc69d2fc_fk_auth_permission_id FOREIGN KEY (permission_id) REFERENCES auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user__permission_id_384b62483d7071f0_fk_auth_permission_id; Type: FK CONSTRAINT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_user_user_permissions
    ADD CONSTRAINT auth_user__permission_id_384b62483d7071f0_fk_auth_permission_id FOREIGN KEY (permission_id) REFERENCES auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_groups_group_id_33ac548dcf5f8e37_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_user_groups
    ADD CONSTRAINT auth_user_groups_group_id_33ac548dcf5f8e37_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_groups_user_id_4b5ed4ffdb8fd9b0_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_user_groups
    ADD CONSTRAINT auth_user_groups_user_id_4b5ed4ffdb8fd9b0_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_user_permiss_user_id_7f0938558328534a_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permiss_user_id_7f0938558328534a_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: djan_content_type_id_697914295151027a_fk_django_content_type_id; Type: FK CONSTRAINT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY django_admin_log
    ADD CONSTRAINT djan_content_type_id_697914295151027a_fk_django_content_type_id FOREIGN KEY (content_type_id) REFERENCES django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log_user_id_52fdd58701c5f563_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY django_admin_log
    ADD CONSTRAINT django_admin_log_user_id_52fdd58701c5f563_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: gerbrandy_page_ta_page_id_72e4cc01004ed094_fk_gerbrandy_page_id; Type: FK CONSTRAINT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY gerbrandy_page_tags
    ADD CONSTRAINT gerbrandy_page_ta_page_id_72e4cc01004ed094_fk_gerbrandy_page_id FOREIGN KEY (page_id) REFERENCES gerbrandy_page(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: gerbrandy_page_tags_tag_id_25cba62cdb90fcea_fk_gerbrandy_tag_id; Type: FK CONSTRAINT; Schema: public; Owner: gerbrandy
--

ALTER TABLE ONLY gerbrandy_page_tags
    ADD CONSTRAINT gerbrandy_page_tags_tag_id_25cba62cdb90fcea_fk_gerbrandy_tag_id FOREIGN KEY (tag_id) REFERENCES gerbrandy_tag(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON SCHEMA public FROM postgres;
GRANT ALL ON SCHEMA public TO postgres;
GRANT ALL ON SCHEMA public TO PUBLIC;


--
-- PostgreSQL database dump complete
--
