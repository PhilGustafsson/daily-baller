--
-- PostgreSQL database dump
--

-- Dumped from database version 16.8 (Ubuntu 16.8-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.8 (Ubuntu 16.8-0ubuntu0.24.04.1)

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
-- Name: clubs; Type: TABLE; Schema: public; Owner: emil
--

CREATE TABLE public.clubs (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    image_url character varying(255) NOT NULL,
    league_id integer NOT NULL
);


ALTER TABLE public.clubs OWNER TO emil;

--
-- Name: clubs_id_seq; Type: SEQUENCE; Schema: public; Owner: emil
--

ALTER TABLE public.clubs ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.clubs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: daily_players; Type: TABLE; Schema: public; Owner: emil
--

CREATE TABLE public.daily_players (
    id integer NOT NULL,
    date date NOT NULL,
    player_id integer NOT NULL
);


ALTER TABLE public.daily_players OWNER TO emil;

--
-- Name: daily_players_id_seq; Type: SEQUENCE; Schema: public; Owner: emil
--

ALTER TABLE public.daily_players ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.daily_players_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: leagues; Type: TABLE; Schema: public; Owner: emil
--

CREATE TABLE public.leagues (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    image_url character varying(255) NOT NULL
);


ALTER TABLE public.leagues OWNER TO emil;

--
-- Name: leagues_id_seq; Type: SEQUENCE; Schema: public; Owner: emil
--

ALTER TABLE public.leagues ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.leagues_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: players; Type: TABLE; Schema: public; Owner: emil
--

CREATE TABLE public.players (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    birth_date date NOT NULL,
    length smallint NOT NULL,
    nationality character varying(255) NOT NULL,
    total_goals integer NOT NULL,
    market_value integer,
    primary_position character varying(255) NOT NULL,
    image_url character varying(255) NOT NULL
);


ALTER TABLE public.players OWNER TO emil;

--
-- Name: players_id_seq; Type: SEQUENCE; Schema: public; Owner: emil
--

ALTER TABLE public.players ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.players_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: players_to_clubs; Type: TABLE; Schema: public; Owner: emil
--

CREATE TABLE public.players_to_clubs (
    player_id integer NOT NULL,
    club_id integer NOT NULL
);


ALTER TABLE public.players_to_clubs OWNER TO emil;

--
-- Name: players_to_trophies; Type: TABLE; Schema: public; Owner: emil
--

CREATE TABLE public.players_to_trophies (
    player_id integer NOT NULL,
    trophy_id integer NOT NULL
);


ALTER TABLE public.players_to_trophies OWNER TO emil;

--
-- Name: trophies; Type: TABLE; Schema: public; Owner: emil
--

CREATE TABLE public.trophies (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    image_url character varying(255) NOT NULL
);


ALTER TABLE public.trophies OWNER TO emil;

--
-- Name: trophies_id_seq; Type: SEQUENCE; Schema: public; Owner: emil
--

ALTER TABLE public.trophies ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.trophies_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: clubs; Type: TABLE DATA; Schema: public; Owner: emil
--

COPY public.clubs (id, name, image_url, league_id) FROM stdin;
1	Liverpool	https://images.fotmob.com/image_resources/logo/teamlogo/8650_small.png	1
2	Arsenal	https://images.fotmob.com/image_resources/logo/teamlogo/9825_small.png	1
3	Nottingham Forest	https://images.fotmob.com/image_resources/logo/teamlogo/10203_small.png	1
4	Newcastle United	https://images.fotmob.com/image_resources/logo/teamlogo/10261_small.png	1
5	Manchester City	https://images.fotmob.com/image_resources/logo/teamlogo/8456_small.png	1
6	Chelsea	https://images.fotmob.com/image_resources/logo/teamlogo/8455_small.png	1
7	Aston Villa	https://images.fotmob.com/image_resources/logo/teamlogo/10252_small.png	1
8	Fulham	https://images.fotmob.com/image_resources/logo/teamlogo/9879_small.png	1
9	Brighton & Hove Albion	https://images.fotmob.com/image_resources/logo/teamlogo/10204_small.png	1
10	AFC Bournemouth	https://images.fotmob.com/image_resources/logo/teamlogo/8678_small.png	1
11	Brentford	https://images.fotmob.com/image_resources/logo/teamlogo/9937_small.png	1
12	Crystal Palace	https://images.fotmob.com/image_resources/logo/teamlogo/9826_small.png	1
13	Everton	https://images.fotmob.com/image_resources/logo/teamlogo/8668_small.png	1
14	Manchester United	https://images.fotmob.com/image_resources/logo/teamlogo/10260_small.png	1
15	Tottenham Hotspur	https://images.fotmob.com/image_resources/logo/teamlogo/8586_small.png	1
16	Wolverhampton Wanderers	https://images.fotmob.com/image_resources/logo/teamlogo/8602_small.png	1
17	West Ham United	https://images.fotmob.com/image_resources/logo/teamlogo/8654_small.png	1
18	Ipswich Town	https://images.fotmob.com/image_resources/logo/teamlogo/9902_small.png	1
19	Leicester City	https://images.fotmob.com/image_resources/logo/teamlogo/8197_small.png	1
20	Southampton	https://images.fotmob.com/image_resources/logo/teamlogo/8466_small.png	1
21	Barcelona	https://images.fotmob.com/image_resources/logo/teamlogo/8634_small.png	2
22	Real Madrid	https://images.fotmob.com/image_resources/logo/teamlogo/8633_small.png	2
23	Atletico Madrid	https://images.fotmob.com/image_resources/logo/teamlogo/9906_small.png	2
24	Athletic Club	https://images.fotmob.com/image_resources/logo/teamlogo/8315_small.png	2
25	Villarreal	https://images.fotmob.com/image_resources/logo/teamlogo/10205_small.png	2
26	Real Betis	https://images.fotmob.com/image_resources/logo/teamlogo/8603_small.png	2
27	Celta Vigo	https://images.fotmob.com/image_resources/logo/teamlogo/9910_small.png	2
28	Mallorca	https://images.fotmob.com/image_resources/logo/teamlogo/8661_small.png	2
29	Real Sociedad	https://images.fotmob.com/image_resources/logo/teamlogo/8560_small.png	2
30	Rayo Vallecano	https://images.fotmob.com/image_resources/logo/teamlogo/8370_small.png	2
31	Getafe	https://images.fotmob.com/image_resources/logo/teamlogo/8305_small.png	2
32	Osasuna	https://images.fotmob.com/image_resources/logo/teamlogo/8371_small.png	2
33	Valencia	https://images.fotmob.com/image_resources/logo/teamlogo/10267_small.png	2
34	Sevilla	https://images.fotmob.com/image_resources/logo/teamlogo/8302_small.png	2
35	Espanyol	https://images.fotmob.com/image_resources/logo/teamlogo/8558_small.png	2
36	Girona	https://images.fotmob.com/image_resources/logo/teamlogo/7732_small.png	2
37	Deportivo Alaves	https://images.fotmob.com/image_resources/logo/teamlogo/9866_small.png	2
38	Las Palmas	https://images.fotmob.com/image_resources/logo/teamlogo/8306_small.png	2
39	Leganes	https://images.fotmob.com/image_resources/logo/teamlogo/7854_small.png	2
40	Real Valladolid	https://images.fotmob.com/image_resources/logo/teamlogo/10281_small.png	2
41	Bayern München	https://images.fotmob.com/image_resources/logo/teamlogo/9823_small.png	3
42	Bayer Leverkusen	https://images.fotmob.com/image_resources/logo/teamlogo/8178_small.png	3
43	Eintracht Frankfurt	https://images.fotmob.com/image_resources/logo/teamlogo/9810_small.png	3
44	RB Leipzig	https://images.fotmob.com/image_resources/logo/teamlogo/178475_small.png	3
45	Mainz 05	https://images.fotmob.com/image_resources/logo/teamlogo/9905_small.png	3
46	Freiburg	https://images.fotmob.com/image_resources/logo/teamlogo/8358_small.png	3
47	Borussia Mönchengladbach	https://images.fotmob.com/image_resources/logo/teamlogo/9788_small.png	3
48	Borussia Dortmund	https://images.fotmob.com/image_resources/logo/teamlogo/9789_small.png	3
49	Werder Bremen	https://images.fotmob.com/image_resources/logo/teamlogo/8697_small.png	3
50	Augsburg	https://images.fotmob.com/image_resources/logo/teamlogo/8406_small.png	3
51	VfB Stuttgart	https://images.fotmob.com/image_resources/logo/teamlogo/10269_small.png	3
52	Wolfsburg	https://images.fotmob.com/image_resources/logo/teamlogo/8721_small.png	3
53	Union Berlin	https://images.fotmob.com/image_resources/logo/teamlogo/8149_small.png	3
54	Hoffenheim	https://images.fotmob.com/image_resources/logo/teamlogo/8226_small.png	3
55	St. Pauli	https://images.fotmob.com/image_resources/logo/teamlogo/8152_small.png	3
56	FC Heidenheim	https://images.fotmob.com/image_resources/logo/teamlogo/94937_small.png	3
57	Bochum	https://images.fotmob.com/image_resources/logo/teamlogo/9911_small.png	3
58	Holstein Kiel	https://images.fotmob.com/image_resources/logo/teamlogo/8150_small.png	3
59	Paris Saint-Germain	https://images.fotmob.com/image_resources/logo/teamlogo/9847_small.png	4
60	Monaco	https://images.fotmob.com/image_resources/logo/teamlogo/9829_small.png	4
61	Marseille	https://images.fotmob.com/image_resources/logo/teamlogo/8592_small.png	4
62	Lyon	https://images.fotmob.com/image_resources/logo/teamlogo/9748_small.png	4
63	Lille	https://images.fotmob.com/image_resources/logo/teamlogo/8639_small.png	4
64	Strasbourg	https://images.fotmob.com/image_resources/logo/teamlogo/9848_small.png	4
65	Nice	https://images.fotmob.com/image_resources/logo/teamlogo/9831_small.png	4
66	Brest	https://images.fotmob.com/image_resources/logo/teamlogo/8521_small.png	4
67	Lens	https://images.fotmob.com/image_resources/logo/teamlogo/8588_small.png	4
68	Auxerre	https://images.fotmob.com/image_resources/logo/teamlogo/8583_small.png	4
69	Rennes	https://images.fotmob.com/image_resources/logo/teamlogo/9851_small.png	4
70	Toulouse	https://images.fotmob.com/image_resources/logo/teamlogo/9941_small.png	4
71	Nantes	https://images.fotmob.com/image_resources/logo/teamlogo/9830_small.png	4
72	Angers	https://images.fotmob.com/image_resources/logo/teamlogo/8121_small.png	4
73	Reims	https://images.fotmob.com/image_resources/logo/teamlogo/9837_small.png	4
74	Le Havre	https://images.fotmob.com/image_resources/logo/teamlogo/9746_small.png	4
75	Saint-Etienne	https://images.fotmob.com/image_resources/logo/teamlogo/9853_small.png	4
76	Montpellier	https://images.fotmob.com/image_resources/logo/teamlogo/10249_small.png	4
77	Inter	https://images.fotmob.com/image_resources/logo/teamlogo/8636_small.png	5
78	Napoli	https://images.fotmob.com/image_resources/logo/teamlogo/9875_small.png	5
79	Atalanta	https://images.fotmob.com/image_resources/logo/teamlogo/8524_small.png	5
80	Juventus	https://images.fotmob.com/image_resources/logo/teamlogo/9885_small.png	5
81	Bologna	https://images.fotmob.com/image_resources/logo/teamlogo/9857_small.png	5
82	Lazio	https://images.fotmob.com/image_resources/logo/teamlogo/8543_small.png	5
83	Roma	https://images.fotmob.com/image_resources/logo/teamlogo/8686_small.png	5
84	Fiorentina	https://images.fotmob.com/image_resources/logo/teamlogo/8535_small.png	5
85	Milan	https://images.fotmob.com/image_resources/logo/teamlogo/8564_small.png	5
86	Torino	https://images.fotmob.com/image_resources/logo/teamlogo/9804_small.png	5
87	Udinese	https://images.fotmob.com/image_resources/logo/teamlogo/8600_small.png	5
88	Genoa	https://images.fotmob.com/image_resources/logo/teamlogo/10233_small.png	5
89	Como	https://images.fotmob.com/image_resources/logo/teamlogo/10171_small.png	5
90	Hellas Verona	https://images.fotmob.com/image_resources/logo/teamlogo/9876_small.png	5
91	Cagliari	https://images.fotmob.com/image_resources/logo/teamlogo/8529_small.png	5
92	Parma	https://images.fotmob.com/image_resources/logo/teamlogo/10167_small.png	5
93	Lecce	https://images.fotmob.com/image_resources/logo/teamlogo/9888_small.png	5
94	Empoli	https://images.fotmob.com/image_resources/logo/teamlogo/8534_small.png	5
95	Venezia	https://images.fotmob.com/image_resources/logo/teamlogo/7881_small.png	5
96	Monza	https://images.fotmob.com/image_resources/logo/teamlogo/6504_small.png	5
\.


--
-- Data for Name: daily_players; Type: TABLE DATA; Schema: public; Owner: emil
--

COPY public.daily_players (id, date, player_id) FROM stdin;
250	2025-05-05	143
251	2025-05-06	1136
252	2025-05-07	378
253	2025-05-08	22
254	2025-05-09	1300
255	2025-05-10	1636
256	2025-05-11	101
257	2025-05-12	38
258	2025-05-13	708
259	2025-05-14	5
260	2025-05-15	578
261	2025-05-16	48
262	2025-05-17	2157
263	2025-05-18	161
264	2025-05-19	2385
265	2025-05-20	186
266	2025-05-21	1120
267	2025-05-22	464
268	2025-05-23	403
269	2025-05-24	207
270	2025-05-25	1683
271	2025-05-26	629
272	2025-05-27	315
273	2025-05-28	2166
274	2025-05-29	1633
275	2025-05-30	1622
276	2025-05-31	563
277	2025-06-01	1117
278	2025-06-02	1145
279	2025-06-03	1630
280	2025-06-04	426
281	2025-06-05	2330
282	2025-06-06	653
283	2025-06-07	600
284	2025-06-08	1
285	2025-06-09	167
286	2025-06-10	583
287	2025-06-11	497
288	2025-06-12	24
289	2025-06-13	260
290	2025-06-14	49
291	2025-06-15	242
292	2025-06-16	123
293	2025-06-17	601
294	2025-06-18	1684
295	2025-06-19	79
296	2025-06-20	1617
297	2025-06-21	605
298	2025-06-22	119
299	2025-06-23	1620
300	2025-06-24	520
301	2025-06-25	2194
302	2025-06-26	130
303	2025-06-27	2341
304	2025-06-28	1133
305	2025-06-29	69
306	2025-06-30	151
307	2025-07-01	43
308	2025-07-02	572
309	2025-07-03	1632
310	2025-07-04	599
311	2025-07-05	2402
312	2025-07-06	35
313	2025-07-07	574
314	2025-07-08	20
315	2025-07-09	1141
316	2025-07-10	603
317	2025-07-11	2176
318	2025-07-12	1113
319	2025-07-13	329
320	2025-07-14	2164
321	2025-07-15	110
322	2025-07-16	129
323	2025-07-17	295
324	2025-07-18	1107
325	2025-07-19	1614
326	2025-07-20	99
327	2025-07-21	399
328	2025-07-22	1720
329	2025-07-23	579
330	2025-07-24	131
331	2025-07-25	72
\.


--
-- Data for Name: leagues; Type: TABLE DATA; Schema: public; Owner: emil
--

COPY public.leagues (id, name, image_url) FROM stdin;
1	Premier League	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/47.png
2	LaLiga	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/87.png
3	Bundesliga	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/54.png
4	Ligue 1	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/53.png
5	Serie A	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/55.png
\.


--
-- Data for Name: players; Type: TABLE DATA; Schema: public; Owner: emil
--

COPY public.players (id, name, birth_date, length, nationality, total_goals, market_value, primary_position, image_url) FROM stdin;
702	Sergi Altimira	2001-08-25	188	ES	3	10000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1310480.png
2008	Yacine Gaya	2004-11-15	184	DZ	1	70000	defender	https://images.fotmob.com/image_resources/playerimages/1466571.png
2503	Pepe Reina	1982-08-31	188	ES	0	650000	Keeper	https://images.fotmob.com/image_resources/playerimages/30660.png
1	Alisson Becker	1992-10-02	193	BR	1	35000000	Keeper	https://images.fotmob.com/image_resources/playerimages/319784.png
2	Caoimhin Kelleher	1998-11-23	188	IE	0	24000000	Keeper	https://images.fotmob.com/image_resources/playerimages/776689.png
3	Vitezslav Jaros	2001-07-23	187	CZ	0	5500000	Keeper	https://images.fotmob.com/image_resources/playerimages/1068920.png
4	Harvey Davies	2003-09-03	182	GB-ENG	0	300000	Keeper	https://images.fotmob.com/image_resources/playerimages/1236818.png
5	Virgil van Dijk	1991-07-08	193	NL	65	30000000	Center Back	https://images.fotmob.com/image_resources/playerimages/209405.png
6	Andrew Robertson	1994-03-11	178	GB-SCT	27	35000000	Left Back	https://images.fotmob.com/image_resources/playerimages/357880.png
7	Joseph Gomez	1997-05-23	191	GB-ENG	0	30000000	Center Back	https://images.fotmob.com/image_resources/playerimages/568571.png
8	Konstantinos Tsimikas	1996-05-12	179	GR	10	23000000	Left Back	https://images.fotmob.com/image_resources/playerimages/671529.png
9	Trent Alexander-Arnold	1998-10-07	180	GB-ENG	30	72000000	Right Back	https://images.fotmob.com/image_resources/playerimages/760712.png
10	Ibrahima Konaté	1999-05-25	192	FR	11	52000000	Center Back	https://images.fotmob.com/image_resources/playerimages/820140.png
11	Jarell Quansah	2003-01-29	190	GB-ENG	7	25000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1107620.png
12	Conor Bradley	2003-07-09	181	GB-NIR	12	17000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1113690.png
13	Wataru Endo	1993-02-09	178	JP	53	13000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/202643.png
14	Alexis Mac Allister	1998-12-24	174	AR	55	70000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/831489.png
15	Dominik Szoboszlai	2000-10-25	185	HU	98	80000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/846005.png
16	Curtis Jones	2001-01-30	182	GB-ENG	26	40000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/933768.png
17	Ryan Gravenberch	2002-05-16	190	NL	27	30000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/956683.png
18	Harvey Elliott	2003-04-04	170	GB-ENG	31	38000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/963964.png
19	Tyler Morton	2002-10-31	176	GB-ENG	4	8300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1113724.png
20	Mohamed Salah	1992-06-15	175	EG	375	57000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/292462.png
21	Diogo Jota	1996-12-04	178	PT	154	54000000	Striker	https://images.fotmob.com/image_resources/playerimages/570461.png
22	Federico Chiesa	1997-10-25	175	IT	78	23000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/784510.png
23	Cody Gakpo	1999-05-07	193	NL	132	55000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/806552.png
24	Luis Diaz	1997-01-13	180	CO	119	87000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/860914.png
25	Darwin Nunez	1999-06-24	187	UY	124	50000000	Striker	https://images.fotmob.com/image_resources/playerimages/950561.png
26	Neto	1989-07-19	189	BR	0	3000000	Keeper	https://images.fotmob.com/image_resources/playerimages/176186.png
27	David Raya	1995-09-15	183	ES	0	33000000	Keeper	https://images.fotmob.com/image_resources/playerimages/562727.png
28	Tommy Setford	2006-03-13	185	NL	0	550000	Keeper	https://images.fotmob.com/image_resources/playerimages/1243239.png
29	Kieran Tierney	1997-06-05	178	GB-SCT	14	11000000	Left Back	https://images.fotmob.com/image_resources/playerimages/582499.png
30	Oleksandr Zinchenko	1996-12-15	175	UA	19	30000000	Left Back	https://images.fotmob.com/image_resources/playerimages/623621.png
31	Takehiro Tomiyasu	1998-11-05	188	JP	9	37000000	Left Back	https://images.fotmob.com/image_resources/playerimages/664444.png
32	Ben White	1997-10-08	186	GB-ENG	9	60000000	Right Back	https://images.fotmob.com/image_resources/playerimages/776151.png
33	Gabriel	1997-12-19	190	BR	27	77000000	Center Back	https://images.fotmob.com/image_resources/playerimages/795179.png
34	Jurrien Timber	2001-06-17	179	NL	10	42000000	Right Back	https://images.fotmob.com/image_resources/playerimages/942381.png
35	William Saliba	2001-03-24	193	FR	8	84000000	Center Back	https://images.fotmob.com/image_resources/playerimages/955406.png
36	Jakub Kiwior	2000-02-15	189	PL	13	35000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1021834.png
37	Riccardo Calafiori	2002-05-19	188	IT	7	48000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1105912.png
38	Myles Lewis-Skelly	2006-09-26	178	GB-ENG	4	2500000	Left Back	https://images.fotmob.com/image_resources/playerimages/1406436.png
39	Jorginho	1991-12-20	180	IT	53	30000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/282775.png
40	Thomas Partey	1993-06-13	185	GH	51	18000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/434325.png
41	Martin Ødegaard	1998-12-17	176	NO	79	120000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/534670.png
42	Mikel Merino	1996-06-22	187	ES	50	55000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/574645.png
43	Declan Rice	1999-01-14	185	GB-ENG	36	130000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/654096.png
44	Ethan Nwaneri	2007-03-21	176	GB-ENG	30	13000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1254234.png
45	Raheem Sterling	1994-12-08	170	GB-ENG	198	37000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/246575.png
46	Leandro Trossard	1994-12-04	175	BE	137	33000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/318615.png
47	Gabriel Jesus	1997-04-03	175	BR	172	57000000	Striker	https://images.fotmob.com/image_resources/playerimages/576165.png
48	Kai Havertz	1999-06-11	193	DE	134	65000000	Striker	https://images.fotmob.com/image_resources/playerimages/749736.png
49	Bukayo Saka	2001-09-05	178	GB-ENG	84	130000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/961995.png
50	Gabriel Martinelli	2001-06-18	180	BR	60	80000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1021586.png
51	Wayne Hennessey	1987-01-24	198	GB-WLS	0	420000	Keeper	https://images.fotmob.com/image_resources/playerimages/36283.png
52	Matz Sels	1992-02-26	188	BE	0	7500000	Keeper	https://images.fotmob.com/image_resources/playerimages/181069.png
53	Carlos Miguel	1998-10-09	200	BR	0	3500000	Keeper	https://images.fotmob.com/image_resources/playerimages/1043826.png
54	Willy Boly	1991-02-03	195	CI	22	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/246331.png
55	Álex Moreno	1993-06-08	179	ES	24	15000000	Left Back	https://images.fotmob.com/image_resources/playerimages/477588.png
56	Harry Toffolo	1995-08-19	183	GB-ENG	17	5500000	Left Back	https://images.fotmob.com/image_resources/playerimages/575804.png
57	Ola Aina	1996-10-08	184	NG	8	15000000	Right Back	https://images.fotmob.com/image_resources/playerimages/682548.png
58	Nikola Milenkovic	1997-10-12	195	RS	29	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/766611.png
59	Morato	2001-06-30	192	BR	6	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1053838.png
60	Neco Williams	2001-04-13	188	GB-WLS	12	20000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1078788.png
61	Murillo	2002-07-04	182	BR	1	51000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1458711.png
62	Eric da Silva Moreira	2006-05-03	185	DE	3	900000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/1487909.png
63	Ryan Yates	1997-11-21	190	GB-ENG	32	15000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/775614.png
64	Morgan Gibbs-White	2000-01-27	171	GB-ENG	39	52000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/789502.png
65	Ibrahim Sangaré	1997-12-02	191	CI	27	35000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/795371.png
66	Nicolás Dominguez	1998-06-28	179	AR	18	21000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/827315.png
67	Elliot Anderson	2002-11-06	179	GB-ENG	9	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1089691.png
68	Danilo	2001-04-29	176	BR	18	30000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1181700.png
69	Chris Wood	1991-12-07	191	NZ	240	7200000	Striker	https://images.fotmob.com/image_resources/playerimages/169719.png
70	Taiwo Awoniyi	1997-08-12	183	NG	82	24000000	Striker	https://images.fotmob.com/image_resources/playerimages/643717.png
71	Callum Hudson-Odoi	2000-11-07	182	GB-ENG	38	15000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/846383.png
72	Anthony Elanga	2002-04-27	178	SE	27	25000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1050166.png
73	Jota Silva	1999-08-01	179	PT	57	13000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1114798.png
74	Ramon Sosa	1999-08-31	179	PY	34	15000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1132960.png
75	Joel Ndala	0001-01-01	175	CD	6	0	Left Winger	https://images.fotmob.com/image_resources/playerimages/1288332.png
76	John Ruddy	1986-10-24	193	GB-ENG	0	270000	Keeper	https://images.fotmob.com/image_resources/playerimages/40602.png
77	Martin Dubravka	1989-01-15	190	SK	0	1400000	Keeper	https://images.fotmob.com/image_resources/playerimages/72241.png
78	Mark Gillespie	1992-03-27	190	GB-ENG	0	350000	Keeper	https://images.fotmob.com/image_resources/playerimages/195668.png
79	Nick Pope	1992-04-19	191	GB-ENG	0	20000000	Keeper	https://images.fotmob.com/image_resources/playerimages/280484.png
80	Odisseas Vlachodimos	1994-04-26	188	GR	0	15000000	Keeper	https://images.fotmob.com/image_resources/playerimages/304355.png
81	Daniel Burn	1992-05-09	201	GB-ENG	23	10000000	Center Back	https://images.fotmob.com/image_resources/playerimages/188058.png
82	Fabian Schär	1991-12-20	188	CH	55	13000000	Center Back	https://images.fotmob.com/image_resources/playerimages/189982.png
83	Kieran Trippier	1990-09-19	178	GB-ENG	15	12000000	Right Back	https://images.fotmob.com/image_resources/playerimages/191869.png
84	Emil Krafth	1994-08-02	181	SE	7	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/259306.png
85	Jamaal Lascelles	1993-11-11	188	GB-ENG	20	6500000	Center Back	https://images.fotmob.com/image_resources/playerimages/279489.png
86	Matt Targett	1995-09-18	183	GB-ENG	5	15000000	Left Back	https://images.fotmob.com/image_resources/playerimages/538112.png
87	Jamal Lewis	1998-01-25	178	GB-NIR	2	3800000	Left Back	https://images.fotmob.com/image_resources/playerimages/864983.png
88	Sven Botman	2000-01-12	193	NL	11	50000000	Center Back	https://images.fotmob.com/image_resources/playerimages/956682.png
89	Valentino Livramento	2002-11-12	182	GB-ENG	2	38000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1107910.png
90	Lewis Hall	2004-09-08	179	GB-ENG	5	21000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1197655.png
91	Joelinton	1996-08-14	186	BR	69	45000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/535936.png
92	Sean Longstaff	1997-10-30	181	GB-ENG	28	25000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/820024.png
93	Bruno Guimaraes	1997-11-16	182	BR	35	83000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/850354.png
94	Joseph Willock	1999-08-20	186	GB-ENG	31	35000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/860975.png
95	Sandro Tonali	2000-05-08	182	IT	21	47000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/867414.png
96	Lewis Miley	2006-05-01	185	GB-ENG	4	17000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1296763.png
97	Callum Wilson	1992-02-27	180	GB-ENG	143	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/184321.png
98	Jacob Murphy	1995-02-24	179	GB-ENG	59	18000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/521148.png
99	Alexander Isak	1999-09-21	192	SE	155	77000000	Striker	https://images.fotmob.com/image_resources/playerimages/690107.png
100	Harvey Barnes	1997-12-09	174	GB-ENG	82	40000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/760359.png
101	Anthony Gordon	2001-02-24	182	GB-ENG	41	65000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/906937.png
102	William Osula	2003-08-04	192	DK	11	3100000	Striker	https://images.fotmob.com/image_resources/playerimages/1258092.png
103	Garang Kuol	2004-09-15	175	AU	10	700000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1324022.png
104	Trevan Sanusi	2007-04-25	175	GB-ENG	2	15000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1474503.png
105	Scott Carson	1985-09-03	190	GB-ENG	0	250000	Keeper	https://images.fotmob.com/image_resources/playerimages/36373.png
106	Stefan Ortega	1992-11-06	183	DE	0	9500000	Keeper	https://images.fotmob.com/image_resources/playerimages/276729.png
107	Ederson Moraes	1993-08-17	188	BR	0	35000000	Keeper	https://images.fotmob.com/image_resources/playerimages/363364.png
108	John Stones	1994-05-28	188	GB-ENG	24	40000000	Center Back	https://images.fotmob.com/image_resources/playerimages/263653.png
109	Nathan Aké	1995-02-18	180	NL	32	45000000	Center Back	https://images.fotmob.com/image_resources/playerimages/417068.png
110	Manuel Akanji	1995-07-19	186	CH	20	50000000	Center Back	https://images.fotmob.com/image_resources/playerimages/521318.png
111	Ruben Dias	1997-05-14	187	PT	21	85000000	Center Back	https://images.fotmob.com/image_resources/playerimages/614006.png
112	Matheus Nunes	1998-08-27	183	PT	14	52000000	Right Back	https://images.fotmob.com/image_resources/playerimages/955529.png
113	Josko Gvardiol	2002-01-23	185	HR	24	80000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1070712.png
114	Rico Lewis	2004-11-21	169	GB-ENG	5	35000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1288450.png
115	Christian McFarlane	2007-01-25	183	GB-ENG	1	2100000	Left Back	https://images.fotmob.com/image_resources/playerimages/1339595.png
116	Abdukodir Khusanov	2004-02-29	186	UZ	6	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1362998.png
117	Jahmai Simpson-Pusey	2005-11-04	175	GB-ENG	0	25000	Center Back	https://images.fotmob.com/image_resources/playerimages/1463271.png
118	Vitor Reis	2006-01-12	186	BR	3	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1580952.png
119	Kevin De Bruyne	1991-06-28	181	BE	185	25000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/169200.png
120	Ilkay Gündogan	1990-10-24	180	DE	111	17000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/178818.png
121	Mateo Kovacic	1994-05-06	178	HR	38	30000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/239219.png
122	Bernardo Silva	1994-08-10	173	PT	125	75000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/488139.png
123	Rodri	1996-06-22	190	ES	38	135000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/675088.png
124	James McAtee	2002-10-18	180	GB-ENG	29	15000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1107648.png
125	Nico González	2002-01-03	188	ES	13	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1280132.png
126	Nico O'Reilly	2005-03-21	193	GB-ENG	6	7000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1300526.png
127	Claudio Echeverri	2006-01-02	171	AR	21	20000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1486264.png
128	Jack Grealish	1995-09-10	175	GB-ENG	64	48000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/312765.png
129	Erling Haaland	2000-07-21	194	NO	315	190000000	Striker	https://images.fotmob.com/image_resources/playerimages/737066.png
130	Phil Foden	2000-05-28	171	GB-ENG	114	140000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/815006.png
131	Omar Marmoush	1999-02-07	183	EG	78	62000000	Striker	https://images.fotmob.com/image_resources/playerimages/839204.png
132	Jérémy Doku	2002-05-27	171	BE	39	70000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/942368.png
133	Oscar Bobb	2003-07-12	174	NO	6	28000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1113790.png
134	Savinho	2004-04-10	176	BR	19	55000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1174337.png
135	Marcus Bettinelli	1992-05-24	194	GB-ENG	0	1300000	Keeper	https://images.fotmob.com/image_resources/playerimages/363357.png
136	Robert Sánchez	1997-11-18	197	ES	0	23000000	Keeper	https://images.fotmob.com/image_resources/playerimages/789571.png
137	Gabriel Slonina	2004-05-15	193	US	0	5500000	Keeper	https://images.fotmob.com/image_resources/playerimages/1031220.png
138	Lucas Bergström	2002-09-05	200	FI	0	800000	Keeper	https://images.fotmob.com/image_resources/playerimages/1096396.png
139	Filip Jörgensen	2002-04-16	190	DK	0	18000000	Keeper	https://images.fotmob.com/image_resources/playerimages/1200984.png
140	Tosin Adarabioyo	1997-09-24	189	GB-ENG	12	21000000	Center Back	https://images.fotmob.com/image_resources/playerimages/683402.png
141	Trevoh Chalobah	1999-07-05	190	GB-ENG	16	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/793907.png
142	Reece James	1999-12-08	182	GB-ENG	17	45000000	Right Back	https://images.fotmob.com/image_resources/playerimages/807729.png
143	Marc Cucurella	1998-07-22	177	ES	15	30000000	Left Back	https://images.fotmob.com/image_resources/playerimages/873289.png
144	Wesley Fofana	2000-12-17	190	FR	5	30000000	Center Back	https://images.fotmob.com/image_resources/playerimages/917802.png
145	Benoit Badiashile	2001-03-26	194	FR	8	35000000	Center Back	https://images.fotmob.com/image_resources/playerimages/955376.png
146	Levi Colwill	2003-02-26	187	GB-ENG	5	55000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1096400.png
147	Malo Gusto	2003-05-19	179	FR	2	38000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1197250.png
148	Josh Acheampong	2006-05-05	185	GB-ENG	1	330000	Right Back	https://images.fotmob.com/image_resources/playerimages/1400216.png
149	Aaron Anselmino	2005-04-29	186	AR	2	7500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1494947.png
150	Kiernan Dewsbury-Hall	1998-09-06	177	GB-ENG	27	30000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/886016.png
151	Cole Palmer	2002-05-06	189	GB-ENG	55	94000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1096353.png
152	Moisés Caicedo	2001-11-02	178	EC	15	80000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1137668.png
153	Enzo Fernández	2001-01-17	178	AR	35	75000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1137705.png
154	Romeo Lavia	2004-01-06	181	BE	1	40000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1190867.png
155	Mathis Amougou	2006-01-18	177	FR	8	6000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1581053.png
156	Christopher Nkunku	1997-11-14	178	FR	104	53000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/704523.png
157	Pedro Neto	2000-03-09	172	PT	28	50000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/843040.png
158	Jadon Sancho	2000-03-25	180	GB-ENG	85	32000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/846381.png
159	Mykhaylo Mudryk	2001-01-05	175	UA	34	40000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/976506.png
160	Noni Madueke	2002-03-10	176	GB-ENG	56	42000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1084981.png
161	Nicolas Jackson	2001-06-20	186	SN	48	34000000	Striker	https://images.fotmob.com/image_resources/playerimages/1197347.png
162	David Datro Fofana	2002-12-22	181	CI	30	10000000	Striker	https://images.fotmob.com/image_resources/playerimages/1207581.png
163	Omari Kellyman	2005-09-25	191	GB-ENG	2	1500000	Striker	https://images.fotmob.com/image_resources/playerimages/1315477.png
164	Marc Guiu	2006-01-04	187	ES	23	7700000	Striker	https://images.fotmob.com/image_resources/playerimages/1412137.png
165	Tyrique George	2006-02-04	181	GB-ENG	4	0	Left Winger	https://images.fotmob.com/image_resources/playerimages/1424875.png
166	Robin Olsen	1990-01-08	198	SE	0	2000000	Keeper	https://images.fotmob.com/image_resources/playerimages/120569.png
167	Emiliano Martinez	1992-09-02	195	AR	0	33000000	Keeper	https://images.fotmob.com/image_resources/playerimages/268375.png
168	Lucas Digne	1993-07-20	178	FR	20	16000000	Left Back	https://images.fotmob.com/image_resources/playerimages/210111.png
169	Kortney Hause	1995-07-16	182	GB-ENG	10	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/364549.png
170	Tyrone Mings	1993-03-13	191	GB-ENG	11	16000000	Center Back	https://images.fotmob.com/image_resources/playerimages/419664.png
171	Axel Disasi	1998-03-11	191	FR	24	35000000	Center Back	https://images.fotmob.com/image_resources/playerimages/696646.png
172	Ezri Konsa	1997-10-23	183	GB-ENG	10	30000000	Center Back	https://images.fotmob.com/image_resources/playerimages/710159.png
173	Matty Cash	1997-08-07	185	PL	27	25000000	Right Back	https://images.fotmob.com/image_resources/playerimages/729731.png
174	Pau Torres	1997-01-16	192	ES	18	50000000	Center Back	https://images.fotmob.com/image_resources/playerimages/792645.png
175	Ian Maatsen	2002-03-10	178	NL	17	45000000	Left Back	https://images.fotmob.com/image_resources/playerimages/966026.png
176	Lamare Bogarde	2004-01-05	183	NL	0	5800000	Center Back	https://images.fotmob.com/image_resources/playerimages/1190033.png
177	Andres Garcia	2003-02-07	183	ES	5	1200000	Right Back	https://images.fotmob.com/image_resources/playerimages/1430406.png
178	Ross Barkley	1993-12-05	189	GB-ENG	65	8500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/215384.png
179	John McGinn	1994-10-18	175	GB-SCT	71	25000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/356406.png
180	Youri Tielemans	1997-05-07	177	BE	89	30000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/465960.png
181	Marco Asensio	1996-01-21	182	ES	102	22000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/498033.png
182	Boubacar Kamara	1999-11-23	178	FR	5	40000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/816325.png
183	Morgan Rogers	2002-07-26	187	GB-ENG	41	25000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/883080.png
184	Amadou Onana	2001-08-16	195	BE	15	55000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1185748.png
185	Jamaldeen Jimoh	2006-10-02	175	GB-ENG	1	0	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1557236.png
186	Ollie Watkins	1995-12-30	180	GB-ENG	175	70000000	Striker	https://images.fotmob.com/image_resources/playerimages/540088.png
187	Donyell Malen	1999-01-19	179	NL	126	30000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/660301.png
188	Leon Bailey	1997-08-09	181	JM	83	48000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/671331.png
189	Marcus Rashford	1997-10-31	185	GB-ENG	161	56000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/696365.png
190	Jacob Ramsey	2001-05-28	180	GB-ENG	24	40000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1021929.png
191	Bradley Burrowes	2008-03-04	175	GB-ENG	0	0	Striker	https://images.fotmob.com/image_resources/playerimages/1639163.png
192	Bernd Leno	1992-03-04	190	DE	0	18000000	Keeper	https://images.fotmob.com/image_resources/playerimages/215168.png
193	Steven-Andreas Benda	1998-10-01	192	DE	0	950000	Keeper	https://images.fotmob.com/image_resources/playerimages/887969.png
194	Timothy Castagne	1995-12-05	185	BE	21	22000000	Right Back	https://images.fotmob.com/image_resources/playerimages/465750.png
195	Kenny Tete	1995-10-09	180	NL	10	20000000	Right Back	https://images.fotmob.com/image_resources/playerimages/469804.png
196	Joachim Andersen	1996-05-31	188	DK	11	37000000	Center Back	https://images.fotmob.com/image_resources/playerimages/503659.png
197	Antonee Robinson	1997-08-08	183	US	8	30000000	Left Back	https://images.fotmob.com/image_resources/playerimages/662428.png
198	Issa Diop	1997-01-09	194	FR	19	25000000	Center Back	https://images.fotmob.com/image_resources/playerimages/696443.png
199	Ryan Sessegnon	2000-05-18	178	GB-ENG	38	13000000	Left Back	https://images.fotmob.com/image_resources/playerimages/773991.png
200	Jorge Cuenca	1999-11-17	190	ES	10	6500000	Center Back	https://images.fotmob.com/image_resources/playerimages/821728.png
201	Calvin Bassey	1999-12-31	185	NG	5	20000000	Center Back	https://images.fotmob.com/image_resources/playerimages/877401.png
202	Tom Cairney	1991-01-20	185	GB-SCT	60	2500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/182962.png
203	Harrison Reed	1995-01-27	181	GB-ENG	7	19000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/502420.png
204	Sander Berge	1998-02-14	193	NO	24	22000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/540963.png
205	Sasa Lukic	1996-08-13	183	RS	26	13000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/556972.png
206	Andreas Pereira	1996-01-01	178	BR	34	23000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/575779.png
207	Emile Smith Rowe	2000-07-28	182	GB-ENG	32	25000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/889534.png
208	Joshua King	2007-01-03	175	GB-ENG	1	250000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1422593.png
209	Willian	1988-08-09	175	BR	120	3000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/94086.png
210	Raul Jiménez	1991-05-05	188	MX	187	6300000	Striker	https://images.fotmob.com/image_resources/playerimages/292313.png
211	Adama Traoré	1996-01-25	178	ES	34	9500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/493647.png
212	Harry Wilson	1997-03-22	173	GB-WLS	81	22000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/494417.png
213	Alex Iwobi	1996-05-03	180	NG	48	30000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/604785.png
214	Reiss Nelson	1999-12-10	175	GB-ENG	38	18000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/748382.png
215	Carlos Vinicius	1995-03-25	190	BR	83	4500000	Striker	https://images.fotmob.com/image_resources/playerimages/866201.png
216	Rodrigo Muniz	2001-05-04	186	BR	39	22000000	Striker	https://images.fotmob.com/image_resources/playerimages/1128945.png
217	Jason Steele	1990-08-18	188	GB-ENG	0	4000000	Keeper	https://images.fotmob.com/image_resources/playerimages/107917.png
218	Thomas McGill	2000-03-25	185	CA	0	650000	Keeper	https://images.fotmob.com/image_resources/playerimages/815080.png
219	Bart Verbruggen	2002-08-18	193	NL	0	27000000	Keeper	https://images.fotmob.com/image_resources/playerimages/1131987.png
220	Carl Rushworth	2001-07-02	188	GB-ENG	0	3300000	Keeper	https://images.fotmob.com/image_resources/playerimages/1187236.png
221	Lewis Dunk	1991-11-21	192	GB-ENG	31	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/201690.png
222	Adam Webster	1995-01-04	185	GB-ENG	17	23000000	Center Back	https://images.fotmob.com/image_resources/playerimages/303346.png
223	Joel Veltman	1992-01-15	182	NL	17	14000000	Right Back	https://images.fotmob.com/image_resources/playerimages/304455.png
224	Pervis Estupinán	1998-01-21	175	EC	22	35000000	Left Back	https://images.fotmob.com/image_resources/playerimages/688278.png
225	Igor	1998-02-07	185	BR	1	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/768331.png
226	Ferdi Kadioglu	1999-10-07	173	TR	40	30000000	Left Back	https://images.fotmob.com/image_resources/playerimages/774448.png
227	Tariq Lamptey	2000-09-30	170	GH	5	15000000	Right Back	https://images.fotmob.com/image_resources/playerimages/955139.png
228	Jan Paul van Hecke	2000-06-08	189	NL	7	33000000	Center Back	https://images.fotmob.com/image_resources/playerimages/974618.png
229	Eiran Cashin	2001-11-09	184	IE	6	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1127305.png
230	Jack Hinshelwood	2005-04-11	180	GB-ENG	5	19000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1251334.png
231	James Milner	1986-01-04	175	GB-ENG	74	1500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/38807.png
232	Matthew O'Riley	2000-11-21	187	DK	40	22000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/866686.png
233	Georginio Rutter	2002-04-20	182	FR	39	20000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/956925.png
234	Mats Wieffer	1999-11-16	188	NL	17	30500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/970243.png
235	Yasin Ayari	2003-10-06	172	SE	10	5000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1168311.png
236	Carlos Baleba	2004-01-03	179	CM	4	25000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1352713.png
237	Diego Gomez	2003-03-27	183	PY	20	8100000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1354561.png
238	Adrian Mazilu	2005-09-13	186	RO	11	2000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1386101.png
239	Brajan Gruda	2004-05-31	178	DE	6	22000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1430151.png
240	Danny Welbeck	1990-11-26	185	GB-ENG	127	5300000	Striker	https://images.fotmob.com/image_resources/playerimages/113836.png
241	Solly March	1994-07-20	180	GB-ENG	26	23000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/416850.png
242	Kaoru Mitoma	1997-05-20	178	JP	71	48000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/862608.png
243	Joao Pedro	2001-09-26	182	BR	64	52000000	Striker	https://images.fotmob.com/image_resources/playerimages/1021382.png
244	Simon Adingra	2002-01-01	175	CI	41	25000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1227012.png
245	Yankuba Minteh	2004-07-22	180	GM	26	19000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1400227.png
246	Kepa Arrizabalaga	1994-10-03	189	ES	0	11000000	Keeper	https://images.fotmob.com/image_resources/playerimages/317564.png
247	Will Dennis	2000-07-10	188	GB-ENG	0	300000	Keeper	https://images.fotmob.com/image_resources/playerimages/1096635.png
248	Adam Smith	1991-04-29	180	GB-ENG	9	1500000	Right Back	https://images.fotmob.com/image_resources/playerimages/160447.png
249	Marcos Senesi	1997-05-10	184	AR	16	25000000	Center Back	https://images.fotmob.com/image_resources/playerimages/785411.png
250	James Hill	2002-01-10	184	GB-ENG	2	2500000	Right Back	https://images.fotmob.com/image_resources/playerimages/959407.png
251	Julian Araujo	2001-08-13	178	MX	4	8500000	Right Back	https://images.fotmob.com/image_resources/playerimages/1027447.png
252	Illia Zabarnyi	2002-09-01	186	UA	4	35000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1140003.png
253	Milos Kerkez	2003-11-07	174	HU	7	30000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1195281.png
254	Matai Akinmboni	2006-10-17	191	US	0	1200000	Center Back	https://images.fotmob.com/image_resources/playerimages/1347568.png
255	Julio Soler	2005-02-16	175	AR	0	6250000	Left Back	https://images.fotmob.com/image_resources/playerimages/1358655.png
256	Dean Huijsen	2005-04-14	195	ES	8	45000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1367619.png
257	Ryan Christie	1995-02-22	178	GB-SCT	83	15000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/439369.png
258	Lewis Cook	1997-02-03	175	GB-ENG	6	16000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/562724.png
259	Tyler Adams	1999-02-14	175	US	7	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/729769.png
260	Justin Kluivert	1999-05-05	175	NL	69	24000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/794253.png
261	Alex Scott	2003-08-21	178	GB-ENG	9	25000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1233655.png
262	Zain Silcott-Duberry	2005-07-09	177	GB-ENG	0	15000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/1290411.png
263	Ben Winterburn	2004-09-04	175	GB-ENG	0	0	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1697214.png
264	Enes Ünal	1997-05-10	185	TR	115	20000000	Striker	https://images.fotmob.com/image_resources/playerimages/464486.png
265	David Brooks	1997-07-08	173	GB-WLS	36	8500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/674014.png
266	Marcus Tavernier	1999-03-22	178	GB-ENG	31	25000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/789630.png
267	Luis Sinisterra	1999-06-17	172	CO	60	20000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/846369.png
268	Antoine Semenyo	2000-01-07	185	GH	51	22000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/933576.png
269	Evanilson	1999-10-06	183	BR	90	37000000	Striker	https://images.fotmob.com/image_resources/playerimages/1098096.png
270	Dango Ouattara	2002-02-11	177	BF	29	25000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1250253.png
271	Daniel Jebbison	2003-07-11	190	CA	17	1300000	Striker	https://images.fotmob.com/image_resources/playerimages/1253827.png
272	Michael DaCosta	2005-03-05	186	ES	0	45000	forward	https://images.fotmob.com/image_resources/playerimages/1432570.png
273	Remy Rees-Dottin	2006-03-06	175	GB-ENG	0	20000	forward	https://images.fotmob.com/image_resources/playerimages/1702426.png
274	Mark Flekken	1993-06-13	189	NL	1	13000000	Keeper	https://images.fotmob.com/image_resources/playerimages/330643.png
275	Hákon Rafn Valdimarsson	2001-10-13	188	IS	0	3000000	Keeper	https://images.fotmob.com/image_resources/playerimages/850962.png
276	Ben Mee	1989-09-21	180	GB-ENG	17	1300000	Center Back	https://images.fotmob.com/image_resources/playerimages/240538.png
277	Kristoffer Vassbakk Ajer	1998-04-17	196	NO	26	20000000	Right Back	https://images.fotmob.com/image_resources/playerimages/552718.png
278	Rico Henry	1997-07-08	170	GB-ENG	8	25000000	Left Back	https://images.fotmob.com/image_resources/playerimages/562892.png
279	Ethan Pinnock	1993-05-29	187	JM	18	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/711357.png
280	Sepp van den Berg	2001-12-20	189	NL	9	20000000	Center Back	https://images.fotmob.com/image_resources/playerimages/919435.png
281	Nathan Collins	2001-04-30	193	IE	10	22000000	Center Back	https://images.fotmob.com/image_resources/playerimages/961306.png
282	Keane Lewis-Potter	2001-02-22	170	GB-ENG	37	20000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1010426.png
283	Ji-Soo Kim	2004-12-24	189	KR	0	550000	Center Back	https://images.fotmob.com/image_resources/playerimages/1341538.png
284	Michael Kayode	2004-07-10	179	IT	2	27000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1429912.png
285	Christian Nørgaard	1994-03-10	185	DK	29	23000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/266520.png
286	Mathias Jensen	1996-01-01	173	DK	29	25000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/650616.png
287	Vitaly Janelt	1998-05-10	184	DE	17	25000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/688273.png
288	Edmond-Paris Maghoma	2001-05-08	184	GB-ENG	11	0	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/886150.png
289	Mikkel Damsgaard	2000-07-03	180	DK	22	14000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/888912.png
290	Aaron Hickey	2002-06-10	185	GB-SCT	6	24000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1002039.png
291	Yegor Yarmolyuk	2004-03-01	176	UA	9	9500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1157236.png
292	Yunus Emre Konak	2006-01-10	181	TR	0	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1524063.png
293	Yoane Wissa	1996-09-03	180	CD	119	28000000	Striker	https://images.fotmob.com/image_resources/playerimages/666857.png
294	Joshua Dasilva	1998-10-23	180	GB-ENG	23	13000000	Striker	https://images.fotmob.com/image_resources/playerimages/759566.png
295	Bryan Mbeumo	1999-08-07	171	CM	98	45000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/923312.png
296	Fabio Carvalho	2002-08-30	170	PT	30	15000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/963965.png
297	Kevin Schade	2001-11-27	183	DE	35	26000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1083796.png
298	Thiago Rodrigues	2001-06-26	191	BR	62	30000000	Striker	https://images.fotmob.com/image_resources/playerimages/1302005.png
299	Gustavo Gomes	2005-11-20	173	BR	7	9000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1516030.png
300	Remi Matthews	1994-02-10	184	GB-ENG	0	450000	Keeper	https://images.fotmob.com/image_resources/playerimages/562726.png
301	Dean Henderson	1997-03-12	188	GB-ENG	0	16000000	Keeper	https://images.fotmob.com/image_resources/playerimages/719330.png
302	Matt Turner	1994-06-24	190	US	0	7500000	Keeper	https://images.fotmob.com/image_resources/playerimages/729988.png
303	Louie Moulden	2002-01-06	190	GB-ENG	0	250000	Keeper	https://images.fotmob.com/image_resources/playerimages/997557.png
304	Nathaniel Clyne	1991-04-05	175	GB-ENG	8	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/157838.png
305	Marc Guehi	2000-07-13	182	GB-ENG	12	40000000	Center Back	https://images.fotmob.com/image_resources/playerimages/844425.png
306	Maxence Lacroix	2000-04-06	190	FR	8	23000000	Center Back	https://images.fotmob.com/image_resources/playerimages/950485.png
307	Chris Richards	2000-03-28	188	US	9	16000000	Center Back	https://images.fotmob.com/image_resources/playerimages/950829.png
308	Chadi Riad	2003-06-17	187	MA	4	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1187506.png
309	Joel Ward	1989-10-29	188	GB-ENG	12	1300000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/146830.png
310	Will Hughes	1995-04-17	185	GB-ENG	24	9300000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/295067.png
311	Jefferson Lerma	1994-10-25	179	CO	26	25000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/466672.png
312	Daichi Kamada	1996-08-05	184	JP	84	22000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/621515.png
313	Ben Chilwell	1996-12-21	178	GB-ENG	14	23000000	midfielder	https://images.fotmob.com/image_resources/playerimages/672469.png
314	Ismaila Sarr	1998-02-25	185	SN	85	20000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/771294.png
315	Eberechi Eze	1998-06-29	178	GB-ENG	60	60000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/818975.png
316	Daniel Munoz	1996-05-25	183	CO	39	20000000	Right Back	https://images.fotmob.com/image_resources/playerimages/859282.png
317	Cheick Oumar Doucouré	2000-01-08	180	ML	8	40000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/951954.png
318	Tyrick Mitchell	1999-09-01	174	GB-ENG	3	27000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1120224.png
319	Adam Wharton	2004-02-06	182	GB-ENG	4	33000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1296650.png
320	Malcolm Ebiowei	2003-09-04	185	GB-ENG	1	1600000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1308370.png
321	Justin Devenny	2003-10-11	175	GB-NIR	11	130000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1336751.png
322	Caleb Kporha	2006-07-15	175	GB-ENG	0	1300000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1418099.png
323	Franco Umeh-Chibueze	2005-01-26	175	IE	4	90000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1437781.png
324	Jean-Philippe Mateta	1997-06-28	192	FR	128	22000000	Striker	https://images.fotmob.com/image_resources/playerimages/706297.png
325	Edward Nketiah	1999-05-30	175	GB-ENG	73	32000000	Striker	https://images.fotmob.com/image_resources/playerimages/860920.png
326	Matheus Franca	2004-04-01	182	BR	10	18000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1316124.png
327	Romain Esse	2005-05-13	178	GB-ENG	10	5300000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1428401.png
328	Asmir Begovic	1987-06-20	199	BA	1	320000	Keeper	https://images.fotmob.com/image_resources/playerimages/46518.png
329	Jordan Pickford	1994-03-07	185	GB-ENG	0	25000000	Keeper	https://images.fotmob.com/image_resources/playerimages/303919.png
330	Joao Virginia	1999-10-10	191	PT	0	850000	Keeper	https://images.fotmob.com/image_resources/playerimages/959247.png
331	Ashley Young	1985-07-09	175	GB-ENG	86	550000	Right Back	https://images.fotmob.com/image_resources/playerimages/23354.png
332	Seamus Coleman	1988-10-11	177	IE	31	550000	Right Back	https://images.fotmob.com/image_resources/playerimages/77690.png
333	James Tarkowski	1992-11-19	185	GB-ENG	21	17000000	Center Back	https://images.fotmob.com/image_resources/playerimages/243138.png
334	Michael Keane	1993-01-11	191	GB-ENG	30	6500000	Center Back	https://images.fotmob.com/image_resources/playerimages/290410.png
335	Vitaliy Mykolenko	1999-05-29	180	UA	13	33000000	Left Back	https://images.fotmob.com/image_resources/playerimages/874025.png
336	Jarrad Branthwaite	2002-06-27	195	GB-ENG	9	47000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1030829.png
337	Jake O'Brien	2001-05-15	197	IE	10	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1098607.png
338	Tyler Onyango	2003-03-04	190	GB-ENG	0	550000	Center Back	https://images.fotmob.com/image_resources/playerimages/1109489.png
339	Idrissa Gana Gueye	1989-09-26	174	SN	27	3500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/179410.png
340	Abdoulaye Doucouré	1993-01-01	184	ML	56	9500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/352887.png
341	Orel Mangala	1998-03-18	180	BE	11	22000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/765693.png
342	Dwight McNeil	1999-11-22	183	GB-ENG	22	25000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/939542.png
343	James Garner	2001-03-13	182	GB-ENG	13	25000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/950474.png
344	Nathan Patterson	2001-10-16	189	GB-SCT	4	19000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1112684.png
345	Carlos Alcaraz	2002-11-30	183	AR	24	15000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1128965.png
346	Tim Iroegbunam	2003-06-30	183	GB-ENG	3	4500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1203512.png
347	Dominic Calvert-Lewin	1997-03-16	187	GB-ENG	97	23000000	Striker	https://images.fotmob.com/image_resources/playerimages/612150.png
348	Jack Harrison	1996-11-20	175	GB-ENG	53	23000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/751649.png
349	Jesper Lindstrøm	2000-02-29	181	DK	32	25000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/958335.png
350	Iliman Ndiaye	2000-03-06	180	SN	37	16000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/965764.png
351	Armando Broja	2001-09-10	191	AL	30	25000000	Striker	https://images.fotmob.com/image_resources/playerimages/1077975.png
352	Beto	1998-01-31	194	GW	70	25000000	Striker	https://images.fotmob.com/image_resources/playerimages/1079485.png
353	Youssef Chermiti	2004-05-24	192	PT	10	10000000	Striker	https://images.fotmob.com/image_resources/playerimages/1356310.png
354	Tom Heaton	1986-04-15	188	GB-ENG	0	300000	Keeper	https://images.fotmob.com/image_resources/playerimages/24155.png
355	Andre Onana	1996-04-02	190	CM	0	30000000	Keeper	https://images.fotmob.com/image_resources/playerimages/611491.png
356	Altay Bayindir	1998-04-14	198	TR	0	13000000	Keeper	https://images.fotmob.com/image_resources/playerimages/866967.png
357	Jonny Evans	1988-01-03	188	GB-NIR	28	2300000	Center Back	https://images.fotmob.com/image_resources/playerimages/43248.png
358	Harry Maguire	1993-03-05	194	GB-ENG	42	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/255610.png
359	Victor Nilsson Lindelöf	1994-07-17	187	SE	13	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/258269.png
360	Luke Shaw	1995-07-12	178	GB-ENG	8	37000000	Left Back	https://images.fotmob.com/image_resources/playerimages/362694.png
361	Diogo Dalot	1999-03-18	183	PT	17	43000000	Left Back	https://images.fotmob.com/image_resources/playerimages/751550.png
362	Matthijs de Ligt	1999-08-12	187	NL	31	68000000	Center Back	https://images.fotmob.com/image_resources/playerimages/769895.png
363	Noussair Mazraoui	1997-11-14	183	MA	25	29000000	Center Back	https://images.fotmob.com/image_resources/playerimages/775539.png
364	Lisandro Martinez	1998-01-18	178	AR	13	50000000	Center Back	https://images.fotmob.com/image_resources/playerimages/847983.png
365	Leny Yoro	2005-11-13	190	FR	4	55000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1358581.png
366	Ayden Heaven	2006-09-22	189	GB-ENG	0	350000	Center Back	https://images.fotmob.com/image_resources/playerimages/1559639.png
367	Christian Eriksen	1992-02-14	182	DK	162	13000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/157723.png
368	Casemiro	1992-02-23	185	BR	72	13000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/208494.png
369	Bruno Fernandes	1994-09-08	179	PT	207	75000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/422685.png
370	Mason Mount	1999-01-10	181	GB-ENG	71	40000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/750032.png
371	Manuel Ugarte	2001-04-11	182	UY	7	40000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1035614.png
372	Kobbie Mainoo	2005-04-19	184	GB-ENG	7	58000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1292810.png
373	Toby Collyer	2004-01-03	180	GB-ENG	0	2000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1421810.png
374	Patrick Dorgu	2004-10-26	175	DK	8	22000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1526560.png
375	Joshua Zirkzee	2001-05-22	193	NL	61	54000000	Striker	https://images.fotmob.com/image_resources/playerimages/950830.png
376	Amad Diallo	2002-07-11	174	CI	31	25000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1070052.png
377	Rasmus Højlund	2003-02-04	191	DK	60	70000000	Striker	https://images.fotmob.com/image_resources/playerimages/1199272.png
378	Alejandro Garnacho	2004-07-01	180	AR	29	50000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1203665.png
379	Fraser Forster	1988-03-17	201	GB-ENG	0	1600000	Keeper	https://images.fotmob.com/image_resources/playerimages/95336.png
380	Guglielmo Vicario	1996-10-07	194	IT	0	40000000	Keeper	https://images.fotmob.com/image_resources/playerimages/538501.png
381	Alfie Whiteman	1998-10-02	189	GB-ENG	0	550000	Keeper	https://images.fotmob.com/image_resources/playerimages/795539.png
382	Brandon Austin	1999-01-08	188	GB-ENG	0	650000	Keeper	https://images.fotmob.com/image_resources/playerimages/862993.png
383	Antonin Kinsky	2003-03-13	190	CZ	0	15000000	Keeper	https://images.fotmob.com/image_resources/playerimages/1341475.png
384	Ben Davies	1993-04-24	181	GB-WLS	15	14000000	Center Back	https://images.fotmob.com/image_resources/playerimages/276121.png
385	Sergio Reguilon	1996-12-16	178	ES	15	13000000	Left Back	https://images.fotmob.com/image_resources/playerimages/724436.png
386	Kevin Danso	1998-09-19	190	AT	15	27000000	Center Back	https://images.fotmob.com/image_resources/playerimages/754126.png
387	Cristian Romero	1998-04-27	185	AR	16	65000000	Center Back	https://images.fotmob.com/image_resources/playerimages/789066.png
388	Djed Spence	2000-08-09	184	GB-ENG	7	8500000	Left Back	https://images.fotmob.com/image_resources/playerimages/894803.png
389	Pedro Porro	1999-09-13	176	ES	26	47000000	Right Back	https://images.fotmob.com/image_resources/playerimages/941573.png
390	Destiny Udogie	2002-11-28	188	IT	12	45000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1052898.png
391	Micky van de Ven	2001-04-19	193	NL	7	50000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1097466.png
392	Radu Dragusin	2002-02-03	191	RO	9	30000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1203661.png
393	Archie Gray	2006-03-12	187	GB-ENG	2	20000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1323305.png
394	James Maddison	1996-11-23	175	GB-ENG	94	75000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/493165.png
395	Rodrigo Bentancur	1997-06-25	187	UY	17	36000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/620618.png
396	Yves Bissouma	1996-08-30	182	ML	20	38000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/724306.png
397	Pape Sarr	2002-09-14	184	SN	19	40000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1107280.png
398	Lucas Bergvall	2006-02-02	186	SE	12	27000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1386775.png
399	Heung-Min Son	1992-07-08	184	KR	280	48000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/212867.png
400	Timo Werner	1996-03-06	181	DE	199	20000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/450980.png
401	Dominic Solanke	1997-09-14	187	GB-ENG	118	42000000	Striker	https://images.fotmob.com/image_resources/playerimages/591734.png
402	Richarlison	1997-05-10	184	BR	132	35000000	Striker	https://images.fotmob.com/image_resources/playerimages/654908.png
403	Dejan Kulusevski	2000-04-25	186	SE	53	50000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/935379.png
404	Brennan Johnson	2001-05-23	186	GB-WLS	69	40000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1076756.png
405	Dane Scarlett	2004-03-24	179	GB-ENG	30	1900000	Striker	https://images.fotmob.com/image_resources/playerimages/1113753.png
406	Mathys Tel	2005-04-27	183	FR	42	32000000	Striker	https://images.fotmob.com/image_resources/playerimages/1288111.png
407	Wilson Odobert	2004-11-28	182	FR	13	11000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1341387.png
408	Mikey Moore	2007-08-11	180	GB-ENG	19	40000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1407250.png
409	Daniel Bentley	1993-07-13	188	GB-ENG	0	2500000	Keeper	https://images.fotmob.com/image_resources/playerimages/189103.png
410	Sam Johnstone	1993-03-25	193	GB-ENG	0	13000000	Keeper	https://images.fotmob.com/image_resources/playerimages/280287.png
411	José Sá	1993-01-17	192	PT	0	17000000	Keeper	https://images.fotmob.com/image_resources/playerimages/416175.png
412	Tom King	1995-03-09	186	GB-WLS	1	300000	Keeper	https://images.fotmob.com/image_resources/playerimages/581530.png
413	Craig Dawson	1990-05-06	188	GB-ENG	60	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/169162.png
414	Matt Doherty	1992-01-16	185	IE	47	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/239920.png
415	Santiago Bueno	1998-11-09	189	UY	9	8500000	Center Back	https://images.fotmob.com/image_resources/playerimages/848034.png
416	Toti Gomes	1999-01-16	188	PT	6	17000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1013277.png
417	Emmanuel Agbadou	1997-06-17	192	CI	11	10000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1114979.png
418	Yerson Mosquera	2001-05-02	187	CO	8	5000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1200657.png
419	Nasser Djiga	2002-11-15	187	BF	5	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1273707.png
420	Bastien Meupiyou	2006-03-19	191	FR	3	950000	Center Back	https://images.fotmob.com/image_resources/playerimages/1487920.png
421	Pedro Lima	2006-07-01	174	BR	2	5200000	Right Back	https://images.fotmob.com/image_resources/playerimages/1610952.png
422	Pablo Sarabia	1992-05-11	176	ES	137	8000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/240054.png
423	Nélson Semedo	1993-11-16	180	PT	12	15000000	Right Back	https://images.fotmob.com/image_resources/playerimages/470834.png
424	Jean-Ricner Bellegarde	1998-06-27	170	HT	19	18000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/769166.png
425	Marshall Munetsi	1996-06-22	187	ZW	28	12000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/786580.png
426	Matheus Cunha	1999-05-27	184	BR	85	55000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/863098.png
427	Rayan Ait Nouri	2001-06-06	179	DZ	12	37000000	Left Back	https://images.fotmob.com/image_resources/playerimages/933845.png
428	Thomas Doyle	2001-10-17	172	GB-ENG	15	8000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/940442.png
429	Boubacar Traore	2001-08-20	183	ML	5	6200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1054122.png
430	Andre	2001-07-16	176	BR	4	27000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1174296.png
431	Joao Gomes	2001-02-12	176	BR	11	40000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1174672.png
432	Rodrigo Gomes	2003-07-07	171	PT	21	15000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1192166.png
433	Goncalo Guedes	1996-11-29	179	PT	85	18000000	Striker	https://images.fotmob.com/image_resources/playerimages/536455.png
434	Hee-Chan Hwang	1996-01-26	177	KR	108	24000000	Striker	https://images.fotmob.com/image_resources/playerimages/620026.png
435	Jørgen Strand Larsen	2000-02-06	193	NO	81	27000000	Striker	https://images.fotmob.com/image_resources/playerimages/821100.png
436	Sasa Kalajdzic	1997-07-07	200	AT	57	5500000	Striker	https://images.fotmob.com/image_resources/playerimages/858198.png
437	Carlos Forbs	2004-03-19	169	PT	7	8500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1186529.png
438	Leon Chiwome	2006-01-10	175	GB-ENG	4	1300000	Striker	https://images.fotmob.com/image_resources/playerimages/1396741.png
439	Enso Gonzalez	2005-01-20	169	PY	4	5000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1458595.png
440	Lukasz Fabianski	1985-04-18	190	PL	0	800000	Keeper	https://images.fotmob.com/image_resources/playerimages/30973.png
441	Alphonse Areola	1993-02-27	195	FR	0	13000000	Keeper	https://images.fotmob.com/image_resources/playerimages/210164.png
442	Wesley Foderingham	1991-01-14	185	GB-ENG	0	950000	Keeper	https://images.fotmob.com/image_resources/playerimages/212944.png
443	Aaron Cresswell	1989-12-15	170	GB-ENG	24	950000	Center Back	https://images.fotmob.com/image_resources/playerimages/155782.png
444	Emerson	1994-08-03	176	IT	14	14000000	Left Back	https://images.fotmob.com/image_resources/playerimages/267371.png
445	Vladimir Coufal	1992-08-22	176	CZ	15	8200000	Right Back	https://images.fotmob.com/image_resources/playerimages/307317.png
446	Konstantinos Mavropanos	1997-12-11	194	GR	15	17000000	Center Back	https://images.fotmob.com/image_resources/playerimages/719219.png
447	Aaron Wan-Bissaka	1997-11-26	183	GB-ENG	4	21000000	Right Back	https://images.fotmob.com/image_resources/playerimages/760320.png
448	Max Kilman	1997-05-23	192	GB-ENG	4	37000000	Center Back	https://images.fotmob.com/image_resources/playerimages/865931.png
449	Jean-Clair Todibo	1999-12-30	190	FR	3	35000000	Center Back	https://images.fotmob.com/image_resources/playerimages/955214.png
450	Kaelan Casey	2004-10-28	185	GB-ENG	0	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1302814.png
451	James Ward-Prowse	1994-11-01	173	GB-ENG	70	33000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/279490.png
452	Tomas Soucek	1995-02-27	190	CZ	94	35000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/524437.png
453	Guido Rodriguez	1994-04-12	185	AR	28	23000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/586768.png
454	Carlos Soler	1997-01-02	183	ES	54	22000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/708890.png
455	Lucas Paquetá	1997-08-27	180	BR	69	70000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/766435.png
456	Edson Álvarez	1997-10-24	186	MX	26	40000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/783505.png
457	Andy Irving	2000-05-13	190	GB-SCT	24	1800000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/863359.png
458	Oliver Scarles	2005-12-12	182	GB-ENG	0	450000	Left Back	https://images.fotmob.com/image_resources/playerimages/1315319.png
459	Lewis Orford	2006-02-18	187	GB-ENG	2	450000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1331666.png
460	Luis Guilherme	2006-02-09	175	BR	3	20000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1458757.png
461	Michail Antonio	1990-03-28	180	JM	137	5000000	Striker	https://images.fotmob.com/image_resources/playerimages/158545.png
462	Danny Ings	1992-07-23	178	GB-ENG	127	8500000	Striker	https://images.fotmob.com/image_resources/playerimages/214426.png
463	Niclas Füllkrug	1993-02-09	188	DE	140	16000000	Striker	https://images.fotmob.com/image_resources/playerimages/276791.png
464	Jarrod Bowen	1996-12-20	174	GB-ENG	125	55000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/523825.png
465	Mohammed Kudus	2000-08-02	175	GH	76	53000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/891743.png
466	Crysencio Summerville	2001-10-30	174	NL	40	23000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/941213.png
467	Evan Ferguson	2004-10-19	188	IE	26	43000000	Striker	https://images.fotmob.com/image_resources/playerimages/1068482.png
468	Christian Walton	1995-11-09	196	GB-ENG	0	950000	Keeper	https://images.fotmob.com/image_resources/playerimages/512013.png
469	Alex Palmer	1996-08-10	183	GB-ENG	0	1500000	Keeper	https://images.fotmob.com/image_resources/playerimages/643228.png
470	Arijanet Muric	1998-11-07	197	XK	0	8000000	Keeper	https://images.fotmob.com/image_resources/playerimages/760752.png
471	Cieran Slicker	2002-09-15	191	GB-SCT	0	350000	Keeper	https://images.fotmob.com/image_resources/playerimages/1107647.png
472	Conor Townsend	1993-03-04	168	GB-ENG	14	1500000	Left Back	https://images.fotmob.com/image_resources/playerimages/295069.png
473	Cameron Burgess	1995-10-21	194	AU	20	1800000	Center Back	https://images.fotmob.com/image_resources/playerimages/564842.png
474	Ben Godfrey	1998-01-15	183	GB-ENG	8	10000000	Right Back	https://images.fotmob.com/image_resources/playerimages/662936.png
475	Axel Tuanzebe	1997-11-14	183	CD	1	2500000	Right Back	https://images.fotmob.com/image_resources/playerimages/690149.png
476	Ben Johnson	2000-01-24	175	GB-ENG	3	9000000	Right Back	https://images.fotmob.com/image_resources/playerimages/770267.png
477	Dara O'Shea	1999-03-04	185	IE	12	7300000	Center Back	https://images.fotmob.com/image_resources/playerimages/789578.png
478	Luke Woolfenden	1998-10-21	183	GB-ENG	8	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/866688.png
479	Leif Davis	1999-12-31	183	GB-ENG	6	10000000	Left Back	https://images.fotmob.com/image_resources/playerimages/980381.png
480	Jacob Greaves	2000-09-12	193	GB-ENG	7	17000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1079103.png
481	Somto Boniface	2006-03-11	175	GB-ENG	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1469135.png
482	Sam Morsy	1991-09-10	173	EG	34	950000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/185326.png
483	Massimo Luongo	1992-09-25	176	AU	40	550000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/305219.png
484	Conor Chaplin	1997-02-16	178	GB-ENG	105	7500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/605647.png
485	Kalvin Phillips	1995-12-02	177	GB-ENG	17	22000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/609755.png
486	Jack Taylor	1998-06-23	185	IE	45	0	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/789507.png
487	Jens-Lys Cajuste	1999-08-10	188	SE	9	13000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/801120.png
488	Julio Enciso	2004-01-23	173	PY	30	27000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1073742.png
489	Omari Hutchinson	2003-10-29	174	GB-ENG	15	7500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1215652.png
490	Wes Burns	1994-11-23	173	GB-WLS	72	2000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/421768.png
491	Sammie Szmodics	1995-09-24	168	IE	114	7300000	Left Winger	https://images.fotmob.com/image_resources/playerimages/491827.png
492	Chiedozie Ogbene	1997-05-01	175	IE	34	8300000	Right Winger	https://images.fotmob.com/image_resources/playerimages/674009.png
493	George Hirst	1999-02-15	191	GB-SCT	44	3500000	Striker	https://images.fotmob.com/image_resources/playerimages/750033.png
494	Nathan Broadhead	1998-04-05	178	GB-WLS	52	4500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/760329.png
495	Jack Clarke	2000-11-23	181	GB-ENG	33	17000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/914402.png
496	Jaden Philogene-Bidace	2002-02-08	191	GB-ENG	27	18000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1089645.png
497	Liam Delap	2003-02-08	186	GB-ENG	39	28000000	Striker	https://images.fotmob.com/image_resources/playerimages/1113903.png
498	Danny Ward	1993-06-22	191	GB-WLS	0	2300000	Keeper	https://images.fotmob.com/image_resources/playerimages/254472.png
499	Daniel Iversen	1997-07-19	191	DK	0	3500000	Keeper	https://images.fotmob.com/image_resources/playerimages/617763.png
500	Mads Hermansen	2000-07-11	187	DK	0	9500000	Keeper	https://images.fotmob.com/image_resources/playerimages/967941.png
501	Jakub Stolarczyk	2000-12-19	194	PL	0	350000	Keeper	https://images.fotmob.com/image_resources/playerimages/1096327.png
502	Jannik Vestergaard	1992-08-03	199	DK	34	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/205893.png
503	Conor Coady	1993-02-25	185	GB-ENG	21	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/247761.png
504	Ricardo Pereira	1993-10-06	175	PT	35	8500000	Right Back	https://images.fotmob.com/image_resources/playerimages/306128.png
505	Harry Souttar	1998-10-22	198	AU	18	7300000	Center Back	https://images.fotmob.com/image_resources/playerimages/671518.png
506	Wout Faes	1998-04-03	187	BE	13	25000000	Center Back	https://images.fotmob.com/image_resources/playerimages/693678.png
507	James Justin	1998-02-23	183	GB-ENG	18	18000000	Right Back	https://images.fotmob.com/image_resources/playerimages/710158.png
508	Luke Thomas	2001-06-10	181	GB-ENG	2	6500000	Left Back	https://images.fotmob.com/image_resources/playerimages/916332.png
509	Memeh Caleb Okoli	2001-07-13	191	IT	3	8300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1006676.png
510	Woyo Coulibaly	1999-05-26	188	FR	1	2500000	Right Back	https://images.fotmob.com/image_resources/playerimages/1074476.png
511	Victor Kristiansen	2002-12-16	181	DK	1	18000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1211437.png
512	Harry Winks	1996-02-02	178	GB-ENG	9	15000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/528453.png
513	Wilfred Ndidi	1996-12-16	183	NG	25	20000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/533228.png
514	Oliver Skipp	2000-09-16	185	GB-ENG	2	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/873014.png
515	Boubakary Soumaré	1999-02-27	188	FR	3	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/882401.png
516	Bilal El Khannouss	2004-05-10	180	MA	9	32000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1340895.png
517	Michael Golding	2006-05-23	179	GB-ENG	6	350000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1398484.png
518	Jordan Ayew	1991-09-11	182	GH	120	4200000	Right Winger	https://images.fotmob.com/image_resources/playerimages/154280.png
519	Bobby Reid	1993-02-02	170	JM	77	6000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/262550.png
520	Jamie Vardy	1987-01-11	179	GB-ENG	242	1200000	Striker	https://images.fotmob.com/image_resources/playerimages/286119.png
521	Odsonne Edouard	1998-01-16	187	FR	150	20000000	Striker	https://images.fotmob.com/image_resources/playerimages/637746.png
522	Patson Daka	1998-10-09	183	ZM	124	15000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/644459.png
523	Stephy Mavididi	1998-05-31	180	GB-ENG	57	9300000	Left Winger	https://images.fotmob.com/image_resources/playerimages/759580.png
524	Kasey McAteer	2001-11-22	179	IE	8	950000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1113915.png
525	Abdul Fatawu	2004-03-08	177	GH	13	13000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1265626.png
526	Facundo Buonanotte	2004-12-23	174	AR	14	22000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1336566.png
527	Jeremy Monga	2009-07-10	175	GB-ENG	5	20000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1677188.png
528	Alex McCarthy	1989-12-03	193	GB-ENG	0	600000	Keeper	https://images.fotmob.com/image_resources/playerimages/119079.png
529	Joe Lumley	1995-02-15	190	GB-ENG	0	650000	Keeper	https://images.fotmob.com/image_resources/playerimages/574448.png
530	Aaron Ramsdale	1998-05-14	188	GB-ENG	0	28000000	Keeper	https://images.fotmob.com/image_resources/playerimages/746395.png
531	Jack Stephens	1994-01-27	185	GB-ENG	7	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/215387.png
532	Charlie Taylor	1993-09-18	176	GB-ENG	4	3500000	Left Back	https://images.fotmob.com/image_resources/playerimages/289137.png
533	Ryan Manning	1996-06-14	172	IE	38	2500000	Left Wing-Back	https://images.fotmob.com/image_resources/playerimages/435513.png
534	Jan Bednarek	1996-04-12	189	PL	13	14000000	Center Back	https://images.fotmob.com/image_resources/playerimages/490868.png
535	James Bree	1997-12-11	178	GB-ENG	4	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/539939.png
536	Kyle Walker-Peters	1997-04-13	173	GB-ENG	7	23000000	Right Back	https://images.fotmob.com/image_resources/playerimages/734042.png
537	Yukinari Sugawara	2000-06-28	179	JP	18	11500000	Right Back	https://images.fotmob.com/image_resources/playerimages/924610.png
538	Armel Bella-Kotchap	2001-12-11	190	DE	1	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/951765.png
539	Nathan Wood	2002-05-31	188	GB-ENG	1	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/953859.png
540	Taylor Harwood-Bellis	2002-01-30	188	GB-ENG	12	27000000	Center Back	https://images.fotmob.com/image_resources/playerimages/966021.png
541	Welington	2001-02-19	177	BR	2	3500000	Left Back	https://images.fotmob.com/image_resources/playerimages/1118192.png
542	Juan Larios	2004-01-12	170	ES	0	5000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1195885.png
543	Joachim Kayi Sanda	2006-11-29	186	FR	0	850000	Center Back	https://images.fotmob.com/image_resources/playerimages/1487907.png
544	Adam Lallana	1988-05-10	172	GB-ENG	88	1300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/37234.png
545	Joe Aribo	1996-07-21	183	NG	53	5500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/798659.png
546	William Smallbone	2000-02-21	173	IE	17	5500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/807925.png
547	Flynn Downes	1999-01-20	172	GB-ENG	7	9500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/844943.png
548	Albert Grønbæk	2001-05-23	185	DK	41	11000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1133381.png
549	Lesley Ugochukwu	2004-03-26	188	FR	2	20000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1200631.png
550	Tyler Dibling	2006-02-17	178	GB-ENG	9	23000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1292833.png
551	Mateus Fernandes	2004-07-10	178	PT	9	8300000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1356312.png
552	Ryan Fraser	1994-02-24	163	GB-SCT	48	3500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/230916.png
553	Paul Onuachu	1994-05-28	202	NG	180	11000000	Striker	https://images.fotmob.com/image_resources/playerimages/412357.png
554	Ross Stewart	1996-07-11	188	GB-SCT	93	5000000	Striker	https://images.fotmob.com/image_resources/playerimages/776159.png
555	Cameron Archer	2001-12-09	181	GB-ENG	44	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/1086647.png
556	Kamaldeen Sulemana	2002-02-15	174	GH	24	15000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1130691.png
557	Rento Takaoka	2007-03-12	165	JP	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1580251.png
558	Wojciech Szczesny	1990-04-18	195	PL	0	1300000	Keeper	https://images.fotmob.com/image_resources/playerimages/169718.png
559	Marc-Andre ter Stegen	1992-04-30	187	DE	0	35000000	Keeper	https://images.fotmob.com/image_resources/playerimages/184554.png
560	Inaki Pena	1999-03-02	184	ES	0	8500000	Keeper	https://images.fotmob.com/image_resources/playerimages/990996.png
561	Inigo Martinez	1991-05-17	181	ES	32	6000000	Center Back	https://images.fotmob.com/image_resources/playerimages/282676.png
562	Andreas Christensen	1996-04-10	188	DK	19	25000000	Center Back	https://images.fotmob.com/image_resources/playerimages/449232.png
563	Jules Koundé	1998-11-12	180	FR	21	62000000	Right Back	https://images.fotmob.com/image_resources/playerimages/705450.png
564	Ronald Araujo	1999-03-07	192	UY	25	0	Center Back	https://images.fotmob.com/image_resources/playerimages/921253.png
565	Eric Garcia	2001-01-09	182	ES	11	22000000	Center Back	https://images.fotmob.com/image_resources/playerimages/940573.png
566	Alejandro Balde	2003-10-18	175	ES	3	45000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1254166.png
567	Héctor Fort	2006-08-02	185	ES	2	600000	Right Back	https://images.fotmob.com/image_resources/playerimages/1490110.png
568	Pau Cubarsi	2007-01-22	184	ES	1	35000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1532137.png
569	Gerard Martin	2002-02-26	186	ES	1	450000	Left Back	https://images.fotmob.com/image_resources/playerimages/1598982.png
570	Dani Olmo	1998-05-07	180	ES	92	62000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/614834.png
571	Frenkie de Jong	1997-05-12	181	NL	35	48000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/638622.png
572	Pedri	2002-11-25	174	ES	31	122000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1083323.png
573	Pablo Torre	2003-04-03	173	ES	24	3000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1233404.png
574	Gavi	2004-08-05	173	ES	15	95000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1279040.png
575	Marc Casado	2003-09-14	172	ES	1	30000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1384883.png
576	Fermin Lopez	2003-05-11	176	ES	35	35000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1404415.png
577	Marc Bernal	2007-05-26	191	ES	2	1000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1573126.png
578	Robert Lewandowski	1988-08-21	185	PL	668	20000000	Striker	https://images.fotmob.com/image_resources/playerimages/93447.png
579	Raphinha	1996-12-14	176	BR	120	90000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/696679.png
580	Ferran Torres	2000-02-29	184	ES	97	25000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/881771.png
581	Ansu Fati	2002-10-31	178	ES	35	12000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1086012.png
582	Pau Victor	2001-11-26	184	ES	43	5800000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1159237.png
583	Lamine Yamal	2007-07-13	180	ES	29	190000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1467236.png
584	Thibaut Courtois	1992-05-11	199	BE	0	35000000	Keeper	https://images.fotmob.com/image_resources/playerimages/170323.png
585	Andriy Lunin	1999-02-11	191	UA	0	30000000	Keeper	https://images.fotmob.com/image_resources/playerimages/800882.png
586	David Alaba	1992-06-24	180	AT	57	25000000	Center Back	https://images.fotmob.com/image_resources/playerimages/121633.png
587	Antonio Rüdiger	1993-03-03	190	DE	31	30000000	Center Back	https://images.fotmob.com/image_resources/playerimages/276738.png
588	Daniel Carvajal	1992-01-11	173	ES	20	14000000	Right Back	https://images.fotmob.com/image_resources/playerimages/282674.png
589	Lucas Vázquez	1991-07-01	173	ES	57	4000000	Right Back	https://images.fotmob.com/image_resources/playerimages/359193.png
590	Jesus Vallejo	1997-01-05	183	ES	5	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/574631.png
591	Ferland Mendy	1995-06-08	178	FR	12	27000000	Left Back	https://images.fotmob.com/image_resources/playerimages/623537.png
592	Francisco Garcia	1999-08-14	169	ES	9	18000000	Left Back	https://images.fotmob.com/image_resources/playerimages/750028.png
593	Éder Militao	1998-01-18	186	BR	25	70000000	Center Back	https://images.fotmob.com/image_resources/playerimages/844415.png
594	Raul Asencio	2003-02-13	184	ES	0	33000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1580528.png
595	Luka Modric	1985-09-09	174	HR	116	6000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/31097.png
596	Daniel Ceballos	1996-08-07	176	ES	25	7000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/531629.png
597	Federico Valverde	1998-07-22	182	UY	48	130000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/743533.png
598	Aurélien Tchouaméni	2000-01-27	185	FR	19	95000000	Center Back	https://images.fotmob.com/image_resources/playerimages/914458.png
599	Eduardo Camavinga	2002-11-10	182	FR	14	84000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1015185.png
600	Jude Bellingham	2003-06-29	186	GB-ENG	75	190000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1077894.png
601	Kylian Mbappé	1998-12-20	178	FR	375	190000000	Striker	https://images.fotmob.com/image_resources/playerimages/701154.png
602	Brahim Diaz	1999-08-03	170	MA	54	45000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/750027.png
603	Vinicius Junior	2000-07-12	177	BR	135	210000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/846033.png
604	Rodrygo	2001-01-09	174	BR	96	102000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/895362.png
605	Arda Güler	2005-02-25	176	TR	26	47000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1253890.png
606	Endrick	2006-07-21	173	BR	34	50000000	Striker	https://images.fotmob.com/image_resources/playerimages/1406729.png
607	Jan Oblak	1993-01-07	189	SI	0	25000000	Keeper	https://images.fotmob.com/image_resources/playerimages/177126.png
608	Juan Musso	1994-05-06	191	AR	0	6000000	Keeper	https://images.fotmob.com/image_resources/playerimages/389050.png
609	Antonio Gomis	2003-05-20	188	ES	0	200000	keeper	https://images.fotmob.com/image_resources/playerimages/1338967.png
610	Axel Witsel	1989-01-12	186	BE	92	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/39591.png
611	César Azpilicueta	1989-08-28	178	ES	22	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/72541.png
612	José Giménez	1995-01-20	185	UY	21	27000000	Center Back	https://images.fotmob.com/image_resources/playerimages/474589.png
613	Clément Lenglet	1995-06-17	186	FR	23	11000000	Center Back	https://images.fotmob.com/image_resources/playerimages/488412.png
614	Reinildo	1994-01-21	178	MZ	10	10000000	Center Back	https://images.fotmob.com/image_resources/playerimages/600524.png
615	Marcos Llorente	1995-01-30	180	ES	37	40000000	Right Back	https://images.fotmob.com/image_resources/playerimages/602563.png
616	Robin Le Normand	1996-11-11	187	ES	13	40000000	Center Back	https://images.fotmob.com/image_resources/playerimages/609516.png
617	Javi Galán	1994-11-19	172	ES	8	8000000	Left Back	https://images.fotmob.com/image_resources/playerimages/695062.png
618	Nahuel Molina	1998-04-06	175	AR	20	35000000	Right Back	https://images.fotmob.com/image_resources/playerimages/726345.png
619	Ilias Kostis	2003-02-27	188	CY	3	350000	Center Back	https://images.fotmob.com/image_resources/playerimages/1407076.png
620	Geronimo Spina	2005-02-09	175	AR	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1684516.png
621	Koke	1992-01-08	176	ES	51	17000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/184533.png
622	Rodrigo De Paul	1994-05-24	178	AR	59	35000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/324578.png
623	Conor Gallagher	2000-02-06	182	GB-ENG	34	50000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/966027.png
624	Rodrigo Riquelme	2000-04-02	174	ES	26	23000000	Left Wing-Back	https://images.fotmob.com/image_resources/playerimages/1072200.png
625	Samuel Dias Lino	1999-12-23	178	BR	51	25000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1082941.png
626	Giuliano Simeone	2002-12-18	180	AR	45	3500000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1226147.png
627	Javier Serrano	2003-01-16	178	ES	0	500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1279726.png
628	Pablo Barrios	2003-06-15	181	ES	5	52000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1338192.png
629	Antoine Griezmann	1991-03-21	174	FR	334	25000000	Striker	https://images.fotmob.com/image_resources/playerimages/184138.png
630	Ángel Correa	1995-03-09	173	AR	109	22000000	Striker	https://images.fotmob.com/image_resources/playerimages/432950.png
631	Alexander Sørloth	1995-12-05	193	NO	174	28000000	Striker	https://images.fotmob.com/image_resources/playerimages/440330.png
632	Thomas Lemar	1995-11-12	172	FR	44	13000000	Striker	https://images.fotmob.com/image_resources/playerimages/468931.png
633	Victor Mollejo	2001-01-21	176	ES	32	3300000	Right Winger	https://images.fotmob.com/image_resources/playerimages/867647.png
634	Julián Álvarez	2000-01-31	170	AR	129	95000000	Striker	https://images.fotmob.com/image_resources/playerimages/974753.png
635	Unai Simon	1997-06-11	190	ES	0	35000000	Keeper	https://images.fotmob.com/image_resources/playerimages/660625.png
636	Julen Agirrezabala	2000-12-26	187	ES	0	5500000	Keeper	https://images.fotmob.com/image_resources/playerimages/1280020.png
637	Yuri Berchiche	1990-02-10	181	ES	28	2400000	Left Back	https://images.fotmob.com/image_resources/playerimages/80295.png
638	Oscar de Marcos	1989-04-14	180	ES	43	1800000	Right Back	https://images.fotmob.com/image_resources/playerimages/181297.png
639	Inigo Lekue	1993-05-04	179	ES	5	3500000	Left Back	https://images.fotmob.com/image_resources/playerimages/616544.png
640	Yeray Álvarez	1995-01-24	183	ES	6	8500000	Center Back	https://images.fotmob.com/image_resources/playerimages/639450.png
641	Unai Nunez	1997-01-30	186	ES	7	6500000	Center Back	https://images.fotmob.com/image_resources/playerimages/805352.png
642	Andoni Gorosabel	1996-08-04	174	ES	3	5500000	Right Back	https://images.fotmob.com/image_resources/playerimages/839893.png
643	Daniel Vivian	1999-07-05	183	ES	12	20000000	Center Back	https://images.fotmob.com/image_resources/playerimages/940743.png
644	Aitor Paredes	2000-04-29	186	ES	11	25000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1191407.png
645	Adama Boiro	2002-06-22	182	ES	3	500000	Left Back	https://images.fotmob.com/image_resources/playerimages/1331249.png
646	Inigo Ruiz de Galarreta	1993-08-06	174	ES	10	5500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/282462.png
647	Mikel Vesga	1993-04-08	191	ES	16	4500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/616545.png
648	Oihan Sancet	2000-04-25	188	ES	50	40000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/950545.png
649	Benat Prados	2001-02-08	180	ES	10	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1229176.png
650	Unai Gomez	2003-05-25	183	ES	11	6500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1436270.png
651	Mikel Jauregizar	2003-11-13	177	ES	6	850000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1553099.png
652	Alex Berenguer	1995-07-04	175	ES	48	20000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/574629.png
653	Inaki Williams	1994-06-15	186	GH	135	30000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/604105.png
654	Gorka Guruzeta	1996-09-12	188	ES	76	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/711231.png
655	Nico Williams	2002-07-12	181	ES	44	74000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1202110.png
656	Alvaro Djalo	1999-08-16	176	ES	39	18000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1355668.png
657	Maroan Sannadi	2001-02-01	192	ES	49	5500000	Striker	https://images.fotmob.com/image_resources/playerimages/1425206.png
658	Diego Conde	1998-10-28	185	ES	0	2500000	Keeper	https://images.fotmob.com/image_resources/playerimages/1022354.png
659	Iker Álvarez	2001-07-25	190	AD	0	230000	Keeper	https://images.fotmob.com/image_resources/playerimages/1101270.png
660	Luiz Junior	2001-01-14	194	BR	0	10900000	Keeper	https://images.fotmob.com/image_resources/playerimages/1187044.png
661	Raul Albiol	1985-09-04	190	ES	19	1600000	Center Back	https://images.fotmob.com/image_resources/playerimages/34029.png
662	Kiko	1991-02-02	171	ES	17	1800000	Right Back	https://images.fotmob.com/image_resources/playerimages/175311.png
663	Eric Bailly	1994-04-12	187	CI	5	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/574200.png
664	Alfonso Pedraza	1996-04-09	182	ES	35	6000000	Left Back	https://images.fotmob.com/image_resources/playerimages/629594.png
665	Juan Foyth	1998-01-12	179	AR	6	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/833219.png
666	Logan Costa	2001-04-01	188	CV	9	12000000	Center Back	https://images.fotmob.com/image_resources/playerimages/922877.png
667	Sergi Cardona	1999-07-08	185	ES	4	6500000	Left Back	https://images.fotmob.com/image_resources/playerimages/1059657.png
668	Willy Kambwala	2004-08-25	192	FR	0	5500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1344550.png
669	Arnau Solà	2003-04-04	179	ES	1	450000	Left Back	https://images.fotmob.com/image_resources/playerimages/1389477.png
670	Pau Navarro	2005-04-25	175	ES	3	1300000	Right Back	https://images.fotmob.com/image_resources/playerimages/1531887.png
671	Daniel Parejo	1989-04-16	181	ES	95	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/75307.png
672	Denis Suárez	1994-01-06	181	ES	39	1800000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/282281.png
673	Santi Comesana	1996-10-05	184	ES	27	7000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/671865.png
674	Pape Gueye	1999-01-24	189	SN	13	6500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/844544.png
675	Álex Baena	2001-07-20	174	ES	38	45000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/942372.png
676	Tajon Buchanan	1999-02-08	183	CA	24	9000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1026135.png
677	Yéremi Pino	2002-10-20	172	ES	29	35000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1047676.png
678	Ilias Akhomach	2004-04-16	175	MA	12	18000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1311915.png
679	Dani Requena	2004-02-12	186	ES	3	450000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1481503.png
680	Gerard Moreno	1992-04-07	180	ES	190	13000000	Striker	https://images.fotmob.com/image_resources/playerimages/246438.png
681	Ayoze Pérez	1993-07-29	178	ES	113	7500000	Striker	https://images.fotmob.com/image_resources/playerimages/479020.png
682	Nicolas Pépé	1995-05-29	178	CI	111	8500000	Striker	https://images.fotmob.com/image_resources/playerimages/575735.png
683	Thierno Barry	2002-10-21	195	FR	60	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/1398392.png
684	Adrian	1987-01-03	190	ES	0	600000	Keeper	https://images.fotmob.com/image_resources/playerimages/169756.png
685	Francisco Vieites	1999-05-07	187	ES	0	550000	Keeper	https://images.fotmob.com/image_resources/playerimages/930288.png
686	Guilherme Fernandes	2001-03-28	191	PT	0	250000	keeper	https://images.fotmob.com/image_resources/playerimages/1532197.png
687	Ricardo Rodriguez	1992-08-25	180	CH	42	4000000	Left Back	https://images.fotmob.com/image_resources/playerimages/115591.png
688	Marc Bartra	1991-01-15	184	ES	31	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/195305.png
689	Diego Llorente	1993-08-16	185	ES	23	7200000	Center Back	https://images.fotmob.com/image_resources/playerimages/420568.png
690	Hector Bellerin	1995-03-19	178	ES	10	4500000	Right Back	https://images.fotmob.com/image_resources/playerimages/427438.png
691	Youssouf Sabaly	1993-03-05	174	SN	6	2800000	Right Back	https://images.fotmob.com/image_resources/playerimages/467689.png
692	Aitor Ruibal	1996-03-22	176	ES	37	4000000	Right Back	https://images.fotmob.com/image_resources/playerimages/676533.png
693	Romain Perraud	1997-09-22	173	FR	24	5500000	Left Back	https://images.fotmob.com/image_resources/playerimages/815465.png
694	Natan	2001-02-06	188	BR	6	12000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1188375.png
695	Lucas Alcázar	2002-07-11	181	ES	1	150000	defender	https://images.fotmob.com/image_resources/playerimages/1324100.png
696	Isco	1992-04-21	176	ES	122	9000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/191315.png
697	William Carvalho	1992-04-07	190	PT	36	4000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/257865.png
698	Giovani Lo Celso	1996-04-09	177	AR	49	15000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/604126.png
699	Marc Roca	1996-11-26	184	ES	17	11000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/640220.png
700	Pablo Fornals	1996-02-22	178	ES	46	17000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/683450.png
701	Johnny Cardoso	2001-09-20	182	US	11	25000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1173678.png
703	Mateo Flores	2004-04-07	175	ES	0	0	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1664552.png
704	Carlos Guirao	2003-04-27	175	ES	4	0	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1669636.png
705	Cédric Bakambu	1991-04-11	183	CD	217	2000000	Striker	https://images.fotmob.com/image_resources/playerimages/201939.png
706	Ezequiel Ávila	1994-02-06	179	AR	60	2800000	Right Winger	https://images.fotmob.com/image_resources/playerimages/361724.png
707	Juan Hernández	1999-04-20	176	CO	126	18000000	Striker	https://images.fotmob.com/image_resources/playerimages/852071.png
709	Abdessamad Ezzalzouli	2001-12-17	177	MA	34	10000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1209399.png
710	Jesus Rodriguez	2005-11-21	175	ES	11	11300000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1624039.png
711	Pablo Garcia	2006-08-15	175	ES	4	90000	forward	https://images.fotmob.com/image_resources/playerimages/1662379.png
712	Vicente Guaita	1987-01-10	190	ES	0	1000000	Keeper	https://images.fotmob.com/image_resources/playerimages/109222.png
713	Iván Villar	1997-07-09	183	ES	0	1800000	Keeper	https://images.fotmob.com/image_resources/playerimages/786630.png
714	César Fernández	2004-01-28	181	ES	0	300000	keeper	https://images.fotmob.com/image_resources/playerimages/1344612.png
715	Marcos Alonso	1990-12-28	188	ES	45	2100000	Center Back	https://images.fotmob.com/image_resources/playerimages/196169.png
716	Javier Manquillo	1994-05-05	178	ES	2	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/299984.png
717	Carl Starfelt	1995-06-01	185	SE	11	5500000	Center Back	https://images.fotmob.com/image_resources/playerimages/497662.png
718	Jailson	1995-09-07	187	BR	9	1900000	Center Back	https://images.fotmob.com/image_resources/playerimages/637726.png
719	Carlos Dominguez	2001-02-11	187	ES	2	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1254217.png
720	Martin Conde	2003-03-25	167	ES	6	0	defender	https://images.fotmob.com/image_resources/playerimages/1419315.png
721	Javi Rodriguez	2003-06-26	175	ES	10	300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1435439.png
722	Franco Cervi	1994-05-26	165	AR	36	2000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/541588.png
723	Mihailo Ristic	1995-10-31	183	RS	12	1300000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/588562.png
724	Fran Beltrán	1999-02-03	170	ES	9	7000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/785511.png
725	Oscar Mingueza	1999-05-13	184	ES	7	21000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/952095.png
726	Iker Losada	2001-08-01	192	ES	27	1500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1082930.png
727	Sergio Carreira	2000-10-13	170	ES	4	1600000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1106742.png
728	Ilaix Moriba	2003-01-19	185	GN	7	3200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1109046.png
729	Hugo Sotelo	2003-12-19	180	ES	2	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1254218.png
730	Hugo Álvarez	2003-07-02	185	ES	13	2000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1308414.png
731	Damian Rodriguez	2003-03-17	180	ES	5	600000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1367987.png
732	Iago Aspas	1987-08-01	176	ES	228	3500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/174472.png
733	Borja Iglesias	1993-01-17	187	ES	178	5000000	Striker	https://images.fotmob.com/image_resources/playerimages/609505.png
734	Alfon González	1999-05-04	172	ES	43	350000	Right Winger	https://images.fotmob.com/image_resources/playerimages/926643.png
735	Williot Swedberg	2004-02-01	185	SE	23	5500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1272740.png
736	Pablo Durán	2001-05-25	176	ES	29	400000	Striker	https://images.fotmob.com/image_resources/playerimages/1322858.png
737	Jones El-Abdellaoui	2006-01-12	184	NO	32	2000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1379196.png
738	Fer Lopez	2004-05-24	175	ES	15	300000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1573122.png
739	Iván Cuéllar	1984-05-27	185	ES	0	150000	Keeper	https://images.fotmob.com/image_resources/playerimages/33630.png
740	Dominik Greif	1997-04-06	197	SK	1	1500000	Keeper	https://images.fotmob.com/image_resources/playerimages/651910.png
741	Pere Garcia	2002-03-22	193	ES	0	330000	Keeper	https://images.fotmob.com/image_resources/playerimages/1169369.png
742	Leo Román	2000-07-06	189	ES	0	1000000	Keeper	https://images.fotmob.com/image_resources/playerimages/1187702.png
743	Johan Mojica	1992-08-21	185	CO	15	2500000	Left Back	https://images.fotmob.com/image_resources/playerimages/474673.png
744	Martin Valjent	1995-12-11	180	SK	9	6500000	Center Back	https://images.fotmob.com/image_resources/playerimages/521846.png
745	Antonio Raillo	1991-10-08	186	ES	24	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/640231.png
746	Pablo Maffeo	1997-07-12	173	AR	6	5500000	Right Back	https://images.fotmob.com/image_resources/playerimages/673356.png
747	Toni Lato	1997-11-21	173	ES	4	3000000	Left Back	https://images.fotmob.com/image_resources/playerimages/674518.png
748	Mateu Morey	2000-03-02	173	ES	3	900000	Right Back	https://images.fotmob.com/image_resources/playerimages/844478.png
749	José Copete	1999-10-10	190	ES	3	3300000	Center Back	https://images.fotmob.com/image_resources/playerimages/896402.png
750	David Lopez	2003-02-03	195	ES	3	130000	Center Back	https://images.fotmob.com/image_resources/playerimages/1552991.png
751	Daniel Rodriguez	1988-06-06	177	ES	60	1500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/213516.png
752	Sergi Darder	1993-12-22	180	ES	39	7000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/282472.png
753	Omar Mascarell	1993-02-02	181	GQ	13	1300000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/359191.png
754	Manu Morlanes	1999-01-12	178	ES	9	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/784241.png
755	Valery Fernández	1999-11-23	179	ES	13	2000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/977760.png
756	Robert Navarro	2002-04-12	178	ES	30	6000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1011117.png
757	Antonio Sánchez	1997-04-22	179	ES	12	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1055327.png
758	Samu	2000-11-27	183	PT	5	13000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1130583.png
759	Jan Salas	2005-08-10	182	ES	11	35000	midfielder	https://images.fotmob.com/image_resources/playerimages/1673117.png
760	Abdon Prats	1992-12-07	178	ES	116	1800000	Striker	https://images.fotmob.com/image_resources/playerimages/245311.png
761	Takuma Asano	1994-11-10	173	JP	92	5000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/430856.png
762	Vedat Muriqi	1994-04-24	194	XK	149	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/517052.png
763	Cyle Larin	1995-04-17	187	CA	144	4500000	Striker	https://images.fotmob.com/image_resources/playerimages/544312.png
764	Chiquinho	2000-02-05	179	PT	11	2700000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1127007.png
765	Marc Hidalgo	2006-12-01	175	ES	6	0	Left Winger	https://images.fotmob.com/image_resources/playerimages/1675933.png
766	Alex Remiro	1995-03-24	192	ES	0	22000000	Keeper	https://images.fotmob.com/image_resources/playerimages/616539.png
767	Unai Marrero	2001-10-09	189	ES	0	400000	Keeper	https://images.fotmob.com/image_resources/playerimages/1217043.png
768	Hamari Traoré	1992-01-27	175	ML	14	8000000	Right Back	https://images.fotmob.com/image_resources/playerimages/426892.png
769	Aritz Elustondo	1994-03-28	178	ES	18	7000000	Center Back	https://images.fotmob.com/image_resources/playerimages/607148.png
770	Nayef Aguerd	1996-03-30	190	MA	18	30000000	Center Back	https://images.fotmob.com/image_resources/playerimages/617310.png
771	Álvaro Odriozola	1995-12-14	178	ES	9	5100000	Right Back	https://images.fotmob.com/image_resources/playerimages/636570.png
772	Igor Zubeldia	1997-03-30	180	ES	7	16000000	Center Back	https://images.fotmob.com/image_resources/playerimages/698653.png
773	Aihen Munoz	1997-08-16	175	ES	1	7000000	Left Back	https://images.fotmob.com/image_resources/playerimages/999159.png
774	Jon Pacheco	2001-01-08	184	ES	2	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1112072.png
775	Javi Lopez	2002-03-25	183	ES	1	7500000	Left Back	https://images.fotmob.com/image_resources/playerimages/1159181.png
776	Jon Aramburu	2002-07-23	174	VE	6	15000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1249284.png
777	Jon Martin	2006-04-23	187	ES	3	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1523234.png
778	Brais Méndez	1997-01-07	187	ES	58	35000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/640122.png
779	Luka Sucic	2002-09-08	185	HR	33	15000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/959597.png
780	Martin Zubimendi	1999-02-02	180	ES	15	55000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1031325.png
781	Jon Olasagasti	2000-08-16	176	ES	20	1500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1131957.png
782	Arsen Zakharyan	2003-05-26	180	RU	31	14000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1175610.png
783	Benat Turrientes	2002-01-31	181	ES	6	29000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1210647.png
784	Pablo Marin	2003-07-03	178	ES	15	2000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1293912.png
785	Sheraldo Becker	1995-02-09	180	SR	58	13000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/495222.png
786	Mikel Oyarzabal	1997-04-21	180	ES	140	55000000	Striker	https://images.fotmob.com/image_resources/playerimages/678234.png
787	Sergio Gomez	2000-09-04	171	ES	34	13000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/844477.png
788	Takefusa Kubo	2001-06-04	174	JP	52	55000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/848289.png
789	Ander Barrenetxea	2001-12-27	178	ES	28	23000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1002618.png
790	Orri Oskarsson	2004-08-29	186	IS	55	5500000	Striker	https://images.fotmob.com/image_resources/playerimages/1097229.png
791	Mikel Goti	2002-05-23	183	ES	27	0	forward	https://images.fotmob.com/image_resources/playerimages/1340594.png
792	Dani Diaz	2006-06-22	167	ES	2	0	forward	https://images.fotmob.com/image_resources/playerimages/1712125.png
793	Alex Marchal	2007-09-17	175	ES	0	250000	forward	https://images.fotmob.com/image_resources/playerimages/1721611.png
794	Augusto Batalla	1996-04-30	186	AR	0	6500000	Keeper	https://images.fotmob.com/image_resources/playerimages/621415.png
795	Dani Cárdenas	1997-03-28	185	ES	0	2200000	Keeper	https://images.fotmob.com/image_resources/playerimages/1041445.png
796	Florian Lejeune	1991-05-20	189	FR	25	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/184521.png
797	Aridane Hernández	1989-03-23	186	GQ	9	1000000	Center Back	https://images.fotmob.com/image_resources/playerimages/231821.png
798	Iván Balliu	1992-01-01	175	AL	4	2500000	Right Back	https://images.fotmob.com/image_resources/playerimages/264885.png
799	Alfonso Espino	1992-01-05	171	UY	9	3000000	Left Back	https://images.fotmob.com/image_resources/playerimages/526968.png
800	Abdul Mumin	1998-06-06	188	GH	4	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/776591.png
801	Andrei Ratiu	1998-06-20	183	RO	8	15000000	Right Back	https://images.fotmob.com/image_resources/playerimages/970578.png
802	Pep Chavarria	1998-04-10	174	ES	5	3000000	Left Back	https://images.fotmob.com/image_resources/playerimages/988805.png
803	Pelayo Fernandez	2003-04-29	193	ES	1	200000	Center Back	https://images.fotmob.com/image_resources/playerimages/1411818.png
804	Oscar Trejo	1988-04-26	180	AR	76	2000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/21414.png
805	Gerard Gumbau	1994-12-18	188	ES	20	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/522234.png
806	Unai Lopez	1995-10-30	169	ES	21	4000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/571615.png
807	Jonathan Montiel	1998-09-03	173	ES	21	1700000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/710807.png
808	Pedro Diaz	1998-06-05	189	ES	32	2600000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/715069.png
809	Pathé Ciss	1994-03-16	183	SN	21	3000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/872396.png
810	Oscar Valentin	1994-08-20	177	ES	5	5000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/956622.png
811	Marco de las Sias	2005-12-29	175	ES	5	20000	midfielder	https://images.fotmob.com/image_resources/playerimages/1662963.png
812	Raul de Tomas	1994-10-17	178	ES	138	3000000	Striker	https://images.fotmob.com/image_resources/playerimages/359196.png
813	Álvaro Garcia	1992-10-27	168	ES	70	0	Left Winger	https://images.fotmob.com/image_resources/playerimages/474658.png
814	Adrián Embarba	1992-05-07	177	ES	53	3000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/482331.png
815	Isi Palazon	1994-12-27	169	ES	55	9000000	Striker	https://images.fotmob.com/image_resources/playerimages/638010.png
816	Sergi Guardiola	1991-05-29	180	ES	90	600000	Striker	https://images.fotmob.com/image_resources/playerimages/638120.png
817	Jorge de Frutos	1997-02-20	173	ES	40	5000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/797901.png
818	Randy Nteka	1997-12-06	189	AO	33	2000000	Striker	https://images.fotmob.com/image_resources/playerimages/915264.png
819	Sergio Camello	2001-02-10	177	ES	50	4000000	Striker	https://images.fotmob.com/image_resources/playerimages/980422.png
820	Etienne Eto'o Pineda	2002-08-18	189	CM	44	0	forward	https://images.fotmob.com/image_resources/playerimages/1670225.png
821	David Soria	1993-04-04	192	ES	0	5500000	Keeper	https://images.fotmob.com/image_resources/playerimages/581919.png
822	Jiri Letacek	1999-01-09	196	CZ	0	650000	Keeper	https://images.fotmob.com/image_resources/playerimages/1178641.png
823	Jorge Benito	2006-06-06	182	ES	0	40000	keeper	https://images.fotmob.com/image_resources/playerimages/1526855.png
824	Djordjije Medenica	2006-11-17	175	CZ	0	15000	keeper	https://images.fotmob.com/image_resources/playerimages/1605815.png
825	Diego Ferrer	2007-04-17	175	ES	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1669215.png
826	Allan Nyom	1988-05-10	188	CM	9	850000	Right Back	https://images.fotmob.com/image_resources/playerimages/213809.png
827	Djené	1991-12-31	176	TG	2	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/421365.png
828	Diego Rico	1993-02-23	183	ES	11	1500000	Left Back	https://images.fotmob.com/image_resources/playerimages/488718.png
829	Domingos Duarte	1995-03-10	190	PT	15	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/566425.png
830	Omar Alderete	1996-12-26	188	PY	14	5500000	Center Back	https://images.fotmob.com/image_resources/playerimages/751998.png
831	Juan Berrocal	1999-02-05	184	ES	4	1000000	Center Back	https://images.fotmob.com/image_resources/playerimages/873838.png
832	Juan Iglesias	1998-07-03	185	ES	1	3000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1102289.png
833	David Argüelles	2002-01-10	175	ES	4	65000	Left Back	https://images.fotmob.com/image_resources/playerimages/1187730.png
834	Guillem Trilla Cortinas	2003-02-04	175	ES	7	0	defender	https://images.fotmob.com/image_resources/playerimages/1679974.png
835	Ismael Bekhoucha	2004-11-20	175	MA	0	15000	defender	https://images.fotmob.com/image_resources/playerimages/1705340.png
836	Luca Lohr	2002-08-19	175	ES	2	90000	defender	https://images.fotmob.com/image_resources/playerimages/1705349.png
837	Juan Bernat	1993-03-01	172	ES	24	2500000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/282691.png
838	Mauro Arambarri	1995-09-30	174	UY	19	6000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/625340.png
839	Luis Milla	1994-10-07	175	ES	25	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/638090.png
840	Carles Pérez	1998-02-16	173	ES	34	2500000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/873297.png
841	Alex Sola	1999-06-09	178	ES	5	3500000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/895953.png
842	Ramon Terrats	2000-10-18	181	ES	7	3500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1202587.png
843	Peter González	2002-07-25	180	DO	14	3500000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1229280.png
844	Jesus Santiago	2004-05-25	192	ES	2	1500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1358337.png
845	Alberto Risco	2005-08-30	159	ES	0	50000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1637438.png
846	Coba da Costa	2002-07-26	175	ES	12	3000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1676905.png
847	Juanmi	1993-05-20	169	ES	93	4000000	Striker	https://images.fotmob.com/image_resources/playerimages/191873.png
848	Borja Mayoral	1997-04-05	181	ES	115	18000000	Striker	https://images.fotmob.com/image_resources/playerimages/635772.png
849	Bertug Yildirim	2002-07-12	186	TR	21	3500000	Striker	https://images.fotmob.com/image_resources/playerimages/1282765.png
850	Álvaro Rodriguez	2004-07-14	193	UY	30	4000000	Striker	https://images.fotmob.com/image_resources/playerimages/1327406.png
851	Chrisantus Uche	2003-05-19	190	NG	3	400000	Striker	https://images.fotmob.com/image_resources/playerimages/1580704.png
852	Martin Cuellar	2007-03-26	175	ES	0	15000	forward	https://images.fotmob.com/image_resources/playerimages/1705373.png
853	Aitor Fernández	1991-05-03	182	ES	0	1800000	Keeper	https://images.fotmob.com/image_resources/playerimages/213471.png
854	Sergio Herrera	1993-06-05	192	ES	0	7000000	Keeper	https://images.fotmob.com/image_resources/playerimages/683762.png
855	Juan Cruz	1992-07-28	180	ES	8	3000000	Left Back	https://images.fotmob.com/image_resources/playerimages/243419.png
856	Unai Garcia	1992-02-03	186	ES	18	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/451941.png
857	Alejandro Catena	1994-10-28	194	ES	15	5000000	Center Back	https://images.fotmob.com/image_resources/playerimages/814663.png
858	Jesus Areso	1999-07-02	182	ES	1	7000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1037537.png
859	Jorge Herrando	2001-02-28	190	ES	10	7000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1098365.png
860	Flavien Boyomo	2001-10-07	184	CM	5	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1187734.png
861	Diego Moreno	2001-06-21	177	ES	3	700000	Right Back	https://images.fotmob.com/image_resources/playerimages/1231098.png
862	Abel Bretones	2000-08-21	188	ES	8	2000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1323398.png
863	Ismael Sierra	2003-03-17	192	ES	1	180000	Center Back	https://images.fotmob.com/image_resources/playerimages/1433007.png
864	Moi Gomez	1994-06-23	174	ES	40	4000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/262592.png
865	Lucas Torro	1994-07-19	188	ES	12	5000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/303879.png
866	Jon Moncayola	1998-05-13	189	ES	13	6000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/921825.png
867	Aimar Oroz	2001-11-27	177	ES	25	18000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1054786.png
868	Pablo Ibánez	1998-09-20	179	ES	17	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1238154.png
869	Iker Munoz	2002-11-05	179	ES	7	6000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1323863.png
870	Ante Budimir	1991-07-22	190	HR	154	5500000	Striker	https://images.fotmob.com/image_resources/playerimages/251269.png
871	Rubén Pena	1991-07-18	170	ES	21	3000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/364239.png
872	Rubén Garcia	1993-07-14	171	ES	46	2000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/384413.png
873	Enrique Barja	1997-04-01	178	ES	28	3000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/574624.png
874	José Arnáiz	1995-04-15	176	ES	62	3000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/639133.png
875	Raul Garcia	2000-11-03	191	ES	83	5000000	Striker	https://images.fotmob.com/image_resources/playerimages/1094778.png
876	Bryan Zaragoza	2001-09-09	164	ES	21	12000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1202525.png
877	Stole Dimitrievski	1993-12-23	190	MK	0	4500000	Keeper	https://images.fotmob.com/image_resources/playerimages/254241.png
878	Jaume Domenech	1990-11-05	186	ES	0	850000	Keeper	https://images.fotmob.com/image_resources/playerimages/489240.png
879	Giorgi Mamardashvili	2000-09-29	197	GE	0	45000000	Keeper	https://images.fotmob.com/image_resources/playerimages/948800.png
880	Dimitri Foulquier	1993-03-23	183	FR	8	3000000	Right Back	https://images.fotmob.com/image_resources/playerimages/261609.png
881	José Gayà	1995-05-25	172	ES	19	30000000	Left Back	https://images.fotmob.com/image_resources/playerimages/391058.png
882	Mouctar Diakhaby	1996-12-19	189	GN	30	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/561198.png
883	Max Aarons	2000-01-04	178	GB-ENG	6	20000000	Right Back	https://images.fotmob.com/image_resources/playerimages/956621.png
884	Thierry Correia	1999-03-09	179	PT	3	8000000	Right Back	https://images.fotmob.com/image_resources/playerimages/992052.png
885	Jesus Vázquez	2003-01-02	182	ES	2	4000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1220187.png
886	Cristhian Mosquera	2004-06-27	191	ES	1	25000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1298907.png
887	César Tárrega	2002-02-26	193	ES	7	1800000	Center Back	https://images.fotmob.com/image_resources/playerimages/1311985.png
888	Rodrigo Abajas	2003-05-12	175	ES	2	130000	Left Back	https://images.fotmob.com/image_resources/playerimages/1443858.png
889	Yarek Gasiorowski	2005-01-12	190	ES	7	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1506480.png
890	Luis Rioja	1993-10-16	173	ES	44	4000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/638070.png
891	Pepelu	1998-08-11	185	ES	29	21000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/673689.png
892	Sergi Canos	1997-02-02	176	ES	47	3000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/673937.png
893	André Almeida	2000-05-30	172	PT	9	18000000	Striker	https://images.fotmob.com/image_resources/playerimages/777028.png
894	Hugo Guillamon	2000-01-31	178	ES	11	10000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1120936.png
895	Javier Guerra	2003-05-13	187	ES	8	23000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1284429.png
896	Fran Pérez	2002-09-09	176	ES	18	10000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1284430.png
897	Diego Lopez	2002-05-13	172	ES	31	18000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1284434.png
898	Enzo Barrenechea	2001-05-22	186	AR	8	8000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1352923.png
899	Warren Madrigal	2004-07-24	175	CR	26	350000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1431651.png
900	Umar Sadiq	1997-02-02	192	NG	90	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/590494.png
901	Rafa Mir	1997-06-18	189	ES	90	3000000	Striker	https://images.fotmob.com/image_resources/playerimages/640492.png
902	Hugo Duro	1999-11-10	180	ES	72	20000000	Striker	https://images.fotmob.com/image_resources/playerimages/929838.png
903	Ivan Jaime	2000-09-26	180	ES	30	7500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1009832.png
904	Hamza Bellari	2003-03-11	175	ES	9	130000	forward	https://images.fotmob.com/image_resources/playerimages/1607524.png
905	Ørjan Håskjold Nyland	1990-09-10	192	NO	0	1800000	Keeper	https://images.fotmob.com/image_resources/playerimages/73409.png
906	Álvaro Fernández	1998-04-13	185	ES	0	2500000	Keeper	https://images.fotmob.com/image_resources/playerimages/796781.png
907	Matias Árbol	2002-09-12	184	ES	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1417831.png
908	Marcao	1996-06-05	185	BR	8	6000000	Center Back	https://images.fotmob.com/image_resources/playerimages/753593.png
909	Adrià Pedrosa	1998-05-13	172	ES	14	5000000	Left Back	https://images.fotmob.com/image_resources/playerimages/927646.png
910	Tanguy Nianzou	2002-06-07	187	FR	11	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1070617.png
911	Loic Badé	2000-04-11	191	FR	8	27000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1119461.png
912	José Ángel Carmona	2002-01-29	183	ES	4	5500000	Right Back	https://images.fotmob.com/image_resources/playerimages/1281461.png
913	Kike Salas	2002-04-23	186	ES	7	13000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1327489.png
914	Nemanja Gudelj	1991-11-16	187	RS	49	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/178753.png
915	Suso	1993-11-19	176	ES	45	5000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/280276.png
916	Saul Niguez	1994-11-21	183	ES	71	8000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/309334.png
917	Djibril Sow	1997-02-06	184	CH	22	8000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/707970.png
918	Ruben Vargas	1998-08-05	174	CH	46	7100000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/860752.png
919	Albert Sambi Lokonga	1999-10-22	183	BE	6	12000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/901495.png
920	Lucien Agoume	2002-02-09	185	FR	5	6300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/971790.png
921	Gerard Fernandez	2002-10-04	172	ES	28	0	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1132607.png
922	Juanlu Sánchez	2003-08-15	186	ES	16	17000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1158512.png
923	Manu Bueno	2004-07-27	178	ES	4	400000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1428849.png
924	Dodi Lukebakio	1997-09-24	187	BE	72	15000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/688876.png
925	Chidera Ejuke	1998-01-02	176	NG	43	5400000	Left Winger	https://images.fotmob.com/image_resources/playerimages/837270.png
926	Akor Adams	2000-01-29	190	NG	54	14000000	Striker	https://images.fotmob.com/image_resources/playerimages/958640.png
927	Isaac Romero	2000-05-18	183	ES	42	23000000	Striker	https://images.fotmob.com/image_resources/playerimages/1130991.png
928	Leandro Antonetti	2003-01-13	175	PR	30	0	Striker	https://images.fotmob.com/image_resources/playerimages/1362632.png
929	Stanis Idumbo Muzambo	2005-06-29	170	BE	8	900000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1366936.png
930	Fernando Pacheco	1992-05-18	187	ES	0	3000000	Keeper	https://images.fotmob.com/image_resources/playerimages/241059.png
931	Joan Garcia	2001-05-04	191	ES	0	21000000	Keeper	https://images.fotmob.com/image_resources/playerimages/1167220.png
932	Ángel Fortuno	2001-10-05	183	ES	0	350000	keeper	https://images.fotmob.com/image_resources/playerimages/1184772.png
933	Pol Tristan	2002-03-18	188	ES	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1559812.png
934	Leandro Cabrera	1991-06-17	187	UY	19	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/169586.png
935	Sergi Gomez	1992-03-28	185	ES	7	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/358148.png
936	Brian Oliván	1994-04-01	179	ES	8	3000000	Left Back	https://images.fotmob.com/image_resources/playerimages/527556.png
937	Pere Milla	1992-09-23	179	ES	77	3000000	Left Back	https://images.fotmob.com/image_resources/playerimages/593129.png
938	Álvaro Tejero	1996-07-20	172	ES	14	1900000	Right Back	https://images.fotmob.com/image_resources/playerimages/671685.png
939	Fernando Calero	1995-09-14	183	ES	9	2200000	Center Back	https://images.fotmob.com/image_resources/playerimages/839232.png
940	Marash Kumbulla	2000-02-08	185	AL	7	4500000	Center Back	https://images.fotmob.com/image_resources/playerimages/872362.png
941	Pablo Ramon	2001-06-30	186	ES	3	250000	Center Back	https://images.fotmob.com/image_resources/playerimages/982734.png
942	Omar El Hilali	2003-09-12	183	MA	0	3300000	Right Back	https://images.fotmob.com/image_resources/playerimages/1208708.png
943	Carlos Romero	2001-10-29	177	ES	2	1500000	Left Back	https://images.fotmob.com/image_resources/playerimages/1395964.png
944	Pol Lozano	1999-10-06	177	ES	2	1500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/750031.png
945	Álvaro Aguado	1996-05-01	174	ES	14	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/795309.png
946	Alex Kral	1998-05-19	185	CZ	7	4800000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/836797.png
947	Edu Exposito	1996-08-01	179	ES	23	3000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/837089.png
948	José Gragera	2000-05-14	186	ES	7	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/970550.png
949	Jofre Carreras	2001-06-17	173	ES	14	2500000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1184777.png
950	Urko González	2001-03-20	189	ES	0	1200000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1187767.png
951	Antoniu Roca	2002-09-05	175	ES	3	300000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1323403.png
952	Rafel Bauza	2005-01-30	183	ES	1	200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1609364.png
953	Roger Hinojo	2005-02-21	175	ES	1	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1727689.png
954	Javier Puado	1998-05-25	177	ES	65	8500000	Striker	https://images.fotmob.com/image_resources/playerimages/846966.png
955	Walid Cheddira	1998-01-22	187	MA	47	6500000	Striker	https://images.fotmob.com/image_resources/playerimages/1078113.png
956	Alejo Veliz	2003-09-19	187	AR	27	9000000	Striker	https://images.fotmob.com/image_resources/playerimages/1250658.png
957	Roberto Fernández	2002-07-03	183	ES	39	3660000	Striker	https://images.fotmob.com/image_resources/playerimages/1252373.png
958	Omar Sadik	2004-03-22	175	MA	13	350000	Striker	https://images.fotmob.com/image_resources/playerimages/1541976.png
959	Juan Carlos	1988-01-20	185	ES	1	300000	Keeper	https://images.fotmob.com/image_resources/playerimages/246422.png
960	Paulo Gazzaniga	1992-01-02	196	AR	0	3500000	Keeper	https://images.fotmob.com/image_resources/playerimages/278285.png
961	Vladyslav Krapyvtsov	2005-06-25	188	UA	0	50000	keeper	https://images.fotmob.com/image_resources/playerimages/1526728.png
962	Aleksandar Andreev	2006-03-25	190	BG	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1692204.png
963	Daley Blind	1990-03-09	180	NL	25	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/161012.png
964	Juanpe	1991-04-30	189	ES	20	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/174862.png
965	David Lopez	1989-10-09	185	ES	30	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/215584.png
966	Ladislav Krejci	1999-04-20	187	CZ	59	15500000	Center Back	https://images.fotmob.com/image_resources/playerimages/798029.png
967	Miguel Gutiérrez	2001-07-27	180	ES	13	22000000	Left Back	https://images.fotmob.com/image_resources/playerimages/942379.png
968	Alejandro Francés	2002-08-01	180	ES	5	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1112511.png
969	Arnau Martinez	2003-04-25	182	ES	11	15000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1194892.png
970	Antal Yaakobishvili	2004-07-12	193	HU	3	50000	Center Back	https://images.fotmob.com/image_resources/playerimages/1600978.png
971	Ferran Ruiz	2003-04-26	172	ES	1	15000	defender	https://images.fotmob.com/image_resources/playerimages/1692219.png
972	Oriol Romeu	1991-09-24	183	ES	13	2500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/212470.png
973	Donny van de Beek	1997-04-18	181	NL	64	5000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/612836.png
974	Arthur	1996-08-12	171	BR	14	5500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/654044.png
975	Yangel Herrera	1998-01-07	182	VE	34	30000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/730901.png
976	Iván Martin	1999-02-14	178	ES	13	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/967871.png
977	Ricard Artero	2003-02-05	181	ES	5	220000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1287821.png
978	Jhon Solis	2004-10-03	186	CO	1	2500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1433032.png
979	Enric Garcia	2006-01-01	175	ES	8	20000	midfielder	https://images.fotmob.com/image_resources/playerimages/1682180.png
980	Cristhian Stuani	1986-10-12	186	UY	236	2200000	Striker	https://images.fotmob.com/image_resources/playerimages/58294.png
981	Cristian Portu	1992-05-21	167	ES	71	4000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/282692.png
982	Viktor Tsigankov	1997-11-15	175	UA	122	35000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/564847.png
983	Arnaut Danjuma	1997-01-31	179	NL	71	13000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/704151.png
984	Abel Ruiz	2000-01-28	180	ES	91	8500000	Striker	https://images.fotmob.com/image_resources/playerimages/748380.png
985	Bojan Miovski	1999-06-24	189	MK	85	4000000	Striker	https://images.fotmob.com/image_resources/playerimages/846970.png
986	Bryan Gil	2001-02-11	175	ES	23	14000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/970692.png
987	Yaser Asprilla	2003-11-19	185	CO	20	9000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1277380.png
988	Dawda Camara	2002-11-04	175	MR	26	100000	forward	https://images.fotmob.com/image_resources/playerimages/1305565.png
989	Gabriel Misehouy	2005-07-18	173	NL	14	1100000	Striker	https://images.fotmob.com/image_resources/playerimages/1334575.png
990	Raul Martinez	2002-02-23	175	ES	14	20000	forward	https://images.fotmob.com/image_resources/playerimages/1680136.png
991	Papa Dame Ba	2004-09-12	175	SN	7	15000	forward	https://images.fotmob.com/image_resources/playerimages/1690793.png
992	Antonio Sivera	1996-08-11	184	ES	0	6500000	Keeper	https://images.fotmob.com/image_resources/playerimages/530468.png
993	Jesus Owono	2001-03-01	182	GQ	0	250000	Keeper	https://images.fotmob.com/image_resources/playerimages/1088754.png
994	Gregoire Swiderski	2005-10-05	187	CA	0	130000	keeper	https://images.fotmob.com/image_resources/playerimages/1467806.png
995	Aleksandar Sedlar	1991-12-13	178	RS	17	450000	Center Back	https://images.fotmob.com/image_resources/playerimages/671643.png
996	Facundo Garces	1999-09-05	188	AR	3	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/845067.png
997	Nahuel Tenaglia	1996-02-21	182	AR	14	2500000	Right Back	https://images.fotmob.com/image_resources/playerimages/860314.png
998	Abdelkabir Abqar	1999-03-10	188	MA	2	7000000	Center Back	https://images.fotmob.com/image_resources/playerimages/956921.png
999	Manuel Sánchez	2000-08-24	179	ES	4	8300000	Left Back	https://images.fotmob.com/image_resources/playerimages/1052330.png
1000	Moussa Diarra	2000-11-10	195	ML	1	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1054522.png
1001	Iurie Iovu	2002-07-06	196	MD	1	350000	Center Back	https://images.fotmob.com/image_resources/playerimages/1313229.png
1002	Santiago Mourino	2002-02-13	186	UY	1	1400000	Center Back	https://images.fotmob.com/image_resources/playerimages/1407468.png
1003	Adrian Pica	2002-04-25	190	ES	3	200000	Center Back	https://images.fotmob.com/image_resources/playerimages/1557193.png
1004	Joan Jordán	1994-07-06	184	ES	37	4000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/574662.png
1005	Carles Alena	1998-01-05	180	ES	30	2500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/637756.png
1006	Jon Guridi	1995-02-28	179	ES	22	4500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/678192.png
1007	Carlos Protesoni	1998-03-30	185	UY	15	1800000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/799914.png
1008	Antonio Blanco	2000-07-23	175	ES	7	8000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/845998.png
1009	Ander Guevara	1997-07-07	180	ES	4	4500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/873827.png
1010	Hugo Novoa	2003-01-24	182	ES	3	2500000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1175969.png
1011	Pau Cabanes	2005-02-17	179	ES	8	535000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1646375.png
1012	Kike Garcia	1989-11-25	186	ES	133	1300000	Striker	https://images.fotmob.com/image_resources/playerimages/183353.png
1013	Antonio Martinez	1997-06-30	180	ES	60	5000000	Striker	https://images.fotmob.com/image_resources/playerimages/640123.png
1014	Asier Villalibre	1997-09-30	183	ES	69	2600000	Striker	https://images.fotmob.com/image_resources/playerimages/670031.png
1015	Tomas Conechny	1998-03-30	170	AR	31	4300000	Left Winger	https://images.fotmob.com/image_resources/playerimages/688827.png
1016	Carlos Vicente	1999-04-23	179	ES	47	4400000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1229177.png
1017	Carlos Martin	2002-04-22	180	ES	50	4000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1282015.png
1018	Jasper Cillessen	1989-04-22	185	NL	0	1800000	Keeper	https://images.fotmob.com/image_resources/playerimages/212512.png
1019	Dinko Horkas	1999-03-10	192	HR	0	1800000	Keeper	https://images.fotmob.com/image_resources/playerimages/930024.png
1020	Alex Munoz	1994-07-30	185	ES	19	1500000	Left Back	https://images.fotmob.com/image_resources/playerimages/512040.png
1021	Scott McKenna	1996-11-12	188	GB-SCT	10	9000000	Center Back	https://images.fotmob.com/image_resources/playerimages/551805.png
1022	Viti	1997-09-16	170	ES	8	1800000	Right Back	https://images.fotmob.com/image_resources/playerimages/753724.png
1023	Benito	1995-07-11	175	ES	14	550000	Left Back	https://images.fotmob.com/image_resources/playerimages/780311.png
1024	Alex Suárez	1993-03-18	179	ES	10	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/879609.png
1025	Andy Pelmard	2000-03-12	180	FR	0	3550000	Center Back	https://images.fotmob.com/image_resources/playerimages/916916.png
1026	Marvin Park	2000-07-03	177	ES	5	3000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1106895.png
1027	Mika Mármol	2001-07-01	181	ES	4	18000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1225450.png
1028	Juanma Herzog	2004-05-13	186	ES	3	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1526611.png
1029	José Campana	1993-05-31	179	ES	28	2000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/213502.png
1030	Javier Munoz	1995-02-28	175	ES	19	3500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/616531.png
1031	Manuel Fuster	1997-10-22	169	ES	46	2000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/916546.png
1032	Kirian Rodriguez	1996-03-05	180	ES	17	15000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/936206.png
1033	Enzo Loiodice	2000-11-27	176	FR	7	4500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/937397.png
1034	Dario Essugo	2005-03-14	178	PT	2	8300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1239595.png
1035	Stefan Bajcetic	2004-10-22	185	ES	2	9000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1310118.png
1036	Sergio Viera	2005-05-08	175	ES	1	15000	midfielder	https://images.fotmob.com/image_resources/playerimages/1705320.png
1037	Adnan Januzaj	1995-02-05	182	BE	34	2000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/449241.png
1038	Sandro Ramirez	1995-07-09	175	ES	80	1800000	Right Winger	https://images.fotmob.com/image_resources/playerimages/477615.png
1039	Oliver McBurnie	1996-06-04	188	GB-SCT	79	4700000	Striker	https://images.fotmob.com/image_resources/playerimages/509151.png
1040	Jaime Mata	1988-10-24	185	ES	154	1000000	Striker	https://images.fotmob.com/image_resources/playerimages/573748.png
1041	Marc Cardona	1995-07-08	183	ES	45	1600000	Striker	https://images.fotmob.com/image_resources/playerimages/792249.png
1042	Fabio Silva	2002-07-19	185	PT	57	13000000	Striker	https://images.fotmob.com/image_resources/playerimages/1050158.png
1043	Alberto Moleiro	2003-09-30	172	ES	14	18000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1184694.png
1044	Aboubacar Bassinga	2005-07-13	175	CI	0	120000	Striker	https://images.fotmob.com/image_resources/playerimages/1664739.png
1045	Diego Martin	2003-08-13	175	ES	11	0	forward	https://images.fotmob.com/image_resources/playerimages/1727419.png
1046	Marko Dmitrovic	1992-01-24	194	RS	1	1000000	Keeper	https://images.fotmob.com/image_resources/playerimages/280818.png
1047	Juan Soriano	1997-08-23	185	ES	0	2000000	Keeper	https://images.fotmob.com/image_resources/playerimages/582878.png
1048	Alvin	2003-05-12	175	ES	0	45000	keeper	https://images.fotmob.com/image_resources/playerimages/1526861.png
1049	Guillermo Ruiz	2003-12-09	175	ES	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1707890.png
1050	Matija Nastasic	1993-03-28	187	RS	10	1400000	Center Back	https://images.fotmob.com/image_resources/playerimages/213485.png
1051	Borna Barisic	1992-11-10	186	HR	19	2000000	Left Back	https://images.fotmob.com/image_resources/playerimages/462272.png
1052	Jorge Sáenz	1996-11-17	190	ES	9	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/573780.png
1053	Valentin Rosier	1996-08-19	175	FR	7	5000000	Right Back	https://images.fotmob.com/image_resources/playerimages/763970.png
1054	Sergio González	1992-04-20	188	ES	16	2200000	Center Back	https://images.fotmob.com/image_resources/playerimages/813771.png
1055	Javier Hernández	1998-05-02	181	ES	15	2300000	Left Back	https://images.fotmob.com/image_resources/playerimages/881786.png
1056	Enric Franquesa	1997-02-26	174	ES	12	1800000	Left Back	https://images.fotmob.com/image_resources/playerimages/917294.png
1057	Adrià Altimira	2001-03-28	170	ES	3	2000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1256478.png
1058	Darko Brasanac	1992-02-12	178	RS	25	1800000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/198235.png
1059	Renato Tapia	1995-07-28	185	PE	16	5000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/489288.png
1060	Julian Chicco	1998-01-13	186	AR	5	1300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/746607.png
1061	Daniel Raba	1995-10-29	184	ES	39	2500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/784246.png
1062	Yvan Neyou Noupa	1997-01-03	180	CM	10	2500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/815187.png
1063	Oscar Rodriguez	1998-06-28	174	ES	33	2800000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/863168.png
1064	Roberto Lopez	2000-04-24	178	ES	39	2500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/967085.png
1065	Seydouba Cisse	2001-02-10	178	GN	13	1500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1287783.png
1066	Munir El Haddadi	1995-09-01	175	MA	94	2500000	Striker	https://images.fotmob.com/image_resources/playerimages/522579.png
1067	Miguel de la Fuente	1999-09-03	180	ES	51	3000000	Striker	https://images.fotmob.com/image_resources/playerimages/902901.png
1068	Duk	2000-02-16	182	CV	38	1800000	Left Winger	https://images.fotmob.com/image_resources/playerimages/935033.png
1069	Juan Cruz	2000-04-25	177	ES	32	1800000	Right Winger	https://images.fotmob.com/image_resources/playerimages/940608.png
1070	Diego Garcia	2000-04-18	185	ES	52	2400000	Striker	https://images.fotmob.com/image_resources/playerimages/1256237.png
1071	Yan Diomande	2006-11-14	175	CI	0	0	Striker	https://images.fotmob.com/image_resources/playerimages/1735453.png
1072	André Ferreira	1996-05-29	193	PT	0	850000	Keeper	https://images.fotmob.com/image_resources/playerimages/540415.png
1073	Karl Hein	2002-04-13	194	EE	0	2500000	Keeper	https://images.fotmob.com/image_resources/playerimages/982692.png
1074	Henrique Silva	1994-04-25	173	BR	2	800000	Left Back	https://images.fotmob.com/image_resources/playerimages/465003.png
1075	Joseph Aidoo	1995-09-29	184	GH	10	4500000	Center Back	https://images.fotmob.com/image_resources/playerimages/643998.png
1076	Javi Sánchez	1997-03-14	189	ES	13	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/683761.png
1077	Eray Cömert	1998-02-04	183	CH	12	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/705484.png
1078	Luis Pérez	1995-02-04	178	ES	2	1300000	Right Back	https://images.fotmob.com/image_resources/playerimages/766957.png
1079	Antonio Candela	2000-04-27	185	IT	7	2500000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/814400.png
1080	Cenk Özkacar	2000-10-06	190	TR	3	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1107951.png
1081	David Torres	2003-03-05	182	ES	0	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1395716.png
1082	Adam Aznou	2006-06-02	178	MA	0	3300000	Left Back	https://images.fotmob.com/image_resources/playerimages/1573563.png
1083	Raul Chasco	2003-09-13	179	ES	0	100000	Left Back	https://images.fotmob.com/image_resources/playerimages/1670573.png
1084	Florian Grillitsch	1995-08-07	187	AT	33	3600000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/617044.png
1085	Selim Amallah	1996-11-15	186	MA	55	2000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/658658.png
1086	Stanko Juric	1996-08-16	189	HR	19	2500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/953065.png
1087	Tamas Nikitscher	1999-11-03	193	HU	6	950000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1204394.png
1088	Mario Martin	2004-03-05	177	ES	0	300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1321605.png
1089	Darwin Machis	1993-02-07	170	VE	98	3000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/289278.png
1090	Kenedy	1996-02-08	182	BR	31	2500000	Striker	https://images.fotmob.com/image_resources/playerimages/467354.png
1091	Iván Sánchez	1992-09-23	174	ES	40	1500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/553256.png
1092	Anuar	1995-01-15	173	MA	16	850000	Right Winger	https://images.fotmob.com/image_resources/playerimages/580591.png
1093	Mamadou Sylla	1994-03-20	184	SN	69	2000000	Striker	https://images.fotmob.com/image_resources/playerimages/629579.png
1094	Amath Ndiaye	1996-07-16	173	SN	33	2000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/737444.png
1095	Marcos de Sousa	1996-10-20	185	BR	53	2500000	Striker	https://images.fotmob.com/image_resources/playerimages/821271.png
1096	Raul Moro	2002-12-05	183	ES	7	2000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1169596.png
1097	Juanmi Latasa	2001-03-23	191	ES	31	2800000	Striker	https://images.fotmob.com/image_resources/playerimages/1231032.png
1098	Chuki	2004-04-29	175	ES	16	350000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1315344.png
1099	Manuel Neuer	1986-03-27	193	DE	0	4100000	Keeper	https://images.fotmob.com/image_resources/playerimages/27299.png
1100	Sven Ulreich	1988-08-03	192	DE	0	730000	Keeper	https://images.fotmob.com/image_resources/playerimages/94841.png
1101	Daniel Peretz	2000-07-10	187	IL	2	3200000	Keeper	https://images.fotmob.com/image_resources/playerimages/949321.png
1102	Jonas Urbig	2003-08-08	189	DE	0	3200000	Keeper	https://images.fotmob.com/image_resources/playerimages/1285872.png
1103	Raphaël Guerreiro	1993-12-22	170	PT	67	15000000	Left Back	https://images.fotmob.com/image_resources/playerimages/352994.png
1104	Eric Dier	1994-01-15	188	GB-ENG	19	14000000	Center Back	https://images.fotmob.com/image_resources/playerimages/361315.png
1105	Konrad Laimer	1997-05-27	180	AT	33	33000000	Right Back	https://images.fotmob.com/image_resources/playerimages/526827.png
1106	Dayot Upamecano	1998-10-27	185	FR	13	48000000	Center Back	https://images.fotmob.com/image_resources/playerimages/658554.png
1107	Alphonso Davies	2000-11-02	183	CA	43	54000000	Left Back	https://images.fotmob.com/image_resources/playerimages/751202.png
1108	Min-Jae Kim	1996-11-15	188	KR	14	46000000	Center Back	https://images.fotmob.com/image_resources/playerimages/828159.png
1109	Hiroki Ito	1999-05-12	186	JP	10	31000000	Center Back	https://images.fotmob.com/image_resources/playerimages/851626.png
1110	Josip Stanisic	2000-04-02	186	HR	5	30000000	Right Back	https://images.fotmob.com/image_resources/playerimages/950824.png
1111	Sacha Boey	2000-09-13	178	FR	6	20000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1034808.png
1112	Tarek Buchmann	2005-02-28	188	DE	0	510000	defender	https://images.fotmob.com/image_resources/playerimages/1432341.png
1113	Thomas Müller	1989-09-13	186	DE	295	10000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/116772.png
1114	Leon Goretzka	1995-02-06	189	DE	87	33000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/343748.png
1115	Joshua Kimmich	1995-02-08	176	DE	56	53000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/460632.png
1116	Joao Palhinha	1995-07-09	190	PT	23	57000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/524434.png
1117	Jamal Musiala	2003-02-26	180	DE	76	145000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1156141.png
1118	Gabriel Vidovic	2003-12-01	180	HR	36	3700000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1276453.png
1119	Aleksandar Pavlovic	2004-05-03	188	DE	4	33000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1473580.png
1120	Harry Kane	1993-07-28	188	GB-ENG	457	95000000	Striker	https://images.fotmob.com/image_resources/playerimages/194165.png
1121	Serge Gnabry	1995-07-14	175	DE	148	42000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/385437.png
1122	Kingsley Coman	1996-06-13	181	FR	82	52000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/429265.png
1123	Leroy Sané	1996-01-11	183	DE	133	71000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/530859.png
1124	Michael Olise	2001-12-12	184	FR	40	58000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1029063.png
1125	Lukas Hradecky	1989-11-24	187	FI	0	2700000	Keeper	https://images.fotmob.com/image_resources/playerimages/66757.png
1126	Niklas Lomb	1993-07-28	188	DE	0	280000	Keeper	https://images.fotmob.com/image_resources/playerimages/358675.png
1127	Matej Kovar	2000-05-17	196	CZ	0	7200000	Keeper	https://images.fotmob.com/image_resources/playerimages/1077903.png
1128	Alejandro Grimaldo	1995-09-20	171	ES	50	47000000	Left Wing-Back	https://images.fotmob.com/image_resources/playerimages/288406.png
1129	Jonathan Tah	1996-02-11	194	DE	18	32000000	Center Back	https://images.fotmob.com/image_resources/playerimages/469700.png
1130	Nordi Mukiele	1997-11-01	185	FR	15	11000000	Right Back	https://images.fotmob.com/image_resources/playerimages/602304.png
1131	Mario Hermoso	1995-06-18	184	ES	16	12000000	Center Back	https://images.fotmob.com/image_resources/playerimages/671203.png
1132	Edmond Tapsoba	1999-02-02	190	BF	24	46000000	Center Back	https://images.fotmob.com/image_resources/playerimages/789914.png
1133	Jeremie Frimpong	2000-12-10	171	NL	33	53000000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/966018.png
1134	Piero Hincapié	2002-01-09	183	EC	10	43000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1137667.png
1135	Jeanuël Belocian	2005-02-17	186	FR	0	12000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1329406.png
1136	Granit Xhaka	1992-09-27	185	CH	57	23000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/207236.png
1137	Jonas Hofmann	1992-07-14	176	DE	91	11000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/331542.png
1138	Robert Andrich	1994-09-22	185	DE	50	19000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/411851.png
1139	Emiliano Buendia	1996-12-25	170	AR	53	20000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/610184.png
1140	Aleix Garcia	1997-06-28	173	ES	19	27000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/642551.png
1141	Exequiel Palacios	1998-10-05	177	AR	26	48000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/693599.png
1142	Martin Terrier	1997-03-04	184	FR	90	22000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/770136.png
1143	Nathan Tella	1999-07-05	173	NG	32	24000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/877700.png
1144	Amine Adli	2000-05-10	174	MA	39	32000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1079557.png
1145	Florian Wirtz	2003-05-03	175	DE	64	145000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1152455.png
1146	Arthur	2003-03-17	174	BR	0	5300000	Right Back	https://images.fotmob.com/image_resources/playerimages/1353457.png
1147	Patrik Schick	1996-01-24	186	CZ	157	25000000	Striker	https://images.fotmob.com/image_resources/playerimages/540097.png
1148	Victor Okoh Boniface	2000-12-23	191	NG	70	43000000	Striker	https://images.fotmob.com/image_resources/playerimages/1035208.png
1149	Ken Izekor	2007-05-24	177	DE	2	40000	forward	https://images.fotmob.com/image_resources/playerimages/1594755.png
1150	Alejo Sarco	2006-01-31	179	AR	1	700000	Striker	https://images.fotmob.com/image_resources/playerimages/1617224.png
1151	Jens Grahl	1988-09-22	193	DE	0	220000	Keeper	https://images.fotmob.com/image_resources/playerimages/97746.png
1152	Kevin Trapp	1990-07-08	189	DE	0	4200000	Keeper	https://images.fotmob.com/image_resources/playerimages/145550.png
1153	Kaua	2003-04-11	196	BR	0	2700000	Keeper	https://images.fotmob.com/image_resources/playerimages/1418816.png
1154	Amil Siljevic	2007-01-19	188	DE	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1696773.png
1155	Robin Koch	1996-07-17	187	DE	14	20000000	Center Back	https://images.fotmob.com/image_resources/playerimages/628201.png
1156	Rasmus Kristensen	1997-07-11	176	DK	35	12000000	Right Back	https://images.fotmob.com/image_resources/playerimages/722207.png
1157	Tuta	1999-07-04	185	BR	11	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/982158.png
1158	Niels Nkounkou	2000-11-01	184	FR	13	7700000	Left Back	https://images.fotmob.com/image_resources/playerimages/1104441.png
1159	Arthur Theate	2000-05-25	186	BE	15	23000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1173250.png
1160	Nnamdi Collins	2004-01-10	191	DE	1	1100000	Center Back	https://images.fotmob.com/image_resources/playerimages/1176780.png
1161	Aurèle Amenda	2003-07-31	194	CH	1	9800000	Center Back	https://images.fotmob.com/image_resources/playerimages/1257648.png
1162	Nathaniel Brown	2003-06-16	180	DE	5	8300000	Left Back	https://images.fotmob.com/image_resources/playerimages/1395447.png
1163	Noah Fenyo	2006-01-30	182	HU	1	50000	Center Back	https://images.fotmob.com/image_resources/playerimages/1421824.png
1164	Timothy Chandler	1990-03-29	186	US	27	520000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/158234.png
1165	Mario Götze	1992-06-03	176	DE	131	5700000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/177714.png
1166	Mahmoud Dahoud	1996-01-01	176	SY	21	6200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/469701.png
1167	Ellyes Skhiri	1995-05-10	185	TN	42	12000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/574642.png
1168	Eric Ebimbe	2000-11-21	177	CM	21	10000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1040889.png
1169	Ansgar Knauff	2002-01-10	180	DE	29	11000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1175708.png
1170	Oscar Højlund	2005-01-04	187	DK	2	730000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1336529.png
1171	Hugo Larsson	2004-06-27	187	SE	11	30000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1339269.png
1172	Fares Chaibi	2002-11-28	183	DZ	20	20000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1345875.png
1173	Can Uzun	2005-11-11	186	TR	31	15000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1367924.png
1174	Mehdi Loune	2004-05-14	169	DE	0	330000	midfielder	https://images.fotmob.com/image_resources/playerimages/1382018.png
1175	Michy Batshuayi	1993-10-02	184	BE	223	7000000	Striker	https://images.fotmob.com/image_resources/playerimages/248689.png
1176	Hugo Ekitike	2002-06-20	189	FR	51	57000000	Striker	https://images.fotmob.com/image_resources/playerimages/1197030.png
1177	Igor Matanovic	2003-03-31	194	HR	23	5200000	Striker	https://images.fotmob.com/image_resources/playerimages/1210893.png
1178	Elye Wahi	2003-01-02	184	FR	54	27000000	Striker	https://images.fotmob.com/image_resources/playerimages/1213430.png
1179	Krisztian Lisztes	2005-05-06	183	HU	21	3300000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1364056.png
1180	Jean Bahoya	2005-05-07	179	FR	13	7700000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1393672.png
1181	Péter Gulácsi	1990-05-06	190	HU	0	3300000	Keeper	https://images.fotmob.com/image_resources/playerimages/151001.png
1182	Leopold Zingerle	1994-04-10	188	DE	0	420000	Keeper	https://images.fotmob.com/image_resources/playerimages/450972.png
1183	Maarten Vandevoordt	2002-02-26	189	BE	0	12000000	Keeper	https://images.fotmob.com/image_resources/playerimages/972200.png
1184	Willi Orban	1992-11-03	186	HU	54	11000000	Center Back	https://images.fotmob.com/image_resources/playerimages/278856.png
1185	Lukas Klostermann	1996-06-03	188	DE	17	8200000	Center Back	https://images.fotmob.com/image_resources/playerimages/526657.png
1186	Benjamin Henrichs	1997-02-23	182	DE	11	22000000	Left Back	https://images.fotmob.com/image_resources/playerimages/681383.png
1187	David Raum	1998-04-22	180	DE	15	22000000	Left Back	https://images.fotmob.com/image_resources/playerimages/806669.png
1188	Lutsharel Geertruida	2000-07-18	180	NL	29	33000000	Right Back	https://images.fotmob.com/image_resources/playerimages/881640.png
1189	El Chadaille Bitshiabu	2005-05-16	196	FR	0	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1173788.png
1190	Castello Lukeba	2002-12-17	184	FR	5	45000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1253852.png
1191	Kosta Nedeljkovic	2005-12-16	184	RS	2	8400000	Right Back	https://images.fotmob.com/image_resources/playerimages/1513910.png
1192	Kevin Kampl	1990-10-09	178	SI	57	3800000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/185175.png
1193	Xaver Schlager	1997-09-28	174	AT	31	30000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/620027.png
1194	Amadou Haidara	1998-01-31	175	ML	33	21000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/688830.png
1195	Christoph Baumgartner	1999-08-01	178	AT	71	20000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/747718.png
1196	Ridle Baku	1998-04-08	176	DE	31	7200000	Right Winger	https://images.fotmob.com/image_resources/playerimages/883087.png
1197	Nicolas Seiwald	2001-05-04	179	AT	11	15000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1024672.png
1198	Xavi Simons	2003-04-21	179	NL	51	83000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1173787.png
1199	Antonio Nusa	2005-04-17	180	NO	23	16000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1248482.png
1200	Arthur Vermeeren	2005-02-07	176	BE	4	20000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1387389.png
1201	Forzan Assan Ouedraogo	2006-05-09	192	DE	4	11000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1486541.png
1202	Viggo Gebel	2007-11-22	175	DE	0	30000	midfielder	https://images.fotmob.com/image_resources/playerimages/1667986.png
1203	Yussuf Poulsen	1994-06-15	193	DK	129	6300000	Striker	https://images.fotmob.com/image_resources/playerimages/266527.png
1204	Ikoma Lois Openda	2000-02-16	174	BE	129	62000000	Striker	https://images.fotmob.com/image_resources/playerimages/747767.png
1205	Benjamin Sesko	2003-05-31	195	SI	107	63000000	Striker	https://images.fotmob.com/image_resources/playerimages/1073977.png
1206	Tidiam Gomis	2006-08-08	183	FR	16	3300000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1482733.png
1207	Daniel Batz	1991-01-12	190	DE	0	360000	Keeper	https://images.fotmob.com/image_resources/playerimages/212873.png
1208	Robin Zentner	1994-10-28	193	DE	0	3300000	Keeper	https://images.fotmob.com/image_resources/playerimages/556505.png
1209	Lasse Riess	2001-07-27	191	DE	0	230000	Keeper	https://images.fotmob.com/image_resources/playerimages/1286656.png
1210	Stefan Bell	1991-08-24	194	DE	20	830000	Center Back	https://images.fotmob.com/image_resources/playerimages/193901.png
1211	Danny da Costa	1993-07-13	185	DE	10	1400000	Center Back	https://images.fotmob.com/image_resources/playerimages/240537.png
1212	Silvan Widmer	1993-03-05	182	CH	39	2800000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/275034.png
1213	Dominik Kohr	1994-01-31	183	DE	20	3600000	Center Back	https://images.fotmob.com/image_resources/playerimages/303905.png
1214	Andreas Hanche-Olsen	1997-01-17	185	NO	13	9100000	Center Back	https://images.fotmob.com/image_resources/playerimages/630286.png
1215	Maxim Leitsch	1998-05-18	188	DE	3	1700000	Center Back	https://images.fotmob.com/image_resources/playerimages/772005.png
1216	Moritz Jenz	1999-04-30	190	DE	4	7700000	Center Back	https://images.fotmob.com/image_resources/playerimages/894802.png
1217	Philipp Mwene	1994-01-29	168	AT	10	2000000	Left Back	https://images.fotmob.com/image_resources/playerimages/423812.png
1218	Jae-Sung Lee	1992-08-10	180	KR	91	2600000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/523749.png
1219	Nadiem Amiri	1996-10-27	180	DE	46	12000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/614449.png
1220	Anthony Caci	1997-07-01	184	FR	15	7100000	Center Back	https://images.fotmob.com/image_resources/playerimages/771401.png
1221	Lennard Maloney	1999-10-08	187	US	4	5100000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/921197.png
1222	Hyun-Seok Hong	1999-06-16	177	KR	24	9200000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/925345.png
1223	Kaishu Sano	2000-12-30	176	JP	9	1800000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1033111.png
1224	Paul Nebel	2002-10-10	169	DE	24	3800000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1175939.png
1225	David Mamutovic	2000-12-05	189	DE	18	240000	midfielder	https://images.fotmob.com/image_resources/playerimages/1188698.png
1226	Nikolas Veratschnig	2003-01-24	174	AT	11	1100000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1336754.png
1227	Arnaud Nordin	1998-06-17	170	FR	55	7500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/770340.png
1228	Jonathan Burkardt	2000-07-11	181	DE	54	38000000	Striker	https://images.fotmob.com/image_resources/playerimages/947901.png
1229	Armindo Sieb	2003-02-17	180	DE	34	4200000	Striker	https://images.fotmob.com/image_resources/playerimages/1191741.png
1230	Nelson Weiper	2005-03-17	192	DE	11	5300000	Striker	https://images.fotmob.com/image_resources/playerimages/1367614.png
1231	Jannik Huth	1994-04-15	185	DE	0	430000	Keeper	https://images.fotmob.com/image_resources/playerimages/556503.png
1232	Florian Müller	1997-11-13	192	DE	0	1500000	Keeper	https://images.fotmob.com/image_resources/playerimages/737365.png
1233	Noah Atubolu	2002-05-25	190	DE	0	11000000	Keeper	https://images.fotmob.com/image_resources/playerimages/1281100.png
1234	Manuel Gulde	1991-02-12	184	DE	13	1800000	Center Back	https://images.fotmob.com/image_resources/playerimages/178800.png
1235	Matthias Ginter	1994-01-19	189	DE	34	12000000	Center Back	https://images.fotmob.com/image_resources/playerimages/303912.png
1236	Lukas Kübler	1992-08-30	183	DE	14	2200000	Right Back	https://images.fotmob.com/image_resources/playerimages/307209.png
1237	Christian Günter	1993-02-28	185	DE	14	5300000	Left Back	https://images.fotmob.com/image_resources/playerimages/355358.png
1238	Philipp Lienhart	1996-07-11	185	AT	21	16000000	Center Back	https://images.fotmob.com/image_resources/playerimages/643724.png
1239	Kilian Sildillia	2002-05-16	170	FR	12	16000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1124533.png
1240	Max Rosenfelder	2003-02-10	186	DE	4	2700000	Center Back	https://images.fotmob.com/image_resources/playerimages/1281107.png
1241	Jordy Makengo	2001-08-03	191	FR	0	3700000	Left Back	https://images.fotmob.com/image_resources/playerimages/1281108.png
1242	Nicolas Höfler	1990-03-09	181	DE	22	2300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/212865.png
1243	Maximilian Eggestein	1996-12-08	181	DE	29	11000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/602523.png
1244	Daniel-Kofi Kyereh	1996-03-08	179	GH	65	3600000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/620577.png
1245	Florent Muslija	1998-07-06	172	XK	40	2700000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/848666.png
1246	Fabian Rüdlin	1997-01-13	176	DE	10	400000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/936644.png
1247	Patrick Osterhage	2000-02-01	184	DE	4	7300000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1075815.png
1248	Eren Dinkci	2001-12-13	188	TR	21	11000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1146376.png
1249	Merlin Röhl	2002-07-05	192	DE	9	14000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1210384.png
1250	Johan Manzambi	2005-10-14	182	DE	5	270000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1520063.png
1251	Michael Gregoritsch	1994-04-18	190	AT	131	8300000	Striker	https://images.fotmob.com/image_resources/playerimages/198316.png
1252	Vincenzo Grifo	1993-04-07	180	IT	116	8800000	Left Winger	https://images.fotmob.com/image_resources/playerimages/400625.png
1253	Maximilian Philipp	1994-03-01	184	DE	60	2100000	Right Winger	https://images.fotmob.com/image_resources/playerimages/532738.png
1254	Lucas Höler	1994-07-10	184	DE	85	4200000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/556524.png
1255	Ritsu Doan	1998-06-16	172	JP	77	20000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/629805.png
1256	Jan-Niklas Beste	1999-01-04	174	DE	34	15000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/864157.png
1257	Chukwubuike Adamu	2001-06-06	183	AT	72	4300000	Striker	https://images.fotmob.com/image_resources/playerimages/882163.png
1258	Tobias Sippel	1988-03-22	183	DE	0	320000	Keeper	https://images.fotmob.com/image_resources/playerimages/37678.png
1259	Jonas Omlin	1994-01-10	189	CH	0	6300000	Keeper	https://images.fotmob.com/image_resources/playerimages/557342.png
1260	Moritz Nicolas	1997-10-21	193	DE	0	2700000	Keeper	https://images.fotmob.com/image_resources/playerimages/784146.png
1261	Stefan Lainer	1992-08-27	176	AT	29	2600000	Right Back	https://images.fotmob.com/image_resources/playerimages/195206.png
1262	Nico Elvedi	1996-09-30	187	CH	22	12000000	Center Back	https://images.fotmob.com/image_resources/playerimages/517346.png
1263	Marvin Friedrich	1995-12-13	190	DE	14	3600000	Center Back	https://images.fotmob.com/image_resources/playerimages/530858.png
1264	Ko Itakura	1997-01-27	185	JP	19	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/620917.png
1265	Joseph Scally	2002-12-31	178	US	6	11000000	Right Back	https://images.fotmob.com/image_resources/playerimages/959696.png
1266	Luca Netz	2003-05-15	180	DE	10	12000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1155130.png
1267	Fabio Chiarodia	2005-06-05	186	IT	0	2300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1276331.png
1268	Lukas Ullrich	2004-03-16	177	DE	8	3300000	Left Back	https://images.fotmob.com/image_resources/playerimages/1398483.png
1269	Simon Walde	2005-01-04	186	DE	1	490000	defender	https://images.fotmob.com/image_resources/playerimages/1430152.png
1270	Kevin Stöger	1993-08-27	175	AT	41	5300000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/276739.png
1271	Alassane Plea	1993-03-10	180	FR	138	7300000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/294859.png
1272	Julian Weigl	1995-09-08	186	DE	12	6200000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/521421.png
1273	Florian Neuhaus	1997-03-16	183	DE	37	3600000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/764507.png
1274	Philipp Sander	1998-02-21	185	DE	13	3100000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/951918.png
1275	Rocco Reitz	2002-05-29	175	DE	12	12000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1174726.png
1276	Yvandro Borges Sanches	2004-05-24	175	LU	5	1100000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1281971.png
1277	Charles Herrmann	2006-01-21	180	DE	0	60000	midfielder	https://images.fotmob.com/image_resources/playerimages/1486535.png
1278	Niklas Swider	2007-01-05	188	DE	0	60000	midfielder	https://images.fotmob.com/image_resources/playerimages/1700302.png
1279	Tim Kleindienst	1995-08-31	194	DE	123	6400000	Striker	https://images.fotmob.com/image_resources/playerimages/442728.png
1280	Franck Honorat	1996-08-11	180	FR	52	14000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/501543.png
1281	Robin Hack	1998-08-27	176	DE	51	8200000	Left Winger	https://images.fotmob.com/image_resources/playerimages/884919.png
1282	Tomas Cvancara	2000-08-13	190	CZ	56	8200000	Right Winger	https://images.fotmob.com/image_resources/playerimages/928696.png
1283	Nathan N'Goumou	2000-03-14	182	CM	29	5100000	Right Winger	https://images.fotmob.com/image_resources/playerimages/979759.png
1284	Shio Fukuda	2004-04-08	178	JP	12	280000	forward	https://images.fotmob.com/image_resources/playerimages/1477956.png
1285	Noah Pesch	2005-05-18	183	HR	19	350000	forward	https://images.fotmob.com/image_resources/playerimages/1664686.png
1286	Yannick Michaelis	2006-08-01	188	DE	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1694469.png
1287	Alexander Meyer	1991-04-13	196	DE	0	830000	Keeper	https://images.fotmob.com/image_resources/playerimages/743381.png
1288	Gregor Kobel	1997-12-06	193	CH	0	42000000	Keeper	https://images.fotmob.com/image_resources/playerimages/764018.png
1289	Emre Can	1994-01-12	184	DE	52	12000000	Center Back	https://images.fotmob.com/image_resources/playerimages/307021.png
1290	Niklas Süle	1995-09-03	195	DE	21	17000000	Center Back	https://images.fotmob.com/image_resources/playerimages/447084.png
1291	Ramy Bensebaini	1995-04-16	186	DZ	43	7200000	Left Back	https://images.fotmob.com/image_resources/playerimages/559065.png
1292	Julian Ryerson	1997-11-17	183	NO	18	22000000	Right Back	https://images.fotmob.com/image_resources/playerimages/659272.png
1293	Waldemar Anton	1996-07-20	189	DE	12	23000000	Center Back	https://images.fotmob.com/image_resources/playerimages/664970.png
1294	Nico Schlotterbeck	1999-12-01	191	DE	16	42000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1002058.png
1295	Yan Couto	2002-06-03	168	BR	6	26000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1109171.png
1296	Daniel Svensson	2002-02-12	183	SE	10	5800000	Left Back	https://images.fotmob.com/image_resources/playerimages/1209228.png
1297	Almugera Kabar	2006-02-06	186	DE	3	1100000	Left Back	https://images.fotmob.com/image_resources/playerimages/1479919.png
1298	Filippo Mane	2005-03-08	188	IT	0	410000	Center Back	https://images.fotmob.com/image_resources/playerimages/1663094.png
1299	Pascal Gross	1991-06-15	181	DE	60	8300000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/167008.png
1300	Marcel Sabitzer	1994-03-17	177	AT	152	23000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/215151.png
1301	Julian Brandt	1996-05-02	183	DE	98	42000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/516846.png
1302	Salih Özcan	1998-01-11	180	TR	15	11000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/738064.png
1303	Felix Nmecha	2000-10-10	190	DE	10	30000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/966019.png
1304	Giovanni Reyna	2002-11-13	183	US	36	20000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1071179.png
1305	Carney Chukwuemeka	2003-10-20	182	GB-ENG	10	16000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1089685.png
1306	Kjell Wätjen	2006-02-16	183	DE	7	2200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1482728.png
1307	Serhou Guirassy	1996-03-12	187	GN	167	43000000	Striker	https://images.fotmob.com/image_resources/playerimages/448540.png
1308	Karim Adeyemi	2002-01-18	176	DE	80	35000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/959594.png
1309	Maximilian Beier	2002-10-17	183	DE	56	33000000	Striker	https://images.fotmob.com/image_resources/playerimages/1047667.png
1310	Jamie Gittens	2004-08-08	175	GB-ENG	19	52000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1113692.png
1311	Julian Hettwer	2003-01-15	184	DE	26	0	Left Winger	https://images.fotmob.com/image_resources/playerimages/1206523.png
1312	Cole Campbell	2006-02-20	175	US	7	1700000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1288195.png
1313	Julien Duranville	2006-05-05	170	BE	3	8800000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1368304.png
1314	Markus Kolke	1990-08-18	187	DE	0	330000	Keeper	https://images.fotmob.com/image_resources/playerimages/276769.png
1315	Michael Zetterer	1995-07-12	187	DE	0	3300000	Keeper	https://images.fotmob.com/image_resources/playerimages/432435.png
1316	Mio Backhaus	2004-04-16	194	DE	0	2200000	Keeper	https://images.fotmob.com/image_resources/playerimages/1352996.png
1317	Anthony Jung	1991-11-03	184	DE	18	1200000	Center Back	https://images.fotmob.com/image_resources/playerimages/343766.png
1318	Niklas Stark	1995-04-14	188	DE	18	5700000	Center Back	https://images.fotmob.com/image_resources/playerimages/425962.png
1319	Milos Veljkovic	1995-09-26	188	RS	9	4400000	Center Back	https://images.fotmob.com/image_resources/playerimages/515333.png
1320	Amos Pieper	1998-01-17	192	DE	4	4300000	Center Back	https://images.fotmob.com/image_resources/playerimages/765998.png
1321	Marco Friedl	1998-03-16	187	AT	11	9500000	Center Back	https://images.fotmob.com/image_resources/playerimages/767789.png
1322	Derrick Köhn	1999-02-04	180	DE	16	6300000	Left Back	https://images.fotmob.com/image_resources/playerimages/860260.png
1323	Issa Kaboré	2001-05-12	180	BF	2	6300000	Right Back	https://images.fotmob.com/image_resources/playerimages/1099974.png
1324	Julian Malatini	2001-05-31	191	AR	3	2800000	Center Back	https://images.fotmob.com/image_resources/playerimages/1201408.png
1325	Karim Coulibaly	2007-05-23	175	DE	0	30000	defender	https://images.fotmob.com/image_resources/playerimages/1643851.png
1326	Mick Schmetgens	2007-09-09	175	DE	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1714103.png
1327	Leonardo Bittencourt	1993-12-19	171	DE	46	2700000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/260470.png
1328	Mitchell Weiser	1994-04-21	176	DE	36	6300000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/298823.png
1329	Jens Stage	1996-11-08	185	DK	45	7800000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/528811.png
1330	Romano Schmid	2000-01-27	167	AT	48	15000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/749488.png
1331	Senne Lynen	1999-02-19	185	BE	8	7300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/919742.png
1332	Felix Agu	1999-09-27	180	DE	7	4200000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/937368.png
1333	Skelly Alvero	2002-05-04	202	FR	5	4300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1393480.png
1334	Leon Opitz	2005-04-11	183	DE	14	620000	midfielder	https://images.fotmob.com/image_resources/playerimages/1452488.png
1335	Patrice Covic	2007-06-25	175	HR	3	60000	midfielder	https://images.fotmob.com/image_resources/playerimages/1646943.png
1336	Marvin Ducksch	1994-03-07	186	DE	157	7300000	Striker	https://images.fotmob.com/image_resources/playerimages/343757.png
1337	André Silva	1995-11-06	186	PT	185	5100000	Striker	https://images.fotmob.com/image_resources/playerimages/388523.png
1338	Oliver Burke	1997-04-07	188	GB-SCT	34	2200000	Striker	https://images.fotmob.com/image_resources/playerimages/609504.png
1339	Marco Grüll	1998-07-06	182	AT	135	4100000	Striker	https://images.fotmob.com/image_resources/playerimages/1024292.png
1340	Justin Njinmah	2000-11-15	182	DE	45	9300000	Striker	https://images.fotmob.com/image_resources/playerimages/1137364.png
1341	Abdenego Nankishi	2002-07-06	178	DE	9	460000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1198557.png
1342	Keke Topp	2004-03-25	192	DE	15	3300000	Striker	https://images.fotmob.com/image_resources/playerimages/1319717.png
1343	Finn Dahmen	1998-03-27	188	DE	1	5300000	Keeper	https://images.fotmob.com/image_resources/playerimages/926445.png
1344	Daniel Klein	2001-03-13	192	DE	0	180000	Keeper	https://images.fotmob.com/image_resources/playerimages/1185896.png
1345	Nediljko Labrovic	1999-10-10	194	HR	0	4800000	Keeper	https://images.fotmob.com/image_resources/playerimages/1284464.png
1346	Jeffrey Gouweleeuw	1991-07-10	187	NL	22	1800000	Center Back	https://images.fotmob.com/image_resources/playerimages/245315.png
1347	Reece Oxford	1998-12-16	193	GB-ENG	4	1700000	Center Back	https://images.fotmob.com/image_resources/playerimages/575789.png
1348	Mads Valentin Pedersen	1996-09-01	173	DK	7	2600000	Right Back	https://images.fotmob.com/image_resources/playerimages/657217.png
1349	Cedric Zesiger	1998-06-24	191	CH	8	4200000	Center Back	https://images.fotmob.com/image_resources/playerimages/658240.png
1350	Keven Schlotterbeck	1997-04-28	189	DE	16	6300000	Center Back	https://images.fotmob.com/image_resources/playerimages/900523.png
1351	Chrislain Matsima	2002-05-15	190	FR	3	7300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1178512.png
1352	Noahkai Banks	2006-12-01	193	US	2	170000	Center Back	https://images.fotmob.com/image_resources/playerimages/1641063.png
1353	Felix Meiser	2007-01-16	189	DE	0	30000	defender	https://images.fotmob.com/image_resources/playerimages/1717058.png
1354	Marius Wolf	1995-05-27	187	DE	25	3500000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/556029.png
1355	Kristijan Jakic	1997-05-14	181	HR	13	6600000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/643448.png
1356	Dimitrios Giannoulis	1995-10-17	175	GR	6	3000000	Left Back	https://images.fotmob.com/image_resources/playerimages/670009.png
1357	Alexis Claude	1998-06-06	177	FR	56	3000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/689065.png
1358	Robert Gumny	1998-06-04	177	PL	8	2200000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/731338.png
1359	Fredrik Jensen	1997-09-09	183	FI	29	3600000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/774625.png
1360	Arne Maier	1999-01-08	181	DE	16	5200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/822788.png
1361	Elvis Rexhbecaj	1997-11-01	182	XK	27	3700000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/839038.png
1362	Frank Onyeka	1998-01-01	183	NG	19	9500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/856685.png
1363	Henri Koudossou	1999-09-03	180	DE	8	850000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1195744.png
1364	Daniel Hausmann	2003-02-12	175	DE	11	150000	midfielder	https://images.fotmob.com/image_resources/playerimages/1229071.png
1365	Yusuf Kabadayi	2004-02-02	186	DE	20	1300000	Striker	https://images.fotmob.com/image_resources/playerimages/1281558.png
1366	Mert Kömür	2005-07-17	183	TR	11	2200000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1453218.png
1367	Mahmut Kücüksahin	2004-04-07	175	TR	0	120000	midfielder	https://images.fotmob.com/image_resources/playerimages/1645635.png
1368	Steve Mounie	1994-09-29	190	BJ	101	6200000	Striker	https://images.fotmob.com/image_resources/playerimages/478527.png
1369	Mergim Berisha	1998-05-11	186	DE	82	7200000	Striker	https://images.fotmob.com/image_resources/playerimages/597737.png
1370	Phillip Tietz	1997-07-09	186	DE	94	4700000	Striker	https://images.fotmob.com/image_resources/playerimages/686315.png
1371	Samuel Essende	1998-01-23	192	CD	57	3700000	Striker	https://images.fotmob.com/image_resources/playerimages/958232.png
1372	Fabian Bredlow	1995-03-02	191	DE	0	1100000	Keeper	https://images.fotmob.com/image_resources/playerimages/522236.png
1373	Alexander Nübel	1996-09-30	193	DE	0	15000000	Keeper	https://images.fotmob.com/image_resources/playerimages/554534.png
1374	Stefan Drljaca	1999-04-20	192	DE	0	350000	Keeper	https://images.fotmob.com/image_resources/playerimages/1175706.png
1375	Pascal Stenzel	1996-03-20	183	DE	4	2800000	Right Back	https://images.fotmob.com/image_resources/playerimages/513503.png
1376	Maximilian Mittelstaedt	1997-03-18	180	DE	12	20000000	Left Back	https://images.fotmob.com/image_resources/playerimages/614384.png
1377	Yannik Keitel	2000-02-15	180	DE	6	5300000	Center Back	https://images.fotmob.com/image_resources/playerimages/844431.png
1378	Dan-Axel Zagadou	1999-06-03	196	FR	8	11000000	Center Back	https://images.fotmob.com/image_resources/playerimages/852347.png
1379	Jeff Chabot	1998-02-12	195	DE	8	9300000	Center Back	https://images.fotmob.com/image_resources/playerimages/867080.png
1380	Josha Vagnoman	2000-12-11	190	DE	16	11000000	Right Back	https://images.fotmob.com/image_resources/playerimages/928454.png
1381	Leonidas Stergiou	2002-03-03	180	CH	4	5400000	Right Back	https://images.fotmob.com/image_resources/playerimages/1019947.png
1382	Ramon Hendriks	2001-07-18	189	NL	0	830000	Center Back	https://images.fotmob.com/image_resources/playerimages/1125187.png
1383	Luca Jaquez	2003-06-02	187	CH	4	4700000	Center Back	https://images.fotmob.com/image_resources/playerimages/1270002.png
1384	Ameen Al Dakhil	2002-03-06	187	BE	2	14000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1279764.png
1385	Finn Jeltsch	2006-07-17	188	DE	2	5200000	Center Back	https://images.fotmob.com/image_resources/playerimages/1487877.png
1386	Jacob Bruun Larsen	1998-09-19	183	DK	31	6200000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/655575.png
1387	Atakan Karazor	1996-10-13	190	TR	8	15000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/684983.png
1388	Enzo Millot	2002-07-17	175	FR	22	33000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1050859.png
1389	Angelo Stiller	2001-04-04	183	DE	12	33000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1071186.png
1390	Jamie Leweling	2001-02-26	184	DE	21	14000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1074968.png
1391	Leonhard Münst	2002-01-22	181	DE	11	130000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1250794.png
1392	Luca Raimund	2005-04-09	188	DE	1	530000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1552927.png
1393	Deniz Undav	1996-07-19	179	DE	149	28000000	Striker	https://images.fotmob.com/image_resources/playerimages/661519.png
1394	Ermedin Demirovic	1998-03-25	184	BA	81	30000000	Striker	https://images.fotmob.com/image_resources/playerimages/840241.png
1395	Chris Führich	1998-01-09	178	DE	49	30000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/892679.png
1396	El Bilal Touré	2001-10-03	185	ML	32	20000000	Striker	https://images.fotmob.com/image_resources/playerimages/1054114.png
1397	Nick Woltemade	2002-02-14	198	DE	29	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/1106563.png
1398	Wahid Faghir	2003-07-29	190	DK	39	2200000	Striker	https://images.fotmob.com/image_resources/playerimages/1136392.png
1399	Fabian Rieder	2002-02-16	181	CH	28	7200000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1161211.png
1400	Justin Diehl	2004-11-27	174	DE	14	2700000	Striker	https://images.fotmob.com/image_resources/playerimages/1434478.png
1401	Pavao Pervan	1987-11-13	192	AT	0	330000	Keeper	https://images.fotmob.com/image_resources/playerimages/118308.png
1402	Marius Müller	1993-07-12	192	DE	0	1200000	Keeper	https://images.fotmob.com/image_resources/playerimages/308237.png
1403	Niklas Klinger	1995-10-13	186	DE	0	120000	keeper	https://images.fotmob.com/image_resources/playerimages/726331.png
1404	Kamil Grabara	1999-01-08	190	PL	0	15000000	Keeper	https://images.fotmob.com/image_resources/playerimages/760722.png
1405	Denis Vavro	1996-04-10	190	SK	29	5100000	Center Back	https://images.fotmob.com/image_resources/playerimages/442602.png
1406	Joakim Mæhle	1997-05-20	186	DK	31	15000000	Left Back	https://images.fotmob.com/image_resources/playerimages/759097.png
1407	Mads Roerslev	1999-06-24	180	DK	3	13000000	Right Back	https://images.fotmob.com/image_resources/playerimages/803343.png
1408	Rogério	1998-01-13	178	BR	3	5200000	Left Back	https://images.fotmob.com/image_resources/playerimages/882578.png
1409	Sebastiaan Bornauw	1999-03-22	191	BE	14	7200000	Center Back	https://images.fotmob.com/image_resources/playerimages/922892.png
1410	Kilian Fischer	2000-10-12	182	DE	1	1600000	Right Back	https://images.fotmob.com/image_resources/playerimages/1187389.png
1411	Konstantinos Koulierakis	2003-11-28	187	GR	9	8500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1337884.png
1412	David Odogu	2006-06-03	190	DE	0	40000	Center Back	https://images.fotmob.com/image_resources/playerimages/1469996.png
1413	Mathys Angely	2007-04-21	175	FR	1	60000	Center Back	https://images.fotmob.com/image_resources/playerimages/1635701.png
1414	Maximilian Arnold	1994-05-27	183	DE	51	7300000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/298915.png
1415	Yannick Gerhardt	1994-03-13	184	DE	29	4300000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/450976.png
1416	Mattias Svanberg	1999-01-05	178	SE	29	13000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/647900.png
1417	Lovro Majer	1998-01-17	179	HR	66	23000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/762721.png
1418	Jakub Kaminski	2002-06-05	179	PL	27	6100000	Left Back	https://images.fotmob.com/image_resources/playerimages/1067260.png
1419	Aster Vranckx	2002-10-04	183	BE	7	14000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1067754.png
1420	Patrick Wimmer	2001-05-30	182	AT	24	17000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1073498.png
1421	Bence Dardai	2006-01-24	185	HU	2	2100000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1482729.png
1422	Bennit Bröger	2006-07-01	181	DE	0	50000	midfielder	https://images.fotmob.com/image_resources/playerimages/1645636.png
1423	Kevin Behrens	1991-02-03	184	DE	126	1600000	Striker	https://images.fotmob.com/image_resources/playerimages/614923.png
1424	Lukas Nmecha	1998-12-14	185	DE	59	5100000	Striker	https://images.fotmob.com/image_resources/playerimages/861197.png
1425	Andreas Skov Olsen	1999-12-29	180	DK	95	18000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/861932.png
1426	Jonas Wind	1999-02-07	186	DK	92	23000000	Striker	https://images.fotmob.com/image_resources/playerimages/889785.png
1427	Bartosz Bialek	2001-11-11	191	PL	25	1100000	Striker	https://images.fotmob.com/image_resources/playerimages/1110703.png
1428	Mohamed Amoura	2000-05-09	168	DZ	83	35000000	Striker	https://images.fotmob.com/image_resources/playerimages/1134206.png
1429	Kevin Paredes	2003-05-07	168	US	13	7600000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1136099.png
1430	Tiago Tomás	2002-06-16	180	PT	30	6300000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1164506.png
1431	Frederik Rønnow	1992-08-04	188	DK	0	4600000	Keeper	https://images.fotmob.com/image_resources/playerimages/186557.png
1432	Alexander Schwolow	1992-06-02	190	DE	0	710000	Keeper	https://images.fotmob.com/image_resources/playerimages/248437.png
1433	Carl Klaus	1994-01-16	189	DE	0	370000	Keeper	https://images.fotmob.com/image_resources/playerimages/451628.png
1434	Yannic Stein	2004-09-17	190	DE	0	210000	Keeper	https://images.fotmob.com/image_resources/playerimages/1301106.png
1435	Christopher Trimmel	1987-02-24	189	AT	31	620000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/166733.png
1436	Kevin Vogt	1991-09-23	194	DE	7	2200000	Center Back	https://images.fotmob.com/image_resources/playerimages/167589.png
1437	Jérome Roussillon	1993-01-06	181	FR	17	2700000	Left Back	https://images.fotmob.com/image_resources/playerimages/244558.png
1438	Robert Skov	1996-05-20	183	DK	88	5100000	Left Wing-Back	https://images.fotmob.com/image_resources/playerimages/447959.png
1439	Josip Juranovic	1995-08-16	173	HR	15	7800000	Right Back	https://images.fotmob.com/image_resources/playerimages/622373.png
1440	Danilho Doekhi	1998-06-30	190	NL	14	20000000	Center Back	https://images.fotmob.com/image_resources/playerimages/724196.png
1441	Diogo Leite	1999-01-23	190	PT	7	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/824635.png
1442	Leopold Querfeld	2003-12-20	190	AT	9	5100000	Center Back	https://images.fotmob.com/image_resources/playerimages/1199947.png
1443	Oluwaseun Ogbemudia	2006-07-18	185	DE	0	70000	defender	https://images.fotmob.com/image_resources/playerimages/1585605.png
1444	Rani Khedira	1994-01-27	188	DE	12	5100000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/304348.png
1445	Janik Haberer	1994-04-02	187	DE	37	3300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/304354.png
1446	Lucas Tousart	1997-04-29	185	FR	17	7200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/612277.png
1447	Lászlo Bénes	1997-09-09	181	SK	37	5300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/629112.png
1448	András Schäfer	1999-04-13	179	HU	16	5300000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/836726.png
1449	Woo-Yeong Jeong	1999-09-20	179	KR	43	4100000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/949673.png
1450	Tom Rothe	2004-10-29	188	DE	7	8100000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1282582.png
1451	Aljoscha Kemlein	2004-08-02	185	DE	1	3300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1403332.png
1452	Kevin Volland	1992-07-30	179	DE	164	4300000	Striker	https://images.fotmob.com/image_resources/playerimages/212893.png
1453	Ivan Prtajin	1996-05-14	189	HR	73	1900000	Striker	https://images.fotmob.com/image_resources/playerimages/645697.png
1454	Tim Skarke	1996-09-07	179	DE	26	3300000	Striker	https://images.fotmob.com/image_resources/playerimages/658440.png
1455	Andrej Ilic	2000-04-03	189	RS	68	3500000	Striker	https://images.fotmob.com/image_resources/playerimages/1047670.png
1456	Benedict Hollerbach	2001-05-17	181	DE	34	7800000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1185568.png
1457	Marin Ljubicic	2002-02-28	183	HR	53	4200000	Striker	https://images.fotmob.com/image_resources/playerimages/1242198.png
1458	David Preu	2004-10-26	172	DE	1	40000	forward	https://images.fotmob.com/image_resources/playerimages/1504969.png
1459	Oliver Baumann	1990-06-02	186	DE	0	3300000	Keeper	https://images.fotmob.com/image_resources/playerimages/178778.png
1460	Jakob Busk	1993-09-12	189	DK	0	270000	Keeper	https://images.fotmob.com/image_resources/playerimages/338405.png
1461	Luca Philipp	2000-11-28	192	DE	0	330000	Keeper	https://images.fotmob.com/image_resources/playerimages/1175933.png
1462	Lukas Petersson	2004-02-09	195	IS	0	170000	Keeper	https://images.fotmob.com/image_resources/playerimages/1567973.png
1463	Kevin Akpoguma	1995-04-19	190	NG	10	3200000	Center Back	https://images.fotmob.com/image_resources/playerimages/353519.png
1464	Christopher Lenz	1994-09-22	180	DE	11	1700000	Left Back	https://images.fotmob.com/image_resources/playerimages/450974.png
1465	Leo Østigard	1999-11-28	182	NO	14	7100000	Center Back	https://images.fotmob.com/image_resources/playerimages/740944.png
1466	Ozan Kabak	2000-03-25	185	TR	18	12000000	Center Back	https://images.fotmob.com/image_resources/playerimages/845990.png
1467	Stanley N'Soki	1999-04-09	178	FR	1	2700000	Center Back	https://images.fotmob.com/image_resources/playerimages/907495.png
1468	Alexander Prass	2001-05-26	180	AT	26	15000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1027194.png
1469	Valentin Gendrey	2000-06-21	179	FR	5	7300000	Right Back	https://images.fotmob.com/image_resources/playerimages/1077653.png
1470	Robin Hranac	2000-01-29	190	CZ	6	5300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1225995.png
1471	David Jurasek	2000-08-07	183	CZ	10	8200000	Left Back	https://images.fotmob.com/image_resources/playerimages/1247323.png
1472	Arthur Chaves	2001-01-29	188	BR	6	1300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1355636.png
1473	Andrej Kramaric	1991-06-19	177	HR	272	5500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/173461.png
1474	Pavel Kaderabek	1992-04-25	182	CZ	38	3200000	Right Back	https://images.fotmob.com/image_resources/playerimages/212156.png
1475	Grischa Prömel	1995-01-09	182	DE	35	7300000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/625175.png
1476	Diadie Samassékou	1996-01-11	175	ML	11	2100000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/643646.png
1477	Dennis Geiger	1998-06-10	172	DE	12	3100000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/784495.png
1478	Anton Stach	1998-11-15	194	DE	17	17000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/881735.png
1479	Finn Becker	2000-06-08	177	DE	5	2700000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1039779.png
1480	Tom Bischof	2005-06-28	176	DE	20	13000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1286183.png
1481	Umut Tohumcu	2004-08-11	175	DE	9	7300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1366006.png
1482	David Mokwa	2004-05-03	181	FR	24	270000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1459758.png
1483	Haris Tabakovic	1994-06-20	185	BA	133	2700000	Striker	https://images.fotmob.com/image_resources/playerimages/388903.png
1484	Ihlas Bebou	1994-04-23	183	TG	65	3800000	Striker	https://images.fotmob.com/image_resources/playerimages/458630.png
1485	Marius Bülter	1993-03-29	188	DE	81	2800000	Striker	https://images.fotmob.com/image_resources/playerimages/626890.png
1486	Adam Hlozek	2002-07-25	185	CZ	72	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/969870.png
1487	Erencan Yardimci	2002-02-04	188	TR	23	3100000	Striker	https://images.fotmob.com/image_resources/playerimages/1081707.png
1488	Gift Orban	2002-07-17	178	NG	59	11000000	Striker	https://images.fotmob.com/image_resources/playerimages/1368557.png
1489	Max Moerstedt	2006-01-15	194	DE	14	990000	Striker	https://images.fotmob.com/image_resources/playerimages/1486537.png
1490	Bazoumana Touré	2006-03-02	175	CI	8	9200000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1624586.png
1491	Sascha Burchert	1989-10-30	186	DE	0	250000	Keeper	https://images.fotmob.com/image_resources/playerimages/36181.png
1492	Nikola Vasilj	1995-12-02	194	BA	0	1800000	Keeper	https://images.fotmob.com/image_resources/playerimages/466867.png
1493	Eric Oelschlägel	1995-09-20	193	DE	0	330000	Keeper	https://images.fotmob.com/image_resources/playerimages/658804.png
1494	Ben Alexander Voll	2000-12-09	195	DE	0	530000	Keeper	https://images.fotmob.com/image_resources/playerimages/1094045.png
1495	Sören Ahlers	1997-09-09	194	DE	0	70000	keeper	https://images.fotmob.com/image_resources/playerimages/1213710.png
1496	Adam Dzwigala	1995-09-25	185	PL	13	620000	Center Back	https://images.fotmob.com/image_resources/playerimages/361712.png
1497	Hauke Wahl	1994-04-15	185	DE	15	1600000	Center Back	https://images.fotmob.com/image_resources/playerimages/458976.png
1498	Karol Mets	1993-05-16	191	EE	16	1600000	Center Back	https://images.fotmob.com/image_resources/playerimages/462863.png
1499	Eric Smith	1997-01-08	190	SE	8	4200000	Center Back	https://images.fotmob.com/image_resources/playerimages/531327.png
1500	Siebe van der Heyden	1998-05-30	185	BE	5	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/768432.png
1501	David Nemeth	2001-03-18	191	AT	4	830000	Center Back	https://images.fotmob.com/image_resources/playerimages/1002668.png
1502	Fin Stevens	2003-04-10	179	GB-WLS	2	480000	Right Back	https://images.fotmob.com/image_resources/playerimages/1130788.png
1503	Emil Staugaard	2001-09-20	192	DK	4	150000	Left Back	https://images.fotmob.com/image_resources/playerimages/1132527.png
1504	Luca Günther	2001-11-14	175	DE	8	140000	defender	https://images.fotmob.com/image_resources/playerimages/1340066.png
1505	Julien Yanda	2007-08-28	175	DE	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1696012.png
1506	Jackson Irvine	1993-03-07	180	AU	58	2400000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/369742.png
1507	Manolis Saliakas	1996-09-12	175	GR	20	2600000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/530197.png
1508	Lars Ritzka	1998-05-07	185	DE	10	950000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/825806.png
1509	James Sands	2000-07-06	186	US	3	3200000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/880095.png
1510	Conor Metcalfe	1999-11-05	178	AU	18	2600000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/885870.png
1511	Erik Ahlstrand	2001-10-14	182	SE	9	720000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1005370.png
1512	Carlo Boukhalfa	1999-05-03	186	DE	15	420000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1093255.png
1513	Philipp Treu	2000-12-03	173	DE	1	2200000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1281090.png
1514	Robert Wagner	2003-07-14	181	DE	8	3300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1281111.png
1515	Marwin Schmitz	2007-01-07	175	DE	0	220000	midfielder	https://images.fotmob.com/image_resources/playerimages/1663983.png
1516	Andreas Albers	1990-03-23	192	DK	132	350000	Left Winger	https://images.fotmob.com/image_resources/playerimages/179877.png
1517	Simon Zoller	1991-06-26	179	DE	101	370000	Striker	https://images.fotmob.com/image_resources/playerimages/238438.png
1518	Johannes Eggestein	1998-05-08	182	DE	58	2300000	Striker	https://images.fotmob.com/image_resources/playerimages/638127.png
1519	Danel Sinani	1997-04-05	185	LU	83	520000	Striker	https://images.fotmob.com/image_resources/playerimages/675023.png
1520	Oladapo Afolayan	1998-02-12	182	GB-ENG	54	3300000	Right Winger	https://images.fotmob.com/image_resources/playerimages/823592.png
1521	Scott Banks	2001-09-26	183	GB-SCT	7	330000	Striker	https://images.fotmob.com/image_resources/playerimages/1022849.png
1522	Morgan Guilavogui	1998-03-10	188	GN	58	3500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1092680.png
1523	Noah Weisshaupt	2001-09-20	180	DE	11	3700000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1231555.png
1524	Elias Saad	1999-12-27	185	TN	35	3100000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1285773.png
1525	Romeo Aigbekaen	2004-06-22	186	DE	9	0	forward	https://images.fotmob.com/image_resources/playerimages/1612698.png
1526	Abdoulie Ceesay	2004-01-05	175	GM	18	0	Striker	https://images.fotmob.com/image_resources/playerimages/1659893.png
1527	Vitus Eicher	1990-11-05	190	DE	1	260000	Keeper	https://images.fotmob.com/image_resources/playerimages/212886.png
1528	Kevin Müller	1991-03-15	189	DE	0	1200000	Keeper	https://images.fotmob.com/image_resources/playerimages/215159.png
1529	Paul Tschernuth	2002-01-20	186	AT	0	120000	keeper	https://images.fotmob.com/image_resources/playerimages/1138311.png
1530	Frank Feller	2004-01-07	183	DE	0	230000	Keeper	https://images.fotmob.com/image_resources/playerimages/1330848.png
1531	Norman Theuerkauf	1987-01-24	183	DE	20	330000	Left Back	https://images.fotmob.com/image_resources/playerimages/36326.png
1532	Patrick Mainka	1994-11-06	194	DE	32	2600000	Center Back	https://images.fotmob.com/image_resources/playerimages/423624.png
1533	Marnon-Thomas Busch	1994-12-08	182	DE	6	1500000	Right Back	https://images.fotmob.com/image_resources/playerimages/571379.png
1534	Jonas Föhrenbach	1996-01-26	185	DE	8	2200000	Left Back	https://images.fotmob.com/image_resources/playerimages/642534.png
1535	Benedikt Gimber	1997-02-19	185	DE	8	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/667788.png
1536	Omar Traoré	1998-02-04	187	DE	6	2400000	Right Back	https://images.fotmob.com/image_resources/playerimages/1080917.png
1537	Tim Siersleben	2000-03-09	187	DE	2	1600000	Center Back	https://images.fotmob.com/image_resources/playerimages/1173779.png
1538	Niklas Dorsch	1998-01-15	175	DE	19	4200000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/674499.png
1539	Adrian Beck	1997-06-09	186	DE	32	1400000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/794393.png
1540	Thomas Leon Keller	1999-08-05	187	DE	8	330000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/980288.png
1541	Jan Schöppner	1999-06-12	181	DE	16	4700000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1002673.png
1542	Julian Niehues	2001-04-17	195	DE	10	1600000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1193815.png
1543	Luca Kerber	2002-03-10	180	DE	13	1500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1222166.png
1544	Paul Wanner	2005-12-23	185	DE	18	0	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1327149.png
1545	Frans Krätzig	2003-01-14	177	DE	6	1600000	Left Wing-Back	https://images.fotmob.com/image_resources/playerimages/1459265.png
1546	Luka Janes	2004-01-19	183	DE	0	220000	midfielder	https://images.fotmob.com/image_resources/playerimages/1525380.png
1547	Mathias Honsak	1996-12-20	188	AT	50	1400000	Left Winger	https://images.fotmob.com/image_resources/playerimages/557805.png
1548	Sirlord Conteh	1996-07-09	178	SL	50	980000	Right Winger	https://images.fotmob.com/image_resources/playerimages/673432.png
1549	Budu Zivzivadze	1994-03-10	189	GE	202	2000000	Striker	https://images.fotmob.com/image_resources/playerimages/674242.png
1550	Stefan Schimmer	1994-04-28	185	DE	62	530000	Striker	https://images.fotmob.com/image_resources/playerimages/767730.png
1551	Maximilian Breunig	2000-08-14	195	DE	34	820000	Striker	https://images.fotmob.com/image_resources/playerimages/939409.png
1552	Marvin Pieringer	1999-10-04	191	DE	56	3100000	Striker	https://images.fotmob.com/image_resources/playerimages/956913.png
1553	Leo Scienza	1998-09-13	175	BR	32	2700000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1202769.png
1554	Christopher Negele	2005-04-11	172	DE	0	50000	forward	https://images.fotmob.com/image_resources/playerimages/1417573.png
1555	Timo Horn	1993-05-12	190	DE	0	830000	Keeper	https://images.fotmob.com/image_resources/playerimages/212815.png
1556	Patrick Drewes	1993-02-04	193	DE	0	630000	Keeper	https://images.fotmob.com/image_resources/playerimages/359203.png
1557	Paul Grave	2001-04-10	193	DE	0	70000	keeper	https://images.fotmob.com/image_resources/playerimages/1073474.png
1558	Hugo Rölleke	2005-05-06	204	DE	0	50000	keeper	https://images.fotmob.com/image_resources/playerimages/1617094.png
1559	Cristian Gamboa	1989-10-24	175	CR	7	520000	Right Back	https://images.fotmob.com/image_resources/playerimages/114076.png
1560	Ivan Ordets	1992-07-08	191	UA	15	2300000	Center Back	https://images.fotmob.com/image_resources/playerimages/433859.png
1561	Maximilian Wittek	1995-08-21	172	DE	18	2300000	Left Back	https://images.fotmob.com/image_resources/playerimages/556027.png
1562	Bernardo	1995-05-14	186	BR	8	5700000	Center Back	https://images.fotmob.com/image_resources/playerimages/637716.png
1563	Felix Passlack	1998-05-29	170	DE	19	2000000	Right Back	https://images.fotmob.com/image_resources/playerimages/637753.png
1564	Erhan Masovic	1998-11-22	189	RS	6	5400000	Center Back	https://images.fotmob.com/image_resources/playerimages/763313.png
1565	Jakov Medic	1998-09-07	191	HR	17	1800000	Center Back	https://images.fotmob.com/image_resources/playerimages/824717.png
1566	Tim Oermann	2003-10-06	187	DE	0	4200000	Center Back	https://images.fotmob.com/image_resources/playerimages/1381853.png
1567	Mohammed Tolba	2004-07-19	185	DE	0	230000	defender	https://images.fotmob.com/image_resources/playerimages/1388931.png
1568	Anthony Losilla	1986-03-10	185	FR	32	510000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/210420.png
1569	Matus Bero	1995-09-06	181	SK	68	3600000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/464981.png
1570	Ibrahima Sissoko	1997-10-27	193	ML	11	6200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/660327.png
1571	Dani de Wit	1998-01-28	183	NL	78	5200000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/813428.png
1572	Tom Krauss	2001-06-22	182	DE	14	4200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/992060.png
1573	Niklas Jahn	2004-07-26	168	DE	2	230000	midfielder	https://images.fotmob.com/image_resources/playerimages/1382669.png
1574	Mats Pannewig	2004-10-28	195	DE	4	150000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1525304.png
1575	Lennart Koerdt	2005-01-07	187	DE	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1668516.png
1576	Philipp Hofmann	1993-03-30	195	DE	140	2000000	Striker	https://images.fotmob.com/image_resources/playerimages/290201.png
1577	Giorgos Masouras	1994-01-01	184	GR	92	3500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/575227.png
1578	Koji Miyoshi	1997-03-26	167	JP	38	2200000	Right Winger	https://images.fotmob.com/image_resources/playerimages/620914.png
1579	Gerrit Holtmann	1995-03-25	183	PH	35	1200000	Left Winger	https://images.fotmob.com/image_resources/playerimages/625091.png
1580	Myron Boadu	2001-01-14	180	NL	78	5200000	Striker	https://images.fotmob.com/image_resources/playerimages/866517.png
1581	Moritz Broschinski	2000-09-23	190	DE	15	3200000	Striker	https://images.fotmob.com/image_resources/playerimages/936618.png
1582	Samuel Bamba	2004-02-13	179	DE	1	820000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1422964.png
1583	Thomas Dähne	1994-01-04	193	DE	1	420000	Keeper	https://images.fotmob.com/image_resources/playerimages/314960.png
1584	Marcel Engelhardt	1993-04-05	191	DE	0	200000	Keeper	https://images.fotmob.com/image_resources/playerimages/657654.png
1585	Timon Weiner	1999-01-18	191	DE	0	1600000	Keeper	https://images.fotmob.com/image_resources/playerimages/951919.png
1586	Lio Rothenhagen	2006-08-31	187	DE	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1577605.png
1587	Tyler Dogan	2005-11-18	187	TR	0	100000	keeper	https://images.fotmob.com/image_resources/playerimages/1607481.png
1588	Carl Johansson	1994-05-23	185	SE	16	730000	Center Back	https://images.fotmob.com/image_resources/playerimages/484640.png
1589	Marvin Schulz	1995-01-15	186	DE	23	750000	Center Back	https://images.fotmob.com/image_resources/playerimages/553555.png
1590	Marco Komenda	1996-11-26	184	DE	6	930000	Center Back	https://images.fotmob.com/image_resources/playerimages/560990.png
1591	Patrick Erras	1995-01-21	195	DE	15	1200000	Center Back	https://images.fotmob.com/image_resources/playerimages/673377.png
1592	Timo Becker	1997-03-25	186	DE	19	2200000	Center Back	https://images.fotmob.com/image_resources/playerimages/785739.png
1593	David Zec	2000-01-05	190	SI	20	730000	Center Back	https://images.fotmob.com/image_resources/playerimages/861541.png
1594	Ivan Nekic	2000-12-24	175	HR	1	460000	Center Back	https://images.fotmob.com/image_resources/playerimages/874272.png
1595	John Tolkin	2002-07-31	170	US	9	4300000	Left Back	https://images.fotmob.com/image_resources/playerimages/1136403.png
1596	Max Geschwill	2001-07-07	185	DE	6	350000	Center Back	https://images.fotmob.com/image_resources/playerimages/1222134.png
1597	Colin Kleine-Bekel	2003-01-24	191	DE	1	3300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1282581.png
1598	Marko Ivezic	2001-12-02	191	RS	4	3200000	Center Back	https://images.fotmob.com/image_resources/playerimages/1320446.png
1599	Lewis Holtby	1990-09-18	174	DE	68	530000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/128827.png
1600	Finn Porath	1997-02-23	179	DE	24	990000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/721091.png
1601	Magnus Knudsen	2001-06-15	175	NO	8	2300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1025560.png
1602	Armin Gigovic	2002-04-06	187	BA	13	2300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1057426.png
1603	Dominik Javorcek	2002-11-02	183	SK	7	570000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1176587.png
1604	Nicolai Remberg	2000-06-19	185	DE	16	1900000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1188890.png
1605	Andu Yobel Kelati	2002-08-13	181	DE	22	330000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1253909.png
1606	Lasse Rosenboom	2002-01-19	190	DE	7	520000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1368049.png
1607	Aurel Wagbe	2004-02-04	191	DE	1	130000	midfielder	https://images.fotmob.com/image_resources/playerimages/1516009.png
1608	Steven Skrzybski	1992-11-18	173	DE	89	1400000	Striker	https://images.fotmob.com/image_resources/playerimages/212982.png
1609	Benedikt Pichler	1997-07-20	184	AT	65	1800000	Striker	https://images.fotmob.com/image_resources/playerimages/803163.png
1610	Jann-Fiete Arp	2000-01-06	174	DE	42	820000	Striker	https://images.fotmob.com/image_resources/playerimages/844432.png
1611	Shuto Machino	1999-09-30	184	JP	59	2200000	Striker	https://images.fotmob.com/image_resources/playerimages/915111.png
1612	Alexander Bernhardsson	1998-09-08	185	SE	34	1400000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1014688.png
1613	Phil Harres	2002-05-25	193	DE	53	550000	Striker	https://images.fotmob.com/image_resources/playerimages/1275291.png
1614	Gianluigi Donnarumma	1999-02-25	196	IT	0	50000000	Keeper	https://images.fotmob.com/image_resources/playerimages/618878.png
1615	Matvey Safonov	1999-02-25	192	RU	0	18000000	Keeper	https://images.fotmob.com/image_resources/playerimages/800880.png
1616	Arnau Tenas	2001-05-30	185	ES	0	5500000	Keeper	https://images.fotmob.com/image_resources/playerimages/942375.png
1617	Marquinhos	1994-05-14	183	BR	49	55000000	Center Back	https://images.fotmob.com/image_resources/playerimages/267365.png
1618	Lucas Hernández	1996-02-14	183	FR	6	50000000	Center Back	https://images.fotmob.com/image_resources/playerimages/504606.png
1619	Presnel Kimpembe	1995-08-13	182	FR	4	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/562035.png
1620	Achraf Hakimi	1998-11-04	181	MA	53	65000000	Right Back	https://images.fotmob.com/image_resources/playerimages/770881.png
1621	Willian Pacho	2001-10-16	188	EC	2	37000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1137670.png
1622	Nuno Mendes	2002-06-19	184	PT	8	60000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1158945.png
1623	Lucas Beraldo	2003-11-24	186	BR	4	25000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1255209.png
1624	Yoram Zague	2006-05-15	168	FR	1	3000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1417079.png
1625	Axel Tape-Kobrissa	2007-08-10	175	FR	0	0	Center Back	https://images.fotmob.com/image_resources/playerimages/1695701.png
1626	Naoufel El Hannach	2006-12-07	183	FR	0	0	Left Back	https://images.fotmob.com/image_resources/playerimages/1697720.png
1627	Fabián Ruiz	1996-04-03	189	ES	48	35000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/605654.png
1628	Vitinha	2000-02-13	172	PT	34	50000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1061249.png
1629	Joao Neves	2004-09-27	174	PT	11	57000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1342757.png
1630	Warren Zaire-Emery	2006-03-08	178	FR	11	65000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1367615.png
1631	Senny Mayulu	2006-05-17	183	FR	5	7000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1574189.png
1632	Ousmane Dembélé	1997-05-15	178	FR	124	55000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/692984.png
1633	Khvicha Kvaratskhelia	2001-02-12	183	GE	80	90000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/900433.png
1634	Goncalo Ramos	2001-06-20	185	PT	114	45000000	Striker	https://images.fotmob.com/image_resources/playerimages/940087.png
1635	Kang-In Lee	2001-02-19	173	KR	42	30000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/940976.png
1636	Bradley Barcola	2002-09-02	182	FR	41	45000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1297165.png
1637	Désiré Doué	2005-06-03	178	FR	29	35000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1339208.png
1638	Ayman Kari	2004-11-19	182	FR	1	4500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1402285.png
1639	Ibrahim Mbaye	2008-01-24	175	FR	2	1800000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1593857.png
1640	Radoslaw Majecki	1999-11-16	191	PL	0	6000000	Keeper	https://images.fotmob.com/image_resources/playerimages/724909.png
1641	Philipp Köhn	1998-04-02	191	CH	0	7000000	Keeper	https://images.fotmob.com/image_resources/playerimages/872934.png
1642	Yann Lienard	2003-03-16	192	FR	0	250000	Keeper	https://images.fotmob.com/image_resources/playerimages/1291293.png
1643	Jules Stawiecki	2007-04-10	175	FR	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1668517.png
1644	Thilo Kehrer	1996-09-21	186	DE	15	13000000	Center Back	https://images.fotmob.com/image_resources/playerimages/604088.png
1645	Caio Henrique	1997-07-31	179	BR	5	23000000	Left Back	https://images.fotmob.com/image_resources/playerimages/769525.png
1646	Krepin Diatta	1999-02-25	173	SN	39	15000000	Right Back	https://images.fotmob.com/image_resources/playerimages/837061.png
1647	Jordan Teze	1999-09-30	183	NL	10	17000000	Right Back	https://images.fotmob.com/image_resources/playerimages/890263.png
1648	Mohammed Salisu	1999-04-17	191	GH	9	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/938247.png
1649	Wilfried Singo	2000-12-25	190	CI	11	28000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1027472.png
1650	Vanderson	2001-06-21	180	BR	13	17000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1207992.png
1651	Kassoum Ouattara	2004-10-14	176	FR	2	10000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1387194.png
1652	Christian Mawissa	2005-04-18	180	FR	2	10000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1406428.png
1653	Samuel Nibombe	2007-08-15	198	BE	1	40000	defender	https://images.fotmob.com/image_resources/playerimages/1692036.png
1654	Bradel Kiwa	2006-02-05	175	FR	0	50000	defender	https://images.fotmob.com/image_resources/playerimages/1695680.png
1655	Takumi Minamino	1995-01-16	174	JP	144	18000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/408943.png
1656	Aleksandr Golovin	1996-05-30	178	RU	56	35000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/586388.png
1657	Denis Zakaria	1996-11-20	189	CH	31	30000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/598355.png
1658	Moatasem Al Musrati	1996-04-06	189	LY	22	12000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/649945.png
1659	Soungoutou Magassa	2003-10-08	188	FR	2	8500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1385894.png
1660	Edan Diop	2004-08-28	173	FR	5	2500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1385897.png
1661	Eliesse Ben Seghir	2005-02-16	178	MA	22	18000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1393439.png
1662	Lamine Camara	2004-01-01	175	SN	12	22000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1436305.png
1663	Aladji Bamba	2006-07-14	175	FR	1	60000	midfielder	https://images.fotmob.com/image_resources/playerimages/1695681.png
1664	Breel Embolo	1997-02-14	184	CH	105	17000000	Striker	https://images.fotmob.com/image_resources/playerimages/527103.png
1665	Folarin Balogun	2001-07-03	179	US	54	35000000	Striker	https://images.fotmob.com/image_resources/playerimages/982677.png
1666	Mika Biereth	2003-02-08	187	DK	45	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/1113809.png
1667	Maghnes Akliouche	2002-02-25	175	FR	26	42000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1305618.png
1668	George Ilenikhena	2006-08-16	185	FR	28	9500000	Striker	https://images.fotmob.com/image_resources/playerimages/1431516.png
1669	Geronimo Rulli	1992-05-20	189	AR	0	5500000	Keeper	https://images.fotmob.com/image_resources/playerimages/245555.png
1670	Rubén Blanco	1995-07-25	188	ES	0	2500000	Keeper	https://images.fotmob.com/image_resources/playerimages/396526.png
1671	Jeffrey De Lange	1998-04-01	191	NL	0	3200000	Keeper	https://images.fotmob.com/image_resources/playerimages/687868.png
1672	Chancel Mbemba	1994-08-08	182	CD	35	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/277761.png
1673	Ulisses Garcia	1996-01-11	185	CH	15	5000000	Left Back	https://images.fotmob.com/image_resources/playerimages/520979.png
1674	Michael Murillo	1996-02-11	183	PA	34	6500000	Center Back	https://images.fotmob.com/image_resources/playerimages/643635.png
1675	Luiz Felipe	1997-03-22	187	IT	3	9000000	Center Back	https://images.fotmob.com/image_resources/playerimages/672840.png
1676	Pol Lirola	1997-08-13	175	ES	11	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/769335.png
1677	Derek Cornelius	1997-11-25	187	CA	10	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/847629.png
1678	Amar Dedic	2002-08-18	180	BA	15	14000000	Right Back	https://images.fotmob.com/image_resources/playerimages/958010.png
1679	Leonardo Balerdi	1999-01-26	187	AR	6	22000000	Center Back	https://images.fotmob.com/image_resources/playerimages/958464.png
1680	Yakine Said M'Madi	2004-03-11	183	KM	6	130000	defender	https://images.fotmob.com/image_resources/playerimages/1354468.png
1681	Rony Baheng	2005-04-22	188	CM	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1695837.png
1682	Geoffrey Kondogbia	1993-02-15	188	CF	25	15000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/214972.png
1683	Pierre-Emile Højbjerg	1995-08-05	185	DK	51	17000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/266523.png
1684	Adrien Rabiot	1995-04-03	188	FR	66	33000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/352879.png
1685	Valentin Rongier	1994-12-07	172	FR	18	15000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/562719.png
1686	Stéphane Sparagna	1995-02-17	186	FR	7	80000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/562995.png
1687	Ismael Bennacer	1997-12-01	175	DZ	14	15000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/609624.png
1688	Ismail Benettayeb	1989-03-12	175	DZ	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/652865.png
1689	Amine Harit	1997-06-18	179	MA	27	18000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/780815.png
1690	Luis Henrique	2001-12-14	181	BR	19	20000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1114635.png
1691	Quentin Merlin	2002-05-16	173	FR	5	9500000	Left Back	https://images.fotmob.com/image_resources/playerimages/1233931.png
1692	Bilal Nadir	2003-11-28	172	MA	5	600000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1283407.png
1693	Raimane Daou	2004-11-20	182	KM	2	200000	midfielder	https://images.fotmob.com/image_resources/playerimages/1404985.png
1694	Gaël Lafont	2006-06-07	175	FR	1	40000	midfielder	https://images.fotmob.com/image_resources/playerimages/1418665.png
1695	Keyliane Abdallah	2006-04-05	185	FR	2	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1638922.png
1696	Darryl Bakola	2007-11-30	175	FR	0	75000	midfielder	https://images.fotmob.com/image_resources/playerimages/1641041.png
1697	Neal Maupay	1996-08-14	171	FR	121	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/391064.png
1698	Amine Gouiri	2000-02-16	180	DZ	119	25000000	Striker	https://images.fotmob.com/image_resources/playerimages/844437.png
1699	Sofiane Sidi Ali	1995-07-14	175	FR	52	0	Left Winger	https://images.fotmob.com/image_resources/playerimages/913332.png
1700	Mason Greenwood	2001-10-01	181	GB-ENG	63	40000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/950473.png
1701	Faris Moumbagna	2000-07-01	183	CM	51	13000000	Striker	https://images.fotmob.com/image_resources/playerimages/952325.png
1702	Jonathan Rowe	2003-04-30	173	GB-ENG	16	0	Left Winger	https://images.fotmob.com/image_resources/playerimages/1113694.png
1703	Lucas Perri	1997-12-10	196	BR	0	7000000	Keeper	https://images.fotmob.com/image_resources/playerimages/637656.png
1704	Rémy Descamps	1996-06-25	194	FR	0	1400000	Keeper	https://images.fotmob.com/image_resources/playerimages/767014.png
1705	Nicolás Tagliafico	1992-08-31	169	AR	31	10000000	Left Back	https://images.fotmob.com/image_resources/playerimages/195750.png
1706	Clinton Mata	1992-11-07	180	AO	9	4500000	Center Back	https://images.fotmob.com/image_resources/playerimages/266105.png
1707	Duje Caleta-Car	1996-09-17	186	HR	20	7500000	Center Back	https://images.fotmob.com/image_resources/playerimages/557799.png
1708	Moussa Niakhaté	1996-03-08	180	SN	11	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/592102.png
1709	Ainsley Maitland-Niles	1997-08-29	177	GB-ENG	9	10000000	Right Back	https://images.fotmob.com/image_resources/playerimages/604089.png
1710	Abner	2000-05-27	181	BR	8	7500000	Left Back	https://images.fotmob.com/image_resources/playerimages/1060604.png
1711	Warmed Omari	2000-04-23	185	KM	2	8500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1202595.png
1712	Saël Kumbedi	2005-03-26	175	FR	2	8000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1327298.png
1713	Nemanja Matic	1988-08-01	194	RS	27	4000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/115067.png
1714	Jordan Veretout	1993-03-01	176	FR	70	14000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/261313.png
1715	Corentin Tolisso	1994-08-03	180	FR	67	6000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/473852.png
1716	Paul Akouokou	1997-12-20	190	CI	5	2000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/797132.png
1717	Thiago Almada	2001-04-26	171	AR	66	28000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/955271.png
1718	Tanner Tessmann	2001-09-24	191	US	11	8000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1057433.png
1719	Mathys de Carvalho	2005-05-01	175	FR	2	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1739906.png
1720	Alexandre Lacazette	1991-05-28	175	FR	289	9500000	Striker	https://images.fotmob.com/image_resources/playerimages/169193.png
1721	Said Benrahma	1995-08-10	172	DZ	95	16000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/491883.png
1722	Rayan Cherki	2003-08-17	177	FR	43	30000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1104053.png
1723	Georges Mikautadze	2000-10-31	175	GE	118	20000000	Striker	https://images.fotmob.com/image_resources/playerimages/1117069.png
1724	Ernest Nuamah	2003-11-01	178	GH	35	17000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1338390.png
1725	Malick Fofana	2005-03-31	175	BE	28	12000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1364069.png
1726	Enzo Molebe	2007-09-18	175	FR	6	0	forward	https://images.fotmob.com/image_resources/playerimages/1647188.png
1727	Vito Mannone	1988-03-02	188	IT	0	250000	Keeper	https://images.fotmob.com/image_resources/playerimages/37233.png
1728	Marc-Aurèle Caillard	1994-05-12	191	FR	0	250000	Keeper	https://images.fotmob.com/image_resources/playerimages/293477.png
1729	Lucas Chevalier	2001-11-06	189	FR	0	28000000	Keeper	https://images.fotmob.com/image_resources/playerimages/1177131.png
1730	Lisandru Olmeta	2005-07-21	190	FR	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1592418.png
1731	Ismaily	1990-01-11	176	BR	25	2300000	Left Back	https://images.fotmob.com/image_resources/playerimages/185949.png
1732	Samuel Umtiti	1993-11-14	183	FR	13	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/210117.png
1733	Aissa Mandi	1991-10-22	186	DZ	32	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/210683.png
1734	Thomas Meunier	1991-09-12	190	BE	57	2300000	Right Back	https://images.fotmob.com/image_resources/playerimages/277771.png
1735	Gabriel Gudmundsson	1999-04-29	181	SE	23	4500000	Left Back	https://images.fotmob.com/image_resources/playerimages/744494.png
1736	Bafodé Diakité	2001-01-06	182	FR	24	20000000	Center Back	https://images.fotmob.com/image_resources/playerimages/979752.png
1737	Alexsandro Ribeiro	1999-08-09	192	BR	10	0	Center Back	https://images.fotmob.com/image_resources/playerimages/1186553.png
1738	Tiago Santos	2002-07-23	175	PT	3	18000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1397857.png
1739	Benjamin André	1990-08-03	180	FR	32	10000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/148830.png
1740	André Gomes	1993-07-30	188	PT	34	11000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/361770.png
1741	Nabil Bentaleb	1994-11-24	187	DZ	31	12000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/500520.png
1742	Angel Gomes	2000-08-31	168	GB-ENG	19	28000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/848667.png
1743	Hákon Arnar Haraldsson	2003-04-10	180	IS	27	9300000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1044470.png
1744	Ethan Mbappé	2006-12-29	176	FR	0	1800000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1426809.png
1745	Ngal Ayel Mukau	2004-11-03	188	CD	2	2800000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1428153.png
1746	Ayyoub Bouaddi	2007-10-02	185	FR	0	5500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1561552.png
1747	Rémy Cabella	1990-03-08	171	FR	93	4000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/199834.png
1748	Chuba Akpom	1995-10-09	183	GB-ENG	112	8500000	Striker	https://images.fotmob.com/image_resources/playerimages/413158.png
1749	Edon Zhegrova	1999-03-31	174	XK	46	28000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/862616.png
1750	Mitchel Bakker	2000-06-20	178	NL	10	7000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/891870.png
1751	Jonathan David	2000-01-14	175	CA	178	50000000	Striker	https://images.fotmob.com/image_resources/playerimages/939569.png
1752	Osame Sahraoui	2001-06-11	164	MA	27	8200000	Left Winger	https://images.fotmob.com/image_resources/playerimages/988160.png
1753	Mathias Fernandez-Pardo	2005-02-03	183	BE	20	3200000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1444231.png
1754	Karl-Johan Johnsson	1990-01-28	187	SE	0	500000	Keeper	https://images.fotmob.com/image_resources/playerimages/150021.png
1755	Djordje Petrovic	1999-10-08	194	RS	0	18000000	Keeper	https://images.fotmob.com/image_resources/playerimages/1067256.png
1756	Alaa Bellaarouch	2002-02-01	188	MA	0	2500000	Keeper	https://images.fotmob.com/image_resources/playerimages/1327488.png
1757	Eduard Sobol	1995-04-20	186	UA	11	1800000	Left Back	https://images.fotmob.com/image_resources/playerimages/340940.png
1758	Andrew Omobamidele	2002-06-23	188	IE	5	12000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1050822.png
1759	Ismaël Doukouré	2003-07-24	183	FR	3	13000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1178332.png
1760	Abakar Sylla	2002-12-25	192	CI	5	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1359613.png
1761	Guéla Doué	2002-10-17	186	CI	2	8000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1395704.png
1762	Mamadou Sarr	2005-08-29	194	FR	1	1300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1426170.png
1763	Oscar Perea	2005-09-27	174	CO	10	2200000	Left Back	https://images.fotmob.com/image_resources/playerimages/1433034.png
1764	Sacha Lung	2008-05-10	175	FR	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1727393.png
1765	Thomas Delaine	1992-03-24	180	FR	15	1300000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/267000.png
1766	Dilane Bakwa	2002-08-26	177	FR	17	16000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1079539.png
1767	Sebastian Nanasi	2002-05-16	178	SE	45	8500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1156569.png
1768	Valentin Barco	2004-07-23	170	AR	2	7000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1272440.png
1769	Félix Lemaréchal	2003-08-07	181	FR	8	5500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1284071.png
1770	Habib Diarra	2004-01-03	179	SN	15	18000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1285866.png
1771	Diego Moreira	2004-08-06	179	PT	6	3500000	Left Back	https://images.fotmob.com/image_resources/playerimages/1342754.png
1772	Andrey Santos	2004-05-03	180	BR	28	16000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1372921.png
1773	Yoni Gomis	2005-09-23	186	FR	4	1000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1515498.png
1774	Pape Diong	2006-06-15	193	SN	1	0	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1536974.png
1775	Samir El Mourabet	2005-10-06	175	FR	2	0	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1598170.png
1776	Rayane Messi	2007-05-23	175	FR	9	0	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1635507.png
1777	Sékou Mara	2002-07-30	183	FR	29	7000000	Striker	https://images.fotmob.com/image_resources/playerimages/1177312.png
1778	Emanuel Emegha	2003-02-03	195	NL	42	16000000	Striker	https://images.fotmob.com/image_resources/playerimages/1183148.png
1779	Dion Sahi	2001-12-20	175	ML	28	2500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1243913.png
1780	Abdoul Ouattara	2005-10-22	175	FR	4	0	Right Winger	https://images.fotmob.com/image_resources/playerimages/1343053.png
1781	Zoumana Diallo	2005-02-02	175	FR	9	0	forward	https://images.fotmob.com/image_resources/playerimages/1366618.png
1782	Samuel Amo-Ameyaw	2006-07-18	166	GB-ENG	7	350000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1418073.png
1783	Tidiane Diallo	2006-05-28	176	FR	0	50000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1487963.png
1784	Maxime Dupé	1993-03-04	186	FR	0	1800000	Keeper	https://images.fotmob.com/image_resources/playerimages/263511.png
1785	Marcin Bulka	1999-10-04	196	PL	0	23000000	Keeper	https://images.fotmob.com/image_resources/playerimages/863455.png
1786	Teddy Boulhendi	2001-04-09	185	DZ	0	150000	keeper	https://images.fotmob.com/image_resources/playerimages/1210649.png
1787	Dante	1983-10-18	187	BR	27	700000	Center Back	https://images.fotmob.com/image_resources/playerimages/38432.png
1788	Ali Abdi	1993-12-20	177	TN	44	1800000	Left Back	https://images.fotmob.com/image_resources/playerimages/566187.png
1789	Youssouf Ndayishimiye	1998-10-27	183	BI	16	17000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1057703.png
1790	Melvin Bard	2000-11-06	173	FR	6	13000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1092403.png
1791	Mohamed Abdelmonem	1999-02-01	183	EG	13	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1179331.png
1792	Antoine Mendy	2004-05-27	187	SN	2	850000	Center Back	https://images.fotmob.com/image_resources/playerimages/1254147.png
1793	Moise Bombito	2000-03-30	191	CA	2	4300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1440009.png
1794	Tom Louchet	2003-05-04	176	FR	8	4000000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/1463448.png
1795	Amidou Doumbouya	2007-08-05	182	FR	0	400000	Center Back	https://images.fotmob.com/image_resources/playerimages/1610087.png
1796	Iliesse Salhi	2007-07-27	175	FR	0	50000	defender	https://images.fotmob.com/image_resources/playerimages/1669929.png
1797	Yael Nandjou	2005-07-06	185	FR	0	60000	Left Back	https://images.fotmob.com/image_resources/playerimages/1669933.png
1798	Laurenzo Monteiro	2004-05-28	175	FR	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1696774.png
1799	Mousslim Youssouf	2006-01-09	175	FR	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1709061.png
1800	Morgan Sanson	1994-08-18	182	FR	55	7500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/355901.png
1801	Baptiste Santamaria	1995-03-09	183	FR	25	8000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/478105.png
1802	Jeremie Boga	1997-01-03	173	CI	41	20000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/643229.png
1803	Pablo Rosario	1997-01-07	188	NL	18	7500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/664226.png
1804	Jonathan Clauss	1992-09-25	185	FR	32	18000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/715301.png
1805	Tanguy Ndombélé	1996-12-28	181	FR	22	7000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/773189.png
1806	Hicham Boudaoui	1999-09-23	173	DZ	14	10000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1033099.png
1807	Badredine Bouanani	2004-12-08	172	DZ	11	6000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1388070.png
1808	Everton	2007-04-12	175	FR	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1696775.png
1809	Gaëtan Laborde	1994-05-03	181	FR	143	9000000	Striker	https://images.fotmob.com/image_resources/playerimages/492158.png
1810	Terem Moffi	1999-05-25	188	NG	85	20000000	Striker	https://images.fotmob.com/image_resources/playerimages/885005.png
1811	Sofiane Diop	2000-06-09	175	MA	34	13000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/953812.png
1812	Evann Guessand	2001-07-01	185	CI	42	9000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1087966.png
1813	Youssoufa Moukoko	2004-11-20	179	DE	32	23000000	Striker	https://images.fotmob.com/image_resources/playerimages/1174708.png
1814	Mohamed-Ali Cho	2004-01-19	182	FR	15	13000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1180718.png
1815	Victor Orakpo	2006-01-14	194	NG	0	75000	forward	https://images.fotmob.com/image_resources/playerimages/1669931.png
1816	Fares Bousnina	2006-02-13	175	FR	0	0	Striker	https://images.fotmob.com/image_resources/playerimages/1696776.png
1817	Marco Bizot	1991-03-10	184	NL	0	3500000	Keeper	https://images.fotmob.com/image_resources/playerimages/195782.png
1818	Grégoire Coudert	1999-04-03	191	FR	0	500000	Keeper	https://images.fotmob.com/image_resources/playerimages/864145.png
1819	Noah Jauny	2004-08-26	194	IE	0	75000	keeper	https://images.fotmob.com/image_resources/playerimages/1667660.png
1820	Massadio Haidara	1992-12-02	179	ML	7	2500000	Left Back	https://images.fotmob.com/image_resources/playerimages/240236.png
1821	Kenny Lala	1991-10-03	180	FR	22	3500000	Right Back	https://images.fotmob.com/image_resources/playerimages/279461.png
1822	Brendan Chardonnet	1994-12-22	181	FR	17	9000000	Center Back	https://images.fotmob.com/image_resources/playerimages/448865.png
1823	Jordan Amavi	1994-03-09	180	FR	11	1500000	Left Back	https://images.fotmob.com/image_resources/playerimages/473853.png
1824	Julien Le Cardinal	1997-08-03	182	FR	13	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/912342.png
1825	Abdoulaye N'Diaye	2002-04-10	185	SN	2	2400000	Center Back	https://images.fotmob.com/image_resources/playerimages/1053676.png
1826	Soumaila Coulibaly	2003-10-14	190	FR	0	5900000	Center Back	https://images.fotmob.com/image_resources/playerimages/1282000.png
1827	Bradley Locko	2002-05-06	180	FR	1	15000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1285784.png
1828	Luck Zogbe	2005-03-24	178	CI	0	150000	Right Back	https://images.fotmob.com/image_resources/playerimages/1592417.png
1829	Justin Bourgault	2005-09-14	185	FR	4	200000	Left Back	https://images.fotmob.com/image_resources/playerimages/1668289.png
1830	Paris Irie	2006-04-10	175	FR	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1699530.png
1831	Raphael Le Guen	2006-09-01	175	FR	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1699556.png
1832	Jonas Martin	1990-04-09	184	FR	25	1300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/210142.png
1833	Edimilson Fernandes	1996-04-15	190	CH	16	3700000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/451335.png
1834	Pierre Lees-Melou	1993-05-25	185	FR	55	13000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/660462.png
1835	Mahdi Camara	1998-08-30	178	FR	36	9000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/770321.png
1836	Hugo Magnetti	1998-05-30	173	FR	13	8000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/812415.png
1837	Romain Faivre	1998-07-14	180	FR	42	17000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/904021.png
1838	Kamory Doumbia	2003-02-18	170	ML	31	5500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1310270.png
1839	Hamidou Makalou	2006-07-15	164	ML	2	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1581744.png
1840	Ludovic Ajorque	1994-02-25	197	FR	119	3500000	Striker	https://images.fotmob.com/image_resources/playerimages/471153.png
1841	Mama Baldé	1995-11-06	176	GW	51	4500000	Striker	https://images.fotmob.com/image_resources/playerimages/541933.png
1842	Romain Del Castillo	1996-03-29	172	FR	37	9000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/696263.png
1843	Mathias Pereira-Lage	1996-11-30	180	FR	46	3000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/725398.png
1844	Abdallah Sima	2001-06-17	188	SN	49	7000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1189856.png
1845	Ibrahim Salah	2001-08-30	185	MA	17	4500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1387741.png
1846	Leo Botz	2005-01-11	175	FR	1	0	forward	https://images.fotmob.com/image_resources/playerimages/1669615.png
1847	Ibrahim Kante	2007-04-11	175	FR	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1669616.png
1848	Saliou Diop	2005-05-12	187	SN	0	75000	forward	https://images.fotmob.com/image_resources/playerimages/1676711.png
1849	Denis Petric	1988-05-24	186	SI	0	200000	Keeper	https://images.fotmob.com/image_resources/playerimages/79248.png
1850	Mathew Ryan	1992-04-08	184	AU	0	2400000	Keeper	https://images.fotmob.com/image_resources/playerimages/185644.png
1851	Hervé Koffi	1996-10-16	186	BF	0	2200000	Keeper	https://images.fotmob.com/image_resources/playerimages/695405.png
1852	Adam Delplace	2006-09-03	175	FR	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1685512.png
1853	Jonathan Gradit	1992-11-24	180	FR	5	5000000	Center Back	https://images.fotmob.com/image_resources/playerimages/513072.png
1854	Ruben Aguilar	1993-04-26	172	FR	8	5500000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/561046.png
1855	Malang Sarr	1999-01-23	180	FR	5	4500000	Center Back	https://images.fotmob.com/image_resources/playerimages/782502.png
1856	Facundo Medina	1999-05-28	184	AR	10	28000000	Center Back	https://images.fotmob.com/image_resources/playerimages/812652.png
1857	Juma Bah	2006-04-11	175	SL	0	1200000	Center Back	https://images.fotmob.com/image_resources/playerimages/1539619.png
1858	Nidal Celik	2006-07-17	192	BA	0	1200000	Right Back	https://images.fotmob.com/image_resources/playerimages/1657810.png
1859	Kyllian Antonio	2008-01-04	175	FR	0	0	Center Back	https://images.fotmob.com/image_resources/playerimages/1685514.png
1860	Souleymane Sagnan	2005-05-06	175	FR	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1727044.png
1861	Nampalys Mendy	1992-06-23	167	SN	2	2500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/210128.png
1862	Adrien Thomasson	1993-12-10	177	FR	73	5500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/317062.png
1863	Deiver Machado	1993-09-02	172	CO	15	4000000	Left Back	https://images.fotmob.com/image_resources/playerimages/578756.png
1864	Angelo Fulgini	1996-08-20	183	FR	44	7500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/611528.png
1865	Anass Zaroury	2000-11-07	176	MA	28	10000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1069536.png
1866	Jhoanner Chavez	2002-04-25	181	EC	9	2300000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1191194.png
1867	Andy Diouf	2003-05-17	181	FR	6	12000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1254297.png
1868	Neil El Aynaoui	2001-07-02	182	FR	13	8500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1274060.png
1869	Hamzat Ojediran	2003-11-14	179	NG	5	450000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1442054.png
1870	Tom Pouilly	2003-06-18	175	FR	14	300000	midfielder	https://images.fotmob.com/image_resources/playerimages/1579220.png
1871	Wesley Said	1995-04-19	171	FR	65	3500000	Striker	https://images.fotmob.com/image_resources/playerimages/445856.png
1872	Florian Sotoca	1990-10-25	187	FR	89	3500000	Striker	https://images.fotmob.com/image_resources/playerimages/612699.png
1873	M'Bala Nzola	1996-08-18	174	AO	81	8000000	Striker	https://images.fotmob.com/image_resources/playerimages/613334.png
1874	Goduine Koyalipou	2000-02-15	184	CF	70	1300000	Striker	https://images.fotmob.com/image_resources/playerimages/864154.png
1875	Martin Satriano	2001-02-20	187	UY	11	7000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1197039.png
1876	Rémy Lascary	2003-03-03	176	FR	21	2300000	Striker	https://images.fotmob.com/image_resources/playerimages/1401248.png
1877	Rayan Fofana	2006-02-12	175	FR	2	0	forward	https://images.fotmob.com/image_resources/playerimages/1586559.png
1878	Jeremy Agbonifo	2005-10-24	178	SE	7	4000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1624587.png
1879	Herve Boua Die	2005-07-01	175	FR	0	40000	forward	https://images.fotmob.com/image_resources/playerimages/1701786.png
1880	Donovan Léon	1992-11-03	186	FR	0	600000	Keeper	https://images.fotmob.com/image_resources/playerimages/279866.png
1881	Raphaël Adiceam	1990-07-03	180	FR	0	80000	keeper	https://images.fotmob.com/image_resources/playerimages/598937.png
1882	Théo De Percin	2001-02-02	186	FR	0	150000	Keeper	https://images.fotmob.com/image_resources/playerimages/1218841.png
1883	Tom Negrel	2003-04-13	192	FR	0	75000	Keeper	https://images.fotmob.com/image_resources/playerimages/1463439.png
1884	Jubal	1993-08-29	190	BR	26	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/493731.png
1885	Gideon Mensah	1998-07-18	178	GH	0	3000000	Left Back	https://images.fotmob.com/image_resources/playerimages/771630.png
1886	Gabriel Osho	1998-08-14	185	NG	7	2800000	Center Back	https://images.fotmob.com/image_resources/playerimages/789509.png
1887	Ki-Jana Hoever	2002-01-18	180	NL	15	4000000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/1010733.png
1888	Sinaly Diomandé	2001-04-09	184	CI	4	4500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1133081.png
1889	Fredrik Oppegård	2002-08-07	175	NO	5	650000	Left Back	https://images.fotmob.com/image_resources/playerimages/1203189.png
1890	Paul Joly	2000-06-07	182	FR	3	2300000	Right Back	https://images.fotmob.com/image_resources/playerimages/1274452.png
1891	Clement Akpa	2001-11-24	183	CI	1	950000	Center Back	https://images.fotmob.com/image_resources/playerimages/1388678.png
1892	Ange Loic N'Gatta	2003-12-11	181	FR	1	200000	Right Back	https://images.fotmob.com/image_resources/playerimages/1526613.png
1893	Marvyn Muzungu	2007-11-28	175	FR	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1729332.png
1894	Assane Dioussé	1997-09-20	183	SN	4	1000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/612212.png
1895	Gaëtan Perrin	1996-06-07	169	FR	60	4000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/708435.png
1896	Hamed Traorè	2000-02-16	184	CI	33	18000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/875672.png
1897	Elisha Owusu	1997-11-07	182	GH	4	2000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/883823.png
1898	Eros Maddy	2001-02-05	177	NL	4	300000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/961355.png
1899	Han-Noah Massengo	2001-07-07	178	FR	2	3400000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/978680.png
1900	Lasso Coulibaly	2002-10-19	176	CI	8	2000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1276685.png
1901	Kévin Danois	2004-06-28	183	FR	6	130000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1305543.png
1902	Nathan Buayi-Kiala	2004-02-29	176	FR	0	250000	midfielder	https://images.fotmob.com/image_resources/playerimages/1391705.png
1903	Yoann Cisse	2004-12-13	175	FR	6	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1703570.png
1904	Neil Glossoa	2004-09-10	175	FR	1	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1709475.png
1905	Rudy Matondo	2008-03-13	175	FR	0	0	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1738340.png
1906	Ado Onaiwu	1995-11-08	180	JP	100	2300000	Striker	https://images.fotmob.com/image_resources/playerimages/628310.png
1907	Florian Aye	1997-01-19	184	FR	92	2300000	Striker	https://images.fotmob.com/image_resources/playerimages/660314.png
1908	Lassine Sinayoko	1999-12-08	185	ML	45	3000000	Striker	https://images.fotmob.com/image_resources/playerimages/923196.png
1909	Thelonius Bair	1999-08-27	193	CA	28	1900000	Striker	https://images.fotmob.com/image_resources/playerimages/942893.png
1910	Ben Viadere	2005-09-02	176	FR	1	0	forward	https://images.fotmob.com/image_resources/playerimages/1669910.png
1911	Aristide Zossou	2005-06-14	175	CI	6	0	forward	https://images.fotmob.com/image_resources/playerimages/1679978.png
1912	Steve Mandanda	1985-03-28	187	FR	0	850000	Keeper	https://images.fotmob.com/image_resources/playerimages/31293.png
1913	Geoffrey Lembet	1988-09-23	186	CF	0	250000	Keeper	https://images.fotmob.com/image_resources/playerimages/120090.png
1914	Brice Samba	1994-04-25	186	FR	0	16000000	Keeper	https://images.fotmob.com/image_resources/playerimages/279714.png
1915	Gauthier Gallon	1993-04-23	186	FR	0	1500000	Keeper	https://images.fotmob.com/image_resources/playerimages/348409.png
1916	Dogan Alemdar	2002-10-29	189	TR	0	3000000	Keeper	https://images.fotmob.com/image_resources/playerimages/958273.png
1917	Hans Hateboer	1994-01-09	180	NL	19	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/485047.png
1918	Christopher Wooh	2001-09-18	191	CM	8	7000000	Center Back	https://images.fotmob.com/image_resources/playerimages/987142.png
1919	Lilian Brassier	1999-11-02	184	FR	8	11000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1073941.png
1920	Anthony Rouault	2001-05-29	186	FR	8	12000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1079554.png
1921	Alidu Seidu	2000-06-04	173	GH	1	11000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1177779.png
1922	Jérémy Jacquet	2005-07-13	188	FR	7	600000	Center Back	https://images.fotmob.com/image_resources/playerimages/1473534.png
1923	Mikayil Faye	2004-07-14	186	SN	6	11000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1518451.png
1924	Mahamadou Nagida	2005-06-28	176	CM	3	700000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1553514.png
1925	Seko Fofana	1995-05-07	183	CI	51	13000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/602211.png
1926	Ludovic Blas	1997-12-31	180	FR	73	20000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/693171.png
1927	Azor Matusiwa	1998-04-28	173	NL	2	15000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/797594.png
1928	Kazeem Olaigbe	2003-01-02	178	BE	23	1700000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1109486.png
1929	Adrien Truffert	2001-11-20	173	FR	10	23000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1177358.png
1930	Lorenz Assignon	2000-06-22	179	FR	11	11000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1192406.png
1931	Naouirou Ahamada	2002-03-29	183	FR	2	8500000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1192854.png
1932	Ismael Kone	2002-06-16	187	CA	12	13000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1288119.png
1933	Jordan James	2004-07-02	190	GB-WLS	11	4000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1310975.png
1934	Ayanda Sishuba	2005-02-02	168	BE	14	1600000	midfielder	https://images.fotmob.com/image_resources/playerimages/1508735.png
1935	Djaoui Cisse	2004-01-31	188	FR	10	5500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1553515.png
1936	Joel Emmanuel Coulibaly	2007-05-11	175	FR	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1709768.png
1937	Mousa Tamari	1997-06-10	178	JO	53	7000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/813055.png
1938	Kyogo Furuhashi	1995-01-20	170	JP	159	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/826089.png
1939	Arnaud Kalimuendo-Muinga	2002-01-20	175	FR	72	25000000	Striker	https://images.fotmob.com/image_resources/playerimages/1095445.png
1940	Andres Gomez	2002-09-12	181	CO	30	4500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1353421.png
1941	Mohamed Meite	2007-10-11	175	FR	6	25000	Striker	https://images.fotmob.com/image_resources/playerimages/1693546.png
1942	Kjetil Haug	1998-06-12	187	NO	0	500000	Keeper	https://images.fotmob.com/image_resources/playerimages/760747.png
1943	Mathys Niflore	2007-03-02	175	FR	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1487879.png
1944	Guillaume Restes	2005-03-11	188	FR	0	15000000	Keeper	https://images.fotmob.com/image_resources/playerimages/1524210.png
1945	Justin Lacombe	2003-04-09	192	FR	0	80000	keeper	https://images.fotmob.com/image_resources/playerimages/1555493.png
1946	Djibril Sidibé	1992-07-29	184	FR	22	2200000	Center Back	https://images.fotmob.com/image_resources/playerimages/242156.png
1947	Rasmus Nicolaisen	1997-03-16	190	DK	14	6500000	Center Back	https://images.fotmob.com/image_resources/playerimages/656491.png
1948	Mark McKenzie	1999-02-25	184	US	11	6500000	Center Back	https://images.fotmob.com/image_resources/playerimages/924485.png
1949	Warren Kamanzi	2000-11-11	177	NO	7	1500000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/1145717.png
1950	Charlie Cresswell	2002-08-17	183	GB-ENG	10	4200000	Center Back	https://images.fotmob.com/image_resources/playerimages/1186444.png
1951	Umit Akdag	2003-10-06	192	TR	4	855000	Center Back	https://images.fotmob.com/image_resources/playerimages/1366373.png
1952	Ylies Aradj	2005-06-05	179	FR	0	75000	defender	https://images.fotmob.com/image_resources/playerimages/1428672.png
1953	Dayann Methalie	2006-02-15	175	FR	1	0	defender	https://images.fotmob.com/image_resources/playerimages/1664716.png
1954	Miha Zajc	1994-07-01	180	SI	65	2400000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/396949.png
1955	Vincent Sierro	1995-10-08	184	CH	43	4500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/634310.png
1956	Niklas Schmidt	1998-03-01	184	DE	29	3500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/637754.png
1957	Gabriel Suazo	1997-08-09	180	CL	13	4000000	Left Back	https://images.fotmob.com/image_resources/playerimages/659490.png
1958	Aron Dønnum	1998-04-20	179	NO	38	4000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/823293.png
1959	Cristian Casseres Jr.	2000-01-20	176	VE	22	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/845943.png
1960	Yann Gboho	2001-01-14	178	CI	20	4500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/955411.png
1961	Shavy Babicka	2000-06-01	179	GA	24	2500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1586939.png
1962	Rafik Messali	2003-04-28	175	DZ	0	40000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1640973.png
1963	Jaydee Canvot	2006-07-29	175	FR	0	0	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1664722.png
1964	Joshua King	1992-01-15	180	NO	110	2300000	Striker	https://images.fotmob.com/image_resources/playerimages/185236.png
1965	Zakaria Aboukhlal	2000-02-18	179	MA	66	13000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/846761.png
1966	Frank Magri	1999-09-04	178	CM	54	3500000	Striker	https://images.fotmob.com/image_resources/playerimages/1324358.png
1967	Noah Edjouma	2005-10-04	182	FR	9	0	forward	https://images.fotmob.com/image_resources/playerimages/1603990.png
1968	Anthony Lopes	1990-10-01	184	PT	0	2000000	Keeper	https://images.fotmob.com/image_resources/playerimages/167035.png
1969	Patrik Carlgren	1992-01-08	188	SE	0	900000	Keeper	https://images.fotmob.com/image_resources/playerimages/271031.png
1970	Alban Lafont	1999-01-23	191	FR	0	12000000	Keeper	https://images.fotmob.com/image_resources/playerimages/698273.png
1971	Hugo Barbet	2001-11-22	189	FR	0	250000	Keeper	https://images.fotmob.com/image_resources/playerimages/1274032.png
1972	Nicolas Pallois	1987-09-19	190	FR	17	700000	Center Back	https://images.fotmob.com/image_resources/playerimages/198277.png
1973	Jean-Charles Castelletto	1995-01-26	185	CM	15	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/439368.png
1974	Marcus Regis Coco	1996-06-24	180	FR	15	2000000	Right Back	https://images.fotmob.com/image_resources/playerimages/606491.png
1975	Fabien Centonze	1996-01-16	182	FR	11	3500000	Right Back	https://images.fotmob.com/image_resources/playerimages/660887.png
1976	Kelvin Amian	1998-02-08	179	FR	8	3000000	Right Back	https://images.fotmob.com/image_resources/playerimages/683473.png
1977	Nicolas Cozza	1999-01-08	178	FR	6	3400000	Left Back	https://images.fotmob.com/image_resources/playerimages/865010.png
1978	Saidou Sow	2002-07-04	185	GN	4	5500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1180730.png
1979	Nathan Zeze	2005-06-17	190	FR	2	6000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1429120.png
1980	Mathieu Acapandie	2004-12-14	182	MG	0	60000	Right Back	https://images.fotmob.com/image_resources/playerimages/1438316.png
1981	Sekou Doucoure	2005-04-26	175	FR	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1685496.png
1982	Francis Coquelin	1991-05-13	178	FR	9	1200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/159594.png
1983	Florent Mollet	1991-11-19	174	FR	62	2500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/319824.png
1984	Douglas Augusto	1997-01-13	175	BR	21	6500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/671961.png
1985	Pedro Chirivella	1997-05-23	178	ES	8	8000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/680031.png
1986	Johann Lepenant	2002-10-22	176	FR	3	6500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1180481.png
1987	Dehmaine Assoumani	2005-04-17	183	FR	1	60000	midfielder	https://images.fotmob.com/image_resources/playerimages/1607493.png
1988	Louis Leroux	2006-01-23	175	FR	2	50000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1622889.png
1989	Moses Simon	1995-07-12	168	NG	84	9500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/467486.png
1990	Tino Kadewere	1996-01-05	183	ZW	65	3000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/666860.png
1991	Meschack Elia	1997-08-06	173	CD	60	5100000	Striker	https://images.fotmob.com/image_resources/playerimages/694060.png
1992	Sorba Thomas	1999-08-22	185	GB-WLS	16	4500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/812982.png
1993	Mostafa Mohamed	1997-11-28	185	EG	102	6500000	Striker	https://images.fotmob.com/image_resources/playerimages/817500.png
1994	Matthis Abline	2003-03-28	176	FR	42	6500000	Striker	https://images.fotmob.com/image_resources/playerimages/1250492.png
1995	Bahereba Guirassy	2006-08-29	177	FR	3	0	Right Winger	https://images.fotmob.com/image_resources/playerimages/1670132.png
1996	Yahia Fofana	2000-08-21	194	CI	0	3000000	Keeper	https://images.fotmob.com/image_resources/playerimages/873566.png
1997	Melvin Zinga	2002-03-16	187	CG	0	200000	Keeper	https://images.fotmob.com/image_resources/playerimages/1177482.png
1998	Abdoulaye Bamba	1990-04-25	182	CI	3	500000	Center Back	https://images.fotmob.com/image_resources/playerimages/210400.png
1999	Florent Hanin	1990-02-04	177	FR	7	400000	Left Back	https://images.fotmob.com/image_resources/playerimages/210423.png
2000	Cédric Hountondji	1994-01-19	194	BJ	6	2300000	Center Back	https://images.fotmob.com/image_resources/playerimages/473858.png
2001	Jordan Lefort	1993-06-28	183	FR	7	1300000	Center Back	https://images.fotmob.com/image_resources/playerimages/492116.png
2002	Carlens Arcus	1996-06-28	180	HT	6	750000	Right Back	https://images.fotmob.com/image_resources/playerimages/634110.png
2003	Halid Sabanovic	1999-08-22	182	BA	5	300000	Right Back	https://images.fotmob.com/image_resources/playerimages/949089.png
2004	Ousmane Camara	2003-03-06	197	FR	1	650000	Center Back	https://images.fotmob.com/image_resources/playerimages/1178325.png
2005	Jacques Ekomié	2003-08-19	179	GA	1	750000	Left Back	https://images.fotmob.com/image_resources/playerimages/1327156.png
2006	Emmanuel Biumla	2005-05-08	185	FR	4	1800000	Center Back	https://images.fotmob.com/image_resources/playerimages/1428420.png
2007	Lilian Rao-Lisoa	2000-06-16	178	FR	3	850000	Right Back	https://images.fotmob.com/image_resources/playerimages/1431818.png
2009	Marius Courcoul	2007-01-01	182	FR	0	0	Right Back	https://images.fotmob.com/image_resources/playerimages/1514645.png
2010	Marius Louar	2007-03-11	175	FR	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1688980.png
2011	Pierrick Capelle	1987-04-15	180	FR	51	300000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/310836.png
2012	Adrien Hunou	1994-01-19	178	FR	85	800000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/447107.png
2013	Jean Aholou	1994-03-20	186	CI	23	900000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/504314.png
2014	Haris Belkebla	1994-01-28	177	DZ	10	2000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/561869.png
2015	Himad Abdelli	1999-11-17	185	DZ	29	4500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/956659.png
2016	Zinédine Ould Khaled	2000-01-14	195	FR	4	500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1116196.png
2017	Yassin Belkhdim	2002-02-14	175	FR	5	130000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1347791.png
2018	Zinedine Ferhat	1993-03-01	183	DZ	38	2000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/525565.png
2019	Ibrahima Niane	1999-03-11	187	SN	47	2000000	Striker	https://images.fotmob.com/image_resources/playerimages/848563.png
2020	Farid El Melali	1997-05-05	168	DZ	24	1800000	Left Winger	https://images.fotmob.com/image_resources/playerimages/884539.png
2021	Jim Allevinah	1995-02-27	172	GA	48	2400000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1011026.png
2022	Ahmadou Bamba Dieng	2000-03-23	178	SN	27	4400000	Striker	https://images.fotmob.com/image_resources/playerimages/1230848.png
2023	Esteban Lepaul	2000-04-18	177	FR	53	900000	Striker	https://images.fotmob.com/image_resources/playerimages/1280225.png
2024	Justin-Noel Kalumba	2004-12-25	182	FR	1	900000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1457823.png
2025	Sidiki Cherif	2006-12-15	185	FR	2	150000	Striker	https://images.fotmob.com/image_resources/playerimages/1524069.png
2026	Amine Moussaoui	2006-12-28	175	FR	2	0	forward	https://images.fotmob.com/image_resources/playerimages/1688984.png
2027	Ludovic Butelle	1983-04-03	188	ES	0	250000	Keeper	https://images.fotmob.com/image_resources/playerimages/34003.png
2028	Alexandre Olliero	1996-02-15	193	FR	0	500000	Keeper	https://images.fotmob.com/image_resources/playerimages/678767.png
2029	Yehvann Diouf	1999-11-16	190	SN	0	10000000	Keeper	https://images.fotmob.com/image_resources/playerimages/766574.png
2030	Sergio Akieme	1997-12-16	175	GQ	9	7500000	Left Back	https://images.fotmob.com/image_resources/playerimages/713924.png
2031	Joseph Okumu	1997-05-26	193	KE	7	10000000	Center Back	https://images.fotmob.com/image_resources/playerimages/726442.png
2032	Cedric Kipre	1996-12-09	196	CI	11	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/760398.png
2033	Aurelio Buta	1997-02-10	171	PT	15	5300000	Right Back	https://images.fotmob.com/image_resources/playerimages/767716.png
2034	Malcolm Jeng	2005-03-09	190	SE	0	1300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1457824.png
2035	Nhoa Sangui	2006-02-27	178	FR	1	75000	Left Back	https://images.fotmob.com/image_resources/playerimages/1487894.png
2036	Hiroki Sekine	2002-08-11	187	JP	0	850000	Right Back	https://images.fotmob.com/image_resources/playerimages/1543415.png
2037	Abdoul Kone	2005-04-22	192	FR	1	15000	Right Back	https://images.fotmob.com/image_resources/playerimages/1643776.png
2038	Teddy Teuma	1993-09-30	176	MT	57	6500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/720733.png
2039	Mohamed Daramy	2002-01-07	180	DK	37	13000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/965349.png
2040	Reda Khadra	2001-07-04	175	DE	11	2500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1089922.png
2041	John Patrick	2003-09-24	192	IE	2	300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1211445.png
2042	Mory Gbane	2000-12-25	188	CI	7	2800000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1309372.png
2043	Yaya Fofana	2004-06-12	180	ML	10	3300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1401227.png
2044	Valentin Atangana Edoa	2005-08-25	173	FR	3	5500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1439625.png
2045	Gabriel Moscardo	2005-09-28	185	BR	3	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1503655.png
2046	Amadou Koné	2005-05-14	175	ML	1	600000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1572809.png
2047	Ange Martial Tia	2006-11-20	178	ML	2	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1584084.png
2048	Mohamed Ali Diadie	2004-10-22	175	MR	1	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1695868.png
2049	Junya Ito	1993-03-09	176	JP	81	10000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/604044.png
2050	Jordan Pefok	1996-04-26	190	US	103	3200000	Striker	https://images.fotmob.com/image_resources/playerimages/613714.png
2051	Keito Nakamura	2000-07-28	180	JP	72	9500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/887704.png
2052	Oumar Diakité	2003-12-20	188	CI	28	7000000	Striker	https://images.fotmob.com/image_resources/playerimages/1328540.png
2053	Mamadou Diakhon	2005-09-22	180	FR	8	750000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1484998.png
2054	Hafiz Ibrahim	2005-12-20	175	NG	10	30000	Striker	https://images.fotmob.com/image_resources/playerimages/1703386.png
2055	Mathieu Gorgelin	1990-08-05	187	FR	0	300000	Keeper	https://images.fotmob.com/image_resources/playerimages/186811.png
2056	Arthur Desmas	1994-04-07	196	FR	0	3000000	Keeper	https://images.fotmob.com/image_resources/playerimages/660479.png
2057	Paul Argney	2006-05-23	186	FR	0	150000	Keeper	https://images.fotmob.com/image_resources/playerimages/1487859.png
2058	Alex Teixeira	2007-02-25	175	FR	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1735851.png
2059	Loic Nego	1991-01-15	181	HU	44	1000000	Right Back	https://images.fotmob.com/image_resources/playerimages/179873.png
2060	Gautier Lloris	1995-07-18	185	FR	13	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/420731.png
2061	Oualid El Hajjam	1991-02-19	180	MA	9	900000	Left Back	https://images.fotmob.com/image_resources/playerimages/465946.png
2062	Fodé Ballo	1997-01-03	177	SN	2	1800000	Left Back	https://images.fotmob.com/image_resources/playerimages/800520.png
2063	Yanis Zouaoui	1998-04-28	183	FR	10	500000	Left Back	https://images.fotmob.com/image_resources/playerimages/1098243.png
2064	Timothée Pembélé	2002-09-09	182	FR	7	2700000	Center Back	https://images.fotmob.com/image_resources/playerimages/1108603.png
2065	Arouna Sangante	2002-04-12	189	SN	6	9000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1244272.png
2066	Mathéo Bodmer	2004-05-06	179	FR	1	100000	Center Back	https://images.fotmob.com/image_resources/playerimages/1256209.png
2067	Étienne Youté Kinkoué	2002-01-14	196	FR	0	8000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1337979.png
2068	Stephan Zagadou	2008-10-24	175	FR	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1729826.png
2069	Abdoulaye Touré	1994-03-03	187	GN	26	3500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/439366.png
2070	Daler Kuzyaev	1993-01-15	182	RU	30	9000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/524423.png
2071	Alois Confais	1996-09-07	174	FR	3	300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/634113.png
2072	Rassoul Ndiaye	2001-12-11	179	FR	11	3200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1073905.png
2073	Yassine Kechta	2002-02-25	174	MA	9	6000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1255855.png
2074	Junior Mwanga	2003-05-11	184	FR	7	6500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1362622.png
2075	Ismail Bouneb	2006-06-07	182	FR	7	75000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1487952.png
2076	Mahamadou Diawara	2005-02-17	187	FR	1	2700000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1514450.png
2077	Guy Zohouri	2007-02-10	175	FR	2	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1667648.png
2078	Daren Mosengo	2006-08-11	175	FR	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1667649.png
2079	André Ayew	1989-12-17	175	GH	188	1300000	Striker	https://images.fotmob.com/image_resources/playerimages/95955.png
2080	Ahmed Hassan Koka	1993-03-05	191	EG	137	1000000	Striker	https://images.fotmob.com/image_resources/playerimages/403003.png
2081	Yann Kitala	1998-04-09	186	FR	35	800000	Striker	https://images.fotmob.com/image_resources/playerimages/1074982.png
2082	Issa Soumaré	2000-10-10	182	SN	21	900000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1103837.png
2083	Josué Casimir	2001-09-24	178	FR	12	4000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1199382.png
2084	Ilyes Housni	2005-05-14	176	FR	3	3000000	Striker	https://images.fotmob.com/image_resources/playerimages/1404397.png
2085	Antoine Joujou	2003-03-12	189	FR	10	1500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1432421.png
2086	Andy Logbo	2004-05-06	188	FR	1	550000	Striker	https://images.fotmob.com/image_resources/playerimages/1482303.png
2087	Ruben Londja	2006-06-10	175	CH	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1666469.png
2088	Noam Jacquet	2006-03-15	175	FR	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1667650.png
2089	Ben Bamba	2005-09-16	175	FR	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1667651.png
2090	Enzo Kana-Biyik	2007-01-08	175	FR	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1714514.png
2091	Hernani Mendes Vaz	2004-09-17	175	PT	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1717608.png
2092	Brice Maubleu	1989-12-01	191	FR	0	630000	Keeper	https://images.fotmob.com/image_resources/playerimages/186806.png
2093	Gautier Larsonneur	1997-02-23	181	FR	0	5000000	Keeper	https://images.fotmob.com/image_resources/playerimages/673050.png
2094	Boubacar Fall	2001-02-03	198	SN	0	150000	Keeper	https://images.fotmob.com/image_resources/playerimages/1205215.png
2095	Dennis Appiah	1992-06-09	179	FR	1	1400000	Right Back	https://images.fotmob.com/image_resources/playerimages/210126.png
2096	Yunis Abdelhamid	1987-09-28	190	MA	26	750000	Center Back	https://images.fotmob.com/image_resources/playerimages/289001.png
2097	Anthony Briancon	1994-11-28	174	FR	20	1800000	Center Back	https://images.fotmob.com/image_resources/playerimages/542775.png
2098	Léo Pétrot	1997-04-15	188	FR	7	950000	Left Back	https://images.fotmob.com/image_resources/playerimages/708457.png
2099	Dylan Batubinsika	1996-02-15	184	CD	12	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/751762.png
2100	Mickael Nade	1999-03-04	186	FR	8	1300000	Center Back	https://images.fotmob.com/image_resources/playerimages/770271.png
2101	Maxime Bernauer	1998-07-01	186	FR	5	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/938542.png
2102	Pierre Cornud	1996-12-12	177	FR	2	1300000	Left Back	https://images.fotmob.com/image_resources/playerimages/1050156.png
2103	Yvann Macon	1998-10-01	176	FR	8	2500000	Right Back	https://images.fotmob.com/image_resources/playerimages/1131254.png
2104	Marwann N'Zuzi	2004-05-16	175	FR	0	75000	Left Back	https://images.fotmob.com/image_resources/playerimages/1669648.png
2105	Florian Tardieu	1992-04-22	184	FR	26	1300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/319305.png
2106	Lamine Fomba	1998-01-26	175	FR	11	3300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/764775.png
2107	Pierre Ekwah	2002-01-15	189	FR	6	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1113784.png
2108	Aimen Moueffek	2001-04-09	179	FR	5	1500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1124453.png
2109	Benjamin Bouchouari	2001-11-13	165	MA	5	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1174002.png
2110	Benjamin Old	2002-08-13	173	NZ	14	350000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1257745.png
2111	Louis Mouton	2002-06-03	180	FR	8	650000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1329255.png
2112	Igor Miladinovic	2003-06-08	178	RS	15	3300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1392758.png
2113	Antoine Gauthier	2004-07-01	175	FR	2	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1400913.png
2114	Ibrahima Wadji	1995-05-05	175	SN	62	1500000	Striker	https://images.fotmob.com/image_resources/playerimages/643663.png
2115	Ibrahim Sissoko	1995-11-27	192	ML	76	3000000	Striker	https://images.fotmob.com/image_resources/playerimages/715610.png
2116	Irvin Cardona	1997-08-08	180	FR	66	2200000	Right Winger	https://images.fotmob.com/image_resources/playerimages/769931.png
2117	Zuriko Davitashvili	2001-02-15	175	GE	55	3500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/966146.png
2118	Augustine Boakye	2000-11-03	173	GH	23	2800000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1211610.png
2119	Lucas Stassin	2004-11-29	183	BE	38	3500000	Striker	https://images.fotmob.com/image_resources/playerimages/1398377.png
2120	Benjamin Lecomte	1991-04-26	184	FR	0	4000000	Keeper	https://images.fotmob.com/image_resources/playerimages/210114.png
2121	Dimitry Bertaud	1998-06-06	179	CD	0	1500000	Keeper	https://images.fotmob.com/image_resources/playerimages/634776.png
2122	Belmin Dizdarevic	2001-08-09	189	BA	0	250000	keeper	https://images.fotmob.com/image_resources/playerimages/1065634.png
2123	Nikola Maksimovic	1991-11-25	193	RS	4	500000	Center Back	https://images.fotmob.com/image_resources/playerimages/253088.png
2124	Christopher Jullien	1993-03-22	195	FR	39	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/314437.png
2125	Issiaga Sylla	1994-01-01	180	GN	18	3000000	Left Back	https://images.fotmob.com/image_resources/playerimages/409193.png
2126	Falaye Sacko	1995-05-01	178	ML	2	3500000	Right Back	https://images.fotmob.com/image_resources/playerimages/643652.png
2127	Kiki Kouyaté	1997-04-15	192	ML	10	6000000	Center Back	https://images.fotmob.com/image_resources/playerimages/789318.png
2128	Théo Sainte-Luce	1998-10-20	181	FR	5	2000000	Left Wing-Back	https://images.fotmob.com/image_resources/playerimages/880618.png
2129	Modibo Sagnan	1999-04-14	187	ML	10	2400000	Center Back	https://images.fotmob.com/image_resources/playerimages/884272.png
2130	Becir Omeragic	2002-01-20	187	CH	1	7500000	Center Back	https://images.fotmob.com/image_resources/playerimages/949647.png
2131	Bamo Meité	2001-06-20	183	CI	1	5500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1287489.png
2132	Enzo Tchato	2002-11-23	182	CM	2	3000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1332850.png
2133	Lucas Mincarelli Davin	2004-01-05	179	FR	6	1300000	Left Back	https://images.fotmob.com/image_resources/playerimages/1526773.png
2134	Yael Mouanga	2005-07-23	175	FR	0	0	Center Back	https://images.fotmob.com/image_resources/playerimages/1643774.png
2135	Stefan Dzodic	2005-03-15	175	RS	0	50000	Center Back	https://images.fotmob.com/image_resources/playerimages/1670188.png
2136	Wilfried Ndollo Bille	2005-04-15	175	CM	0	0	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/1727021.png
2137	Téji Savanier	1991-12-22	171	FR	75	10000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/179515.png
2138	Jordan Ferri	1992-03-12	172	FR	30	5500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/210119.png
2139	Joris Chotard	2001-09-24	179	FR	3	13000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1079548.png
2140	Khalil Fayad	2004-06-09	172	FR	4	6000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1388749.png
2141	Rabby Nzingoula	2005-11-25	183	CG	4	350000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1609064.png
2142	Nicolas Pays	2003-07-07	175	FR	12	150000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1610103.png
2143	Wahbi Khazri	1991-02-08	182	TN	130	2500000	Striker	https://images.fotmob.com/image_resources/playerimages/166019.png
2144	Andy Delort	1991-10-09	182	DZ	161	2500000	Striker	https://images.fotmob.com/image_resources/playerimages/183530.png
2145	Tanguy Coulibaly	2001-02-18	175	FR	9	2500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1072913.png
2146	Axel Gueguin	2005-03-24	170	FR	5	750000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1366624.png
2147	Othmane Maamma	2005-10-06	180	MA	10	400000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1579894.png
2148	Junior Ndiaye	2005-03-29	180	AE	15	80000	forward	https://images.fotmob.com/image_resources/playerimages/1609215.png
2149	Glenn Ngosso	2004-01-12	175	CM	6	0	forward	https://images.fotmob.com/image_resources/playerimages/1667972.png
2150	Simon Cara	2005-03-31	175	FR	14	0	forward	https://images.fotmob.com/image_resources/playerimages/1683396.png
2151	Yann Sommer	1988-12-17	183	CH	0	5500000	Keeper	https://images.fotmob.com/image_resources/playerimages/41618.png
2152	Raffaele Di Gennaro	1993-10-03	185	IT	0	400000	keeper	https://images.fotmob.com/image_resources/playerimages/417743.png
2153	Josep Martinez	1998-05-27	191	ES	0	8500000	Keeper	https://images.fotmob.com/image_resources/playerimages/772168.png
2154	Francesco Acerbi	1988-02-10	190	IT	29	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/73024.png
2155	Stefan de Vrij	1992-02-05	189	NL	33	7500000	Center Back	https://images.fotmob.com/image_resources/playerimages/188555.png
2156	Benjamin Pavard	1996-03-28	186	FR	20	45000000	Center Back	https://images.fotmob.com/image_resources/playerimages/611223.png
2157	Alessandro Bastoni	1999-04-13	190	IT	8	77000000	Center Back	https://images.fotmob.com/image_resources/playerimages/805451.png
2158	Yann Aurel Bisseck	2000-11-29	196	DE	16	27000000	Center Back	https://images.fotmob.com/image_resources/playerimages/889535.png
2159	Mike Aidoo	2005-05-30	175	IT	0	200000	defender	https://images.fotmob.com/image_resources/playerimages/1661190.png
2160	Matteo Darmian	1989-12-02	182	IT	24	4500000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/46820.png
2161	Henrikh Mkhitaryan	1989-01-21	177	AM	210	7000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/73167.png
2162	Hakan Calhanoglu	1994-02-08	176	TR	151	50000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/304733.png
2163	Piotr Zielinski	1994-05-20	177	PL	75	35000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/362212.png
2164	Nicolo Barella	1997-02-07	172	IT	43	83000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/541820.png
2165	Denzel Dumfries	1996-04-18	189	NL	51	30000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/593118.png
2166	Federico Dimarco	1997-11-10	174	IT	33	62000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/605224.png
2167	Davide Frattesi	1999-09-22	178	IT	50	35000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/815431.png
2168	Carlos Augusto	1999-01-07	184	BR	17	20000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/940829.png
2169	Nicola Zalewski	2002-01-23	175	PL	8	10000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1053714.png
2170	Kristjan Asllani	2002-03-09	175	AL	6	20000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1208969.png
2171	Valentin Carboni	2005-03-05	178	AR	5	13000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1347567.png
2172	Marko Arnautovic	1989-04-19	192	AT	178	4500000	Striker	https://images.fotmob.com/image_resources/playerimages/110148.png
2173	Joaquin Correa	1994-08-13	189	AR	68	6500000	Striker	https://images.fotmob.com/image_resources/playerimages/319631.png
2174	Mehdi Taremi	1992-07-18	185	IR	247	10000000	Striker	https://images.fotmob.com/image_resources/playerimages/619506.png
2175	Marcus Thuram	1997-08-06	188	FR	109	60000000	Striker	https://images.fotmob.com/image_resources/playerimages/621562.png
2176	Lautaro Martinez	1997-08-22	174	AR	215	103000000	Striker	https://images.fotmob.com/image_resources/playerimages/690230.png
2177	Simone Scuffet	1996-05-31	193	IT	0	2300000	Keeper	https://images.fotmob.com/image_resources/playerimages/423223.png
2178	Nikita Contini	1996-05-21	190	IT	0	500000	Keeper	https://images.fotmob.com/image_resources/playerimages/517068.png
2179	Alex Meret	1997-03-22	191	IT	0	15000000	Keeper	https://images.fotmob.com/image_resources/playerimages/577912.png
2180	Juan Jesus	1991-06-10	185	BR	7	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/197352.png
2181	Leonardo Spinazzola	1993-03-25	185	IT	11	4000000	Left Back	https://images.fotmob.com/image_resources/playerimages/215242.png
2182	Giovanni Di Lorenzo	1993-08-04	183	IT	33	20000000	Right Back	https://images.fotmob.com/image_resources/playerimages/414906.png
2183	Amir Rrahmani	1994-02-24	192	XK	28	20000000	Center Back	https://images.fotmob.com/image_resources/playerimages/544693.png
2184	Pasquale Mazzocchi	1995-07-27	183	IT	6	4000000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/675327.png
2185	Mathias Olivera	1997-10-31	185	UY	10	25000000	Left Back	https://images.fotmob.com/image_resources/playerimages/729093.png
2186	Alessandro Buongiorno	1999-06-06	191	IT	5	40000000	Center Back	https://images.fotmob.com/image_resources/playerimages/823018.png
2187	Rafa Marin	2002-05-19	191	ES	4	12000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1313884.png
2188	Mattia Esposito	2006-02-12	175	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1735913.png
2189	Stanislav Lobotka	1994-11-25	170	SK	15	35000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/308517.png
2190	Philip Billing	1996-06-11	193	DK	39	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/532743.png
2191	Andre-Frank Zambo Anguissa	1995-11-16	184	CM	19	30000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/612863.png
2192	Scott McTominay	1996-12-08	193	GB-SCT	48	33000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/843099.png
2193	Billy Gilmour	2001-06-11	170	GB-SCT	8	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/942549.png
2194	Romelu Lukaku	1993-05-13	190	BE	401	30000000	Striker	https://images.fotmob.com/image_resources/playerimages/181276.png
2195	Matteo Politano	1993-08-03	171	IT	89	18000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/415539.png
2196	Giovanni Simeone	1995-07-05	180	AR	112	13000000	Striker	https://images.fotmob.com/image_resources/playerimages/469615.png
2197	David Neres	1997-03-03	175	BR	74	25000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/793066.png
2198	Noah Okafor	2000-05-24	185	CH	56	16000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/915797.png
2199	Giacomo Raspadori	2000-02-18	172	IT	49	18000000	Striker	https://images.fotmob.com/image_resources/playerimages/951743.png
2200	Cyril Ngonge	2000-05-26	179	BE	37	15000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/994403.png
2201	Luis Hasa	2004-01-06	172	IT	4	1000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1402924.png
2202	Rui Patricio	1988-02-15	190	PT	0	1500000	Keeper	https://images.fotmob.com/image_resources/playerimages/40604.png
2203	Francesco Rossi	1991-04-27	193	IT	1	150000	Keeper	https://images.fotmob.com/image_resources/playerimages/181644.png
2204	Marco Carnesecchi	2000-07-01	193	IT	0	20000000	Keeper	https://images.fotmob.com/image_resources/playerimages/1013021.png
2205	Matevz Dajcar	2002-02-05	190	SI	0	160000	keeper	https://images.fotmob.com/image_resources/playerimages/1337192.png
2206	Paolo Vismara	2003-03-28	195	IT	0	650000	Keeper	https://images.fotmob.com/image_resources/playerimages/1594898.png
2207	Rafael Toloi	1990-10-10	185	IT	37	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/127374.png
2208	Juan Cuadrado	1988-05-26	179	CO	66	1200000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/155066.png
2209	Davide Zappacosta	1992-06-11	185	IT	27	7000000	Left Wing-Back	https://images.fotmob.com/image_resources/playerimages/244811.png
2210	Berat Djimsiti	1993-02-19	190	AL	17	13000000	Center Back	https://images.fotmob.com/image_resources/playerimages/260964.png
2211	Sead Kolasinac	1993-06-20	183	BA	18	9500000	Center Back	https://images.fotmob.com/image_resources/playerimages/304345.png
2212	Stefan Posch	1997-05-14	190	AT	22	16000000	Right Back	https://images.fotmob.com/image_resources/playerimages/557325.png
2213	Raoul Bellanova	2000-05-17	185	IT	3	16000000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/902651.png
2214	Isak Hien	1999-01-13	191	SE	6	23000000	Center Back	https://images.fotmob.com/image_resources/playerimages/939780.png
2215	Odilon Kossounou	2001-01-04	188	CI	2	36000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1014496.png
2216	Giorgio Scalvini	2003-12-11	194	IT	5	50000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1202358.png
2217	Marco Palestra	2005-03-03	186	IT	4	1300000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/1473806.png
2218	Tommaso Del Lungo	2003-11-21	186	IT	4	300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1489556.png
2219	Relja Obric	2006-04-11	177	SI	2	500000	defender	https://images.fotmob.com/image_resources/playerimages/1692456.png
2220	Marten de Roon	1991-03-29	185	NL	36	7300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/198559.png
2221	Mario Pasalic	1995-02-09	186	HR	106	16000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/446266.png
2222	Marco Brescianini	2000-01-20	188	IT	14	3300000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/950596.png
2223	Éderson	1999-07-07	183	BR	23	44000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/957203.png
2224	Lazar Samardzic	2002-02-24	184	RS	25	23000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1050178.png
2225	Matteo Ruggeri	2002-07-11	179	IT	2	23000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1051097.png
2226	Daniel Maldini	2001-10-11	188	IT	12	6500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1072054.png
2227	Ibrahim Sulemana	2003-05-22	179	GH	2	0	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1396375.png
2228	Alberto Manzoni	2005-06-25	178	IT	0	250000	midfielder	https://images.fotmob.com/image_resources/playerimages/1591993.png
2229	Federico Steffanoni	2008-09-04	180	IT	0	25000	midfielder	https://images.fotmob.com/image_resources/playerimages/1682106.png
2230	Ademola Lookman	1997-10-20	174	NG	95	58000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/690516.png
2231	Gianluca Scamacca	1999-01-01	195	IT	88	30000000	Striker	https://images.fotmob.com/image_resources/playerimages/721089.png
2232	Mateo Retegui	1999-04-29	186	IT	88	30000000	Striker	https://images.fotmob.com/image_resources/playerimages/905546.png
2233	Charles De Ketelaere	2001-03-10	192	BE	56	40000000	Striker	https://images.fotmob.com/image_resources/playerimages/1095432.png
2234	Mattia Perin	1992-11-10	188	IT	0	3500000	Keeper	https://images.fotmob.com/image_resources/playerimages/181910.png
2235	Carlo Pinsoglio	1990-03-16	192	IT	0	200000	Keeper	https://images.fotmob.com/image_resources/playerimages/196074.png
2236	Michele Di Gregorio	1997-07-27	187	IT	0	15000000	Keeper	https://images.fotmob.com/image_resources/playerimages/766062.png
2237	Lloyd Kelly	1998-10-06	190	GB-ENG	5	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/819215.png
2238	Gleison Bremer	1997-03-18	188	BR	22	55000000	Center Back	https://images.fotmob.com/image_resources/playerimages/857269.png
2239	Andrea Cambiaso	2000-02-20	182	IT	8	40000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1078846.png
2240	Juan Cabal	2001-01-08	186	CO	1	8500000	Left Back	https://images.fotmob.com/image_resources/playerimages/1083562.png
2241	Pierre Kalulu	2000-06-05	182	FR	6	20000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1131217.png
2242	Federico Gatti	1998-06-24	190	IT	13	23000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1189288.png
2243	Renato Veiga	2003-07-29	188	PT	9	11000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1343750.png
2244	Alberto Costa	2003-09-29	186	PT	4	12000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1387439.png
2245	Jonas Rouhi	2004-01-07	183	SE	2	400000	Left Back	https://images.fotmob.com/image_resources/playerimages/1427017.png
2246	Nicolo Savona	2003-03-19	192	IT	4	7300000	Right Back	https://images.fotmob.com/image_resources/playerimages/1622290.png
2247	Niccolo Rizzo	2007-07-19	192	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1698703.png
2248	Manuel Locatelli	1998-01-08	186	IT	20	35000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/624166.png
2249	Douglas Luiz	1998-05-09	175	BR	28	47000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/787350.png
2250	Weston McKennie	1998-08-28	185	US	34	25000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/848266.png
2251	Teun Koopmeiners	1998-02-28	186	NL	86	55000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/866516.png
2252	Khéphren Thuram-Ulien	2001-03-26	191	FR	16	33000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/980793.png
2253	Vasilije Adzic	2006-05-12	185	ME	23	650000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1382375.png
2254	Filippo Pagnucco	2006-02-09	180	IT	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1697407.png
2255	Arkadiusz Milik	1994-02-28	186	PL	192	4500000	Striker	https://images.fotmob.com/image_resources/playerimages/277460.png
2256	Dusan Vlahovic	2000-01-28	190	RS	127	62000000	Striker	https://images.fotmob.com/image_resources/playerimages/737857.png
2257	Randal Kolo Muani	1998-12-05	187	FR	94	32000000	Striker	https://images.fotmob.com/image_resources/playerimages/823825.png
2258	Nicolás González	1998-04-06	180	AR	81	40000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/841672.png
2259	Timothy Weah	2000-02-22	185	US	40	18000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/889536.png
2260	Chico Conceicao	2002-12-14	170	PT	33	22000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1185336.png
2261	Samuel Mbangula	2004-01-16	171	BE	8	250000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1402900.png
2262	Kenan Yildiz	2005-05-04	185	TR	19	45000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1412132.png
2263	Diego Pugno	2006-07-07	174	IT	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1697406.png
2264	Lukasz Skorupski	1991-05-05	187	PL	0	3000000	Keeper	https://images.fotmob.com/image_resources/playerimages/178732.png
2265	Federico Ravaglia	1999-11-11	190	IT	0	900000	Keeper	https://images.fotmob.com/image_resources/playerimages/793041.png
2266	Nicola Bagnolini	2004-03-14	193	IT	0	220000	keeper	https://images.fotmob.com/image_resources/playerimages/1301935.png
2267	Massimo Pessina	2007-12-25	175	IT	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1696050.png
2268	Lorenzo De Silvestri	1988-05-23	185	IT	33	450000	Right Back	https://images.fotmob.com/image_resources/playerimages/25587.png
2269	Charalambos Lykogiannis	1993-10-22	186	GR	17	1500000	Left Back	https://images.fotmob.com/image_resources/playerimages/395914.png
2270	Davide Calabria	1996-12-06	176	IT	10	17000000	Right Back	https://images.fotmob.com/image_resources/playerimages/612755.png
2271	Martin Erlic	1998-01-24	192	HR	9	5500000	Center Back	https://images.fotmob.com/image_resources/playerimages/616170.png
2272	Nicolo Casale	1998-02-14	191	IT	2	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/814398.png
2273	Jhon Lucumi	1998-06-26	185	CO	4	22000000	Center Back	https://images.fotmob.com/image_resources/playerimages/860913.png
2274	Sam Beukema	1998-11-17	188	NL	19	20000000	Center Back	https://images.fotmob.com/image_resources/playerimages/873573.png
2275	Juan Miranda	2000-01-19	185	ES	21	10000000	Left Back	https://images.fotmob.com/image_resources/playerimages/873956.png
2276	Emil Holm	2000-05-13	191	SE	17	15000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1014630.png
2277	Oussama El Azzouzi	2001-05-29	189	MA	5	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1283469.png
2278	Remo Freuler	1992-04-15	181	CH	55	7000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/201704.png
2279	Nikola Moro	1998-03-12	183	HR	39	5500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/641595.png
2280	Jens Odgaard	1999-03-31	188	DK	58	4200000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/689680.png
2281	Tommaso Pobega	1999-07-15	188	IT	29	13000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/790732.png
2282	Michel Aebischer	1997-01-06	185	CH	17	10000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/792756.png
2283	Lewis Ferguson	1999-08-24	181	GB-SCT	51	28000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/888921.png
2284	Andri Fannar Baldursson	2002-01-10	178	IS	4	2300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/937034.png
2285	Nicolo Cambiaghi	2000-12-28	173	IT	17	7500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1044029.png
2286	Giovanni Fabbian	2003-01-14	186	IT	21	17000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1276505.png
2287	Riccardo Orsolini	1997-01-24	183	IT	84	20000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/661761.png
2288	Thijs Dallinga	2000-08-03	190	NL	79	20000000	Striker	https://images.fotmob.com/image_resources/playerimages/885085.png
2289	Dan Ndoye	2000-10-25	181	CH	47	28000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1022649.png
2290	Santiago Castro	2004-09-18	175	AR	23	28000000	Striker	https://images.fotmob.com/image_resources/playerimages/1282008.png
2291	Benjamin Dominguez	2003-09-19	172	AR	14	5300000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1316088.png
2292	Estanis Pedrola	2003-08-24	185	ES	12	1800000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1321603.png
2293	Ivan Provedel	1994-03-17	192	IT	2	18000000	Keeper	https://images.fotmob.com/image_resources/playerimages/364822.png
2294	Christos Mandas	2001-09-17	185	GR	0	5000000	Keeper	https://images.fotmob.com/image_resources/playerimages/915156.png
2295	Alessio Furlanetto	2002-02-07	191	IT	0	55000	keeper	https://images.fotmob.com/image_resources/playerimages/1050325.png
2296	Davide Renzetti	2006-06-09	194	IT	0	65000	keeper	https://images.fotmob.com/image_resources/playerimages/1444195.png
2297	Elseid Hysaj	1994-02-02	182	AL	6	3000000	Right Back	https://images.fotmob.com/image_resources/playerimages/293160.png
2298	Patric	1993-04-17	184	ES	10	4500000	Center Back	https://images.fotmob.com/image_resources/playerimages/358149.png
2299	Alessio Romagnoli	1995-01-12	185	IT	23	19000000	Center Back	https://images.fotmob.com/image_resources/playerimages/362195.png
2300	Samuel Gigot	1993-10-12	187	FR	30	8500000	Center Back	https://images.fotmob.com/image_resources/playerimages/478112.png
2301	Adam Marusic	1992-10-17	185	ME	43	4500000	Right Back	https://images.fotmob.com/image_resources/playerimages/478447.png
2302	Manuel Lazzari	1993-11-29	174	IT	10	5000000	Right Back	https://images.fotmob.com/image_resources/playerimages/662205.png
2303	Luca Pellegrini	1999-03-07	178	IT	1	4500000	Left Back	https://images.fotmob.com/image_resources/playerimages/807148.png
2304	Nuno Tavares	2000-01-26	183	PT	10	12000000	Left Back	https://images.fotmob.com/image_resources/playerimages/957118.png
2305	Mario Gila	2000-08-29	189	ES	7	16000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1106074.png
2306	Oliver Provstgaard	2003-06-04	194	DK	5	2200000	Center Back	https://images.fotmob.com/image_resources/playerimages/1333331.png
2307	Filipe Bordon	2005-06-24	192	BR	0	300000	defender	https://images.fotmob.com/image_resources/playerimages/1574191.png
2308	Alessandro Milani	2005-06-14	175	VE	0	200000	defender	https://images.fotmob.com/image_resources/playerimages/1667740.png
2309	Matteo Zazza	2005-07-08	175	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1709057.png
2310	Pedro Rodriguez	1987-07-28	169	ES	195	1500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/150250.png
2311	Matias Vecino	1991-08-24	189	UY	48	3000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/206322.png
2312	Toma Basic	1996-11-25	189	HR	24	3300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/651435.png
2313	Matteo Guendouzi	1999-04-14	185	FR	20	28000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/800609.png
2314	Boulaye Dia	1996-11-16	180	SN	89	12000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/972120.png
2315	Nicolo Rovella	2001-12-04	179	IT	4	23000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1020963.png
2316	Fisayo Dele-Bashiru	2001-02-06	176	NG	22	2000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1091907.png
2317	Arijon Ibrahimovic	2005-12-11	179	DE	12	4100000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1327150.png
2318	Reda Belahyane	2004-06-01	169	MA	3	10000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1388071.png
2319	Cristo Munoz	2005-02-01	175	ES	0	60000	midfielder	https://images.fotmob.com/image_resources/playerimages/1680548.png
2320	Mattia Zaccagni	1995-06-16	176	IT	50	25000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/541555.png
2321	Valentin Castellanos	1998-10-03	178	AR	96	20000000	Striker	https://images.fotmob.com/image_resources/playerimages/823658.png
2322	André Anderson	1999-09-23	180	BR	7	600000	Left Winger	https://images.fotmob.com/image_resources/playerimages/957984.png
2323	Gustav Isaksen	2001-04-19	178	DK	52	17000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1016093.png
2324	Tijjani Noslin	1999-07-07	180	NL	20	13000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1282285.png
2325	Loum Tchaouna	2003-09-08	180	FR	30	7500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1283034.png
2326	Mahamadou Balde	2004-01-01	183	ES	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1709058.png
2327	Pierluigi Gollini	1995-03-18	193	IT	0	2500000	Keeper	https://images.fotmob.com/image_resources/playerimages/553849.png
2328	Mile Svilar	1999-08-27	189	RS	0	17000000	Keeper	https://images.fotmob.com/image_resources/playerimages/768474.png
2329	Renato Marin	2006-07-10	193	IT	0	550000	keeper	https://images.fotmob.com/image_resources/playerimages/1602252.png
2330	Mats Hummels	1988-12-16	192	DE	62	5300000	Center Back	https://images.fotmob.com/image_resources/playerimages/36388.png
2331	Gianluca Mancini	1996-04-17	190	IT	25	30000000	Center Back	https://images.fotmob.com/image_resources/playerimages/588687.png
2332	Victor Nelsson	1998-10-14	185	DK	8	14000000	Center Back	https://images.fotmob.com/image_resources/playerimages/776594.png
2333	Evan N'Dicka	1999-08-20	192	CI	13	28000000	Center Back	https://images.fotmob.com/image_resources/playerimages/787242.png
2334	Mehmet Zeki Celik	1997-02-17	180	TR	14	7000000	Right Back	https://images.fotmob.com/image_resources/playerimages/867225.png
2335	Saud Abdulhamid	1999-07-18	171	SA	11	4000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1002617.png
2336	Anass Salah-Eddine	2002-01-18	179	NL	5	5200000	Left Back	https://images.fotmob.com/image_resources/playerimages/1050838.png
2337	Devyne Rensch	2003-01-18	179	NL	15	11500000	Right Back	https://images.fotmob.com/image_resources/playerimages/1180321.png
2338	Buba Sangare	2007-08-06	172	ES	0	1300000	Right Back	https://images.fotmob.com/image_resources/playerimages/1583872.png
2339	Leandro Paredes	1994-06-29	180	AR	39	5300000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/237606.png
2340	Bryan Cristante	1995-03-03	186	IT	38	15000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/299799.png
2341	Paulo Dybala	1993-11-15	177	AR	199	10000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/325916.png
2342	Lorenzo Pellegrini	1996-06-19	186	IT	75	17000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/540307.png
2343	Angelino	1997-01-04	170	ES	22	5000000	Left Back	https://images.fotmob.com/image_resources/playerimages/603537.png
2344	Kouadio Koné	2001-05-17	180	FR	15	20000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1016132.png
2345	Lucas Gourna-Douath	2003-08-05	185	FR	4	8000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1137106.png
2346	Tommaso Baldanzi	2003-03-23	170	IT	16	18000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1200591.png
2347	Matias Soulé	2003-04-15	176	AR	19	26000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1280082.png
2348	Niccolo Pisilli	2004-09-23	180	IT	7	14000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1451196.png
2349	Stephan El Shaarawy	1992-10-27	178	IT	117	5500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/161328.png
2350	Eldor Shomurodov	1995-06-29	190	UZ	96	6000000	Striker	https://images.fotmob.com/image_resources/playerimages/619513.png
2351	Artem Dovbyk	1997-06-21	189	UA	133	36000000	Striker	https://images.fotmob.com/image_resources/playerimages/655696.png
2352	Alexis Saelemaekers	1999-06-27	180	BE	24	15000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/921341.png
2353	David De Gea	1990-11-07	192	ES	0	5300000	Keeper	https://images.fotmob.com/image_resources/playerimages/182917.png
2354	Pietro Terracciano	1990-03-08	192	IT	0	2500000	Keeper	https://images.fotmob.com/image_resources/playerimages/281762.png
2355	Tommaso Martinelli	2006-01-06	194	IT	0	1300000	Keeper	https://images.fotmob.com/image_resources/playerimages/1420260.png
2356	Pablo Mari	1993-08-31	191	ES	21	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/299981.png
2357	Robin Gosens	1994-07-05	181	DE	56	12000000	Left Back	https://images.fotmob.com/image_resources/playerimages/518346.png
2358	Dodo	1998-11-17	166	BR	8	20000000	Right Back	https://images.fotmob.com/image_resources/playerimages/750734.png
2359	Marin Pongracic	1997-09-11	189	HR	3	7000000	Center Back	https://images.fotmob.com/image_resources/playerimages/831474.png
2360	Luca Ranieri	1999-04-23	185	IT	9	9000000	Center Back	https://images.fotmob.com/image_resources/playerimages/935406.png
2361	Fabiano Parisi	2000-11-09	178	IT	9	10000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1093285.png
2362	Pietro Comuzzo	2005-02-20	183	IT	0	23000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1529222.png
2363	Matias Moreno	2003-09-24	193	AR	0	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1605748.png
2364	Leonardo Baroncelli	2005-08-13	175	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1669633.png
2365	Eddy Kouadio	2006-05-07	191	CI	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1676901.png
2366	Danilo Cataldi	1994-08-06	180	IT	19	6500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/362120.png
2367	Rolando Mandragora	1997-06-29	183	IT	27	9000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/577911.png
2368	Albert Gudmundsson	1997-06-15	177	IS	113	30000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/665188.png
2369	Michael Folorunsho	1998-02-07	180	IT	33	9000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/822440.png
2370	Yacine Adli	2000-07-29	186	FR	22	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/846002.png
2371	Nicolo Fagioli	2001-02-12	178	IT	11	22000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/951712.png
2372	Lucas Beltran	2001-03-29	176	AR	44	20000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/974755.png
2373	Edoardo Bove	2002-05-16	179	IT	6	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1212866.png
2374	Cher Ndour	2004-07-27	190	IT	11	4500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1246009.png
2375	Amir Richardson	2002-01-24	195	MA	9	6500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1255860.png
2376	Moise Kean	2000-02-28	182	IT	89	28000000	Striker	https://images.fotmob.com/image_resources/playerimages/747926.png
2377	Nicolo Zaniolo	1999-07-02	190	IT	40	18000000	Striker	https://images.fotmob.com/image_resources/playerimages/818893.png
2378	Andrea Colpani	1999-05-11	184	IT	21	18000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/937462.png
2379	Maat Caprini	2006-02-11	175	IT	0	60000	forward	https://images.fotmob.com/image_resources/playerimages/1639457.png
2380	Marco Sportiello	1992-05-10	181	IT	0	1800000	Keeper	https://images.fotmob.com/image_resources/playerimages/212630.png
2381	Mike Maignan	1995-07-03	187	FR	0	35000000	Keeper	https://images.fotmob.com/image_resources/playerimages/466439.png
2382	Lorenzo Torriani	2005-01-31	197	IT	0	10000	Keeper	https://images.fotmob.com/image_resources/playerimages/1642393.png
2383	Kyle Walker	1990-05-28	178	GB-ENG	13	15000000	Right Back	https://images.fotmob.com/image_resources/playerimages/159833.png
2384	Alessandro Florenzi	1991-03-11	173	IT	49	2500000	Right Back	https://images.fotmob.com/image_resources/playerimages/264842.png
2385	Theo Hernández	1997-10-06	184	FR	39	52000000	Left Back	https://images.fotmob.com/image_resources/playerimages/724371.png
2386	Fikayo Tomori	1997-12-19	185	GB-ENG	11	45000000	Center Back	https://images.fotmob.com/image_resources/playerimages/749662.png
2387	Emerson Royal	1999-01-14	183	BR	11	15000000	Right Back	https://images.fotmob.com/image_resources/playerimages/797908.png
2388	Matteo Gabbia	1999-10-21	185	IT	10	15000000	Center Back	https://images.fotmob.com/image_resources/playerimages/844996.png
2389	Strahinja Pavlovic	2001-05-24	194	RS	15	25000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1048023.png
2390	Malick Thiaw	2001-08-08	191	DE	6	22000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1137407.png
2391	Filippo Terracciano	2003-02-08	181	IT	0	4000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1163501.png
2392	Ruben Loftus-Cheek	1996-01-23	191	GB-ENG	37	30000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/604982.png
2393	Joao Félix	1999-11-10	180	PT	96	33000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/794427.png
2394	Tijjani Reijnders	1998-07-29	185	NL	55	50000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/868344.png
2395	Youssouf Fofana	1999-01-10	185	FR	20	28000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/954621.png
2396	Yunus Musah	2002-11-29	183	US	10	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1137272.png
2397	Warren Bondo	2003-09-15	177	FR	4	7000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1209987.png
2398	Luka Jovic	1997-12-23	181	RS	117	6000000	Striker	https://images.fotmob.com/image_resources/playerimages/463291.png
2399	Christian Pulisic	1998-09-18	178	US	109	52000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/688295.png
2400	Samuel Chukwueze	1999-05-22	182	NG	58	23000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/688300.png
2401	Tammy Abraham	1997-10-02	190	GB-ENG	151	25000000	Striker	https://images.fotmob.com/image_resources/playerimages/749661.png
2402	Rafael Leao	1999-06-10	188	PT	94	85000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/848844.png
2403	Riccardo Sottil	1999-06-03	180	IT	23	6000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/933817.png
2404	Santiago Gimenez	2001-04-18	183	MX	93	38000000	Striker	https://images.fotmob.com/image_resources/playerimages/954092.png
2405	Alex Jimenez	2005-05-08	177	ES	0	0	Right Winger	https://images.fotmob.com/image_resources/playerimages/1526689.png
2406	Francesco Camarda	2008-03-10	175	IT	17	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/1554575.png
2407	Antonio Donnarumma	1990-07-07	192	IT	0	350000	Keeper	https://images.fotmob.com/image_resources/playerimages/212772.png
2408	Alberto Paleari	1992-08-29	193	IT	0	500000	Keeper	https://images.fotmob.com/image_resources/playerimages/415137.png
2409	Vanja Milinkovic-Savic	1997-02-20	202	RS	0	8500000	Keeper	https://images.fotmob.com/image_resources/playerimages/543021.png
2410	Cristiano Biraghi	1992-09-01	186	IT	20	2000000	Left Back	https://images.fotmob.com/image_resources/playerimages/239350.png
2411	Guillermo Maripan	1994-05-06	185	CL	21	10000000	Center Back	https://images.fotmob.com/image_resources/playerimages/402830.png
2412	Adam Masina	1994-01-02	189	MA	10	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/500502.png
2413	Perr Schuurs	1999-11-26	193	NL	22	30000000	Center Back	https://images.fotmob.com/image_resources/playerimages/726127.png
2414	Sebastian Walukiewicz	2000-04-05	188	PL	3	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/860592.png
2415	Saul Coco	1999-02-09	188	GQ	8	8000000	Center Back	https://images.fotmob.com/image_resources/playerimages/941953.png
2416	Ali Dembélé	2004-01-05	184	FR	1	350000	Right Back	https://images.fotmob.com/image_resources/playerimages/1429871.png
2417	Cornelius Olsson	2006-02-27	190	DK	1	0	defender	https://images.fotmob.com/image_resources/playerimages/1436878.png
2418	Valentino Lazaro	1996-03-24	180	AT	28	4000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/321140.png
2419	Karol Linetty	1995-02-02	176	PL	31	4000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/361403.png
2420	Adrien Tamèze	1994-02-04	180	FR	11	6000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/426393.png
2421	Nikola Vlasic	1997-10-04	178	HR	76	15000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/557677.png
2422	Borna Sosa	1998-01-21	186	HR	8	8000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/622091.png
2423	Marcus Holmgren Pedersen	2000-07-16	183	NO	4	5200000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/935622.png
2424	Samuele Ricci	2001-08-21	174	IT	10	25000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/941656.png
2425	Ivan Ilic	2001-03-17	182	RS	21	23000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1036182.png
2426	Cesare Casadei	2003-01-10	192	IT	16	12000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1339372.png
2427	Senan Mullen	2005-02-28	175	IE	0	25000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1345315.png
2428	Gvidas Gineitis	2004-04-15	187	LT	6	1950000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1421505.png
2429	Duvan Zapata	1991-04-01	186	CO	178	8500000	Striker	https://images.fotmob.com/image_resources/playerimages/116555.png
2430	Antonio Sanabria	1996-03-04	180	PY	87	9000000	Striker	https://images.fotmob.com/image_resources/playerimages/474448.png
2431	Che Adams	1996-07-13	178	GB-SCT	117	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/599353.png
2432	Yann Karamoh	1998-07-08	185	FR	36	3500000	Striker	https://images.fotmob.com/image_resources/playerimages/686102.png
2433	Eljif Elmas	1999-09-24	182	MK	51	14000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/741049.png
2434	Emirhan Ilkhan	2004-06-01	175	TR	3	3500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1301633.png
2435	Amine Salama	2000-07-18	192	FR	5	2000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1332549.png
2436	Zanos Savva	2005-11-26	191	CY	3	1300000	Striker	https://images.fotmob.com/image_resources/playerimages/1357400.png
2437	Alieu Njie	2005-05-14	185	SE	1	350000	Striker	https://images.fotmob.com/image_resources/playerimages/1607014.png
2438	Alessio Raballo	2006-09-09	186	IT	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1702418.png
2439	Daniele Padelli	1985-10-25	191	IT	0	250000	Keeper	https://images.fotmob.com/image_resources/playerimages/42692.png
2440	Maduka Okoye	1999-08-28	197	NG	0	4500000	Keeper	https://images.fotmob.com/image_resources/playerimages/1091193.png
2441	Razvan Sava	2002-06-21	194	RO	0	2000000	Keeper	https://images.fotmob.com/image_resources/playerimages/1132319.png
2442	Edoardo Piana	2003-09-29	197	IT	0	55000	Keeper	https://images.fotmob.com/image_resources/playerimages/1146636.png
2443	Christian Kabasele	1991-02-24	188	BE	31	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/149219.png
2444	Lautaro Gianetti	1993-11-13	184	AR	5	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/315235.png
2445	Jaka Bijol	1999-02-05	190	SI	16	18000000	Center Back	https://images.fotmob.com/image_resources/playerimages/861805.png
2446	Oumar Solet	2000-02-07	192	FR	7	8500000	Center Back	https://images.fotmob.com/image_resources/playerimages/866708.png
2447	Souleymane Touré	2003-03-28	206	FR	5	7200000	Center Back	https://images.fotmob.com/image_resources/playerimages/1180547.png
2448	Thomas Kristensen	2002-01-17	198	DK	3	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1190029.png
2449	Matteo Palma	2008-03-13	175	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1645922.png
2450	Jesper Karlström	1995-06-21	182	SE	23	1800000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/322003.png
2451	Hassane Kamara	1994-03-05	168	CI	30	5000000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/488415.png
2452	Sandi Lovric	1998-03-28	180	SI	40	9000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/557346.png
2453	Kingsley Ehizibue	1995-05-25	187	NL	12	3000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/586474.png
2454	Martin Payero	1998-09-11	183	AR	12	5000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/874621.png
2455	Jurgen Ekkelenkamp	2000-04-05	184	NL	48	4600000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/934156.png
2456	Jordan Zemura	1999-11-14	173	ZW	5	6500000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/982633.png
2457	Oier Zarraga	1999-01-04	175	ES	16	2500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1106916.png
2458	Rui Modesto	1999-10-07	180	AO	27	1800000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1188665.png
2459	Simone Pafundi	2006-03-14	166	IT	11	8500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1366034.png
2460	Arthur Atta	2003-01-14	189	FR	7	950000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1428426.png
2461	David Pejicic	2007-06-14	182	SI	4	950000	midfielder	https://images.fotmob.com/image_resources/playerimages/1480713.png
2462	Alexis Sánchez	1988-12-19	169	CL	261	2500000	Striker	https://images.fotmob.com/image_resources/playerimages/50047.png
2463	Florian Thauvin	1993-01-26	180	FR	130	3600000	Striker	https://images.fotmob.com/image_resources/playerimages/254308.png
2464	Keinan Davis	1998-02-13	191	GB-ENG	22	2000000	Striker	https://images.fotmob.com/image_resources/playerimages/724368.png
2465	Brenner da Silva	2000-01-16	175	BR	59	8000000	Striker	https://images.fotmob.com/image_resources/playerimages/856464.png
2466	Lorenzo Lucca	2000-09-10	201	IT	51	25000000	Striker	https://images.fotmob.com/image_resources/playerimages/1212630.png
2467	Iker Bravo	2005-01-13	184	ES	10	510000	Striker	https://images.fotmob.com/image_resources/playerimages/1308892.png
2468	Damian Pizarro	2005-03-28	187	CL	13	6500000	Striker	https://images.fotmob.com/image_resources/playerimages/1335154.png
2469	Nicola Leali	1993-02-17	188	IT	0	700000	Keeper	https://images.fotmob.com/image_resources/playerimages/213299.png
2470	Benjamin Siegrist	1992-01-31	194	CH	0	600000	Keeper	https://images.fotmob.com/image_resources/playerimages/265006.png
2471	Daniele Sommariva	1997-07-18	186	IT	0	150000	Keeper	https://images.fotmob.com/image_resources/playerimages/577914.png
2472	Stefano Sabelli	1993-01-13	180	IT	6	1300000	Right Back	https://images.fotmob.com/image_resources/playerimages/364104.png
2473	Mattia Bani	1993-12-10	188	IT	11	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/415017.png
2474	Aaron Martin Caricol	1997-04-22	180	ES	9	6000000	Left Back	https://images.fotmob.com/image_resources/playerimages/684981.png
2475	Johan Vásquez	1998-10-22	185	MX	13	0	Center Back	https://images.fotmob.com/image_resources/playerimages/914103.png
2476	Koni De Winter	2002-06-12	188	BE	5	7500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1200630.png
2477	Brooke Norton-Cuffy	2004-01-12	181	GB-ENG	5	4500000	Right Back	https://images.fotmob.com/image_resources/playerimages/1214915.png
2478	Sebastian Otoa	2004-05-13	198	DK	2	600000	Center Back	https://images.fotmob.com/image_resources/playerimages/1404077.png
2479	Alan Matturro	2004-10-11	189	UY	3	4500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1412942.png
2480	Matteo Barbini	2006-12-11	175	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1729335.png
2481	Milan Badelj	1989-02-25	186	HR	51	850000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/141699.png
2482	Morten Thorsby	1996-05-05	186	NO	32	3700000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/439148.png
2483	Ruslan Malinovsky	1993-05-04	180	UA	93	7000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/459658.png
2484	Morten Frendrup	2001-04-07	178	DK	10	18000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/921543.png
2485	Junior Messias	1991-05-13	174	BR	34	3000000	Striker	https://images.fotmob.com/image_resources/playerimages/1003368.png
2486	Jean Onana	2000-01-08	189	CM	6	3200000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1027740.png
2487	Patrizio Masini	2001-01-27	182	IT	13	650000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1189223.png
2488	Lysandros Papastylianou	2005-11-29	187	CY	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1394618.png
2489	Hugo Cuenca	2005-01-08	183	PY	0	130000	midfielder	https://images.fotmob.com/image_resources/playerimages/1515132.png
2490	Lior Kasa	2005-09-27	185	IL	0	0	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1618922.png
2491	Honest Ahanor	2008-02-23	184	IT	0	0	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1669629.png
2492	Filippo Carbone	2006-12-29	175	IT	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1729333.png
2493	Mario Balotelli	1990-08-12	189	IT	200	600000	Striker	https://images.fotmob.com/image_resources/playerimages/108808.png
2494	Caleb Ekuban	1994-03-23	188	GH	73	2000000	Striker	https://images.fotmob.com/image_resources/playerimages/424614.png
2495	Maxwel Cornet	1996-09-27	179	CI	84	8000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/426880.png
2496	Andrea Pinamonti	1999-05-19	186	IT	65	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/750030.png
2497	Alessandro Zanoli	2000-10-03	188	IT	4	5000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/916710.png
2498	Vitor Oliveira	2000-03-15	178	PT	52	15000000	Striker	https://images.fotmob.com/image_resources/playerimages/1215057.png
2499	Fabio Miretti	2003-08-03	179	IT	15	15000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1280080.png
2500	Ifenna Dorgu	2006-08-23	175	DK	6	0	Striker	https://images.fotmob.com/image_resources/playerimages/1523821.png
2501	Jeff Ekhator	2006-11-11	175	IT	4	850000	Striker	https://images.fotmob.com/image_resources/playerimages/1669628.png
2502	Joi Xheto Nuredini	2007-08-05	175	AL	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1729334.png
2504	Mauro Vigorito	1990-05-22	187	IT	0	200000	Keeper	https://images.fotmob.com/image_resources/playerimages/111741.png
2505	Jean Butez	1995-06-08	188	FR	1	4200000	Keeper	https://images.fotmob.com/image_resources/playerimages/560939.png
2506	Pierre Bolchini	1999-02-27	200	IT	0	55000	keeper	https://images.fotmob.com/image_resources/playerimages/1289626.png
2507	Alberto Moreno	1992-07-05	171	ES	20	2000000	Left Back	https://images.fotmob.com/image_resources/playerimages/314605.png
2508	Marc-Oliver Kempf	1995-01-28	186	DE	25	1600000	Center Back	https://images.fotmob.com/image_resources/playerimages/355356.png
2509	Edoardo Goldaniga	1993-11-02	188	IT	15	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/362121.png
2510	Mergim Vojvoda	1995-02-01	187	XK	9	3000000	Right Back	https://images.fotmob.com/image_resources/playerimages/560945.png
2511	Alessio Iovine	1991-02-01	174	IT	23	300000	Right Back	https://images.fotmob.com/image_resources/playerimages/566789.png
2512	Alberto Dossena	1998-10-13	188	IT	7	6000000	Center Back	https://images.fotmob.com/image_resources/playerimages/822789.png
2513	Ignace Van Der Brempt	2002-04-01	187	BE	6	3700000	Right Back	https://images.fotmob.com/image_resources/playerimages/1082597.png
2514	Ivan Smolcic	2000-08-17	181	HR	8	2000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1353289.png
2515	Álex Valle	2004-04-25	178	ES	0	2900000	Left Back	https://images.fotmob.com/image_resources/playerimages/1384881.png
2516	Sven Lesjak	2006-08-23	190	HR	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1606869.png
2517	William Feola	2006-01-04	175	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1648615.png
2518	Fellipe Jack	2006-01-12	187	BR	0	0	Center Back	https://images.fotmob.com/image_resources/playerimages/1677221.png
2519	Alessio Chiesa	2006-06-18	175	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1695978.png
2520	Sergi Roberto	1992-02-07	178	ES	33	2500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/212472.png
2521	Dele Alli	1996-04-11	188	GB-ENG	97	2400000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/363333.png
2522	Maxence Caqueret	2000-02-15	174	FR	19	23000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/846000.png
2523	Matthias Braunöder	2002-03-27	173	AT	9	2300000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1073496.png
2524	Lucas Da Cunha	2001-06-09	174	FR	27	7000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1076647.png
2525	Yannik Engelhardt	2001-02-07	184	DE	8	2600000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1269497.png
2526	Maximo Perrone	2003-01-07	178	AR	5	9500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1336582.png
2527	Nico Paz	2004-09-08	176	AR	20	23000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1347574.png
2528	Naj Razi	2006-10-28	175	IE	4	350000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1469649.png
2529	Giuseppe Mazzaglia	2006-04-20	180	IT	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1599671.png
2530	Francesco Andrealli	2007-08-05	175	IT	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1692655.png
2531	Alessandro Gabrielloni	1994-07-10	178	IT	41	950000	Striker	https://images.fotmob.com/image_resources/playerimages/566776.png
2532	Jonathan Ikoné	1998-05-02	175	FR	58	8000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/637745.png
2533	Patrick Cutrone	1998-01-03	184	IT	85	6000000	Striker	https://images.fotmob.com/image_resources/playerimages/639671.png
2534	Gabriel Strefezza	1997-04-18	170	BR	41	6500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/836436.png
2535	Anastasios Douvikas	1999-08-02	184	GR	77	5500000	Striker	https://images.fotmob.com/image_resources/playerimages/873270.png
2536	Alieu Fadera	2001-11-03	179	GM	19	2400000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1159233.png
2537	Iván Azon	2002-12-24	181	ES	27	3500000	Striker	https://images.fotmob.com/image_resources/playerimages/1203946.png
2538	Assane Diao	2005-09-07	185	SN	18	27000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1434889.png
2539	Federico Chinetti	2005-11-04	175	IT	0	70000	forward	https://images.fotmob.com/image_resources/playerimages/1592431.png
2540	Alessandro Berardi	1991-01-16	185	IT	0	75000	Keeper	https://images.fotmob.com/image_resources/playerimages/213330.png
2541	Simone Perilli	1995-01-07	184	IT	0	300000	Keeper	https://images.fotmob.com/image_resources/playerimages/364515.png
2542	Lorenzo Montipo	1996-02-20	191	IT	0	4500000	Keeper	https://images.fotmob.com/image_resources/playerimages/491784.png
2543	Federico Magro	2005-01-10	189	IT	0	300000	keeper	https://images.fotmob.com/image_resources/playerimages/1398126.png
2544	Marco Davide Faraoni	1991-10-25	180	IT	28	2500000	Right Back	https://images.fotmob.com/image_resources/playerimages/109338.png
2545	Pawel Dawidowicz	1995-05-20	188	PL	8	3500000	Center Back	https://images.fotmob.com/image_resources/playerimages/406505.png
2546	Martin Frese	1998-01-04	179	DK	13	1800000	Left Back	https://images.fotmob.com/image_resources/playerimages/824623.png
2547	Domagoj Bradaric	1999-12-10	178	HR	7	5000000	Left Wing-Back	https://images.fotmob.com/image_resources/playerimages/921594.png
2548	Flavius Daniliuc	2001-04-27	186	AT	2	7500000	Right Back	https://images.fotmob.com/image_resources/playerimages/1072472.png
2549	Daniel Oyegoke	2003-01-03	178	GB-ENG	2	350000	Right Back	https://images.fotmob.com/image_resources/playerimages/1098817.png
2550	Luan Patrick	2002-01-20	190	BR	0	1000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1118195.png
2551	Jackson Tchatchoua	2001-09-14	186	CM	4	4000000	Right Back	https://images.fotmob.com/image_resources/playerimages/1210943.png
2552	Nicolas Valentini	2001-04-06	184	AR	3	4300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1249665.png
2553	Yllan Okou	2002-12-23	184	FR	6	930000	Center Back	https://images.fotmob.com/image_resources/playerimages/1320866.png
2554	Diego Coppola	2003-12-28	192	IT	3	8000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1321562.png
2555	Tobias Slotsager	2006-01-01	175	DK	2	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1367915.png
2556	Daniele Ghilardi	2003-01-06	181	IT	4	1800000	Center Back	https://images.fotmob.com/image_resources/playerimages/1386006.png
2557	Karlson Nwanege	2005-04-28	175	SE	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1667734.png
2558	Ondrej Duda	1994-12-05	181	SK	69	4500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/350634.png
2559	Grigoris Kastanos	1998-01-30	176	CY	19	1900000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/625797.png
2560	Suat Serdar	1997-04-11	183	DE	27	4500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/667790.png
2561	Antoine Bernede	1999-05-26	177	FR	9	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/767013.png
2562	Abdou Harroui	1998-01-13	181	NL	37	3000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/909030.png
2563	Cheikh Niasse	2000-01-19	188	SN	4	1400000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1011022.png
2564	Tomas Suslov	2002-06-07	173	SK	16	7500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1127054.png
2565	Joselito	2004-02-09	184	ES	1	90000	midfielder	https://images.fotmob.com/image_resources/playerimages/1434430.png
2566	Alphadjo Cissè	2006-10-22	175	IT	0	1800000	midfielder	https://images.fotmob.com/image_resources/playerimages/1445650.png
2567	Darko Lazovic	1990-09-15	181	RS	58	1800000	Left Winger	https://images.fotmob.com/image_resources/playerimages/119014.png
2568	Casper Tengstedt	2000-06-01	184	DK	52	5000000	Striker	https://images.fotmob.com/image_resources/playerimages/1102240.png
2569	Daniel Mosquera	1999-10-20	180	CO	31	800000	Striker	https://images.fotmob.com/image_resources/playerimages/1130732.png
2570	Amin Sarr	2001-03-11	188	SE	29	4500000	Striker	https://images.fotmob.com/image_resources/playerimages/1156568.png
2571	Dailon Rocha Livramento	2001-05-04	185	CV	25	500000	Striker	https://images.fotmob.com/image_resources/playerimages/1309634.png
2572	Mathis Lambourde	2006-01-09	179	FR	12	550000	Striker	https://images.fotmob.com/image_resources/playerimages/1485169.png
2573	Luca Monticelli	2005-02-12	175	BE	4	550000	forward	https://images.fotmob.com/image_resources/playerimages/1503304.png
2574	Junior Ajayi	2004-10-11	185	CI	0	200000	forward	https://images.fotmob.com/image_resources/playerimages/1646353.png
2575	Elia Caprile	2001-08-25	191	IT	0	6500000	Keeper	https://images.fotmob.com/image_resources/playerimages/958422.png
2576	Giuseppe Ciocci	2002-01-24	196	IT	0	150000	keeper	https://images.fotmob.com/image_resources/playerimages/1116589.png
2577	Alen Sherri	1997-12-15	196	AL	0	400000	Keeper	https://images.fotmob.com/image_resources/playerimages/1178779.png
2578	Velizar Iliya Iliev	2005-07-20	194	BG	0	130000	keeper	https://images.fotmob.com/image_resources/playerimages/1434461.png
2579	Henrijs Auseklis	2006-12-19	175	LV	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/1714761.png
2580	José Luis Palomino	1990-01-05	186	AR	16	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/185625.png
2581	Yerry Mina	1994-09-23	195	CO	40	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/496042.png
2582	Sebastiano Luperto	1996-09-06	191	IT	6	4000000	Center Back	https://images.fotmob.com/image_resources/playerimages/604330.png
2583	Gabriele Zappa	1999-12-22	186	IT	11	3000000	Right Back	https://images.fotmob.com/image_resources/playerimages/949731.png
2584	Adam Obert	2002-08-23	186	SK	1	3000000	Left Back	https://images.fotmob.com/image_resources/playerimages/1289961.png
2585	Nicola Pintus	2005-05-25	175	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1735643.png
2586	Nicolas Viola	1989-10-12	181	IT	56	850000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/68404.png
2587	Alessandro Deiola	1995-08-01	183	IT	19	1800000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/449283.png
2588	Razvan Marin	1996-05-23	177	RO	48	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/574844.png
2589	Jakub Jankto	1996-01-19	180	CZ	33	1500000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/601591.png
2590	Tommaso Augello	1994-08-30	180	IT	8	2500000	Left Back	https://images.fotmob.com/image_resources/playerimages/693160.png
2591	Antoine Makoumbou	1998-07-18	187	CG	4	5000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/915238.png
2592	Michel Ndary Adopo	2000-07-19	187	FR	4	1000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/936164.png
2593	Gianluca Gaetano	2000-05-05	183	IT	26	6000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1012842.png
2594	Mattia Felici	2001-04-17	179	IT	10	550000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1021302.png
2595	Nadir Zortea	1999-06-19	175	IT	10	3000000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1080669.png
2596	Matteo Prati	2003-12-28	185	IT	5	13000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1396089.png
2597	Leonardo Pavoletti	1988-11-26	188	IT	129	850000	Striker	https://images.fotmob.com/image_resources/playerimages/231176.png
2598	Florinel Coman	1998-04-10	182	RO	85	0	Left Winger	https://images.fotmob.com/image_resources/playerimages/770166.png
2599	Roberto Piccoli	2001-01-27	187	IT	27	4000000	Striker	https://images.fotmob.com/image_resources/playerimages/1017401.png
2600	Zito Luvumbo	2002-03-09	171	AO	12	8000000	Striker	https://images.fotmob.com/image_resources/playerimages/1089744.png
2601	Kingstone Mutandwa	2003-01-05	180	ZM	2	1300000	forward	https://images.fotmob.com/image_resources/playerimages/1498718.png
2602	Richard Gabriel Marcone	1993-01-21	184	IT	0	0	keeper	https://images.fotmob.com/image_resources/playerimages/215724.png
2603	Zion Suzuki	2002-08-21	189	JP	0	9300000	Keeper	https://images.fotmob.com/image_resources/playerimages/1053679.png
2604	Edoardo Corvi	2001-03-23	183	IT	0	400000	Keeper	https://images.fotmob.com/image_resources/playerimages/1117310.png
2605	Manuel Moretta	2006-01-15	175	IT	0	50000	keeper	https://images.fotmob.com/image_resources/playerimages/1680346.png
2606	Yordan Osorio	1994-05-10	189	VE	10	1700000	Center Back	https://images.fotmob.com/image_resources/playerimages/617622.png
2607	Emanuele Valeri	1998-12-07	180	IT	11	2700000	Left Back	https://images.fotmob.com/image_resources/playerimages/867789.png
2608	Enrico Del Prato	1999-11-10	186	IT	12	5000000	Right Back	https://images.fotmob.com/image_resources/playerimages/935380.png
2609	Alessandro Vogliacco	1998-09-14	188	IT	2	2500000	Center Back	https://images.fotmob.com/image_resources/playerimages/958401.png
2610	Lautaro Valenti	1999-01-14	188	AR	5	2300000	Center Back	https://images.fotmob.com/image_resources/playerimages/968029.png
2611	Botond Balogh	2002-06-06	189	HU	1	2300000	Center Back	https://images.fotmob.com/image_resources/playerimages/1117306.png
2612	Antoine Hainaut	2002-02-18	176	FR	2	400000	Right Back	https://images.fotmob.com/image_resources/playerimages/1290968.png
2613	Alessandro Circati	2003-10-10	190	AU	1	9500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1318686.png
2614	Giovanni Leoni	2006-12-21	193	IT	2	4700000	Center Back	https://images.fotmob.com/image_resources/playerimages/1609209.png
2615	Nicolas Trabucchi	2007-08-17	175	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1700516.png
2616	Hernani	1994-03-27	188	BR	45	2500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/267374.png
2617	Nahuel Estévez	1995-11-14	181	AR	17	3000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/815366.png
2618	Adrián Bernabé	2001-05-26	170	ES	16	15000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/951714.png
2619	Simon Sohm	2001-04-11	188	CH	10	3000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/975242.png
2620	Mathias Fjørtoft Løvik	2003-12-06	183	NO	6	5500000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1130733.png
2621	Mandela Keita	2002-05-10	180	BE	1	12500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1239749.png
2622	Anas Haj Mohamed	2005-03-26	174	TN	1	300000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1529687.png
2623	Elia Plicco	2007-02-01	175	IT	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1701756.png
2624	Milan Djuric	1990-05-22	198	BA	107	1500000	Striker	https://images.fotmob.com/image_resources/playerimages/108381.png
2625	Dennis Man	1998-08-26	182	RO	108	10000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/805767.png
2626	Pontus Almqvist	1999-07-10	177	SE	23	3500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/822589.png
2627	Valentin Mihaila	2000-02-02	180	RO	41	2500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/890266.png
2628	Adrian Benedyczak	2000-11-24	190	PL	42	6500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/920861.png
2629	Drissa Camara	2002-02-18	179	CI	7	1500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/967759.png
2630	Gabriel Charpentier	1999-05-17	188	CG	27	1900000	Striker	https://images.fotmob.com/image_resources/playerimages/1059459.png
2631	Jacob Ondrejka	2002-09-02	180	SE	36	7100000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1109476.png
2632	Matteo Cancellieri	2002-02-12	180	IT	13	4800000	Left Winger	https://images.fotmob.com/image_resources/playerimages/1146500.png
2633	Ange-Yoan Bonny	2003-10-25	188	FR	18	6500000	Striker	https://images.fotmob.com/image_resources/playerimages/1199383.png
2634	Mateo Pellegrino	2001-10-22	190	AR	18	3000000	Striker	https://images.fotmob.com/image_resources/playerimages/1224237.png
2635	Mateusz Kowalski	2005-07-21	195	PL	2	350000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1367997.png
2636	Wladimiro Falcone	1995-04-12	195	IT	0	6000000	Keeper	https://images.fotmob.com/image_resources/playerimages/362200.png
2637	Christian Früchtl	2000-01-28	193	DE	0	1800000	Keeper	https://images.fotmob.com/image_resources/playerimages/820133.png
2638	Jasper Samooja	2003-07-21	189	FI	0	100000	keeper	https://images.fotmob.com/image_resources/playerimages/1103947.png
2639	Frédéric Guilbert	1994-12-24	178	FR	9	3800000	Right Back	https://images.fotmob.com/image_resources/playerimages/612747.png
2640	Federico Baschirotto	1996-09-20	184	IT	14	6500000	Center Back	https://images.fotmob.com/image_resources/playerimages/799230.png
2641	Marco Sala	1999-06-04	182	IT	3	1000000	Left Back	https://images.fotmob.com/image_resources/playerimages/860272.png
2642	Antonino Gallo	2000-01-05	183	IT	1	4000000	Left Back	https://images.fotmob.com/image_resources/playerimages/879065.png
2643	Kialonda Gaspar	1997-09-27	193	AO	4	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1206806.png
2644	Danilo Veiga	2002-09-25	183	PT	1	900000	Right Back	https://images.fotmob.com/image_resources/playerimages/1306664.png
2645	Gaby Jean	2000-02-19	191	FR	3	950000	Center Back	https://images.fotmob.com/image_resources/playerimages/1388474.png
2646	Tiago Gabriel	2004-12-26	194	PT	3	400000	Center Back	https://images.fotmob.com/image_resources/playerimages/1574492.png
2647	Lassana Coulibaly	1996-04-10	183	ML	10	3500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/664587.png
2648	Ylber Ramadani	1996-04-12	185	AL	11	4500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/762028.png
2649	Thorir Helgason	2000-09-28	187	IS	11	1400000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/939593.png
2650	Filip Marchwinski	2002-01-10	187	PL	36	5000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1003329.png
2651	Hamza Rafia	1999-04-02	180	TN	16	2000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1093766.png
2652	Balthazar Pierret	2000-05-15	186	FR	10	1300000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1125446.png
2653	Joan Gonzalez	2002-02-01	190	ES	2	3500000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1289600.png
2654	Mohamed Kaba	2001-10-27	185	FR	0	4000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/1299869.png
2655	Medon Berisha	2003-10-21	186	AL	2	1500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1395728.png
2656	Nicola Sansone	1991-09-10	175	IT	69	1500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/195199.png
2657	Ante Rebic	1993-09-21	185	HR	88	2000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/265725.png
2658	Jesper Karlsson	1998-07-25	171	SE	90	10000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/737061.png
2659	Tete Morente	1996-12-04	184	ES	28	3000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/801213.png
2660	Nikola Krstovic	2000-04-05	185	ME	114	5500000	Striker	https://images.fotmob.com/image_resources/playerimages/833638.png
2661	Lameck Banda	2001-01-29	169	ZM	20	6500000	Left Winger	https://images.fotmob.com/image_resources/playerimages/896377.png
2662	Konan N'Dri	2000-10-27	174	CI	14	1400000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1027594.png
2663	Santiago Pierotti	2001-04-03	175	AR	14	2000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1039403.png
2664	Rares Burnete	2004-01-31	185	RO	2	2050000	forward	https://images.fotmob.com/image_resources/playerimages/1286272.png
2665	Ed McJannett	2004-01-25	183	GB-ENG	0	180000	forward	https://images.fotmob.com/image_resources/playerimages/1287251.png
2666	Joel Voelkerling Persson	2003-01-15	194	SE	2	500000	Striker	https://images.fotmob.com/image_resources/playerimages/1320864.png
2667	Jeppe Corfitzen	2004-12-29	181	DK	0	500000	forward	https://images.fotmob.com/image_resources/playerimages/1381582.png
2668	Dario Daka	2004-01-24	173	AL	1	0	forward	https://images.fotmob.com/image_resources/playerimages/1668343.png
2669	Marco Silvestri	1991-03-02	191	IT	0	500000	Keeper	https://images.fotmob.com/image_resources/playerimages/165952.png
2670	Federico Brancolini	2001-07-14	194	IT	0	230000	Keeper	https://images.fotmob.com/image_resources/playerimages/936020.png
2671	Devis Vásquez	1998-05-12	193	CO	0	350000	Keeper	https://images.fotmob.com/image_resources/playerimages/1186685.png
2672	Jacopo Seghetti	2005-02-17	180	IT	0	130000	Keeper	https://images.fotmob.com/image_resources/playerimages/1414496.png
2673	Mattia De Sciglio	1992-10-20	183	IT	4	1000000	Center Back	https://images.fotmob.com/image_resources/playerimages/288613.png
2674	Emmanuel Quartsin Gyasi	1994-01-11	180	GH	45	2500000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/526450.png
2675	Tyronne Ebuehi	1995-12-16	187	NG	4	2500000	Right Back	https://images.fotmob.com/image_resources/playerimages/561844.png
2676	Junior Sambia	1996-09-07	181	FR	14	3000000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/581137.png
2677	Giuseppe Pezzella	1997-11-29	185	IT	1	2700000	Left Wing-Back	https://images.fotmob.com/image_resources/playerimages/670928.png
2678	Ardian Ismajli	1996-09-30	185	AL	6	6500000	Center Back	https://images.fotmob.com/image_resources/playerimages/750880.png
2679	Mattia Viti	2002-01-24	190	IT	2	5500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1116749.png
2680	Saba Sazonov	2002-02-01	194	GE	7	2800000	Center Back	https://images.fotmob.com/image_resources/playerimages/1179368.png
2681	Saba Goglichidze	2004-06-25	193	GE	0	8000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1507697.png
2682	Luca Marianucci	2004-07-23	183	IT	0	850000	Center Back	https://images.fotmob.com/image_resources/playerimages/1529148.png
2683	Liam Henderson	1996-04-25	173	GB-SCT	28	1800000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/469939.png
2684	Nicolas Haas	1996-01-23	178	CH	11	800000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/570830.png
2685	Alberto Grassi	1995-03-07	180	IT	8	2200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/575364.png
2686	Viktor Kovalenko	1996-02-14	182	UA	51	1200000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/593213.png
2687	Youssef Maleh	1998-08-22	177	MA	12	5000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/789243.png
2688	Szymon Zurkowski	1997-09-25	185	PL	24	2400000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/846948.png
2689	Liberato Cacace	2000-09-27	184	NZ	9	2300000	Left Back	https://images.fotmob.com/image_resources/playerimages/919671.png
2690	Tino Anjorin	2001-11-23	186	GB-ENG	8	750000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/983199.png
2691	Sebastiano Esposito	2002-07-02	186	IT	44	5300000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1030212.png
2692	Jacopo Fazzini	2003-03-16	178	IT	3	6500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1329487.png
2693	Ismael Konate	2006-03-29	175	IT	0	15000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1679963.png
2694	Jacopo Bacci	2005-06-19	175	IT	0	200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1697238.png
2695	Noah El Biache	2005-02-13	175	BE	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1697967.png
2696	Christian Kouamé	1997-12-06	185	CI	52	7500000	Striker	https://images.fotmob.com/image_resources/playerimages/776940.png
2697	Pietro Pellegri	2001-03-17	188	IT	18	3000000	Striker	https://images.fotmob.com/image_resources/playerimages/817844.png
2698	Ola Solbakken	1998-09-07	186	NO	28	2500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/917779.png
2699	Lorenzo Colombo	2002-03-08	183	IT	32	6300000	Striker	https://images.fotmob.com/image_resources/playerimages/1050163.png
2700	Matteo Grandi	1992-10-12	176	IT	0	200000	Keeper	https://images.fotmob.com/image_resources/playerimages/415091.png
2701	Jesse Joronen	1993-03-21	197	FI	1	1300000	Keeper	https://images.fotmob.com/image_resources/playerimages/436563.png
2702	Ionut Andrei Radu	1997-05-28	186	RO	0	3400000	Keeper	https://images.fotmob.com/image_resources/playerimages/681213.png
2703	Filippo Neri	2002-12-04	188	IT	0	255000	Keeper	https://images.fotmob.com/image_resources/playerimages/1025385.png
2704	Filip Stankovic	2002-02-25	181	RS	0	3000000	Keeper	https://images.fotmob.com/image_resources/playerimages/1130600.png
2705	Ridgeciano Haps	1993-06-12	175	SR	17	1100000	Left Back	https://images.fotmob.com/image_resources/playerimages/414232.png
2706	Marin Sverko	1998-02-04	187	HR	4	800000	Center Back	https://images.fotmob.com/image_resources/playerimages/782703.png
2707	Jay Idzes	2000-06-02	190	ID	9	5500000	Center Back	https://images.fotmob.com/image_resources/playerimages/937412.png
2708	Michael Svoboda	1998-10-15	195	AT	10	1800000	Center Back	https://images.fotmob.com/image_resources/playerimages/951921.png
2709	Fali Candé	1998-01-24	184	GW	4	1600000	Center Back	https://images.fotmob.com/image_resources/playerimages/1041522.png
2710	Joel Schingtienne	2002-08-14	188	BE	2	2100000	Center Back	https://images.fotmob.com/image_resources/playerimages/1352744.png
2711	Alessandro Marcandalli	2002-02-25	190	IT	2	2000000	Center Back	https://images.fotmob.com/image_resources/playerimages/1436436.png
2712	Zaccaria Rioda	2006-01-01	175	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1677234.png
2713	Alfred Duncan	1993-03-10	178	GH	17	4500000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/317156.png
2714	Domen Crnigoj	1995-11-18	185	SI	26	1200000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/340790.png
2715	Francesco Zampano	1993-09-30	177	IT	10	850000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/414924.png
2716	Hans Nicolussi Caviglia	2000-06-18	181	IT	11	3500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/845994.png
2717	Alessio Zerbin	1999-03-03	182	IT	21	4200000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/850295.png
2718	Kike Pérez	1997-02-14	184	ES	19	2500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/888167.png
2719	Gianluca Busio	2002-05-28	170	US	34	6500000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/924431.png
2720	Mikael Egill Ellertsson	2002-03-11	182	IS	11	2500000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/942193.png
2721	Bjarki Steinn Bjarkason	2000-05-11	180	IS	13	900000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/942203.png
2722	Jack De Vries	2002-03-28	178	US	4	150000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1078085.png
2723	Gaetano Oristanio	2002-09-28	174	IT	14	4100000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1110045.png
2724	Cheick Conde	2000-07-26	185	GN	2	2920000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1132551.png
2725	Franco Carboni	2003-04-04	190	AR	1	950000	Left Midfielder	https://images.fotmob.com/image_resources/playerimages/1199360.png
2726	Issa Doumbia	2003-10-16	185	IT	4	0	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1339345.png
2727	Richie Sagrado	2004-01-30	182	BE	2	1800000	Right Midfielder	https://images.fotmob.com/image_resources/playerimages/1388039.png
2728	Saad El Haddad	2005-07-24	175	MA	0	0	midfielder	https://images.fotmob.com/image_resources/playerimages/1674890.png
2729	Christian Gytkjær	1990-05-06	176	DK	201	850000	Striker	https://images.fotmob.com/image_resources/playerimages/121086.png
2730	Mirko Maric	1995-05-16	188	HR	118	700000	Striker	https://images.fotmob.com/image_resources/playerimages/447680.png
2731	John Yeboah	2000-06-23	170	EC	33	2500000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/845368.png
2732	Daniel Fila	2002-08-21	190	CZ	35	1230000	Striker	https://images.fotmob.com/image_resources/playerimages/1203212.png
2733	Babacar Diop	2003-09-21	188	SN	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1526764.png
2734	Marco Ladisa	2006-07-07	175	IT	0	0	forward	https://images.fotmob.com/image_resources/playerimages/1741048.png
2735	Stefano Turati	2001-09-05	186	IT	0	7000000	Keeper	https://images.fotmob.com/image_resources/playerimages/869054.png
2736	Semuel Pizzignacco	2001-09-01	188	IT	0	350000	Keeper	https://images.fotmob.com/image_resources/playerimages/917464.png
2737	Andrea Mazza	2004-03-19	190	IT	0	90000	keeper	https://images.fotmob.com/image_resources/playerimages/1239547.png
2738	Danilo D'Ambrosio	1988-09-09	180	IT	32	1300000	Center Back	https://images.fotmob.com/image_resources/playerimages/130155.png
2739	Luca Caldirola	1991-02-01	189	IT	13	1500000	Center Back	https://images.fotmob.com/image_resources/playerimages/154245.png
2740	Armando Izzo	1992-03-02	183	IT	16	3000000	Center Back	https://images.fotmob.com/image_resources/playerimages/301023.png
2741	Pedro Pereira	1998-01-22	182	PT	3	2000000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/660010.png
2742	Arvid Brorsson	1999-05-08	188	SE	6	550000	Center Back	https://images.fotmob.com/image_resources/playerimages/805743.png
2743	Andrea Carboni	2001-02-04	185	IT	4	4500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1123969.png
2744	Tomas Palacios	2003-04-28	195	AR	0	6500000	Center Back	https://images.fotmob.com/image_resources/playerimages/1344726.png
2745	Stefan Lekovic	2004-01-09	192	RS	8	1800000	Center Back	https://images.fotmob.com/image_resources/playerimages/1376137.png
2746	Niccolo Postiglione	2005-04-16	175	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1681817.png
2747	Endris Scaramelli	2006-09-19	175	IT	0	0	defender	https://images.fotmob.com/image_resources/playerimages/1681818.png
2748	Kevin Martins	2005-01-31	175	IT	0	35000	Right Wing-Back	https://images.fotmob.com/image_resources/playerimages/1682864.png
2749	Gianluca Caprari	1993-07-30	176	IT	77	5000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/252650.png
2750	Jean-Daniel Akpa-Akpro	1992-10-11	180	CI	11	1400000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/279879.png
2751	Stefano Sensi	1995-08-05	168	IT	30	3000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/470479.png
2752	Patrick Ciurria	1995-02-09	178	IT	39	5000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/480021.png
2753	Roberto Gagliardini	1994-04-07	188	IT	20	4000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/485634.png
2754	Giorgos Kyriakopoulos	1996-02-05	178	GR	11	0	Left Back	https://images.fotmob.com/image_resources/playerimages/518633.png
2755	Matteo Pessina	1997-04-21	183	IT	47	18000000	Defensive Midfielder	https://images.fotmob.com/image_resources/playerimages/566654.png
2756	Gaetano Castrovilli	1997-02-17	180	IT	20	5000000	Left Winger	https://images.fotmob.com/image_resources/playerimages/574847.png
2757	Samuele Birindelli	1999-08-19	175	IT	9	3000000	Right Back	https://images.fotmob.com/image_resources/playerimages/799497.png
2758	Kacper Urbanski	2004-09-07	178	PL	3	8000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1121295.png
2759	Alessandro Bianco	2002-10-01	173	IT	4	2000000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1228840.png
2760	Samuel Vignato	2004-02-24	172	IT	7	4000000	Attacking Midfielder	https://images.fotmob.com/image_resources/playerimages/1251988.png
2761	Kevin Zeroli	2005-01-11	187	IT	4	3800000	Central Midfielder	https://images.fotmob.com/image_resources/playerimages/1446625.png
2762	Andrea Petagna	1995-06-30	185	IT	66	4000000	Striker	https://images.fotmob.com/image_resources/playerimages/413160.png
2763	Keita Baldé	1995-03-08	181	SN	73	1300000	Striker	https://images.fotmob.com/image_resources/playerimages/488958.png
2764	Silvère Ganvoula	1996-06-29	183	CG	63	2300000	Striker	https://images.fotmob.com/image_resources/playerimages/600513.png
2765	Dany Mota	1998-05-02	180	PT	63	6000000	Striker	https://images.fotmob.com/image_resources/playerimages/737339.png
2766	Omari Forson	2004-07-20	179	GB-ENG	3	1500000	Right Winger	https://images.fotmob.com/image_resources/playerimages/1190023.png
708	Antony	2000-02-24	174	BR	52	22000000	Right Winger	https://images.fotmob.com/image_resources/playerimages/967622.png
\.


--
-- Data for Name: players_to_clubs; Type: TABLE DATA; Schema: public; Owner: emil
--

COPY public.players_to_clubs (player_id, club_id) FROM stdin;
1	1
1	83
2	1
3	1
4	1
5	1
5	20
6	1
7	1
8	1
9	1
10	1
10	44
11	1
12	1
13	1
13	51
14	1
14	9
15	1
15	44
16	1
17	1
17	41
18	8
18	1
19	1
20	1
20	83
20	84
20	6
21	16
21	1
21	23
22	80
22	1
22	84
23	1
24	1
25	1
26	33
26	2
26	10
26	80
26	84
26	21
27	2
27	11
28	2
29	2
29	29
30	2
30	5
31	81
31	2
32	9
32	2
33	2
33	63
34	2
35	65
35	2
35	75
35	61
36	2
37	88
37	81
37	2
37	83
38	2
39	78
39	2
39	90
39	6
40	2
40	28
40	23
41	2
41	29
41	22
42	32
42	2
42	4
42	48
42	29
43	17
43	2
44	2
45	1
45	2
45	5
45	6
46	9
46	2
47	2
47	5
48	2
48	42
48	6
49	2
50	2
51	16
51	3
51	12
52	64
52	3
52	4
53	3
54	16
54	3
54	68
55	3
55	7
55	26
55	28
55	30
56	3
57	8
57	3
57	86
57	6
58	3
58	84
59	3
60	8
60	1
60	3
61	3
62	3
62	55
63	3
64	16
64	3
65	3
65	70
66	81
66	3
67	3
67	4
68	3
69	3
69	4
69	9
69	18
69	19
70	45
70	1
70	3
70	53
71	42
71	3
71	6
72	3
72	14
73	3
74	3
75	3
75	5
76	16
76	4
76	13
77	4
77	14
78	4
79	4
80	51
80	3
80	4
81	8
81	9
81	4
82	4
82	54
83	5
83	4
83	15
83	23
84	81
84	4
85	3
85	4
86	8
86	4
86	20
86	7
87	4
88	4
88	63
89	4
89	20
89	6
90	4
90	6
91	4
91	54
92	4
93	4
93	62
94	2
94	4
95	4
95	85
96	4
97	10
97	4
98	4
99	48
99	4
99	29
100	19
100	4
101	4
101	13
102	4
103	4
104	4
105	1
105	5
105	7
106	5
107	5
108	13
108	5
109	10
109	5
109	6
110	48
110	5
111	5
112	16
112	5
113	44
113	5
114	5
116	67
116	5
117	5
118	5
119	49
119	52
119	5
119	6
120	48
120	57
120	21
120	5
121	77
121	5
121	6
121	22
122	60
122	5
123	25
123	5
123	23
124	5
125	33
125	21
125	5
126	5
127	5
128	5
128	7
129	48
129	5
130	5
131	5
131	43
131	51
131	52
131	55
132	69
132	5
133	5
134	36
134	5
135	8
135	6
136	9
136	6
137	6
138	6
139	25
139	6
140	8
140	5
140	6
141	18
141	12
141	6
142	6
143	9
143	21
143	6
143	31
144	75
144	19
144	6
145	60
145	6
146	9
146	6
147	62
147	6
148	6
149	6
150	19
150	6
151	5
151	6
152	9
152	6
153	6
154	20
154	5
154	6
155	75
155	6
156	59
156	44
156	6
157	16
157	82
157	6
158	48
158	5
158	14
158	6
159	6
160	6
161	25
161	6
162	53
162	6
163	6
163	7
164	21
164	6
165	6
166	91
166	83
166	13
166	7
167	16
167	2
167	31
167	7
168	7
168	13
168	83
168	21
168	59
168	63
169	16
169	7
170	10
170	18
170	7
171	73
171	60
171	6
171	7
172	11
172	7
173	3
173	7
174	25
174	7
175	48
175	6
175	7
176	7
177	7
178	65
178	13
178	6
178	7
179	7
180	19
180	60
180	7
181	35
181	7
181	22
181	59
181	28
182	61
182	7
183	10
183	5
183	7
184	63
184	13
184	7
185	7
186	11
186	7
187	48
187	2
187	7
188	42
188	7
189	14
189	7
190	7
191	7
192	8
192	2
192	51
192	42
193	8
193	56
194	8
194	19
194	79
195	8
195	62
196	8
196	12
196	62
197	8
197	13
198	8
198	17
198	70
199	8
199	54
199	15
200	8
200	25
200	21
200	31
201	8
202	8
203	8
203	20
204	8
205	8
205	86
206	8
206	33
206	82
206	14
207	8
207	2
207	44
208	8
209	8
209	2
209	6
210	8
210	16
210	23
211	8
211	16
211	21
211	7
212	8
212	1
212	10
213	8
213	2
213	13
214	8
214	2
214	54
215	8
215	60
215	78
215	15
216	8
217	9
218	9
219	9
220	9
221	9
222	9
222	18
223	9
224	32
224	9
224	87
224	25
224	28
225	9
225	84
226	9
227	9
227	6
228	9
229	9
230	9
231	1
231	4
231	5
231	7
231	9
232	8
232	9
233	9
233	69
233	54
234	9
235	9
236	9
236	63
237	9
238	9
239	9
239	45
240	9
240	2
240	14
241	9
242	9
243	9
244	9
245	9
245	4
246	6
246	40
246	10
246	22
246	24
247	10
248	10
248	15
249	10
250	10
251	10
251	21
251	38
252	10
253	10
253	85
254	10
255	10
256	80
256	10
256	83
257	10
258	10
259	10
259	44
260	65
260	33
260	10
260	44
260	83
261	10
262	10
263	10
264	5
264	40
264	10
264	25
264	31
265	10
265	20
265	5
266	10
267	10
268	10
269	10
270	10
271	10
272	10
273	10
274	11
274	46
275	11
276	19
276	11
276	5
277	11
278	11
279	11
280	1
280	11
280	45
281	16
281	11
282	11
283	11
284	11
284	84
285	11
285	84
286	27
286	11
287	57
287	11
287	44
288	11
288	15
289	11
290	81
290	11
291	11
292	11
293	72
293	11
294	2
294	11
295	11
296	8
296	1
296	11
296	44
297	11
297	46
298	11
299	11
300	12
301	3
301	12
301	14
302	2
302	3
302	12
303	16
303	12
303	5
304	1
304	10
304	12
304	20
305	12
305	6
306	12
306	52
307	41
307	12
307	54
308	26
308	12
308	21
309	10
309	12
310	12
311	10
311	12
312	82
312	43
312	12
313	19
313	12
313	6
314	69
314	12
314	61
315	12
316	12
317	67
317	12
318	12
319	12
320	12
321	12
322	12
323	12
324	74
324	12
324	45
324	62
325	2
325	12
326	12
327	12
328	6
328	10
328	13
328	18
328	85
329	13
330	13
331	77
331	13
331	14
331	7
332	13
333	11
333	13
334	19
334	13
334	14
335	13
336	13
337	12
337	13
337	62
338	13
339	63
339	59
339	13
339	7
340	69
340	13
341	3
341	13
341	48
341	51
341	62
342	13
343	3
343	13
343	14
344	13
345	80
345	20
345	13
346	13
346	7
347	13
348	5
348	13
349	43
349	13
349	78
350	61
350	13
351	8
351	20
351	13
351	6
352	13
352	87
353	13
354	14
354	7
355	77
355	14
356	14
357	19
357	14
358	19
358	14
359	14
360	20
360	14
361	85
361	14
362	80
362	41
362	14
363	41
363	14
364	14
365	14
365	63
366	2
366	14
367	11
367	77
367	14
367	15
368	14
368	22
369	14
369	87
370	14
370	6
371	59
371	14
372	14
373	14
374	93
374	14
375	81
375	92
375	14
375	41
376	14
376	79
377	14
377	79
378	14
379	20
379	4
379	15
380	15
380	87
380	91
380	94
380	95
381	15
382	15
383	15
384	15
385	34
385	11
385	14
385	15
385	22
385	23
386	50
386	67
386	20
386	15
387	88
387	80
387	79
387	15
388	88
388	3
388	69
388	15
389	40
389	36
389	5
389	15
390	90
390	87
390	15
391	52
391	15
392	88
392	80
392	15
393	15
394	19
394	15
395	80
395	15
396	9
396	63
396	15
397	15
398	15
399	42
399	15
400	51
400	44
400	6
400	15
401	1
401	10
401	6
401	15
402	13
402	15
403	80
403	92
403	79
403	15
404	3
404	15
405	18
405	15
406	41
406	69
406	15
407	15
408	15
409	16
409	11
410	16
410	12
410	14
410	7
411	16
412	16
413	16
413	17
414	16
414	15
414	23
415	16
415	36
415	21
416	16
417	16
417	73
418	16
418	25
419	16
420	16
420	71
421	16
422	34
422	16
422	22
422	59
422	31
423	16
423	21
424	16
424	67
424	64
425	16
425	73
426	16
426	44
426	23
427	16
427	72
428	16
428	5
429	16
430	16
431	16
432	16
433	16
433	25
433	59
433	33
434	16
434	44
435	16
435	27
435	85
436	16
436	51
436	43
437	16
437	5
438	16
439	16
440	17
440	2
441	67
441	8
441	17
441	22
441	25
441	59
442	17
443	17
443	18
444	62
444	17
444	83
444	6
445	17
446	17
446	2
446	51
447	17
447	12
447	14
448	16
448	17
449	65
449	21
449	17
449	70
450	17
451	17
451	3
451	20
452	17
453	17
453	26
454	17
454	59
454	33
455	17
455	85
455	62
456	17
457	17
458	17
459	17
460	17
461	17
461	3
461	20
462	1
462	7
462	10
462	17
462	20
463	48
463	17
463	49
464	17
465	17
466	17
467	9
467	17
468	9
468	18
469	18
470	18
470	3
470	36
470	5
471	18
471	5
472	18
473	8
473	18
474	18
474	13
474	79
475	78
475	18
475	14
475	7
476	17
476	18
477	18
478	18
479	18
479	10
480	18
482	18
483	18
483	15
484	18
485	17
485	18
485	5
486	18
487	73
487	18
487	78
488	9
488	18
489	18
489	2
489	6
490	18
491	18
492	18
492	11
493	18
493	19
494	18
494	13
495	18
495	15
496	18
496	7
497	18
497	5
498	1
498	19
499	19
500	19
501	19
502	47
502	49
502	19
502	20
502	54
503	16
503	1
503	19
503	13
504	65
504	19
505	19
506	73
506	19
507	19
508	19
509	19
509	79
510	74
510	19
510	92
511	81
511	19
512	19
512	15
513	19
514	19
514	15
515	34
515	19
515	63
516	19
517	19
517	6
518	19
518	12
518	61
518	7
519	8
519	19
520	19
521	59
521	19
521	12
521	70
522	19
523	80
523	2
523	19
523	76
524	19
525	19
526	9
526	19
527	19
528	18
528	11
528	20
528	12
529	20
530	2
530	10
530	20
531	10
531	20
532	20
533	20
534	20
534	7
535	18
535	20
535	7
536	20
536	15
537	20
538	57
538	20
539	20
540	20
540	5
541	20
542	20
543	20
544	9
544	20
544	1
545	20
546	20
547	17
547	18
547	20
548	20
548	69
549	20
549	69
549	6
550	20
551	20
552	10
552	18
552	20
552	4
553	20
554	20
555	20
555	7
556	20
556	69
558	2
558	11
558	80
558	83
558	21
559	21
559	47
560	21
561	24
561	29
561	21
562	21
562	6
562	47
563	34
563	21
564	21
565	5
565	36
565	21
566	21
567	21
568	21
569	21
570	44
570	21
571	21
572	21
572	38
573	36
573	21
574	21
575	21
576	21
577	21
578	48
578	41
578	21
579	69
579	21
580	33
580	5
580	21
581	9
581	21
582	36
582	21
583	21
584	23
584	22
584	6
585	40
585	22
585	39
586	54
586	41
586	22
587	51
587	83
587	22
587	6
588	42
588	22
589	35
589	22
590	16
590	43
590	22
591	62
591	74
591	22
592	22
592	30
593	22
594	22
595	22
595	15
596	2
596	26
596	22
597	22
598	60
598	22
599	69
599	22
600	48
600	22
601	59
601	60
601	22
602	5
602	85
602	22
603	22
604	22
605	22
606	22
607	23
608	23
608	87
608	79
609	23
610	48
610	23
611	32
611	61
611	6
611	23
612	23
613	34
613	7
613	15
613	21
613	23
614	63
614	23
615	37
615	22
615	23
616	66
616	29
616	23
617	27
617	29
617	23
618	87
618	23
619	23
620	23
621	23
622	33
622	87
622	23
623	12
623	6
623	23
624	10
624	36
624	23
625	33
625	23
626	37
626	23
627	23
628	23
629	29
629	21
629	23
630	23
631	12
631	44
631	23
631	25
631	29
632	60
632	23
633	28
633	31
633	23
634	5
634	23
635	24
636	24
637	40
637	15
637	24
637	59
637	29
638	24
638	37
639	24
640	24
641	24
641	27
642	24
642	29
642	37
643	24
644	24
645	24
646	38
646	39
646	21
646	24
646	28
647	24
647	37
647	39
648	24
649	24
650	24
651	24
652	24
652	32
652	86
653	24
654	24
655	24
656	24
657	24
658	25
658	31
658	23
658	39
659	25
660	25
661	33
661	78
661	22
661	25
661	31
662	25
662	21
662	37
662	22
663	25
663	35
663	61
663	14
664	25
664	26
664	37
665	25
665	15
666	73
666	25
666	70
667	25
667	38
668	25
668	14
669	25
670	25
671	25
671	31
671	22
671	33
672	2
672	35
672	34
672	5
672	21
672	25
672	27
673	25
673	30
674	25
674	34
674	74
674	61
675	25
675	36
676	25
676	77
677	25
678	25
678	21
679	25
680	25
680	35
680	28
681	25
681	26
681	19
681	4
682	65
682	2
682	72
682	25
682	63
683	25
684	1
684	26
684	17
685	26
685	27
686	26
687	26
687	52
687	85
687	86
688	48
688	26
688	21
689	83
689	22
689	26
689	29
689	30
690	26
690	2
690	21
691	26
691	59
691	71
692	26
692	39
693	65
693	26
693	20
693	66
694	26
694	78
695	26
696	33
696	26
696	34
696	22
697	26
698	25
698	26
698	59
698	15
699	41
699	26
699	35
700	17
700	26
700	25
701	26
702	26
702	31
703	26
704	26
704	39
705	25
705	26
705	61
706	32
706	26
707	26
707	28
707	31
708	26
708	14
709	32
709	26
709	21
710	26
711	26
712	33
712	27
712	12
712	31
713	27
713	39
714	27
715	6
715	84
715	21
715	22
715	27
716	1
716	4
716	23
716	27
716	61
717	27
718	27
719	27
720	27
721	27
722	27
723	27
723	76
724	27
724	30
725	27
725	21
726	26
726	27
727	25
727	27
728	33
728	44
728	21
728	27
728	31
729	27
730	27
731	27
732	1
732	34
732	27
733	35
733	42
733	25
733	26
733	27
734	27
735	27
736	27
737	27
738	27
739	28
739	23
739	39
740	28
741	28
742	28
743	32
743	36
743	40
743	79
743	25
743	28
743	30
744	28
745	35
745	28
746	51
746	28
746	5
746	36
747	32
747	33
747	28
748	48
748	28
749	28
750	28
751	28
752	35
752	28
752	62
753	43
753	28
753	22
754	25
754	35
754	28
755	36
755	28
756	28
756	29
756	60
757	28
758	28
759	28
760	28
761	57
761	2
761	51
761	28
762	82
762	28
763	40
763	28
764	16
764	28
765	28
766	24
766	29
767	29
768	73
768	69
768	29
769	29
770	17
770	69
770	29
771	41
771	84
771	29
771	22
772	29
773	29
774	29
775	37
775	29
776	29
777	29
778	27
778	29
779	29
780	29
781	29
782	29
783	29
784	29
785	53
785	29
786	29
787	48
787	5
787	21
787	29
788	22
788	25
788	28
788	29
788	31
789	29
790	29
791	29
792	29
793	29
794	30
795	30
796	66
796	4
796	5
796	37
796	36
796	25
796	30
797	32
797	40
797	37
797	30
798	21
798	30
799	30
800	30
801	25
801	30
802	30
803	30
804	70
804	28
804	30
805	36
805	21
805	30
805	39
806	24
806	30
806	39
807	40
807	30
808	30
809	30
810	30
811	30
812	40
812	35
812	30
812	22
813	30
814	35
814	30
815	30
816	40
816	30
816	31
817	40
817	30
817	22
818	30
819	30
819	23
820	30
821	34
821	31
822	31
823	31
824	31
825	31
826	39
826	87
826	31
827	31
828	10
828	39
828	29
828	31
829	31
830	33
830	31
831	34
831	31
832	40
832	31
833	31
834	36
834	31
835	31
836	31
837	33
837	41
837	25
837	59
837	31
838	31
839	31
840	83
840	27
840	21
840	31
841	37
841	29
841	31
842	25
842	36
842	31
843	33
843	22
843	31
844	33
844	31
845	31
846	31
847	26
847	20
847	29
847	31
848	83
848	52
848	22
848	31
849	69
849	31
850	22
850	31
851	31
852	31
853	32
853	25
853	24
854	32
854	37
855	32
855	81
856	32
857	32
857	30
858	32
858	24
859	32
860	32
860	40
861	32
862	32
863	32
863	26
864	32
864	25
864	31
865	32
865	43
865	22
866	32
867	32
868	32
869	32
870	32
870	28
870	55
871	32
871	25
871	40
871	39
872	32
873	32
874	32
874	40
874	21
874	39
875	32
875	26
876	32
876	41
877	33
877	30
877	87
878	33
878	25
879	1
879	33
880	64
880	33
880	69
880	31
881	33
882	33
882	62
883	33
883	10
884	33
885	33
886	33
887	40
887	33
888	33
888	39
889	33
890	33
890	27
890	37
890	22
891	33
892	33
892	11
892	1
893	33
894	33
895	33
896	33
897	33
898	80
898	33
898	7
899	33
900	33
900	81
900	83
900	86
900	29
901	33
901	34
901	3
901	38
901	16
902	33
902	22
902	31
903	33
904	33
905	34
905	10
905	44
905	7
906	32
906	34
906	35
906	11
906	60
907	34
908	34
909	34
909	35
910	41
910	34
910	59
911	34
911	67
911	3
911	69
911	74
912	34
912	31
913	34
914	34
915	88
915	1
915	34
915	85
916	34
916	30
916	6
916	23
917	34
917	43
917	47
918	34
918	50
919	2
919	34
919	12
920	34
920	66
920	77
921	34
922	34
923	34
924	34
924	52
924	70
925	34
926	34
926	76
927	34
928	34
929	34
930	35
930	37
930	22
931	35
932	35
933	35
934	35
934	23
934	22
934	31
935	27
935	34
935	35
935	21
936	40
936	35
936	28
936	36
937	35
937	31
938	35
938	22
939	40
939	35
940	35
940	90
940	83
941	35
941	28
941	22
942	35
943	25
943	35
944	35
944	36
945	40
945	35
946	17
946	35
946	53
947	35
948	35
949	35
950	35
950	29
951	35
952	35
953	35
954	35
955	35
955	92
955	78
956	34
956	35
956	15
957	35
958	35
959	36
959	30
960	36
960	8
960	15
960	20
960	30
961	36
962	36
963	41
963	36
963	14
964	40
964	36
964	38
965	35
965	36
965	78
965	39
966	36
967	36
967	22
968	36
969	36
970	36
971	36
972	33
972	36
972	6
972	51
972	20
972	21
973	43
973	36
973	13
973	14
974	1
974	36
974	80
974	84
974	21
975	35
975	36
975	5
976	25
976	36
976	37
977	36
978	36
979	36
980	35
980	36
981	33
981	36
981	29
981	31
982	36
983	36
983	10
983	13
983	15
983	25
984	36
984	21
985	36
986	33
986	34
986	36
986	39
986	15
987	36
988	36
989	36
990	36
991	36
992	33
992	37
993	37
994	37
995	28
995	37
996	37
997	37
998	37
999	32
999	27
999	37
999	23
1000	37
1000	70
1001	91
1001	95
1002	37
1002	23
1003	37
1004	40
1004	34
1004	35
1004	37
1005	21
1005	26
1005	37
1005	31
1006	29
1006	37
1007	37
1008	37
1008	22
1009	29
1009	37
1010	44
1010	37
1011	25
1011	37
1012	32
1012	37
1013	40
1013	17
1013	37
1013	33
1014	24
1014	40
1014	37
1015	37
1016	37
1017	37
1017	23
1018	33
1018	21
1018	38
1019	38
1020	34
1020	38
1021	3
1021	38
1022	38
1023	38
1024	38
1025	65
1025	93
1025	38
1026	38
1026	22
1027	21
1027	38
1028	38
1029	34
1029	12
1029	38
1030	37
1030	38
1030	22
1031	38
1032	38
1033	38
1034	38
1035	1
1035	38
1036	38
1037	34
1037	38
1037	14
1037	48
1037	29
1038	34
1038	38
1038	40
1038	13
1038	21
1038	29
1038	31
1039	38
1040	36
1040	38
1040	40
1040	30
1040	31
1041	32
1041	28
1041	21
1041	38
1042	16
1042	38
1043	38
1044	38
1045	38
1046	34
1046	39
1047	34
1047	39
1048	39
1049	39
1050	5
1050	28
1050	84
1050	39
1051	39
1052	33
1052	27
1052	39
1053	65
1053	39
1054	39
1055	36
1055	22
1055	39
1056	25
1056	36
1056	21
1056	39
1057	25
1057	39
1058	32
1058	26
1058	37
1058	39
1059	27
1059	39
1060	39
1061	25
1061	39
1062	75
1062	39
1063	34
1063	39
1063	22
1063	27
1063	31
1064	29
1064	39
1065	39
1066	33
1066	34
1066	37
1066	38
1066	39
1066	21
1066	31
1067	40
1067	37
1067	39
1068	39
1069	26
1069	39
1070	39
1071	39
1072	40
1073	40
1073	2
1074	40
1074	62
1075	40
1075	27
1076	40
1076	22
1077	40
1077	33
1077	71
1078	40
1078	34
1079	40
1079	88
1079	95
1080	40
1080	33
1080	62
1081	40
1082	40
1082	41
1083	40
1084	40
1084	49
1084	54
1085	40
1085	33
1086	40
1086	92
1087	40
1088	40
1088	22
1089	40
1089	39
1089	87
1090	40
1090	4
1090	6
1090	31
1091	40
1091	23
1092	40
1093	35
1093	36
1093	37
1093	40
1093	30
1094	40
1094	28
1094	23
1094	31
1095	40
1095	33
1095	27
1096	40
1096	82
1097	40
1097	22
1097	31
1098	40
1099	41
1100	41
1100	51
1101	41
1102	41
1103	48
1103	41
1104	41
1104	15
1105	41
1105	44
1106	41
1106	44
1107	41
1108	41
1108	78
1109	41
1109	51
1110	41
1110	42
1111	41
1111	69
1112	41
1113	41
1114	41
1114	57
1115	41
1115	51
1115	44
1116	8
1116	41
1117	41
1118	41
1118	45
1119	41
1120	41
1120	19
1120	15
1121	41
1121	2
1121	54
1121	49
1122	80
1122	41
1122	59
1123	41
1123	5
1124	41
1124	12
1125	42
1125	43
1126	42
1127	42
1127	14
1128	42
1128	21
1129	42
1130	42
1130	59
1130	44
1130	76
1131	35
1131	40
1131	42
1131	83
1131	22
1131	23
1132	42
1133	42
1134	42
1135	42
1135	69
1136	42
1136	2
1136	47
1137	42
1137	45
1137	47
1137	48
1137	54
1138	56
1138	42
1138	53
1139	42
1139	31
1139	7
1140	25
1140	42
1140	36
1140	5
1141	42
1142	64
1142	69
1142	42
1142	62
1142	63
1143	42
1143	20
1144	42
1144	70
1145	42
1146	42
1147	42
1147	83
1147	44
1148	42
1149	42
1150	42
1151	51
1151	43
1151	54
1152	59
1152	43
1153	43
1154	43
1155	43
1155	46
1156	83
1156	43
1157	43
1158	61
1158	75
1158	43
1158	13
1159	81
1159	43
1159	69
1160	48
1160	43
1161	43
1162	43
1163	43
1164	43
1165	48
1165	41
1165	43
1166	9
1166	43
1166	47
1166	48
1166	51
1167	43
1167	76
1168	59
1168	74
1168	43
1169	48
1169	43
1170	43
1171	43
1172	43
1172	70
1173	43
1175	33
1175	6
1175	43
1175	12
1175	48
1175	61
1176	73
1176	59
1176	43
1177	43
1177	55
1178	67
1178	43
1178	76
1178	61
1179	43
1180	72
1180	43
1181	1
1181	44
1182	41
1182	44
1183	44
1184	44
1185	57
1185	44
1186	42
1186	44
1186	60
1187	44
1187	54
1188	44
1189	59
1189	44
1190	44
1190	62
1191	44
1191	7
1192	48
1192	42
1192	44
1193	44
1193	52
1194	44
1195	44
1195	54
1196	44
1196	45
1196	52
1197	44
1198	59
1198	44
1199	44
1200	44
1200	23
1201	44
1202	44
1203	44
1204	67
1204	44
1205	44
1206	44
1207	45
1207	46
1208	58
1208	45
1209	45
1210	43
1210	45
1211	42
1211	43
1211	45
1212	45
1212	87
1213	42
1213	43
1213	50
1213	45
1214	45
1215	57
1215	45
1216	8
1216	52
1216	45
1217	51
1217	45
1218	58
1218	45
1219	88
1219	42
1219	45
1219	54
1220	64
1220	45
1221	56
1221	48
1221	53
1221	45
1222	45
1223	45
1224	45
1225	45
1226	45
1227	75
1227	76
1227	45
1228	45
1229	41
1229	45
1230	45
1231	45
1231	46
1232	51
1232	45
1232	46
1233	46
1234	54
1234	46
1235	48
1235	46
1235	47
1236	46
1237	46
1238	46
1238	22
1239	46
1240	46
1241	46
1242	46
1243	49
1243	46
1244	46
1244	55
1245	46
1246	46
1247	57
1247	46
1248	56
1248	49
1248	46
1249	46
1250	46
1251	46
1251	50
1251	54
1251	55
1251	57
1252	54
1252	46
1252	47
1253	48
1253	49
1253	52
1253	46
1254	45
1254	46
1255	46
1256	56
1256	49
1256	48
1256	46
1257	46
1258	47
1259	76
1259	47
1260	53
1260	47
1261	47
1262	47
1263	50
1263	53
1263	47
1264	5
1264	47
1265	47
1266	47
1267	49
1267	47
1268	47
1269	47
1270	57
1270	51
1270	45
1270	47
1271	65
1271	68
1271	62
1271	47
1272	48
1272	47
1273	47
1274	58
1274	47
1275	47
1276	47
1278	47
1279	56
1279	46
1279	47
1280	65
1280	66
1280	75
1280	47
1281	54
1281	47
1282	47
1283	70
1283	47
1284	47
1285	47
1287	48
1287	51
1288	48
1288	50
1288	51
1288	54
1289	1
1289	41
1289	42
1289	48
1289	80
1290	48
1290	41
1290	54
1291	48
1291	76
1291	69
1291	47
1292	48
1292	53
1293	48
1293	51
1294	48
1294	53
1294	46
1295	48
1295	36
1295	5
1296	48
1297	48
1298	48
1299	48
1299	9
1299	54
1300	48
1300	41
1300	44
1300	14
1301	48
1301	42
1301	52
1302	48
1302	58
1302	52
1303	48
1303	52
1303	5
1304	48
1304	3
1305	48
1305	6
1305	7
1306	48
1307	68
1307	69
1307	48
1307	51
1307	63
1308	48
1309	48
1309	54
1310	48
1311	48
1312	48
1313	48
1314	49
1315	49
1316	49
1317	49
1317	43
1317	44
1318	49
1319	49
1319	15
1320	48
1320	49
1321	49
1321	41
1322	49
1322	41
1323	49
1323	61
1323	5
1324	49
1325	49
1326	49
1327	48
1327	49
1327	54
1328	49
1328	42
1328	41
1329	49
1330	49
1331	49
1332	49
1333	49
1333	62
1334	49
1335	49
1336	48
1336	49
1336	58
1336	55
1337	34
1337	43
1337	44
1337	49
1337	85
1337	29
1338	49
1338	3
1338	44
1338	37
1339	49
1340	48
1340	49
1341	49
1342	49
1343	50
1343	45
1344	50
1345	50
1346	50
1347	17
1347	50
1347	47
1348	50
1349	50
1349	52
1350	57
1350	50
1350	53
1350	46
1351	50
1351	60
1352	50
1353	50
1354	48
1354	50
1354	43
1355	50
1355	43
1356	50
1357	65
1357	50
1357	67
1358	50
1359	50
1360	50
1361	57
1361	50
1361	52
1362	50
1362	11
1363	50
1364	50
1365	41
1365	50
1366	50
1367	50
1368	50
1368	76
1368	66
1369	50
1369	54
1370	50
1371	50
1371	59
1372	51
1372	44
1373	41
1373	51
1373	60
1374	48
1374	51
1374	54
1375	48
1375	51
1375	46
1376	51
1377	51
1377	46
1378	48
1378	51
1379	51
1379	44
1380	51
1381	51
1382	51
1383	51
1384	51
1385	51
1386	48
1386	51
1386	54
1387	48
1387	57
1387	58
1387	51
1388	51
1388	60
1389	41
1389	51
1389	54
1390	51
1390	53
1392	51
1393	9
1393	51
1394	37
1394	44
1394	46
1394	50
1394	51
1395	48
1395	51
1396	73
1396	51
1396	79
1397	49
1397	51
1398	51
1399	51
1399	69
1400	51
1401	52
1402	52
1402	44
1403	52
1404	1
1404	52
1405	82
1405	52
1406	52
1406	79
1407	11
1407	52
1408	80
1408	52
1409	52
1410	52
1411	52
1412	52
1413	52
1414	52
1415	52
1416	81
1416	52
1417	52
1417	69
1418	52
1419	52
1419	85
1420	52
1421	52
1422	52
1423	52
1423	53
1424	52
1424	5
1425	81
1425	52
1426	52
1427	52
1428	52
1429	52
1430	51
1430	52
1431	43
1431	53
1432	53
1432	46
1433	53
1434	53
1435	53
1436	49
1436	50
1436	53
1436	54
1436	57
1437	52
1437	53
1437	76
1438	53
1438	54
1439	53
1440	53
1441	53
1442	53
1443	53
1444	50
1444	51
1444	44
1444	53
1445	54
1445	57
1445	53
1445	46
1446	53
1446	62
1447	50
1447	58
1447	53
1447	47
1448	88
1448	53
1449	41
1449	51
1449	53
1449	46
1450	48
1450	58
1450	53
1451	53
1451	55
1452	42
1452	60
1452	53
1452	54
1453	53
1453	87
1454	56
1454	53
1455	53
1455	63
1456	53
1457	53
1458	53
1459	46
1459	54
1460	53
1460	54
1461	54
1462	54
1463	54
1464	43
1464	44
1464	47
1464	53
1464	54
1464	58
1465	69
1465	9
1465	78
1465	54
1465	55
1465	88
1466	1
1466	51
1466	54
1467	65
1467	59
1467	54
1468	54
1469	93
1469	54
1470	54
1471	54
1472	54
1473	19
1473	54
1474	54
1475	53
1475	54
1476	54
1477	54
1478	45
1478	54
1479	54
1479	55
1480	41
1480	54
1481	54
1482	54
1483	54
1484	54
1485	53
1485	54
1486	42
1486	54
1487	54
1488	62
1488	54
1489	54
1490	54
1491	55
1492	55
1493	48
1493	49
1493	55
1494	55
1495	55
1496	55
1497	56
1497	58
1497	55
1498	55
1499	55
1500	28
1500	55
1501	45
1501	55
1502	11
1502	55
1503	55
1504	55
1505	55
1506	55
1507	55
1508	55
1509	55
1510	55
1511	55
1512	46
1512	55
1513	55
1514	46
1514	55
1515	55
1516	55
1517	57
1517	55
1518	49
1518	55
1519	55
1520	17
1520	55
1521	12
1521	55
1522	67
1522	55
1523	46
1523	55
1524	55
1525	55
1526	55
1527	56
1528	56
1528	51
1529	56
1530	56
1531	56
1531	43
1532	56
1532	49
1532	48
1533	56
1533	49
1534	56
1534	46
1535	56
1535	54
1536	56
1537	56
1537	52
1538	56
1538	41
1538	50
1539	56
1540	56
1541	56
1542	56
1543	56
1544	56
1544	41
1545	56
1545	41
1545	51
1546	56
1547	56
1547	58
1548	56
1548	55
1549	56
1550	56
1551	56
1551	46
1552	56
1552	46
1553	56
1554	56
1555	57
1556	57
1556	52
1557	57
1558	57
1559	57
1560	57
1561	57
1562	57
1562	44
1562	9
1563	48
1563	57
1563	54
1564	57
1565	57
1565	55
1566	57
1567	57
1568	57
1569	57
1570	64
1570	57
1570	66
1571	57
1572	57
1572	44
1572	45
1573	57
1574	57
1576	57
1576	11
1577	57
1578	57
1579	57
1579	45
1580	57
1580	60
1581	48
1581	57
1582	48
1582	57
1583	58
1583	44
1584	58
1585	58
1586	58
1587	58
1588	58
1589	58
1589	47
1590	58
1590	47
1591	49
1591	58
1592	58
1593	58
1594	58
1595	58
1596	58
1596	54
1597	48
1597	58
1598	58
1599	8
1599	45
1599	15
1599	57
1599	58
1600	58
1601	58
1602	58
1603	58
1604	58
1605	58
1606	49
1606	58
1607	58
1608	58
1608	53
1609	58
1610	41
1610	58
1611	58
1612	58
1613	58
1614	59
1614	85
1615	59
1616	59
1616	21
1617	83
1617	59
1618	41
1618	59
1618	23
1619	59
1620	48
1620	59
1620	77
1620	22
1621	43
1621	59
1622	59
1623	59
1624	59
1625	59
1627	26
1627	59
1627	78
1628	16
1628	59
1629	59
1630	59
1631	59
1632	48
1632	59
1632	69
1632	21
1633	59
1633	78
1634	59
1635	33
1635	59
1635	28
1636	59
1636	62
1637	59
1637	69
1638	59
1639	59
1640	60
1641	60
1641	44
1642	60
1643	60
1644	17
1644	59
1644	60
1645	60
1645	23
1646	60
1647	60
1648	40
1648	60
1648	20
1649	60
1649	86
1650	60
1651	60
1652	60
1652	70
1653	60
1654	60
1655	1
1655	60
1655	20
1656	60
1657	80
1657	60
1657	6
1657	47
1658	60
1659	60
1660	60
1661	60
1662	60
1663	60
1664	60
1664	47
1665	73
1665	2
1665	60
1666	2
1666	60
1667	60
1668	60
1669	5
1669	76
1669	61
1669	25
1669	29
1670	27
1670	61
1671	61
1672	4
1672	61
1673	49
1673	61
1674	61
1675	26
1675	82
1675	61
1676	80
1676	84
1676	61
1677	61
1678	61
1679	48
1679	61
1680	61
1681	61
1682	33
1682	34
1682	67
1682	77
1682	23
1682	60
1682	61
1683	41
1683	15
1683	50
1683	20
1683	61
1684	80
1684	59
1684	61
1684	70
1685	61
1685	71
1686	68
1686	61
1687	2
1687	61
1687	85
1687	94
1689	61
1689	71
1690	61
1691	61
1691	71
1692	61
1693	61
1694	61
1695	61
1696	61
1697	65
1697	66
1697	9
1697	11
1697	75
1697	13
1697	61
1698	65
1698	69
1698	61
1698	62
1699	61
1700	61
1700	14
1700	31
1701	61
1702	61
1703	62
1704	59
1704	62
1704	71
1705	62
1706	62
1707	20
1707	61
1707	62
1708	3
1708	45
1708	62
1709	2
1709	18
1709	83
1709	20
1709	62
1710	26
1710	62
1711	69
1711	62
1712	74
1712	62
1713	69
1713	6
1713	14
1713	83
1713	62
1714	7
1714	71
1714	75
1714	83
1714	84
1714	61
1714	62
1715	41
1715	62
1716	26
1716	62
1717	62
1718	62
1718	95
1719	62
1720	2
1720	62
1721	65
1721	72
1721	11
1721	17
1721	62
1722	62
1723	62
1724	62
1725	62
1726	62
1727	2
1727	60
1727	63
1728	60
1728	63
1729	63
1730	63
1731	63
1732	21
1732	93
1732	62
1732	63
1733	73
1733	25
1733	26
1733	63
1734	48
1734	59
1734	63
1735	63
1736	70
1736	63
1737	63
1738	63
1739	69
1739	63
1740	33
1740	21
1740	13
1740	63
1741	72
1741	4
1741	15
1741	63
1742	14
1742	63
1743	63
1744	59
1744	63
1745	63
1746	63
1747	4
1747	75
1747	76
1747	61
1747	63
1748	2
1748	3
1748	9
1748	11
1748	63
1749	63
1750	42
1750	59
1750	63
1750	79
1751	63
1752	63
1753	63
1754	64
1755	64
1755	6
1756	64
1757	64
1758	64
1758	3
1759	64
1760	64
1761	64
1761	69
1762	64
1762	62
1763	64
1764	64
1765	64
1765	67
1766	64
1767	64
1768	64
1768	9
1768	34
1769	64
1769	66
1769	60
1770	64
1771	64
1771	62
1771	6
1772	64
1772	3
1772	6
1773	64
1773	74
1774	64
1775	64
1776	64
1777	64
1777	20
1778	64
1779	64
1780	64
1781	64
1782	64
1782	20
1783	64
1784	65
1784	70
1784	71
1785	65
1785	59
1785	6
1786	65
1787	65
1787	41
1787	47
1787	52
1787	63
1788	65
1789	65
1790	65
1790	62
1791	65
1792	65
1793	65
1794	65
1795	65
1796	65
1797	65
1798	65
1799	65
1800	64
1800	65
1800	7
1800	76
1800	61
1801	72
1801	65
1801	69
1801	46
1802	65
1802	69
1802	6
1802	79
1803	65
1804	65
1804	67
1804	61
1805	62
1805	65
1805	78
1805	15
1806	65
1807	65
1808	65
1809	65
1809	66
1809	76
1809	69
1810	65
1811	65
1811	60
1812	65
1812	71
1813	48
1813	65
1814	72
1814	65
1814	29
1815	65
1816	65
1817	66
1818	66
1819	66
1820	66
1820	67
1820	4
1821	64
1821	66
1821	67
1822	66
1823	65
1823	66
1823	7
1823	61
1823	31
1824	66
1824	67
1825	66
1825	62
1826	48
1826	66
1827	73
1827	66
1828	66
1829	66
1830	66
1831	66
1832	64
1832	66
1832	69
1832	76
1832	26
1832	63
1833	17
1833	66
1833	84
1833	45
1834	65
1834	66
1835	66
1835	75
1836	66
1837	10
1837	60
1837	66
1837	62
1838	73
1838	66
1839	66
1840	64
1840	66
1840	72
1840	45
1841	66
1841	62
1842	66
1842	69
1842	62
1843	72
1843	66
1844	72
1844	9
1844	66
1845	66
1845	69
1846	66
1847	66
1848	66
1849	72
1849	67
1849	68
1849	71
1850	33
1850	2
1850	67
1850	9
1850	83
1850	29
1851	67
1851	63
1852	67
1853	67
1854	67
1854	68
1854	75
1854	76
1854	60
1855	65
1855	67
1855	60
1855	6
1856	67
1857	40
1857	67
1857	5
1858	67
1859	67
1860	67
1861	19
1861	65
1861	67
1861	60
1862	64
1862	67
1862	71
1863	67
1863	70
1864	72
1864	67
1864	45
1865	67
1866	67
1867	67
1867	69
1868	67
1869	67
1870	67
1871	67
1871	69
1871	70
1872	67
1872	76
1873	67
1873	84
1874	67
1875	66
1875	67
1875	77
1875	94
1876	67
1877	67
1878	67
1879	67
1880	66
1880	68
1881	68
1882	68
1883	68
1883	63
1884	68
1885	68
1886	68
1887	16
1887	1
1887	68
1888	68
1888	62
1889	68
1890	68
1891	68
1892	68
1893	68
1894	75
1894	68
1894	94
1895	68
1895	62
1896	94
1896	10
1896	68
1896	78
1897	68
1897	62
1898	68
1899	68
1899	60
1900	68
1901	68
1902	68
1902	92
1903	68
1904	68
1905	68
1906	68
1906	70
1907	68
1908	68
1909	68
1910	68
1911	68
1912	74
1912	61
1912	12
1912	69
1913	68
1913	69
1914	3
1914	67
1914	69
1914	74
1914	61
1915	69
1916	69
1917	69
1917	79
1918	67
1918	69
1919	66
1919	61
1919	69
1920	51
1920	69
1920	70
1921	69
1922	69
1923	21
1923	69
1924	69
1925	67
1925	5
1925	69
1925	8
1925	87
1926	69
1926	71
1927	73
1927	69
1928	20
1928	69
1929	69
1930	69
1931	51
1931	12
1931	69
1932	69
1932	61
1933	69
1934	90
1934	67
1934	69
1935	69
1936	69
1937	76
1937	69
1938	69
1939	67
1939	59
1939	69
1940	69
1941	69
1942	5
1942	70
1943	70
1944	70
1945	70
1946	60
1946	13
1946	70
1946	63
1947	70
1948	70
1949	70
1950	70
1951	70
1952	70
1953	70
1954	88
1954	94
1954	70
1955	46
1955	70
1956	49
1956	70
1957	70
1958	70
1959	70
1960	69
1960	70
1961	70
1962	70
1963	70
1964	70
1964	10
1964	13
1964	14
1964	47
1965	70
1966	72
1966	70
1967	70
1968	62
1968	71
1969	71
1970	84
1970	70
1970	71
1971	71
1972	71
1973	66
1973	68
1973	71
1974	71
1975	90
1975	67
1975	71
1976	70
1976	71
1977	52
1977	76
1977	71
1978	64
1978	75
1978	71
1979	71
1980	71
1981	71
1982	33
1982	2
1982	71
1982	46
1982	25
1983	76
1983	71
1984	71
1985	1
1985	71
1986	62
1986	71
1987	71
1988	71
1989	71
1990	74
1990	28
1990	62
1990	71
1991	71
1992	71
1993	71
1994	74
1994	68
1994	69
1994	71
1995	71
1996	72
1996	74
1997	72
1998	72
1999	72
1999	74
2000	72
2000	68
2000	69
2001	72
2002	72
2002	68
2002	63
2003	72
2004	72
2005	72
2006	72
2007	72
2008	72
2009	72
2010	72
2011	72
2012	72
2012	69
2013	64
2013	72
2013	75
2013	60
2013	63
2014	72
2014	66
2015	72
2015	74
2016	72
2017	72
2018	72
2018	74
2019	72
2020	72
2021	72
2022	72
2022	61
2023	72
2024	72
2025	72
2026	72
2027	33
2027	72
2027	73
2027	40
2027	63
2028	73
2028	71
2029	73
2030	73
2030	21
2030	30
2031	73
2032	73
2032	19
2033	73
2033	43
2034	73
2035	73
2036	73
2037	73
2038	73
2039	73
2040	48
2040	73
2040	9
2041	73
2041	31
2042	73
2043	73
2043	67
2044	73
2045	73
2045	59
2046	73
2047	73
2048	73
2049	73
2050	73
2050	69
2050	53
2050	47
2051	73
2052	73
2053	73
2054	73
2055	74
2055	62
2056	74
2057	74
2058	74
2059	74
2059	83
2059	71
2060	65
2060	74
2060	68
2061	74
2062	8
2062	74
2062	85
2062	59
2062	60
2062	63
2063	74
2064	74
2064	59
2065	74
2066	74
2067	74
2067	77
2068	74
2069	88
2069	74
2069	71
2070	74
2071	74
2072	74
2073	74
2074	64
2074	74
2075	74
2076	74
2076	62
2077	74
2078	74
2079	17
2079	74
2079	3
2079	61
2080	74
2081	74
2081	62
2082	74
2082	68
2083	74
2084	74
2084	59
2085	74
2085	92
2086	74
2090	74
2091	74
2092	75
2093	66
2093	75
2094	75
2095	75
2095	60
2095	71
2096	73
2096	75
2097	75
2098	75
2099	59
2099	75
2100	75
2101	75
2101	69
2102	75
2102	28
2103	75
2104	75
2105	75
2106	75
2106	68
2107	17
2107	75
2108	75
2109	75
2110	75
2111	75
2112	75
2113	75
2114	75
2115	75
2116	66
2116	35
2116	75
2116	50
2116	60
2117	75
2118	75
2119	75
2120	35
2120	76
2120	60
2120	23
2121	76
2122	76
2123	88
2123	86
2123	76
2123	78
2124	46
2124	76
2124	70
2124	68
2125	67
2125	76
2125	70
2126	75
2126	76
2127	76
2128	76
2129	67
2129	76
2129	29
2130	76
2131	76
2131	61
2132	76
2133	76
2134	76
2135	76
2136	76
2137	76
2138	76
2138	62
2139	76
2140	76
2141	64
2141	76
2142	76
2143	75
2143	76
2143	69
2144	65
2144	76
2144	70
2144	71
2145	59
2145	51
2145	76
2146	76
2147	76
2148	76
2149	76
2150	76
2151	41
2151	77
2151	47
2152	77
2153	38
2153	44
2153	77
2153	21
2153	88
2154	88
2154	82
2154	85
2154	77
2155	82
2155	77
2156	41
2156	51
2156	77
2156	63
2157	92
2157	77
2157	79
2158	58
2158	77
2159	77
2160	77
2160	14
2160	85
2160	86
2160	92
2161	2
2161	77
2161	14
2161	48
2161	83
2162	42
2162	85
2162	77
2163	94
2163	77
2163	78
2163	87
2164	89
2164	91
2164	77
2165	77
2166	90
2166	92
2166	77
2166	94
2167	96
2167	83
2167	77
2167	94
2168	96
2168	77
2169	83
2169	77
2170	77
2170	94
2171	96
2171	61
2171	77
2172	81
2172	77
2172	17
2172	49
2173	82
2173	61
2173	34
2173	77
2174	77
2175	77
2175	47
2176	77
2177	89
2177	91
2177	78
2177	87
2178	78
2179	78
2179	87
2180	83
2180	77
2180	78
2181	78
2181	79
2181	80
2181	83
2181	94
2182	94
2182	78
2183	90
2183	78
2184	92
2184	78
2184	95
2185	78
2185	31
2186	86
2186	78
2187	37
2187	78
2187	22
2188	78
2189	27
2189	78
2190	10
2190	78
2191	8
2191	73
2191	78
2191	25
2191	61
2192	78
2192	14
2193	9
2193	78
2193	6
2194	6
2194	77
2194	14
2194	78
2194	13
2194	83
2195	83
2195	77
2195	78
2196	78
2196	84
2196	88
2196	90
2196	91
2197	78
2198	85
2198	78
2199	78
2200	90
2200	78
2201	80
2201	93
2201	78
2202	16
2202	83
2202	79
2203	79
2204	79
2205	79
2206	79
2207	83
2207	79
2208	6
2208	77
2208	79
2208	80
2208	84
2208	87
2208	93
2209	6
2209	79
2209	83
2209	86
2209	88
2210	79
2211	2
2211	61
2211	79
2212	81
2212	54
2212	79
2213	77
2213	79
2213	85
2213	86
2213	91
2214	90
2214	79
2215	42
2215	79
2216	79
2217	79
2218	79
2219	79
2220	79
2221	60
2221	85
2221	6
2221	79
2222	96
2222	85
2222	79
2223	79
2224	44
2224	79
2224	87
2225	79
2226	96
2226	85
2226	94
2226	79
2227	90
2227	91
2227	79
2228	79
2229	79
2230	8
2230	44
2230	13
2230	79
2230	19
2231	88
2231	17
2231	79
2232	88
2232	79
2233	85
2233	79
2234	80
2234	88
2235	80
2236	96
2236	80
2236	77
2237	80
2237	10
2237	4
2238	80
2238	86
2239	80
2239	81
2239	88
2239	94
2240	80
2240	90
2241	80
2241	85
2241	62
2242	80
2243	80
2243	50
2243	6
2244	80
2245	80
2246	80
2247	80
2248	80
2248	85
2249	80
2249	36
2249	5
2249	7
2250	80
2251	80
2251	79
2252	80
2252	65
2252	60
2253	80
2254	80
2255	42
2255	78
2255	80
2255	50
2255	61
2256	80
2256	84
2257	80
2257	43
2257	59
2257	71
2258	80
2258	51
2258	84
2259	80
2259	59
2259	63
2260	80
2261	80
2262	80
2263	80
2264	81
2264	83
2264	94
2265	81
2266	81
2267	81
2268	81
2268	82
2268	84
2268	86
2269	81
2269	91
2270	81
2270	85
2271	81
2271	92
2272	81
2272	82
2272	90
2272	94
2272	95
2273	81
2274	81
2275	81
2275	26
2275	21
2276	81
2276	79
2277	81
2278	81
2278	3
2278	79
2279	81
2280	81
2280	77
2281	81
2281	85
2281	86
2282	81
2283	81
2284	81
2285	81
2285	94
2285	79
2286	81
2286	77
2287	80
2287	81
2287	79
2288	81
2288	70
2289	65
2289	81
2290	81
2291	81
2292	81
2292	21
2293	82
2293	94
2294	82
2295	82
2296	82
2297	94
2297	82
2297	78
2298	82
2298	21
2299	82
2299	83
2299	85
2300	82
2300	61
2301	82
2302	82
2303	43
2303	80
2303	82
2303	83
2303	88
2303	91
2304	61
2304	2
2304	3
2304	82
2305	82
2305	22
2306	82
2307	82
2308	82
2309	82
2310	82
2310	83
2310	21
2310	6
2311	77
2311	82
2311	84
2311	91
2311	94
2312	82
2313	82
2313	2
2313	61
2314	73
2314	25
2314	82
2315	80
2315	82
2315	88
2315	96
2316	82
2317	41
2317	82
2318	65
2318	82
2318	90
2320	82
2320	90
2320	95
2321	82
2321	36
2322	82
2323	82
2324	82
2324	90
2325	82
2325	69
2326	82
2327	7
2327	78
2327	79
2327	15
2327	14
2327	83
2327	84
2327	88
2327	90
2328	83
2329	83
2330	48
2330	41
2330	83
2331	83
2331	84
2331	79
2332	83
2333	43
2333	83
2333	68
2334	83
2334	63
2335	83
2336	83
2337	83
2338	83
2339	80
2339	59
2339	83
2339	94
2340	83
2340	85
2340	79
2341	80
2341	83
2342	83
2343	36
2343	5
2343	44
2343	83
2343	54
2343	28
2344	83
2344	70
2344	47
2345	75
2345	83
2346	83
2346	94
2347	80
2347	83
2348	83
2349	88
2349	83
2349	60
2349	85
2350	88
2350	91
2350	83
2351	83
2351	36
2352	81
2352	83
2352	85
2353	84
2353	14
2353	23
2354	84
2354	94
2355	84
2356	96
2356	2
2356	36
2356	5
2356	84
2356	87
2356	28
2357	77
2357	84
2357	53
2357	79
2358	84
2359	48
2359	84
2359	93
2359	52
2360	84
2361	84
2361	94
2362	84
2363	84
2364	84
2365	84
2366	88
2366	82
2366	84
2367	80
2367	84
2367	86
2367	87
2367	88
2368	88
2368	84
2369	90
2369	84
2369	82
2369	78
2370	59
2370	84
2370	85
2371	80
2371	84
2372	84
2373	83
2373	84
2374	59
2374	84
2375	73
2375	74
2375	84
2376	13
2376	80
2376	84
2376	90
2376	59
2377	7
2377	77
2377	79
2377	83
2377	84
2378	96
2378	84
2378	79
2379	84
2380	84
2380	85
2380	79
2381	59
2381	85
2381	63
2382	85
2383	7
2383	85
2383	5
2383	15
2384	33
2384	83
2384	59
2384	85
2385	37
2385	85
2385	22
2385	23
2385	29
2386	9
2386	85
2386	6
2387	21
2387	26
2387	85
2387	15
2388	25
2388	85
2389	60
2389	85
2390	85
2391	90
2391	85
2392	8
2392	12
2392	85
2392	6
2393	21
2393	85
2393	6
2393	23
2394	85
2395	64
2395	60
2395	85
2396	33
2396	85
2397	96
2397	85
2398	43
2398	84
2398	85
2398	22
2399	48
2399	85
2399	6
2400	25
2400	85
2401	83
2401	85
2401	6
2401	7
2402	85
2402	63
2403	91
2403	84
2403	85
2404	85
2405	85
2406	85
2407	88
2407	85
2407	86
2408	88
2408	86
2409	86
2410	84
2410	77
2410	86
2411	60
2411	37
2411	86
2412	81
2412	86
2412	87
2413	86
2414	94
2414	91
2414	86
2415	38
2415	35
2415	86
2416	86
2416	95
2418	4
2418	77
2418	86
2418	47
2419	86
2420	65
2420	90
2420	86
2420	79
2421	17
2421	13
2421	86
2422	51
2422	86
2423	86
2424	94
2424	86
2425	90
2425	5
2425	86
2426	19
2426	77
2426	86
2426	6
2427	86
2428	86
2429	78
2429	87
2429	86
2429	79
2430	83
2430	21
2430	86
2430	88
2430	26
2431	20
2431	86
2432	76
2432	77
2432	86
2432	92
2433	78
2433	44
2433	86
2434	86
2435	72
2435	73
2435	86
2436	86
2437	86
2438	86
2439	1
2439	77
2439	86
2439	87
2439	89
2440	87
2441	93
2441	86
2441	87
2442	87
2443	87
2444	87
2445	87
2446	62
2446	87
2447	74
2447	68
2447	61
2447	87
2448	87
2449	87
2450	87
2451	73
2451	65
2451	87
2452	87
2453	87
2454	87
2455	87
2456	10
2456	87
2457	24
2457	87
2458	87
2459	87
2460	87
2461	87
2462	2
2462	77
2462	14
2462	21
2462	87
2462	61
2463	63
2463	4
2463	61
2463	87
2464	3
2464	7
2464	87
2465	87
2466	87
2467	42
2467	87
2468	87
2469	88
2469	80
2470	88
2470	7
2471	88
2471	96
2472	88
2472	83
2472	94
2473	88
2473	81
2473	92
2474	88
2474	35
2474	27
2474	45
2475	88
2476	88
2476	80
2476	94
2477	88
2477	2
2478	88
2479	88
2480	88
2481	88
2481	82
2481	84
2482	88
2482	53
2483	88
2483	61
2483	79
2484	88
2485	88
2485	85
2486	88
2486	67
2486	61
2486	63
2487	88
2488	88
2489	88
2489	85
2490	88
2491	88
2492	88
2493	96
2493	65
2493	1
2493	5
2493	77
2493	85
2493	88
2493	61
2494	88
2495	88
2495	17
2495	20
2495	62
2496	88
2496	77
2496	94
2497	88
2497	78
2498	88
2498	61
2499	80
2499	88
2500	88
2501	88
2502	88
2503	1
2503	7
2503	41
2503	78
2503	82
2503	85
2503	21
2503	89
2503	25
2504	89
2504	91
2504	93
2504	95
2505	89
2505	63
2506	89
2507	89
2507	34
2507	25
2507	1
2508	89
2508	51
2508	46
2508	43
2509	88
2509	89
2509	91
2509	80
2510	89
2510	86
2511	89
2512	89
2512	91
2512	79
2513	89
2514	89
2515	89
2515	21
2516	89
2517	89
2517	83
2518	89
2519	89
2520	89
2520	21
2521	89
2521	13
2521	15
2522	89
2522	62
2523	89
2524	65
2524	89
2524	69
2525	89
2525	46
2525	49
2526	89
2526	5
2526	38
2527	89
2527	22
2528	89
2529	89
2530	89
2531	89
2532	76
2532	84
2532	89
2532	59
2532	63
2533	33
2533	16
2533	84
2533	85
2533	89
2533	94
2534	89
2534	93
2535	89
2535	27
2536	89
2537	89
2538	89
2538	26
2539	89
2540	90
2540	82
2541	90
2542	90
2543	90
2543	82
2544	77
2544	82
2544	84
2544	87
2544	90
2545	57
2545	90
2546	90
2547	90
2547	63
2548	65
2548	90
2549	2
2549	90
2549	11
2550	90
2551	90
2552	90
2552	84
2553	90
2553	60
2554	90
2555	90
2556	90
2557	90
2558	90
2559	80
2559	90
2560	90
2560	45
2561	90
2561	59
2562	90
2563	90
2563	63
2564	90
2565	90
2566	90
2567	88
2567	90
2568	90
2569	90
2570	90
2570	52
2570	62
2571	90
2572	90
2572	69
2574	90
2575	94
2575	91
2575	78
2576	91
2577	91
2578	91
2579	91
2580	91
2580	79
2581	21
2581	91
2581	84
2581	13
2582	78
2582	91
2582	93
2582	94
2583	91
2583	77
2584	91
2585	91
2586	81
2586	91
2587	91
2587	92
2587	93
2588	91
2588	94
2589	91
2589	87
2589	31
2590	91
2591	91
2592	91
2592	86
2592	79
2593	91
2593	78
2594	91
2594	93
2595	91
2595	79
2596	91
2597	88
2597	91
2597	78
2598	91
2599	79
2599	88
2599	90
2599	91
2599	93
2599	94
2600	89
2600	91
2601	91
2602	90
2602	92
2603	92
2604	92
2605	92
2606	92
2607	92
2607	93
2608	92
2608	79
2609	88
2609	80
2609	92
2610	92
2611	92
2612	92
2613	92
2614	92
2615	92
2616	88
2616	75
2616	92
2617	92
2618	92
2618	5
2619	92
2620	92
2621	92
2622	92
2623	92
2624	96
2624	90
2624	92
2625	92
2626	92
2626	93
2627	92
2627	79
2628	92
2629	92
2630	88
2630	92
2630	71
2631	92
2632	82
2632	83
2632	90
2632	92
2632	94
2633	92
2634	92
2635	92
2636	89
2636	92
2636	93
2637	41
2637	93
2638	93
2639	64
2639	93
2639	7
2640	93
2641	89
2641	77
2641	93
2642	93
2643	93
2644	93
2645	93
2646	93
2647	72
2647	93
2648	93
2649	93
2650	93
2651	80
2651	93
2652	65
2652	93
2653	93
2655	93
2656	41
2656	81
2656	25
2656	92
2656	93
2657	43
2657	44
2657	84
2657	85
2657	90
2657	93
2658	81
2658	93
2659	93
2659	23
2660	93
2661	93
2662	93
2663	93
2664	93
2665	93
2666	83
2666	93
2667	93
2668	93
2669	90
2669	91
2669	94
2669	87
2670	84
2670	93
2670	94
2671	85
2671	94
2672	94
2673	80
2673	62
2673	85
2673	94
2674	86
2674	94
2675	94
2675	95
2676	76
2676	94
2677	79
2677	87
2677	88
2677	92
2677	93
2677	94
2678	94
2679	65
2679	94
2680	94
2680	86
2681	94
2682	94
2683	90
2683	93
2683	94
2684	94
2684	79
2685	78
2685	79
2685	91
2685	92
2685	94
2686	94
2686	79
2687	84
2687	93
2687	94
2687	95
2688	84
2688	94
2689	94
2690	94
2690	6
2691	77
2691	94
2691	95
2692	94
2693	94
2694	94
2695	94
2696	88
2696	84
2696	94
2697	85
2697	86
2697	88
2697	60
2697	94
2698	83
2698	94
2699	96
2699	93
2699	85
2699	94
2700	95
2701	8
2701	95
2702	68
2702	10
2702	77
2702	88
2702	92
2702	95
2703	95
2704	77
2704	95
2705	88
2705	95
2706	45
2706	95
2707	95
2708	95
2709	95
2710	95
2711	88
2711	95
2713	91
2713	84
2713	77
2713	95
2714	95
2715	90
2715	87
2715	95
2716	80
2716	92
2716	95
2717	96
2717	78
2717	95
2718	40
2718	30
2718	95
2719	95
2720	88
2720	95
2721	95
2722	95
2723	91
2723	77
2723	95
2724	95
2725	96
2725	91
2725	77
2725	95
2726	95
2727	95
2728	95
2729	96
2729	95
2730	96
2730	95
2731	52
2731	95
2732	95
2734	95
2735	96
2736	96
2736	87
2737	96
2738	96
2738	77
2738	86
2739	96
2739	49
2739	77
2740	96
2740	78
2740	88
2740	86
2741	96
2741	88
2742	96
2743	96
2743	91
2743	95
2744	96
2744	77
2745	96
2745	25
2746	96
2747	96
2748	96
2749	96
2749	90
2749	83
2749	92
2750	96
2750	70
2750	82
2750	94
2751	96
2751	77
2752	96
2753	96
2753	77
2753	79
2754	96
2754	81
2755	96
2755	79
2755	85
2755	89
2755	90
2755	93
2756	96
2756	82
2756	84
2757	96
2758	96
2758	81
2759	96
2759	84
2760	96
2761	96
2761	85
2762	96
2762	78
2762	79
2762	85
2762	91
2763	96
2763	35
2763	77
2763	82
2763	21
2763	91
2763	60
2764	96
2764	57
2765	96
2765	80
2766	96
2766	14
\.


--
-- Data for Name: players_to_trophies; Type: TABLE DATA; Schema: public; Owner: emil
--

COPY public.players_to_trophies (player_id, trophy_id) FROM stdin;
1	1
1	4
1	7
1	8
1	9
2	8
2	1
2	9
2	7
3	7
4	8
4	9
5	8
5	1
5	9
5	7
6	8
6	1
6	9
6	7
7	8
7	1
7	9
7	7
8	8
8	9
9	8
9	1
9	9
9	7
10	8
10	9
11	8
11	9
12	8
12	9
13	9
14	9
14	4
14	6
15	9
15	13
16	8
16	1
16	9
16	7
17	9
17	12
18	8
18	9
18	7
19	8
19	9
20	8
20	1
20	9
20	7
21	8
21	9
22	5
22	15
23	9
24	8
24	9
25	9
26	17
26	14
26	15
27	5
29	8
30	8
30	9
30	7
35	8
39	1
39	2
39	5
39	15
40	17
40	2
41	1
42	17
42	13
42	5
45	8
45	9
45	7
47	8
47	9
47	4
47	7
48	1
49	8
50	8
55	17
57	9
57	7
60	7
66	4
71	8
71	1
71	2
72	9
76	9
77	9
78	9
79	9
80	9
81	9
82	9
83	16
83	9
84	9
85	9
86	9
87	9
88	9
88	10
89	9
89	1
90	9
91	9
92	9
93	9
94	8
94	9
95	9
95	14
96	9
97	9
98	9
99	9
99	13
99	17
100	8
100	9
101	9
102	9
104	9
105	8
105	1
105	9
105	7
106	8
106	1
106	7
107	1
107	4
107	7
107	8
107	9
108	8
108	1
108	9
108	7
109	1
109	2
109	7
109	8
109	9
110	8
110	1
110	13
110	7
111	8
111	1
111	9
111	7
112	7
113	13
113	7
114	8
114	1
114	7
119	1
119	7
119	8
119	9
119	13
120	1
120	7
120	8
120	9
120	12
120	13
121	16
121	1
121	2
121	7
122	1
122	7
122	8
122	9
122	10
123	1
123	5
123	7
123	8
123	9
124	7
126	8
126	1
126	7
128	8
128	1
128	7
129	8
129	1
129	13
129	7
130	8
130	1
130	9
130	7
132	7
133	8
133	1
133	7
139	2
140	9
140	7
141	8
141	2
142	1
142	2
143	16
143	17
143	5
144	8
151	8
151	1
151	9
151	7
153	4
153	6
154	7
156	10
156	11
156	13
158	9
158	13
164	16
167	8
167	4
167	6
168	16
168	17
168	10
168	11
174	2
178	8
178	2
180	8
181	1
181	10
181	11
181	16
181	17
189	8
189	9
189	2
192	8
194	8
200	16
200	17
206	8
207	8
209	2
209	4
209	7
209	8
209	9
211	16
211	1
211	17
213	8
214	8
224	2
231	8
231	1
231	9
231	7
240	8
240	1
240	9
240	7
246	16
246	1
246	2
251	16
259	13
280	7
294	8
301	9
301	2
305	2
307	1
307	12
307	13
308	16
312	2
312	13
313	1
313	7
314	3
314	11
325	8
328	8
328	7
331	2
331	7
331	8
331	9
331	14
339	3
339	10
339	11
349	2
354	8
354	1
354	9
354	7
355	8
355	15
356	8
357	8
357	1
357	9
357	7
358	8
358	9
359	8
359	9
360	8
360	9
360	2
361	8
361	9
362	12
362	14
362	15
363	12
364	8
364	9
364	4
364	6
367	8
367	9
367	14
368	1
368	4
368	8
368	9
368	16
368	17
369	8
369	9
370	8
370	1
371	10
371	11
372	8
372	9
373	8
375	1
375	12
375	13
376	8
377	8
378	8
378	9
378	4
384	9
385	2
387	4
387	6
392	15
394	8
395	14
395	15
397	3
400	1
400	13
401	9
401	7
402	4
403	15
406	12
410	8
422	17
422	10
422	11
423	16
423	17
428	9
428	7
433	17
433	11
440	8
441	16
441	10
441	11
441	6
444	8
444	1
444	2
444	5
447	8
447	9
449	16
453	17
453	4
453	6
454	17
454	10
454	11
455	4
470	8
470	9
470	7
471	7
475	8
475	9
475	2
485	8
485	1
485	7
497	9
497	7
498	8
498	9
501	8
503	9
504	8
507	8
508	8
513	8
515	10
518	10
520	8
520	7
521	10
521	11
523	14
540	9
544	1
544	7
558	8
558	14
558	15
559	16
559	1
559	17
560	16
560	17
562	1
562	2
562	7
562	8
562	9
562	16
563	16
563	2
564	16
564	17
565	16
565	8
565	9
565	7
566	16
567	16
570	13
570	5
571	16
571	17
572	16
572	17
572	5
573	16
574	16
575	16
576	5
578	16
578	1
578	12
578	13
579	16
580	5
580	7
580	9
580	16
580	17
581	16
581	17
583	16
583	5
584	1
584	2
584	7
584	8
584	9
584	16
584	17
585	16
585	1
585	17
586	1
586	12
586	13
586	16
586	17
587	1
587	2
587	8
587	16
587	17
588	16
588	1
588	5
588	17
589	16
589	1
589	17
590	16
590	1
590	17
591	16
591	1
591	17
592	16
592	1
593	16
593	1
593	4
593	17
595	16
595	1
595	17
596	16
596	1
596	17
596	8
597	16
597	1
597	17
598	16
598	1
598	17
599	16
599	1
599	11
599	17
600	16
600	1
600	13
601	10
601	11
601	6
602	1
602	7
602	9
602	14
602	16
603	16
603	1
603	17
604	16
604	1
604	17
605	16
605	1
607	16
607	2
608	2
608	4
610	13
611	1
611	2
611	7
611	8
611	9
612	16
612	2
613	16
613	17
614	10
615	16
615	1
616	17
616	5
618	4
618	6
621	16
621	17
621	2
622	4
622	6
623	2
629	17
629	2
629	6
630	16
630	2
630	4
630	6
632	16
632	10
632	6
633	16
633	2
634	1
634	4
634	6
634	7
634	8
635	17
635	5
636	17
637	17
637	10
637	11
638	17
639	17
640	17
642	17
643	17
643	5
644	17
646	16
646	17
647	17
648	17
649	17
650	17
651	17
652	17
653	17
654	17
655	17
655	5
659	2
661	2
661	5
661	6
661	15
661	16
661	17
662	17
663	9
663	2
663	3
664	2
665	2
665	6
666	11
671	17
671	2
672	16
672	17
672	2
672	7
674	2
674	3
675	2
675	5
676	14
676	15
677	2
678	16
680	2
681	8
681	5
682	8
684	8
684	9
684	7
687	13
688	16
688	17
688	13
688	1
689	1
689	17
690	8
690	17
691	17
692	17
696	16
696	1
696	17
697	17
697	5
698	10
698	11
698	4
699	12
708	8
708	9
712	17
715	1
715	2
715	7
715	8
715	16
716	16
716	17
716	2
725	17
728	17
732	2
733	17
733	12
733	13
747	17
748	13
753	1
753	13
753	17
756	17
766	17
766	5
767	17
768	11
769	17
771	17
771	12
771	13
771	1
772	17
773	17
774	17
780	17
780	5
783	17
786	17
786	5
787	8
787	1
787	7
789	17
798	16
801	2
805	16
805	1
805	17
812	1
812	17
819	16
821	2
831	2
837	10
837	11
837	12
837	13
840	16
840	17
841	17
843	16
843	1
847	17
848	1
850	17
864	2
871	2
874	16
874	17
875	17
878	17
881	17
882	17
894	17
901	2
905	13
907	2
908	2
910	1
910	2
910	10
910	12
910	13
911	2
914	2
915	2
915	15
916	16
916	17
916	2
917	2
922	2
923	2
930	16
930	17
934	2
935	16
935	1
935	2
935	17
938	16
938	1
950	17
963	8
963	9
963	2
963	12
965	15
967	16
967	1
972	16
972	1
972	2
972	8
973	9
974	16
974	4
974	15
981	17
984	16
984	17
986	2
1000	11
1004	2
1005	16
1005	17
1006	17
1008	16
1008	1
1009	17
1010	13
1018	16
1018	17
1035	9
1037	8
1037	17
1037	7
1038	16
1038	1
1038	17
1041	17
1046	2
1047	2
1050	9
1050	7
1055	16
1061	2
1063	1
1064	17
1066	16
1066	1
1066	2
1066	17
1088	17
1090	7
1097	16
1097	1
1099	1
1099	12
1099	13
1099	6
1100	1
1100	12
1100	13
1103	5
1103	13
1105	13
1106	12
1107	1
1107	12
1107	13
1108	14
1110	12
1110	13
1111	11
1113	1
1113	12
1113	13
1113	6
1114	1
1114	12
1114	13
1115	1
1115	12
1115	13
1117	1
1117	12
1117	13
1118	12
1119	12
1121	8
1121	1
1121	12
1121	13
1122	1
1122	10
1122	12
1122	13
1122	14
1122	15
1123	1
1123	7
1123	8
1123	9
1123	12
1125	12
1125	13
1126	12
1126	13
1127	12
1127	13
1128	5
1128	12
1128	13
1129	12
1129	13
1130	10
1130	11
1130	13
1131	16
1132	12
1132	13
1133	12
1133	13
1134	12
1134	13
1136	8
1136	12
1136	13
1137	12
1137	13
1138	12
1138	13
1140	9
1141	4
1141	12
1141	13
1141	6
1143	12
1143	13
1144	12
1144	13
1145	12
1145	13
1146	12
1146	13
1147	12
1147	13
1148	12
1148	13
1149	12
1149	13
1151	2
1152	10
1152	2
1152	11
1157	2
1164	2
1164	13
1165	12
1165	13
1165	6
1166	13
1168	10
1169	2
1169	13
1172	11
1175	7
1176	10
1181	13
1182	12
1182	13
1184	13
1185	13
1186	13
1187	13
1189	10
1189	11
1192	13
1193	13
1194	13
1198	10
1198	11
1203	13
1211	2
1211	13
1221	13
1229	12
1235	13
1235	6
1238	1
1271	11
1272	13
1289	1
1289	12
1289	13
1289	14
1289	15
1290	1
1290	12
1290	13
1291	11
1291	3
1300	9
1300	12
1301	13
1303	8
1303	9
1303	7
1304	13
1321	12
1321	13
1322	12
1328	12
1328	13
1337	13
1354	13
1355	2
1371	10
1373	1
1373	12
1373	13
1374	13
1378	13
1386	13
1389	1
1389	12
1389	13
1396	2
1405	15
1414	13
1424	9
1424	7
1449	12
1449	13
1464	2
1465	14
1467	10
1467	11
1486	12
1486	13
1538	12
1538	13
1544	12
1556	13
1563	13
1581	13
1610	1
1610	12
1610	13
1614	10
1614	11
1614	5
1614	15
1616	16
1616	17
1616	10
1616	11
1617	10
1617	11
1617	4
1618	1
1618	2
1618	6
1618	10
1618	11
1618	12
1618	13
1618	16
1619	10
1619	11
1619	6
1620	1
1620	10
1620	11
1620	14
1620	16
1622	10
1622	11
1623	10
1623	11
1624	10
1624	11
1627	10
1627	11
1627	5
1628	10
1628	11
1630	10
1630	11
1631	10
1631	11
1632	6
1632	10
1632	11
1632	13
1632	16
1632	17
1633	14
1634	10
1634	11
1635	17
1635	10
1635	11
1636	10
1636	11
1644	10
1644	11
1645	2
1649	3
1652	11
1655	8
1655	9
1655	7
1665	8
1669	2
1669	4
1669	6
1675	15
1682	16
1682	17
1683	1
1683	12
1683	13
1684	10
1684	11
1684	14
1684	15
1687	3
1687	14
1687	15
1691	11
1700	9
1704	11
1705	4
1705	6
1709	8
1713	8
1713	9
1713	7
1715	1
1715	12
1715	13
1715	6
1716	17
1717	6
1720	8
1720	11
1729	10
1732	16
1732	17
1732	11
1732	6
1733	3
1734	10
1734	11
1734	13
1739	10
1739	11
1740	16
1740	17
1740	5
1742	9
1742	2
1744	10
1747	10
1748	8
1750	10
1750	2
1750	11
1751	10
1784	11
1785	10
1785	11
1787	1
1787	12
1787	13
1802	9
1802	7
1805	14
1806	3
1813	13
1842	11
1849	11
1861	8
1861	3
1875	14
1875	15
1887	1
1887	7
1906	11
1912	10
1912	6
1917	2
1920	11
1925	3
1926	11
1939	10
1939	11
1942	11
1944	11
1946	10
1946	6
1947	11
1949	11
1952	11
1955	11
1957	11
1960	11
1964	9
1964	7
1965	11
1968	11
1968	5
1970	11
1972	11
1973	11
1974	11
1982	8
1982	17
1982	2
1985	1
1985	11
1989	11
1996	3
2012	11
2022	3
2050	11
2062	3
2062	14
2064	10
2064	11
2084	10
2095	11
2116	10
2129	17
2138	11
2144	3
2151	12
2151	14
2151	15
2152	14
2152	15
2153	13
2154	5
2154	14
2154	15
2155	14
2155	15
2156	1
2156	6
2156	12
2156	13
2156	14
2156	15
2157	5
2157	14
2157	15
2158	14
2158	15
2160	1
2160	2
2160	8
2160	9
2160	14
2160	15
2161	9
2161	2
2161	14
2161	15
2162	14
2162	15
2163	14
2164	5
2164	14
2164	15
2165	14
2165	15
2166	14
2166	15
2167	14
2167	15
2168	14
2168	15
2170	14
2170	15
2171	4
2171	15
2172	1
2172	14
2172	15
2173	4
2173	15
2175	14
2175	15
2176	4
2176	6
2176	14
2176	15
2178	15
2179	5
2179	14
2180	14
2181	5
2181	14
2181	15
2182	5
2182	14
2183	14
2185	14
2187	16
2187	1
2189	14
2191	14
2192	8
2192	9
2192	2
2193	1
2194	8
2194	1
2194	14
2194	15
2195	14
2196	14
2197	4
2198	15
2199	5
2199	14
2202	5
2203	2
2204	2
2207	2
2207	5
2208	9
2208	7
2208	14
2208	15
2209	8
2209	2
2210	2
2211	8
2211	2
2213	15
2214	2
2215	3
2215	12
2215	13
2216	2
2217	2
2218	2
2220	2
2221	2
2221	15
2223	2
2225	2
2226	14
2228	2
2230	2
2231	2
2233	2
2234	14
2234	15
2235	14
2235	15
2241	14
2248	5
2248	15
2250	15
2251	2
2257	10
2257	11
2258	4
2259	10
2259	11
2268	15
2270	14
2270	15
2275	16
2275	17
2286	15
2288	11
2292	16
2298	15
2299	14
2299	15
2301	15
2302	15
2305	16
2305	1
2310	1
2310	2
2310	5
2310	6
2310	7
2310	8
2310	16
2310	17
2311	14
2311	15
2313	8
2314	3
2317	12
2322	15
2327	14
2330	12
2330	13
2330	6
2333	2
2334	10
2339	10
2339	11
2339	4
2339	6
2340	5
2341	15
2341	6
2341	14
2342	5
2343	9
2343	13
2349	15
2352	14
2353	8
2353	9
2353	2
2353	7
2356	8
2357	15
2366	15
2367	14
2370	10
2370	11
2371	15
2376	11
2376	14
2376	15
2380	15
2381	10
2381	11
2381	14
2381	15
2382	15
2383	8
2383	1
2383	9
2383	7
2384	11
2384	5
2384	14
2384	15
2385	1
2385	14
2385	15
2386	14
2386	15
2387	15
2388	14
2388	15
2389	15
2390	15
2391	15
2392	9
2392	2
2392	7
2392	15
2393	16
2394	15
2395	15
2396	15
2398	16
2398	1
2398	13
2398	15
2399	1
2399	13
2399	15
2400	2
2400	15
2401	1
2401	15
2402	14
2402	15
2405	15
2406	15
2410	15
2429	15
2433	14
2439	14
2462	4
2462	8
2462	14
2462	15
2462	16
2462	17
2463	6
2469	15
2476	15
2485	14
2489	15
2493	1
2493	7
2493	8
2493	14
2493	15
2496	14
2503	5
2503	6
2503	8
2503	9
2503	12
2507	1
2507	2
2520	16
2520	1
2520	17
2526	8
2526	1
2526	7
2527	16
2527	1
2527	17
2532	10
2533	15
2544	15
2547	10
2559	14
2559	15
2561	10
2561	11
2580	2
2581	16
2581	17
2582	15
2593	14
2618	8
2618	9
2618	7
2637	1
2637	12
2637	13
2651	15
2657	13
2657	14
2673	14
2673	15
2690	1
2696	3
2702	14
2702	15
2704	14
2716	14
2716	15
2717	14
2723	14
2725	14
2725	15
2738	14
2738	15
2750	3
2751	5
2751	14
2751	15
2753	14
2753	15
2755	5
2756	5
2761	15
2763	16
2763	1
2763	3
\.


--
-- Data for Name: trophies; Type: TABLE DATA; Schema: public; Owner: emil
--

COPY public.trophies (id, name, image_url) FROM stdin;
1	Champions League	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/42.png
2	Europa League	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/73.png
3	Africa Cup of Nations	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/289.png
4	Copa America	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/44.png
5	EURO	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/50.png
6	World Cup	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/77.png
7	Premier League	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/47.png
8	FA Cup	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/132.png
9	EFL Cup	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/133.png
10	Ligue 1	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/53.png
11	Coupe de France	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/134.png
12	Bundesliga	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/54.png
13	DFB Pokal	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/209.png
14	Serie A	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/55.png
15	Supercoppa	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/222.png
16	LaLiga	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/87.png
17	Copa del Rey	https://images.fotmob.com/image_resources/logo/leaguelogo/dark/138.png
\.


--
-- Name: clubs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: emil
--

SELECT pg_catalog.setval('public.clubs_id_seq', 96, true);


--
-- Name: daily_players_id_seq; Type: SEQUENCE SET; Schema: public; Owner: emil
--

SELECT pg_catalog.setval('public.daily_players_id_seq', 331, true);


--
-- Name: leagues_id_seq; Type: SEQUENCE SET; Schema: public; Owner: emil
--

SELECT pg_catalog.setval('public.leagues_id_seq', 5, true);


--
-- Name: players_id_seq; Type: SEQUENCE SET; Schema: public; Owner: emil
--

SELECT pg_catalog.setval('public.players_id_seq', 2766, true);


--
-- Name: trophies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: emil
--

SELECT pg_catalog.setval('public.trophies_id_seq', 17, true);


--
-- Name: clubs clubs_pkey; Type: CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.clubs
    ADD CONSTRAINT clubs_pkey PRIMARY KEY (id);


--
-- Name: daily_players daily_players_pkey; Type: CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.daily_players
    ADD CONSTRAINT daily_players_pkey PRIMARY KEY (id);


--
-- Name: leagues leagues_pkey; Type: CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.leagues
    ADD CONSTRAINT leagues_pkey PRIMARY KEY (id);


--
-- Name: players players_pkey; Type: CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.players
    ADD CONSTRAINT players_pkey PRIMARY KEY (id);


--
-- Name: players_to_clubs players_to_clubs_player_id_club_id_pk; Type: CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.players_to_clubs
    ADD CONSTRAINT players_to_clubs_player_id_club_id_pk PRIMARY KEY (player_id, club_id);


--
-- Name: players_to_trophies players_to_trophies_player_id_trophy_id_pk; Type: CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.players_to_trophies
    ADD CONSTRAINT players_to_trophies_player_id_trophy_id_pk PRIMARY KEY (player_id, trophy_id);


--
-- Name: trophies trophies_pkey; Type: CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.trophies
    ADD CONSTRAINT trophies_pkey PRIMARY KEY (id);


--
-- Name: clubs clubs_league_id_leagues_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.clubs
    ADD CONSTRAINT clubs_league_id_leagues_id_fk FOREIGN KEY (league_id) REFERENCES public.leagues(id);


--
-- Name: daily_players daily_players_player_id_players_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.daily_players
    ADD CONSTRAINT daily_players_player_id_players_id_fk FOREIGN KEY (player_id) REFERENCES public.players(id);


--
-- Name: players_to_clubs players_to_clubs_club_id_clubs_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.players_to_clubs
    ADD CONSTRAINT players_to_clubs_club_id_clubs_id_fk FOREIGN KEY (club_id) REFERENCES public.clubs(id);


--
-- Name: players_to_clubs players_to_clubs_player_id_players_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.players_to_clubs
    ADD CONSTRAINT players_to_clubs_player_id_players_id_fk FOREIGN KEY (player_id) REFERENCES public.players(id);


--
-- Name: players_to_trophies players_to_trophies_player_id_players_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.players_to_trophies
    ADD CONSTRAINT players_to_trophies_player_id_players_id_fk FOREIGN KEY (player_id) REFERENCES public.players(id);


--
-- Name: players_to_trophies players_to_trophies_trophy_id_trophies_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: emil
--

ALTER TABLE ONLY public.players_to_trophies
    ADD CONSTRAINT players_to_trophies_trophy_id_trophies_id_fk FOREIGN KEY (trophy_id) REFERENCES public.trophies(id);


--
-- PostgreSQL database dump complete
--

