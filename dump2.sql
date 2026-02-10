--
-- PostgreSQL database dump
--

-- Dumped from database version 16.3
-- Dumped by pg_dump version 16.3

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
-- Name: authors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.authors (
    authorid integer NOT NULL,
    auname character varying(255)
);


ALTER TABLE public.authors OWNER TO postgres;

--
-- Name: authors_authorid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.authors_authorid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.authors_authorid_seq OWNER TO postgres;

--
-- Name: authors_authorid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.authors_authorid_seq OWNED BY public.authors.authorid;


--
-- Name: books; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.books (
    isbn character varying(50) NOT NULL,
    bookcover character varying(255),
    title character varying(255),
    publisherid integer,
    pubyear integer,
    genreid integer,
    price real,
    authorid integer,
    des text
);


ALTER TABLE public.books OWNER TO postgres;

--
-- Name: cart; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cart (
    cartid integer NOT NULL,
    cusid integer
);


ALTER TABLE public.cart OWNER TO postgres;

--
-- Name: cart_cartid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cart_cartid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cart_cartid_seq OWNER TO postgres;

--
-- Name: cart_cartid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cart_cartid_seq OWNED BY public.cart.cartid;


--
-- Name: cart_detail; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cart_detail (
    detid integer NOT NULL,
    cartid integer,
    isbn character varying(255),
    quantity integer
);


ALTER TABLE public.cart_detail OWNER TO postgres;

--
-- Name: cart_detail_detid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cart_detail_detid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cart_detail_detid_seq OWNER TO postgres;

--
-- Name: cart_detail_detid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cart_detail_detid_seq OWNED BY public.cart_detail.detid;


--
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    cusid integer NOT NULL,
    email character varying(255),
    cusname character varying(255),
    phone character varying(12),
    address character varying(255),
    roles character varying(50),
    pwd character varying(255)
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- Name: customer_cusid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customer_cusid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customer_cusid_seq OWNER TO postgres;

--
-- Name: customer_cusid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customer_cusid_seq OWNED BY public.customer.cusid;


--
-- Name: genres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genres (
    genreid integer NOT NULL,
    genre character varying(50)
);


ALTER TABLE public.genres OWNER TO postgres;

--
-- Name: genres_genreid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.genres_genreid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.genres_genreid_seq OWNER TO postgres;

--
-- Name: genres_genreid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.genres_genreid_seq OWNED BY public.genres.genreid;


--
-- Name: keywords; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.keywords (
    keyid integer NOT NULL,
    cusid integer,
    keyword character varying(1000)
);


ALTER TABLE public.keywords OWNER TO postgres;

--
-- Name: keywords_keyid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.keywords_keyid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.keywords_keyid_seq OWNER TO postgres;

--
-- Name: keywords_keyid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.keywords_keyid_seq OWNED BY public.keywords.keyid;


--
-- Name: porder_detail; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.porder_detail (
    podeid integer NOT NULL,
    poid integer,
    isbn character varying(255),
    quantity integer,
    price real
);


ALTER TABLE public.porder_detail OWNER TO postgres;

--
-- Name: poder_detail_podeid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.poder_detail_podeid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.poder_detail_podeid_seq OWNER TO postgres;

--
-- Name: poder_detail_podeid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.poder_detail_podeid_seq OWNED BY public.porder_detail.podeid;


--
-- Name: porder; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.porder (
    poid integer NOT NULL,
    cusid integer,
    total real,
    address character varying(255),
    phone character varying(12),
    cusname character varying(50),
    datepo character varying(20)
);


ALTER TABLE public.porder OWNER TO postgres;

--
-- Name: porder_poid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.porder_poid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.porder_poid_seq OWNER TO postgres;

--
-- Name: porder_poid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.porder_poid_seq OWNED BY public.porder.poid;


--
-- Name: publishers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.publishers (
    pubid integer NOT NULL,
    pubname character varying(255),
    address character varying(255),
    phone character varying(10)
);


ALTER TABLE public.publishers OWNER TO postgres;

--
-- Name: publishers_pubid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.publishers_pubid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.publishers_pubid_seq OWNER TO postgres;

--
-- Name: publishers_pubid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.publishers_pubid_seq OWNED BY public.publishers.pubid;


--
-- Name: warehouse_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.warehouse_items (
    itemid integer NOT NULL,
    whid integer NOT NULL,
    isbn character varying(255),
    quantity integer
);


ALTER TABLE public.warehouse_items OWNER TO postgres;

--
-- Name: warehouse_items_itemid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.warehouse_items_itemid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.warehouse_items_itemid_seq OWNER TO postgres;

--
-- Name: warehouse_items_itemid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.warehouse_items_itemid_seq OWNED BY public.warehouse_items.itemid;


--
-- Name: warehouses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.warehouses (
    whid integer NOT NULL,
    phone character varying(12),
    address character varying(255)
);


ALTER TABLE public.warehouses OWNER TO postgres;

--
-- Name: warehouses_whid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.warehouses_whid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.warehouses_whid_seq OWNER TO postgres;

--
-- Name: warehouses_whid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.warehouses_whid_seq OWNED BY public.warehouses.whid;


--
-- Name: authors authorid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors ALTER COLUMN authorid SET DEFAULT nextval('public.authors_authorid_seq'::regclass);


--
-- Name: cart cartid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart ALTER COLUMN cartid SET DEFAULT nextval('public.cart_cartid_seq'::regclass);


--
-- Name: cart_detail detid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_detail ALTER COLUMN detid SET DEFAULT nextval('public.cart_detail_detid_seq'::regclass);


--
-- Name: customer cusid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer ALTER COLUMN cusid SET DEFAULT nextval('public.customer_cusid_seq'::regclass);


--
-- Name: genres genreid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres ALTER COLUMN genreid SET DEFAULT nextval('public.genres_genreid_seq'::regclass);


--
-- Name: keywords keyid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.keywords ALTER COLUMN keyid SET DEFAULT nextval('public.keywords_keyid_seq'::regclass);


--
-- Name: porder poid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.porder ALTER COLUMN poid SET DEFAULT nextval('public.porder_poid_seq'::regclass);


--
-- Name: porder_detail podeid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.porder_detail ALTER COLUMN podeid SET DEFAULT nextval('public.poder_detail_podeid_seq'::regclass);


--
-- Name: publishers pubid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publishers ALTER COLUMN pubid SET DEFAULT nextval('public.publishers_pubid_seq'::regclass);


--
-- Name: warehouse_items itemid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warehouse_items ALTER COLUMN itemid SET DEFAULT nextval('public.warehouse_items_itemid_seq'::regclass);


--
-- Name: warehouses whid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warehouses ALTER COLUMN whid SET DEFAULT nextval('public.warehouses_whid_seq'::regclass);


--
-- Data for Name: authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.authors (authorid, auname) FROM stdin;
1	Jules Verne
2	Ernest Hemingway
3	Franz Kafka
4	J M Coetzee
5	Arthur Conan Doyle
6	Vasil Bykau
7	Homer
8	존 스튜어트 밀(John Stuart Mill, 1806~1873)
9	Paul Auster
10	John Clellon Holmes
11	Mark Twain
12	Hermann Broch
13	Jessica Townsend
14	Daniel Goleman
15	Richard J. Davidson
16	Walter Isaacson
17	S. George Philander
18	Chanda Prescod-Weinstein
19	Robert B. Heimann
20	Paul James
21	Andrew Hinde
22	J. Clayton
23	C. Dennis
24	Peter T. Landsberg
25	Michael Shermer
26	Unknown
27	Manuel Pardo-de-Santayana
28	Andrea Pieroni
29	Rajindra K. Puri
30	Philip Freeman
31	NA NA
32	Sebouh Aslanian
33	Karl-Heinz Frieser
34	Giancarlo Casale
35	Serhii Plokhy
36	Alaine Polcz
37	Thomas H. Johnson
38	Ludwig W. Adamec
39	Ronald Herbert Sack
40	Suetonius
41	Tim Whitmarsh
42	Sumathi Ramaswamy
43	Amos Oz
44	Aristotle
45	Richard J. Evans
46	Chris McNab
47	Martin J Dougherty
48	Carly Phillips
49	Alasdair MacIntyre
50	Friedrich Nietzsche
51	Carl Schmitt
52	Lucius Annaeus Seneca
53	Will Durant
54	John Stuart Mill
55	Harriet Taylor Mill
56	Gordon Marino
57	Graham Oppy
58	Martin Heidegger
59	H. B. G. Casimir
60	Hendrik Brugt Gerhard Casimir
61	Gerard O'Regan
62	J. Robert Oppenheimer
63	Cordula Brand
64	Sarah Maltby
65	Richard Cheston
66	Gary Christopher
67	Brendan Gough
68	Betsy Ng
69	Gloria Ho
70	Neil O'Hara
71	Russell Delderfield
72	Maurizio Pompili
73	Graham Passmore
74	Amanda Turner
75	Julie Prescott
76	Mark Schweda
77	Michael Coors
78	Claudia Bozzaro
79	Jim Dator
80	Yochai Ataria
81	Naomi Zack
82	Ulrich Steinvorth
83	Paul Rhodes
84	Lauren Swayne Barthold
85	Frédéric Guay
86	Herbert Marsh
87	Dennis M. McInerney
88	Rhonda G. Craven
89	José A. Haro
90	William H. Koch
91	Patrick Kiernan
92	Andrew Hunt
93	David Thomas
94	Andreas C. Müller
95	Sarah Guido
96	Tomas Akenine-Möller
97	Eric Haines
98	Naty Hoffman
99	Marco Russo
100	Alberto Ferrari
101	W. Richard Stevens
102	Stephen A. Rago
103	Henri Cohen
104	Francesco Ricci
105	Lior Rokach
106	Bracha Shapira
107	Paul B. Kantor
108	Andrew S. Goudie
109	Jean Gallier
110	Marc Lankhorst
111	Jesper Juul
112	Edmund K. Burke
113	Graham Kendall
114	Frederick P. Brooks Jr.
115	Simon Harris
116	James Ross
117	Raymond F. Paloutzian
118	Crystal L. Park
119	Larry S. McDonald
120	Elizabeth MacKinlay
121	Ann Harrington
122	Edward B. Davis
123	Everett L. Worthington Jr.
124	Sarah A. Schnitker
125	'H' Patten
126	William F. Kraft
127	Susan H. Mcfadden
128	Mark Brennan
129	Heinz Streib
130	Ralph W. Hood, Jr.
131	Charles E. Curran
132	Oliver Morgan
133	Philip Brownell, MDiv, PsyD
134	C. Stephen Evans
135	Kevin S. Seybold
136	Fraser Watts
137	Elizabeth A. Maynard, PhD
138	Jill L. Snodgrass, PhD
139	Dennis Hiebert
140	Brendan Hyde
141	Larry Culliford
142	Pehr Granqvist
143	Thema Bryant-Davis
144	Asuncion Miteria Austria
145	Debra M. Kawahara
146	Diane J. Willis Ph.D.
147	Rebecca L. Spang
148	Dan Barber
149	Patrick E. McGovern
150	Hilary Boynton
151	Mary Brackett
152	Jennifer McLagan
153	Ursula Heinzelmann
154	Fannie Merritt Farmer
155	Marie Tourell Søderberg
156	Maria Emmerich
157	Oscar Wilde
158	Andrew Dalby
159	Kristin Hoffman
160	Bruce Kraig
161	Colleen Taylor Sen Ph.D.
162	Alex Hoffler
163	Stacey O'Gorman
164	Ovid
165	Aeschylus
166	Rainer Maria Rilke
167	Kahlil Gibran
168	Melody Godfred
169	Michael Mason
170	William Blake
171	Edith Wharton
172	Kabir
173	A. Hehir
174	R. Murray
175	Susan Hayter
176	Lorne Neudorf
177	Albert Fiadjoe
178	Duncan Kennedy
179	Hugo Grotius
180	Leslie Johns
181	Amos J. Peaslee
182	L. Oppenheim
183	Brian D. Lepard
184	Michael Wendler
185	Bernd Tremml
186	Bernard Buecker
187	Daniel Klein
188	María Pía Carazo
189	Meinhard Doelle
190	Jane Bulmer
191	Andrew Higham
192	Neil Boister
193	Hugh Thirlway
194	Kyriaki Noussia
\.


--
-- Data for Name: books; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.books (isbn, bookcover, title, publisherid, pubyear, genreid, price, authorid, des) FROM stdin;
9780553902549	http://books.google.com/books/content?id=icKmd-tlvPMC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Journey to the Center of the Earth	1	2006	1	2.2	1	The intrepid Professor Lindenbrock embarks upon the strangest expedition of the nineteenth century: a journey down an extinct Icelandic volcano to the Earth’s very core. In his quest to penetrate the planet’s primordial secrets, the geologist—together with his quaking nephew Axel and their devoted guide, Hans—discovers an astonishing subterranean menagerie of prehistoric proportions. Verne’s imaginative tale is at once the ultimate science fiction adventure and a reflection on the perfectibility of human understanding and the psychology of the questor. As David Brin notes in his Introduction, though Verne never knew the term “science fiction,” Journey to the Centre of the Earth is “inarguably one of the wellsprings from which it all began.”
9781476787831	http://books.google.com/books/content?id=jS2BDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	For Whom the Bell Tolls	2	2019	1	16.76	2	Introduced by Hemingway’s grandson Seán Hemingway, this newly annotated edition and literary masterpiece about an American in the Spanish Civil War features early drafts and supplementary material—including three previously uncollected short stories on war by one the greatest writers on the subject in history. In 1937 Ernest Hemingway traveled to Spain to cover the civil war for the North American Newspaper Alliance. Three years later he completed the greatest novel to emerge from “the good fight,” and one of the foremost classics of war literature in history. Published in 1940, For Whom the Bell Tolls tells of loyalty and courage, love and defeat, and the tragic death of an ideal. Robert Jordan is a young American in the International Brigades attached to an antifascist guerilla unit in the mountains of Spain. In his portrayal of Jordan’s love for the beautiful Maria and his superb account of El Sordo’s last stand, Hemingway creates a work at once rare and beautiful, strong and brutal, compassionate, moving, and wise. “If the function of a writer is to reveal reality,” Maxwell Perkins wrote Hemingway after reading the manuscript, “no one ever so completely performed it.” Greater in power, broader in scope, and more intensely emotional than any of the author’s previous works, it stands as one of the best war novels of all time. Featuring early drafts and manuscript notes, some of Hemingway’s writings during the Spanish Civil War, and three previously collected stories of his on the subject of war, as well as a personal foreword by the author’s son Patrick Hemingway, and a new introduction by the author’s grandson Seán Hemingway, this edition of For Whom the Bell Tolls brings new life to a literary master’s epic like never before.
9780307829450	http://books.google.com/books/content?id=ko6qK38hRDYC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Complete Stories	3	2012	1	5.51	3	The complete stories of one of the greatest writers of the twentieth century, the author of The Metamorphosis and The Trial. “An important book, valuable in itself and absolutely fascinating. The stories are dreamlike, allegorical, symbolic, parabolic, grotesque, ritualistic, nasty, lucent, extremely personal, ghoulishly detached, exquisitely comic, numinous, and prophetic.” —The New York Times The Complete Stories brings together all of Kafka’s stories, from the classic tales such as “The Metamorphosis,” “In the Penal Colony,” and “A Hunger Artist” to shorter pieces and fragments that Max Brod, Kafka’s literary executor, released after Kafka’s death. With the exception of his three novels, the whole of Kafka’s narrative work is included in this volume. “[Kafka] spoke for millions in their new unease; a century after his birth, he seems the last holy writer, and the supreme fabulist of modern man’s cosmic predicament.” —from the Foreword by John Updike
9780241975442	http://books.google.com/books/content?id=qb6eCQAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Foe	4	2015	1	8.99	4	Nobel Laureate and two-time Booker prize-winning author of Disgrace and The Life and Times of Michael K, J. M. Coetzee reimagines Daniel DeFoe's classic novel Robinson Crusoe in Foe. Published as a Penguin Essential for the first time. In an act of breathtaking imagination, J.M Coetzee radically reinvents the story of Robinson Crusoe. In the early eighteenth century, Susan Barton finds herself adrift from a mutinous ship and cast ashore on a remote desert island. There she finds shelter with its only other inhabitants: a man named Cruso and his tongueless slave, Friday. In time, she builds a life for herself as Cruso's companion and, eventually, his lover. At last they are rescued by a passing ship, but only she and Friday survive the journey back to London. Determined to have her story told, she pursues the eminent man of letters Daniel Foe in the hope that he will relate truthfully her memories to the world. But with Cruso dead, Friday incapable of speech and Foe himself intent on reshaping her narrative, Barton struggles to maintain her grip on the past, only to fall victim to the seduction of storytelling itself. Treacherous, elegant and unexpectedly moving, Foe remains one of the most exquisitely composed of this pre-eminent author's works. 'A small miracle of a book. . . of marvellous intricacy and overwhelming power' Washington Post 'A superb novel' The New York Times
9783736417281	http://books.google.com/books/content?id=_wyvEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	A Study in Scarlet	5	2016	1	0.99	5	A Study in Scarlet, detective novel by Conan Doyle, written in 1886, the story marks the first appearance of Sherlock Holmes and Dr. Watson, who would become two of the most famous characters in popular fiction. The book's title derives from a speech given by Holmes, an amateur detective, to his friend and chronicler Watson on the nature of his work, in which he describes the story's murder investigation as his "study in scarlet": "There's the scarlet thread of murder running through the colourless skein of life, and our duty is to unravel it, and isolate it, and expose every inch of it." The story, and its main characters, attracted little public interest when it first appeared. Only 11 complete copies of the magazine in which the story first appeared, Beeton's Christmas Annual for 1887, are known to exist now and they have considerable value. Although Conan Doyle wrote 56 short stories featuring Holmes, A Study in Scarlet is one of only four full-length novels in the original canon. The novel was followed by The Sign of the Four, published in 1890. A Study in Scarlet was the first work of detective fiction to incorporate the magnifying glass as an investigative tool.
9781909156838	http://books.google.com/books/content?id=9zqsDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Alpine Ballad	6	2018	1	9.99	6	A handful of families, several generations, more than a few wars. MoscTowards the end of World War II, a Belarusian soldier and an Italian girl escape from a Nazi concentration camp. The soldier wonders if he should get rid of the girl; she is a burden and is slowing him down. However, he cannot bring himself to abandon her in the snowy wilderness. Somewhere along the way, the two develop feelings for each other, but their love is not destined to grow beyond the edge of the mountains. Yet their bond cannot be denied, and in the end it proves stronger than death itself. From the master of psychological narrative whose firsthand experience with World War II enabled him to re-create the ordeal on pages of his books, Alpine Ballad is Vasil Bykau’s most heartfelt story. Bykau sends a powerful message to his readers: human values can be extrapolated and in the context of war people can still uphold their humanity. An altruistic, philanthropic project of Glagoslav Publications, Alpine Ballad is coming out as a gesture of peace and a reminder to all of the human cost of wars that ransack our planet to this day. Translated from Belarusian by Mikalai Khilo. The previous translations of Alpine Ballad were based on the Soviet-censored Russian version of the original manuscript. ow, Kabul, Barcelona. Anna Nemzer announces herself on the literary scene boldly and loudly with this debut novel about the insane, unspeakable nature of war, about human fears, treachery, lies, fateful coincidences and destinies during warfare, when there is no room left for love. The protagonists survived the war and are rescued from captivity. They are not able, however, to leave the experiences of the war behind them and move on with their lives. The novel explores what happens once the conflict is over, as they learn to live without the war, with all their loves, passions and weaknesses.
9781909160309	http://books.google.com/books/content?id=Pb6YAwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Combat Techniques	35	2013	6	6.53	46	Illustrated with action photographs and detailed artworks, Combat Techniques is a comprehensive reference work on tactical procedures for infantry today, providing a thorough insight into how the soldiers of today’s armies would fight in any combat scenario they encountered.
9780553897777	http://books.google.com/books/content?id=ORyo8qAA-CQC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Odyssey of Homer	7	2005	1	2.2	7	Homer's epic chronicle of the Greek hero Odysseus' journey home from the Trojan War has inspired writers from Virgil to James Joyce. Odysseus survives storm and shipwreck, the cave of the Cyclops and the isle of Circe, the lure of the Sirens' song and a trip to the Underworld, only to find his most difficult challenge at home, where treacherous suitors seek to steal his kingdom and his loyal wife, Penelope. Favorite of the gods, Odysseus embodies the energy, intellect, and resourcefulness that were of highest value to the ancients and that remain ideals in out time. In this new verse translation, Allen Mandelbaum--celebrated poet and translator of Virgil's Aeneid and Dante's Divine Comedy --realizes the power and beauty of the original Greek verse and demonstrates why the epic tale of The Odyssey has captured the human imagination for nearly three thousand years.
9791168059979	http://books.google.com/books/content?id=HAnWEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	영어고전1,142 존 스튜어트 밀의 논리학 체계 제4권 1843(English Classics1,142 A System of Logic: Ratiocinative and Inductive by John Stuart Mill)	8	2023	1	6.65	8	▶ 19세기 영국 철학자 존 스튜어트 밀(John Stuart Mill, 1806~1873)은 존 허셜 경(Sir John Herschel, 1st Baronet, 1792~1871)의 자연철학의 연구에 관한 예비 담론(A Preliminary Discourse on the study of Natural Philosophy, 1830), 윌리엄 휴얼(William Whewell, 1794~1866)의 그들의 역사를 기반으로 설립된 귀납과학의 철학(History of the Inductive Sciences, from the Earliest to the Present Time, 1837) 등에서 제시된 논리학을 심화 혹은 반박하기 위하여 1843년 논리학 체계(A System of Logic, Ratiocinative and Inductive, 1843)를 6권(Book VI.) 64개 챕터(Chapter)의 방대한 분량으로 출간하였으며, 당시에는 단행본 2권으로 출간되었습니다. ▷ 귀납법(Inductive Reasoning) 혹은 귀납논리학(歸納論理學)은 비단 자연 과학 분야 뿐 아니라, 심리학, 사회학의 연구 방법론으로도 효용성이 높다는 점을 강조한 파격적인 주장을 담고 있으며, 이 같은 밀의 주장은 후대의 과학자와 철학자에게 지대한 영향을 미쳤습니다. ▷ 존 스튜어트 밀은 연역법을 비판한 영국의 철학자이자 과학자인 프랜시스 베이컨(Francis Bacon, 1561~1626)의 귀납법을 한층 더 발전시킨 귀납법(Inductive reasoning)의 다섯 가지 원칙(the five principles of inductive reasoning), 일명 밀의 법칙(Mill's Methods)을 제시하였으며 이로써 당대 지식인들이 갑론을박하던 귀납논리학(歸納論理學)이 구체적으로 체계화되었습니다. ▷ 밀은 논리학 체계(A System of Logic, Ratiocinative and Inductive, 1843)를 발표한 이후에도 자신의 책을 비판하거나 논박한 학자들의 의견을 검토하였으며, 이를 토대로 자신의 작품을 여러 차례 개정하였습니다. ▷ 본지에서는 2권으로 출간된 7번째 에디션(7th Edition)을 기준으로, 1~2권에 걸쳐 실린 제3권(BOOK III.)을 제1장부터 제13장(Chapter I.~Chapter XIII.)과 제14장부터 제25장(Chapter XIV.~Chapter XXV.)으로 나누어 총 7권의 시리즈로 출간하였습니다. 테마여행신문 TTN Korea 영어고전(English Classics) 1,999선과 함께 어제도, 오늘도, 내일도 멋진 문학여행을! ▶ BOOK III. OF INDUCTION. "In such cases the inductive and deductive methods of inquiry may be said to go hand in hand, the one verifying the conclusions deduced by the other; and the combination of experiment and theory, which may thus be brought to bear in such cases, forms an engine of discovery infinitely more powerful than either taken separately. This state of any department of science is perhaps of all others the most interesting, and that which promises the most to research."—Sir J. Herschel, Discourse on the Study of Natural Philosophy. ▷ 제3권. 유도(OF INDUCTION). "이러한 경우에는 귀납적 탐구 방법과 연역적 탐구 방법이 함께 사용된다고 할 수 있으며, 하나는 다른 하나가 추론한 결론을 검증하며, 따라서 이러한 경우에 적용할 수 있는 실험과 이론의 조합은 다음과 같은 형태를 갖습니다. 개별적으로 생각하는 것보다 훨씬 더 강력한 발견의 엔진입니다. 어떤 과학 분야에서든 이러한 상태는 아마도 다른 모든 분야 중에서 가장 흥미롭고 연구에 가장 많은 것을 약속하는 것입니다." - 존 허셜 경(Sir John Frederick William Herschel, 1st Baronet KH FRS, 1792~1871), 자연 연구에 대한 담론 철학(Discourse on the Study of Natural Philosophy, 1830). ▶ CHAPTER XIV. OF THE LIMITS TO THE EXPLANATION OF LAWS OF NATURE; AND OF HYPOTHESES. § 1. The preceding considerations have led us to recognise a distinction between two kinds of laws, or observed uniformities in nature: ultimate laws, and what may be termed derivative laws. Derivative laws are such as are deducible from, and may, in any of the modes which we have pointed out, be resolved into, other and more general ones. Ultimate laws are those which cannot. We are not sure that any of the uniformities with which we are yet acquainted are ultimate laws; but we know that there must be ultimate laws; and that every resolution of a derivative law into more general laws, brings us nearer to them. ▷ 제14장. 자연법칙 설명의 한계; 그리고 가정. § 1. 앞선 고려 사항을 통해 우리는 두 종류의 법칙 사이의 구별 또는 자연의 관찰된 균일성, 즉 궁극적인 법칙과 파생 법칙이라고 불리는 것을 인식하게 되었습니다. 파생 법칙은 우리가 지적한 방식 중 하나에서 연역할 수 있고 다른 더 일반적인 방식으로 해결될 수 있는 법칙입니다. 궁극적인 법칙은 그렇게 할 수 없는 법칙입니다. 우리가 아직 알고 있는 통일성이 궁극적인 법칙인지는 확실하지 않습니다. 그러나 우리는 궁극적인 법칙이 있어야 한다는 것을 알고 있습니다. 파생법을 보다 일반적인 법칙으로 결의할 때마다 우리는 그 법칙에 더 가까워집니다. ▶ CHAPTER XV. OF PROGRESSIVE EFFECTS; AND OF THE CONTINUED ACTION OF CAUSES. § 1. In the last four chapters we have traced the general outlines of the theory of the generation of derivative laws from ultimate ones. In the present chapter our attention will be directed to a particular case of the derivation of laws from other laws, but a case so general, and so important, as not only to repay, but to require, a separate examination. This is, the case of a complex phenomenon resulting from one simple law, by the continual addition of an effect to itself. ▷ 제15장 점진적인 효과; 그리고 원인에 대한 지속적인 조치. § 1. 마지막 네 장에서 우리는 궁극적인 법칙으로부터 파생법칙 생성 이론의 일반적인 개요를 추적했습니다. 이 장에서 우리는 다른 법칙으로부터 법칙이 파생되는 특별한 경우에 주의를 기울일 것입니다. 그러나 이 경우는 매우 일반적이고 중요한 경우이므로 상환할 뿐만 아니라 별도의 검토가 필요합니다. 이는 하나의 단순한 법칙으로 인해 그 자체에 지속적으로 효과가 추가되는 복잡한 현상의 경우입니다. ▶ CHAPTER XVI. OF EMPIRICAL LAWS. § 1. Scientific inquirers give the name of Empirical Laws to those uniformities which observation or experiment has shown to exist, but on which they hesitate to rely in cases varying much from those which have been actually observed, for want of seeing any reason why such a law should exist. It is implied, therefore, in the notion of an empirical law, that it is not an ultimate law; that if true at all, its truth is capable of being, and requires to be, accounted for. It is a derivative law, the derivation of which is not yet known. To state the explanation, the why, of the empirical law, would be to state the laws from which it is derived; the ultimate causes on which it is contingent. And if we knew these, we should also know what are its limits; under what conditions it would cease to be fulfilled. ▷ 제16장 경험법칙. § 1. 과학적 탐구자는 관찰이나 실험을 통해 존재하는 것으로 밝혀졌지만 실제로 관찰된 것과 크게 다른 경우에는 그러한 균일성에 대해 경험법칙이라는 이름을 부여합니다. 법이 존재해야 합니다. 그러므로 경험적 법칙이라는 개념에는 그것이 궁극적인 법칙이 아니라는 것이 암시되어 있습니다. 만약 조금이라도 사실이라면, 그 진실은 설명될 수 있고 설명될 필요가 있다는 것입니다. 아직까지 그 유래가 알려지지 않은 파생법칙이다. 경험법칙에 대한 설명과 이유를 기술하는 것은 그것이 파생되는 법칙을 기술하는 것이 될 것입니다. 그것이 조건부로 되는 궁극적인 원인. 그리고 우리가 이것을 안다면, 그 한계가 무엇인지도 알아야 합니다. 어떤 조건에서 그것은 성취되지 않을 것입니다. -목차(Index)- ▶ 프롤로그(Prologue). 테마여행신문 TTN Korea 영어고전(English Classics) 1,999선을 읽어야 하는 7가지 이유 ▶ 14가지 키워드로 읽는 존 스튜어트 밀(John Stuart Mill, 1806~1873) 01. 현대 자유주의(Modern liberalism)와 리버럴 페미니즘(Liberal feminism)을 노래한 영국 철학자(English Philosopher) 02. 논리학 체계(A System of Logic, Ratiocinative and Inductive, 1843) 03. 정치경제학 원리(Principles of Political Economy, 1848) 04. 자유론(On Liberty, 1859) 05. 공리주의(Utilitarianism, 1861) 06. 대의정부론(Considerations on Representative Government, 1861) 07. 여성의 종속(The Subjection of Women, 1869) 08. 존 스튜어트 밀의 직접 쓴 자서전(The Autobiography of John Stuart Mill, 1873) 09. 종교에 대하여(Three Essays on Religion, 1874) 10. 사회주의론(Socialism, 1879) 11. 존 스튜어트 밀 선집(Collected Works of John Stuart Mill, 1963) 12. 존 스튜어트 밀을 만날 수 있는 장소 TOP20(20 Places to meet John Stuart Mill) 13. 오디오북으로 듣는 존 스튜어트 밀(Audio Books of John Stuart Mill) 14. 존 스튜어트 밀 어록 115선(115 Quotes of John Stuart Mill) ▶ 영어고전1,142 존 스튜어트 밀의 논리학 체계 제4권 1843(English Classics1,142 A System of Logic: Ratiocinative and Inductive by John Stuart Mill) Preface To The First Edition. Preface To The Third And Fourth Editions. ▶ INTRODUCTION. 01. A definition at the commencement of a subject must be provisional 02. Is logic the art and science of reasoning? 03. Or the art and science of the pursuit of truth? 04. Logic is concerned with inferences, not with intuitive truths 05. Relation of logic to the other sciences 06. Its utility, how shown 07. Definition of logic stated and illustrated ▶ BOOK III. ON INDUCTION.—(Continued.) ▷ Chapter XIV. Of the Limits to the Explanation of Laws of Nature; and of Hypotheses. 01. Can all the sequences in nature be resolvable into one law? 02. Ultimate laws cannot be less numerous than the distinguishable feelings of our nature 03. In what sense ultimate facts can be explained 04. The proper use of scientific hypotheses 05. Their indispensableness 06. Legitimate, how distinguished from illegitimate hypotheses 07. Some inquiries apparently hypothetical are really inductive ▷ Chapter XV. Of Progressive Effects; and of the Continued Action of Causes. 01. How a progressive effect results from the simple continuance of the cause 02. —and from the progressiveness of the cause 03. Derivative laws generated from a single ultimate law ▷ Chapter XVI. Of Empirical Laws. 01. Definition of an empirical law 02. Derivative laws commonly depend on collocations 03. The collocations of the permanent causes are not reducible to any law 04. Hence empirical laws cannot be relied on beyond the limits of actual experience 05. Generalizations which rest only on the Method of Agreement can only be received as empirical laws 06. Signs from which an observed uniformity of sequence may be presumed to be resolvable 07. Two kinds of empirical laws ▷ Chapter XVII. Of Chance, and its Elimination. 01. The proof of empirical laws depends on the theory of chance 02. Chance defined and characterized 03. The elimination of chance 04. Discovery of residual phenomena by eliminating chance 05. The doctrine of chances ▷ Chapter XVIII. Of the Calculation of Chances. 01. Foundation of the doctrine of chances, as taught by mathematics 02. The doctrine tenable 03. On what foundation it really rests 04. Its ultimate dependence on causation 05. Theorem of the doctrine of chances which relates to the cause of a given event 06. How applicable to the elimination of chance ▷ Chapter XIX. Of the Extension of Derivative Laws to Adjacent Cases. 01. Derivative laws, when not casual, are almost always contingent on collocations 02. On what grounds they can be extended to cases beyond the bounds of actual experience 03. Those cases must be adjacent cases ▷ Chapter XX. Of Analogy. 01. Various senses of the word analogy 02. Nature of analogical evidence 03. On what circumstances its value depends ▷ Chapter XXI. Of the Evidence of the Law of Universal Causation. 01. The law of causality does not rest on an instinct 02. But on an induction by simple enumeration 03. In what cases such induction is allowable 04. The universal prevalence of the law of causality, on what grounds admissible ▷ Chapter XXII. Of Uniformities of Coexistence not dependent on Causation. 01. Uniformities of coexistence which result from laws of sequence 02. The properties of Kinds are uniformities of coexistence 03. Some are derivative, others ultimate 04. No universal axiom of coexistence 05. The evidence of uniformities of coexistence, how measured 06. When derivative, their evidence is that of empirical laws 07. So also when ultimate 08. The evidence stronger in proportion as the law is more general 09. Every distinct Kind must be examined ▷ Chapter XXIII. Of Approximate Generalizations, and Probable Evidence. 01. The inferences called probable, rest on approximate generalizations 02. Approximate generalizations less useful in science than in life 03. In what cases they may be resorted to 04. In what manner proved 05. With what precautions employed 06. The two modes of combining probabilities 07. How approximate generalizations may be converted into accurate generalizations equivalent to them ▷ Chapter XXIV. Of the Remaining Laws of Nature. 01. Propositions which assert mere existence 02. Resemblance, considered as a subject of science 03. The axioms and theorems of mathematics comprise the principal laws of resemblance 04. —and those of order in place, and rest on induction by simple enumeration 05. The propositions of arithmetic affirm the modes of formation of some given number 06. Those of algebra affirm the equivalence of different modes of formation of numbers generally 07. The propositions of geometry are laws of outward nature 08. Why geometry is almost entirely deductive 09. Function of mathematical truths in the other sciences, and limits of that function ▷ Chapter XXV. Of the Grounds of Disbelief. 01. Improbability and impossibility 02. Examination of Hume's doctrine of miracles 03. The degrees of improbability correspond to differences in the nature of the generalization with which an assertion conflicts 04. A fact is not incredible because the chances are against it 05. Are coincidences less credible than other facts? 06. An opinion of Laplace examined Footnotes: ▶ 부록(Appendix). 세계의 고전을 여행하는 히치하이커를 위한 안내서(The Hitchhiker’s Guide to Worlds’s Classics) A01. 하버드 서점(Harvard Book Store) 직원 추천 도서 100선(Staff’s Favorite 100 Books) & 판매도서 100위(Top 100 Books) A02. 서울대(Seoul University) 권장도서 100 A03. 연세대(Yonsei University) 필독도서 고전 200선 A04. 고려대(Korea University) 세종캠퍼스 권장도서 100선 A05. 서울대·연세대·고려대(SKY University) 공통 권장도서 60권 A06. 성균관대(Sungkyunkwan University) 오거서(五車書) 성균 고전 100선 A07. 경희대(Kyung Hee University) 후마니타스 칼리지(Humanitas College) 교양필독서 100선 A08. 포스텍(포항공대, POSTECH) 권장도서 100선 A09. 카이스트(KAIST) 독서마일리지제 추천도서 100권 A10. 문학상(Literary Awards) 수상작 및 추천도서(44) A11. 영어고전(English Classics) 오디오북을 무료로 듣는 5가지 방법(How to listen to FREE audio Books legally?) A12. 영화·드라마로 만나는 영어고전(Movies and TV Shows Based on English Classic Books) ▶ 테마여행신문 TTN Korea 영어고전(English Classics) 999선 ▶ 테마여행신문 TTN Korea 영어고전(English Classics) 1,999선 ▶ 테마여행신문 TTN Korea 도서목록(1,991) ▶ 테마여행신문 TTN Korea 영어고전(English Classics) 1,999선 테마여행신문 TTN Korea 영어고전(English Classics) 1,999선은 수백 년의 세월에도 변치 않는 명저 중 대중성을 겸비한 베스트셀러를 엄선해 선정하였습니다. 한국외대 경영정보학과(2000~2007)를 졸업한 후 직장생활과 함께 방송대 관광학과(2008~2010)를 병행한 것을 시작으로 문화교양학과(2011~2012, 2015~2017), 동대학원 영상문화콘텐츠학 석사(2012~2015), 일본학과(2017~2020), 국문학과(2020~2022)를 졸업하고, 다시 영어영문학과(2022~)에 재학하며 인류의 끝없는 지식 세계를 탐험 중인 조명화 편집장의 ‘키워드로 읽는 작가 & 작품 해설’을 더해 깊이 있는 독서를 돕고자 세심하게 기획하였습니다. 시간의 흐름에도 바래지 않는 고전명작의 향취를 손 안의 스마트폰으로 365일 24시간 만나보시길 바랍니다. 테마여행신문 TTN Korea 영어고전(English Classics) 1,999선과 함께 어제도, 오늘도, 내일도 멋진 문학여행을! ▶ 존 스튜어트 밀(John Stuart Mill, 1806~1873) 21부작 영어고전1,139 존 스튜어트 밀의 논리학 체계 제1권 1843 English Classics1,139 A System of Logic: Ratiocinative and Inductive by John Stuart Mill 영어고전1,140 존 스튜어트 밀의 논리학 체계 제2권 1843 English Classics1,140 A System of Logic: Ratiocinative and Inductive by John Stuart Mill 영어고전1,141 존 스튜어트 밀의 논리학 체계 제3권 1843 English Classics1,141 A System of Logic: Ratiocinative and Inductive by John Stuart Mill 영어고전1,142 존 스튜어트 밀의 논리학 체계 제4권 1843 English Classics1,142 A System of Logic: Ratiocinative and Inductive by John Stuart Mill 영어고전1,143 존 스튜어트 밀의 논리학 체계 제5권 1843 English Classics1,143 A System of Logic: Ratiocinative and Inductive by John Stuart Mill 영어고전1,144 존 스튜어트 밀의 논리학 체계 제6권 1843 English Classics1,144 A System of Logic: Ratiocinative and Inductive by John Stuart Mill 영어고전1,145 존 스튜어트 밀의 논리학 체계 제7권 1843 English Classics1,145 A System of Logic: Ratiocinative and Inductive by John Stuart Mill 영어고전1,146 존 스튜어트 밀의 정치경제학의 몇 가지 미해결 문제에 대한 에세이 1844 English Classics1,146 Essays on some unsettled Questions of Political Economy by John Stuart Mill 영어고전1,147 존 스튜어트 밀의 정치경제학 원리 제1권 1848 English Classics1,147 Principles of Political Economy by John Stuart Mill 영어고전1,148 존 스튜어트 밀의 정치경제학 원리 제2권 1848 English Classics1,148 Principles of Political Economy by John Stuart Mill 영어고전1,149 존 스튜어트 밀의 정치경제학 원리 제3권 1848 English Classics1,149 Principles of Political Economy by John Stuart Mill 영어고전1,150 존 스튜어트 밀의 정치경제학 원리 제4권 1848 English Classics1,150 Principles of Political Economy by John Stuart Mill 영어고전1,151 존 스튜어트 밀의 정치경제학 원리 제5권 1848 English Classics1,151 Principles of Political Economy by John Stuart Mill 영어고전1,152 존 스튜어트 밀의 자유론 1859 English Classics1,152 On Liberty by John Stuart Mill 영어고전1,153 존 스튜어트 밀의 대의정부론 1861 English Classics1,153 Considerations on Representative Government by John Stuart Mill 영어고전1,154 존 스튜어트 밀의 남북전쟁 1862 English Classics1,154 The Contest in America by John Stuart Mill 영어고전1,155 존 스튜어트 밀의 공리주의 1863 English Classics1,155 Utilitarianism by John Stuart Mill 영어고전1,156 존 스튜어트 밀의 오귀스트 콩트와 실증주의 1865 English Classics1,156 Auguste Comte and Positivism by John Stuart Mill 영어고전1,157 존 스튜어트 밀의 여성의 종속 1869 English Classics1,157 The Subjection of Women by John Stuart Mill 영어고전1,158 존 스튜어트 밀의 직접 쓴 자서전 1873 English Classics1,158 Autobiography by John Stuart Mill 영어고전1,159 존 스튜어트 밀의 사회주의론 1879 English Classics1,159 Socialism by John Stuart Mill ▶ 테마여행신문 TTN Theme Travel News Korea는 2012년부터 현재까지 2,000종 이상의 콘텐츠를 기획 및 출간한 여행 전문 디지털 콘텐츠 퍼블리셔(Digital Contents Publisher)입니다. 다양한 분야의 전문작가와 함께 신개념 여행 가이드북 원코스(1 Course), 포토에세이 원더풀(Onederful), 여행에세이 별 헤는 밤(Counting the Stars at Night) 등 전 세계를 아우르는 여행 콘텐츠를 지속적으로 발행하고 있습니다. 방송대 기네스상 2017 ‘최다 출간 및 최다 자격증’ 수상에 빛나는 테마여행신문 TTN Korea와 함께 어제도, 오늘도, 내일도 멋진 여행을! ▶ Theme Travel News TTN Korea(테마여행신문 TTN Korea) is the digital content publisher that published more than 2,000 types of content since 2012. Along with professional writers in various fields, we regularly publish various travel contents such as 1 Course(원코스), Onederful(원더풀), Counting the Stars at Night(별 헤는 밤) Series. Von voyage with Theme Travel News TTN Korea(테마여행신문 TTN Korea)! ▶ 테마여행신문 TTN Theme Travel News Korea Webzine : http://themetn.com Publisher : www.upaper.net/themetn Youtube : https://bit.ly/3LFxOhm Facebook : www.fb.com/themetn Twitter : www.twitter.com/themetn
9780571258840	http://books.google.com/books/content?id=WK_mPzxMFfoC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Sunset Park	9	2010	1	10.99	9	Auster's novel of love and forgiveness from the author of contemporary classic The New York Trilogy: 'a literary voice for the ages' ( Guardian) S unset Park is set in the sprawling flatlands of Florida, where twenty-eight-year-old Miles is photographing the last lingering traces of families who have abandoned their houses due to debt or foreclosure. Miles is haunted by guilt for having inadvertently caused the death of his step-brother, a situation that caused him to flee his father and step-mother in New York seven years ago. What keeps him in Florida is his relationship with a teenage high-school girl, Pilar, but when her family threatens to expose their relationship, Miles decides to protect Pilar by going back to Brooklyn, where he settles in a squat to prepare himself to face the inevitable confrontation with his father - a confrontation he has been avoiding for years. Set against the backdrop of the devastating global recession, and pulsing with the energy of Auster's previous novel Invisible, Sunset Park is as mythic as it is contemporary, as in love with baseball as it is with literature. It is above all, a story about love and forgiveness - not only among men and women, but also between fathers and sons.
9781504022293	http://books.google.com/books/content?id=bPF3CgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Go	10	2015	1	18.52	10	Before the world knew Kerouac, Ginsberg, and Cassady, this “brilliant and important” novel chronicled the author’s early years among the Beats (Los Angeles Free Press). Published five years before On the Road, this candid and perceptive roman à clef chronicles the adventures of Jack Kerouac, Allen Ginsberg, and Neal Cassady before they became literary icons. In dive bars and all-night diners, cabs racing across Manhattan and squalid apartments sticky with “tea” smoke, these would-be artists pursue the ecstatic experiences that shape their work and satisfy their restless desire to live beyond the limits of convention. At the heart of Go is Paul Hobbes, the alter ego of John Clellon Holmes. An aspiring novelist who shares the same creative interests as his friends, Paul frequently participates in their reckless, self-indulgent behavior. Yet his innate solemnness makes him an outsider, as does his commitment to his marriage. As Paul seeks to strike the right balance between experimentation and orthodoxy, freedom and obligation, he casts a discerning eye on his peers. The result is a thrilling and indispensible portrait of the Beat movement before it took America by storm.
9781623959326	http://books.google.com/books/content?id=CssmCwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Prince and the Pauper	11	2015	2	2.01	11	A Classic Story of Switched Identity “When I am king they shall not have bread and shelter only, but also teachings out of books, for a full belly is little worth where the mind is starved.” ― Mark Twain, The Prince and the Pauper The Prince and the Pauper by Mark Twain is an 1881 novel that has been adapted many times. When a young poor boy wanders near the palace gates, he meets the Prince of Wales (Edward VI) who bears an uncanny resemblance. They decide to switch clothes and end up switching roles. Edward discovers the stark class inequality in England and Tom struggles to survive as the prince. When the king dies, Edward must race against the clock and the bounds of society to regain his rightful throne. This Xist Classics edition has been professionally formatted for e-readers with a linked table of contents. This eBook also contains a bonus book club leadership guide and discussion questions. We hope you’ll share this book with your friends, neighbors and colleagues and can’t wait to hear what you have to say about it. Xist Publishing is a digital-first publisher. Xist Publishing creates books for the touchscreen generation and is dedicated to helping everyone develop a lifetime love of reading, no matter what form it takes
9786558943334	http://books.google.com/books/content?id=NFb7EAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Death of Virgil - Hermann Broch	12	2024	1	1.99	12	Hermann Broch, born on November 1, 1886, in Vienna, Austria, and died on May 30, 1951, in New Haven, Connecticut, was an Austrian writer, one of the greatest modernist writers of all time. Nominated for the Nobel Prize in Literature, Hermann Broch is a novelist of the stature of Joyce and Proust. The Death of Virgil is considered by many as his masterpiece. The novel recreates the last day of the poet Virgil's life, hours during which he considers destroying the Aeneid and reflects on his life dedicated to art. The Death of Virgil is part of the famous collection: 1001 Books You Must Read Before You Die.
9789390960729	http://books.google.com/books/content?id=tigqEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Adventures of Tom Sawyer	13	2021	1	1.8	11	Mark Twain, the author was an American Writer & Humorist. His Original name is “Samuel Longhorne Clemens”. Mark Twain is the pen name. His notable works are “The Adventures of Tom Sawyer” & “Adventures of Huckleberry Finn”. In his credit, there are 28 books and numerous Sketches & Short stories. ‘The Adventures of Tom Sawyer’ came out in 1869. It features one of the best-loved characters in American fiction. Mark Twain’s famous short stories are: ‘The War Prayer’, ‘A Dog’s Tale’, ‘Eve’s Diary’, ‘A Ghost Story’, ‘Luck’, ‘Advice to little Girls’, ‘Cannibalism in the Cars’, and lot many… This novel is about a boy growing up along the Mississippi River. Tom Sawyer has several adventures, after with his friend Huckleberry Finn. An Excerpt: “Tom falls in love with Becky Thatcher, a new girl in town wins the admiration of the judge in the church by obtaining the Bible as a prize but reveals his ignorance when he is unable to answer basic questions about Scripture. Tom pursues Becky, eventually persuading her to get engaged by kissing him. Their romance soon collapses when she discovers that Tom was engaged to another school girl…” The book has been widely adapted into feature films and Television Series. A must-have book for everyone.
9786023857432	http://books.google.com/books/content?id=3nqhDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Wundersmith	14	2019	1	4.76	13	A #3 New York Times bestseller A #4 Nielsen BookScan Australia Bestseller A Sunday Times Children’s Book of the Year—8-12 category An Irish Independent Best Children’s Book of 2018 A Bookseller Editor’s Choice A Dymocks’ (Australia) Children’s Book of the Month Longlisted for the Australian Indie Book Award for Best Children’s Book 2019 A Barnes & Noble Best New Middle-Grade Book The Librarians’ Choice Favourite November 2018 An Amazon Editor’s Pick for Top 20 Best Children’s Books of 2018 An Apple Books Next Big 30 Read Saudara-saudari sehidup semati? Saling setia, siap bahu-membahu? Morrigan mulai merasa ikrar Wundrous Society itu hanya omong kosong. Tidak ada yang menyukainya di sekolah—yah, kecuali Hawthorne, sahabatnya. Unit mereka terus dikirimi surat kaleng berisi ancaman untuk menguak rahasia Morrigan dan gurunya di Society hanya mengajarkan satu hal: semua Wundersmith itu jahat dan Morrigan bukanlah pengecualian. Yang terburuk, satu per satu orang mulai menghilang dan teror mulai bermunculan. Nevermoor, kota fantastis yang magis dan menawarkan perlindungan, kini dilingkupi ketakutan dan kecurigaan …. Dan, besar kemungkinan, Morrigan penyebabnya. Telah diterbitkan di 32 negara. Setelah menerbitkan seri Nevermoor, Jessica Townsend dianggap sebagai J.K. Rowling-nya Australia. Buku pertama seri Nevermoor akan segera difilmkan oleh Twentieth Century Fox. [Mizan, Noura Books, Fantasi, Terjemahan, Novel, Indonesia]
9780399184406	http://books.google.com/books/content?id=e8IPDgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Altered Traits	15	2017	3	6.96	14	Two New York Times–bestselling authors unveil new research showing what meditation can really do for the brain. In the last twenty years, meditation and mindfulness have gone from being kind of cool to becoming an omnipresent Band-Aid for fixing everything from your weight to your relationship to your achievement level. Unveiling here the kind of cutting-edge research that has made them giants in their fields, Daniel Goleman and Richard Davidson show us the truth about what meditation can really do for us, as well as exactly how to get the most out of it. Sweeping away common misconceptions and neuromythology to open readers’ eyes to the ways data has been distorted to sell mind-training methods, the authors demonstrate that beyond the pleasant states mental exercises can produce, the real payoffs are the lasting personality traits that can result. But short daily doses will not get us to the highest level of lasting positive change—even if we continue for years—without specific additions. More than sheer hours, we need smart practice, including crucial ingredients such as targeted feedback from a master teacher and a more spacious, less attached view of the self, all of which are missing in widespread versions of mind training. The authors also reveal the latest data from Davidson’s own lab that point to a new methodology for developing a broader array of mind-training methods with larger implications for how we can derive the greatest benefits from the practice. Exciting, compelling, and grounded in new research, this is one of those rare books that has the power to change us at the deepest level.
9781416539322	http://books.google.com/books/content?id=m-AWQWmnICYC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Einstein	2	2007	4	16.76	16	By the author of the acclaimed bestsellers Benjamin Franklin and Steve Jobs, this is the definitive biography of Albert Einstein. How did his mind work? What made him a genius? Isaacson’s biography shows how his scientific imagination sprang from the rebellious nature of his personality. His fascinating story is a testament to the connection between creativity and freedom. Based on newly released personal letters of Einstein, this book explores how an imaginative, impertinent patent clerk—a struggling father in a difficult marriage who couldn’t get a teaching job or a doctorate—became the mind reader of the creator of the cosmos, the locksmith of the mysteries of the atom, and the universe. His success came from questioning conventional wisdom and marveling at mysteries that struck others as mundane. This led him to embrace a morality and politics based on respect for free minds, free spirits, and free individuals. These traits are just as vital for this new century of globalization, in which our success will depend on our creativity, as they were for the beginning of the last century, when Einstein helped usher in the modern age.
9781506320755	http://books.google.com/books/content?id=sEo9CQAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Encyclopedia of Global Warming and Climate Change, Second Edition	16	2012	5	387.69	17	The First Edition of the Encyclopedia of Global Warming and Climate Change provided a multi-authored, academic yet non-technical resource for students and teachers to understand the importance of global warming, to appreciate the effects of human activity and greenhouse gases around the world, and to learn the history of climate change and the research enterprise examining it. This edition was well received, with notable reviews. Since its publication, the debate over the advent of global warming at least partially brought on by human enterprise has continued to ebb and flow, depending literally on the weather, politics, and media coverage of climate summits and debates. Advances in research also change the discourse as new data is collected and new scientific projects continue to explore and explain global warming and climate change. Thus, a new, Second Edition updates more than half of the original entries and adds new perspectives and content to keep students and researchers up-to-date in a field that has proven provocatively lively.
9781541724693	http://books.google.com/books/content?id=hcrvDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Disordered Cosmos	17	2021	5	4.49	18	From a star theoretical physicist, a journey into the world of particle physics and the cosmos—and a call for a more liberatory practice of science. Winner of the 2021 Los Angeles Times Book Prize in Science & Technology A Finalist for the 2022 PEN/E.O. Wilson Literary Science Writing Award A Smithsonian Magazine Best Science Book of 2021 A Symmetry Magazine Top 10 Physics Book of 2021 An Entropy Magazine Best Nonfiction Book of 2020-2021 A Publishers Weekly Best Nonfiction Book of the Year A Kirkus Reviews Best Nonfiction Book of 2021 A Booklist Top 10 Sci-Tech Book of the Year In The Disordered Cosmos, Dr. Chanda Prescod-Weinstein shares her love for physics, from the Standard Model of Particle Physics and what lies beyond it, to the physics of melanin in skin, to the latest theories of dark matter—along with a perspective informed by history, politics, and the wisdom of Star Trek. One of the leading physicists of her generation, Dr. Chanda Prescod-Weinstein is also one of fewer than one hundred Black American women to earn a PhD from a department of physics. Her vision of the cosmos is vibrant, buoyantly nontraditional, and grounded in Black and queer feminist lineages. Dr. Prescod-Weinstein urges us to recognize how science, like most fields, is rife with racism, misogyny, and other forms of oppression. She lays out a bold new approach to science and society, beginning with the belief that we all have a fundamental right to know and love the night sky. The Disordered Cosmos dreams into existence a world that allows everyone to experience and understand the wonders of the universe.
9783527630189	http://books.google.com/books/content?id=JiJsfP_DiL4C&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Classic and Advanced Ceramics	18	2010	6	156.99	19	Based on the author's lectures to graduate students of geosciences, physics, chemistry and materials science, this didactic handbook covers basic aspects of ceramics such as composition and structure as well as such advanced topics as achieving specific functionalities by choosing the right materials. The focus lies on the thermal transformation processes of natural raw materials to arrive at traditional structural ceramics and on the general physical principles of advanced functional ceramics. The book thus provides practice-oriented information to readers in research, development and engineering on how to understand, make and improve ceramics and derived products, while also serving as a rapid reference for the practitioner. The choice of topics and style of presentation make it equally useful for chemists, materials scientists, engineers and mineralogists.
9781317658351	http://books.google.com/books/content?id=7ZqQBAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Urban Sustainability in Theory and Practice	19	2014	7	43.59	20	Cities are home to the most consequential current attempts at human adaptation and they provide one possible focus for the flourishing of life on this planet. However, for this to be realized in more than an ad hoc way, a substantial rethinking of current approaches and practices needs to occur. Urban Sustainability in Theory and Practice responds to the crises of sustainability in the world today by going back to basics. It makes four major contributions to thinking about and acting upon cities. It provides a means of reflexivity learning about urban sustainability in the process of working practically for positive social development and projected change. It challenges the usually taken-for-granted nature of sustainability practices while providing tools for modifying those practices. It emphasizes the necessity of a holistic and integrated understanding of urban life. Finally it rewrites existing dominant understandings of the social whole such as the triple-bottom line approach that reduce environmental questions to externalities and social questions to background issues. The book is a much-needed practical and conceptual guide for rethinking urban engagement. Covering the full range of sustainability domains and bridging discourses aimed at academics and practitioners, this is an essential read for all those studying, researching and working in urban geography, sustainability assessment, urban planning, urban sociology and politics, sustainable development and environmental studies.
9781444165661	http://books.google.com/books/content?id=H8eOAwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Demographic Methods	19	2014	5	54.49	21	Demography is the study of population structure and change. As modern society becomes ever more complex, it becomes increasingly important to be able to measure accurately all aspects of change in the population, and estimate what its future size and composition might be. This book describes and explains the methods demographers use to analyse population data. Looking at mortality and fertility, population dynamics and population projection, nuptiality and migration, Hinde demonstrates that most demographic methods are applications of certain fundamental principles. This book covers material taught in introductory courses in population analysis, while also including more advanced topics such as parity progression ratios, survival analysis and birth interval analysis. Most chapters are followed by a range of exercises, and a comprehensive set of solutions to these exercises is provided at the end of the book. Quattro and Excel spreadsheet files containing data for all the numerical exercises, plus some additional files of data from recent census and surveys, are available via the Internet.
9781137117816	http://books.google.com/books/content?id=p3YYDAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	50 Years of DNA	20	2016	8	40.73	22	Crick and Watson's discovery of the structure of DNA fifty years ago marked one of the great turning points in the history of science. Biology, immunology, medicine and genetics have all been radically transformed in the succeeding half-century, and the double helix has become an icon of our times. This fascinating exploration of a scientific phenomenon provides a lucid and engaging account of the background and context for the discovery, its significance and afterlife, while a series of essays by leading scientists, historians and commentators offers uniquely individual perspectives on DNA and its impact on modern science and society.
9780486167589	http://books.google.com/books/content?id=NaQ-AwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Thermodynamics and Statistical Mechanics	21	2014	5	14.45	24	Innovative, wide-ranging treatment, suitable for advanced undergraduates and graduate students, covers negative temperatures and heat capacities, general and special relativistic effects, black hole thermodynamics, gravitational collapse, and more. Problems with worked solutions. 1978 edition.
9781429972611	http://books.google.com/books/content?id=i_ihCeNpcaQC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Believing Brain	22	2011	3	19.61	25	“A wonderfully lucid, accessible, and wide-ranging account of the boundary between justified and unjustified belief.” —Sam Harris, New York Times–bestselling author of The Moral Landscape and The End of Faith In this work synthesizing thirty years of research, psychologist, historian of science, and the world’s best-known skeptic Michael Shermer upends the traditional thinking about how humans form beliefs about the world. Simply put, beliefs come first and explanations for beliefs follow. The brain, Shermer argues, is a belief engine. From sensory data flowing in through the senses, the brain naturally begins to look for and find patterns, and then infuses those patterns with meaning. Our brains connect the dots of our world into meaningful patterns that explain why things happen, and these patterns become beliefs. Once beliefs are formed the brain begins to look for and find confirmatory evidence in support of those beliefs, which accelerates the process of reinforcing them, and round and round the process goes in a positive-feedback loop of belief confirmation. Shermer outlines the numerous cognitive tools our brains engage to reinforce our beliefs as truths. Interlaced with his theory of belief, Shermer provides countless real-world examples of how this process operates, from politics, economics, and religion to conspiracy theories, the supernatural, and the paranormal. Ultimately, he demonstrates why science is the best tool ever devised to determine whether or not a belief matches reality. “A must read for everyone who wonders why religious and political beliefs are so rigid and polarized—or why the other side is always wrong, but somehow doesn’t see it.” —Dr. Leonard Mlodinow, physicist and author of The Drunkard’s Walk and The Grand Design (with Stephen Hawking)
9780128160978	http://books.google.com/books/content?id=oXbLDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Encyclopedia of the World’s Biomes	23	2020	5	2663.21	26	Encyclopedia of the World’s Biomes is a unique, five volume reference that provides a global synthesis of biomes, including the latest science. All of the book's chapters follow a common thematic order that spans biodiversity importance, principal anthropogenic stressors and trends, changing climatic conditions, and conservation strategies for maintaining biomes in an increasingly human-dominated world. This work is a one-stop shop that gives users access to up-to-date, informative articles that go deeper in content than any currently available publication. Offers students and researchers a one-stop shop for information currently only available in scattered or non-technical sources Authored and edited by top scientists in the field Concisely written to guide the reader though the topic Includes meaningful illustrations and suggests further reading for those needing more specific information
9781845458140	http://books.google.com/books/content?id=31RhzMMTTdIC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Ethnobotany in the New Europe	24	2010	9	40.34	27	The study of European wild food plants and herbal medicines is an old discipline that has been invigorated by a new generation of researchers pursuing ethnobotanical studies in fresh contexts. Modern botanical and medical science itself was built on studies of Medieval Europeans’ use of food plants and medicinal herbs. In spite of monumental changes introduced in the Age of Discovery and Mercantile Capitalism, some communities, often of immigrants in foreign lands, continue to hold on to old recipes and traditions, while others have adopted and enculturated exotic plants and remedies into their diets and pharmacopoeia in new and creative ways. Now in the 21st century, in the age of the European Union and Globalization, European folk botany is once again dynamically responding to changing cultural, economic, and political contexts. The authors and studies presented in this book reflect work being conducted across Europe’s many regions. They tell the story of the on-going evolution of human-plant relations in one of the most bioculturally dynamic places on the planet, and explore new approaches that link the re-evaluation of plant-based cultural heritage with the conservation and use of biocultural diversity.
9781439193280	http://books.google.com/books/content?id=Br-Ho0rlFGwC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Alexander the Great	2	2011	4	16.76	30	In the first authoritative biography of Alexander the Great written for a general audience in a generation, classicist and historian Philip Freeman tells the remarkable life of the great conqueror. The celebrated Macedonian king has been one of the most enduring figures in history. He was a general of such skill and renown that for two thousand years other great leaders studied his strategy and tactics, from Hannibal to Napoleon, with countless more in between. He flashed across the sky of history like a comet, glowing brightly and burning out quickly: crowned at age nineteen, dead by thirty-two. He established the greatest empire of the ancient world; Greek coins and statues are found as far east as Afghanistan. Our interest in him has never faded. Alexander was born into the royal family of Macedonia, the kingdom that would soon rule over Greece. Tutored as a boy by Aristotle, Alexander had an inquisitive mind that would serve him well when he faced formidable obstacles during his military campaigns. Shortly after taking command of the army, he launched an invasion of the Persian empire, and continued his conquests as far south as the deserts of Egypt and as far east as the mountains of present-day Pakistan and the plains of India. Alexander spent nearly all his adult life away from his homeland, and he and his men helped spread the Greek language throughout western Asia, where it would become the lingua franca of the ancient world. Within a short time after Alexander’s death in Baghdad, his empire began to fracture. Best known among his successors are the Ptolemies of Egypt, whose empire lasted until Cleopatra. In his lively and authoritative biography of Alexander, classical scholar and historian Philip Freeman describes Alexander’s astonishing achievements and provides insight into the mercurial character of the great conqueror. Alexander could be petty and magnanimous, cruel and merciful, impulsive and farsighted. Above all, he was ferociously, intensely competitive and could not tolerate losing—which he rarely did. As Freeman explains, without Alexander, the influence of Greece on the ancient world would surely not have been as great as it was, even if his motivation was not to spread Greek culture for beneficial purposes but instead to unify his empire. Only a handful of people have influenced history as Alexander did, which is why he continues to fascinate us.
9781137103499	http://books.google.com/books/content?id=_LcYDAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Black Death	20	2016	10	91.67	31	A fascinating account of the phenomenon known as the Black Death, this volume offers a wealth of documentary material focused on the initial outbreak of the plague that ravaged the world in the 14th century. A comprehensive introduction that provides important background on the origins and spread of the plague is followed by nearly 50 documents organized into topical sections that focus on the origin and spread of the illness; the responses of medical practitioners; the societal and economic impact; religious responses; the flagellant movement and attacks on Jews provoked by the plague; and the artistic response. Each chapter has an introduction that summarizes the issues explored in the documents; headnotes to the documents provide additional background material. The book contains documents from many countries - including Muslim and Byzantine sources - to give students a variety of perspectives on this devastating illness and its consequences. The volume also includes illustrations, a chronology of the Black Death, and questions to consider.
9780520947573	http://books.google.com/books/content?id=l0Kn-DMl5ZoC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	From the Indian Ocean to the Mediterranean	25	2011	10	40.34	32	Drawing on a rich trove of documents, including correspondence not seen for 300 years, this study explores the emergence and growth of a remarkable global trade network operated by Armenian silk merchants from a small outpost in the Persian Empire. Based in New Julfa, Isfahan, in what is now Iran, these merchants operated a network of commercial settlements that stretched from London and Amsterdam to Manila and Acapulco. The New Julfan Armenians were the only Eurasian community that was able to operate simultaneously and successfully in all the major empires of the early modern world—both land-based Asian empires and the emerging sea-borne empires—astonishingly without the benefits of an imperial network and state that accompanied and facilitated European mercantile expansion during the same period. This book brings to light for the first time the trans-imperial cosmopolitan world of the New Julfans. Among other topics, it explores the effects of long distance trade on the organization of community life, the ethos of trust and cooperation that existed among merchants, and the importance of information networks and communication in the operation of early modern mercantile communities.
9780989311298	http://books.google.com/books/content?id=ugbmAgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Dare to Love	36	2013	1	8.56	48	She arouses his dominant and protective instincts And he will do anything to possess her … And does. When billionaire Ian Dare gets one glimpse of the sensual and irresistible Riley Taylor, he knows that he must have her. But any future he might have with Riley means he’ll have to confront his past—a past he’d rather forget. And that’s something this NFL team owner won’t dare to do—not even for love.
9781612513584	http://books.google.com/books/content?id=GTw4AAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Blitzkrieg Legend	26	2013	10	41.99	33	Here, for the first time in English, is an illuminating German perspective on the decisive blitzkrieg campaign. The account, written by the German historian Karl-Heinz Frieser and edited by American historian John T. Greenwood, provides the definitive explanation for Germany’s startling success and the equally surprising military collapse of France and Britain on the European continent in 1940. In a little over a month, Germany defeated the Allies in battle, a task that had not been achieved in four years of brutal fighting during World War I. First published in 1995 as the official German history of the 1940 campaign, this book goes beyond standard explanations to show that the German victory was not inevitable and that French defeat was not preordained. Contrary to most accounts of the campaign, Frieser’s illustrates that the military systems of both Germany and France were solid and that their campaign plans were sound. The key to victory or defeat, Frieser argues, was the execution of operational plans—both preplanned and ad hoc—amid the eternal Clausewitzian combat factors of friction and the fog of war. He shows why, on the eve of the campaign, the British and French leaders had good cause to be confident and why many German generals were understandably concerned that disaster was looming for them. This study explodes many of the myths concerning German blitzkrieg warfare and the planning for the 1940 campaign. Frieser’s groundbreaking interpretation of the topic has been the subject of discussion since the German edition first appeared. This English translation is published in cooperation with the Association of the United States Army.
9780199798797	http://books.google.com/books/content?id=Xf3h3Z1YQtIC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Ottoman Age of Exploration	27	2010	10	31.43	34	In 1517, the Ottoman Sultan Selim "the Grim" conquered Egypt and brought his empire for the first time in history into direct contact with the trading world of the Indian Ocean. During the decades that followed, the Ottomans became progressively more engaged in the affairs of this vast and previously unfamiliar region, eventually to the point of launching a systematic ideological, military and commercial challenge to the Portuguese Empire, their main rival for control of the lucrative trade routes of maritime Asia. The Ottoman Age of Exploration is the first comprehensive historical account of this century-long struggle for global dominance, a struggle that raged from the shores of the Mediterranean to the Straits of Malacca, and from the interior of Africa to the steppes of Central Asia. Based on extensive research in the archives of Turkey and Portugal, as well as materials written on three continents and in a half dozen languages, it presents an unprecedented picture of the global reach of the Ottoman state during the sixteenth century. It does so through a dramatic recounting of the lives of sultans and viziers, spies, corsairs, soldiers-of-fortune, and women from the imperial harem. Challenging traditional narratives of Western dominance, it argues that the Ottomans were not only active participants in the Age of Exploration, but ultimately bested the Portuguese in the game of global politics by using sea power, dynastic prestige, and commercial savoir faire to create their own imperial dominion throughout the Indian Ocean.
9780465097920	http://books.google.com/books/content?id=cOM4DgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Last Empire	17	2015	10	16.99	35	The New York Times bestselling author of The Gates of Europe offers “a stirring account of an extraordinary moment” in Russian history (Wall Street Journal) On Christmas Day, 1991, President George H. W. Bush addressed the nation to declare an American victory in the Cold War: earlier that day Mikhail Gorbachev had resigned as the first and last Soviet president. The enshrining of that narrative, one in which the end of the Cold War was linked to the disintegration of the Soviet Union and the triumph of democratic values over communism, took center stage in American public discourse immediately after Bush's speech and has persisted for decades -- with disastrous consequences for American standing in the world. As prize-winning historian Serhii Plokhy reveals in The Last Empire, the collapse of the Soviet Union was anything but the handiwork of the United States. Bush, in fact, was firmly committed to supporting Gorbachev as he attempted to hold together the USSR in the face of growing independence movements in its republics. Drawing on recently declassified documents and original interviews with key participants, Plokhy presents a bold new interpretation of the Soviet Union's final months, providing invaluable insight into the origins of the current Russian-Ukrainian conflict and the outset of the most dangerous crisis in East-West relations since the end of the Cold War. Winner of the Lionel Gelber Prize Winner of the Pushkin House Russian Book Prize Choice Outstanding Academic Title BBC History Magazine Best History Book of the Year
9789633860052	http://books.google.com/books/content?id=tf0OEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	One Woman in the War	28	2002	10	22.84	36	Before the publication of this book, Alaine Polcz was widely recognized as a psychologist ministering to the needs of disturbed and incurably ill children and their families, as the author of numerous articles and several books on thanatology, and as the founder of the hospice movement in Hungary. The autobiographic account of the experiences of a woman, then 19-20, in the closing months of the Second World War. When it was first published, in 1991, the book was a revelation of past horrors in Hungary which, until then, had lingered on in the farthest reaches of the national memory as rumor and suspicion about the violent acts committed against women during a time of chaos, havoc, and savagery. The literary world quickly recognized the merits of this book: It was highly praised by Hungarian reviewers, awarded prizes, and has already been translated into French, Rumanian, Slovenian, and Serbian.
9781538149294	http://books.google.com/books/content?id=TdgnEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Historical Dictionary of Afghanistan	29	2021	10	381.5	37	Afghanistan is an extremely complex and nuanced country that has been one of the centers of imperial conflict at least for 150 years. From the Czarist Russia’s march south in the 19th Century threatening British India, three Anglo-Afghan Wars, the Soviet Invasion and occupation of Afghanistan starting in December 1979 and the resulting anti-Soviet Jihad by the Afghan Mujahideen to Kabul’s and their allies’ (U.S. and NATO) conflict with the Taliban, Afghanistan has been one of the centers of important international and regional conflicts and events. Historical Dictionary of Afghanistan, Fifth Edition contains a chronology, an introduction, and an extensive bibliography. The dictionary section has more than 1,000 cross-referenced entries on important personalities as well as aspects of the country’s politics, economy, foreign relations, religion, and culture. This book is an excellent resource for students, researchers, and anyone wanting to know more about Afghanistan.
9781575910796	http://books.google.com/books/content?id=nxC1wF3_IEAC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Images of Nebuchadnezzar	30	2004	4	39.88	39	Images of Nebuchadnezzar attempts to probe the diversity of cultural attitudes reflected in the characterizations of this famous king through an examination of both the original cuneiform sources as well as the accounts of chronographers written in Greek, Roman, and medieval times. Included in this revised and expanded second edition are two new chapters that examine both Nebuchadnezzar's administrative policies and the impact that his death had on both contemporary and later cultures. Both the positive and negative images of the king are explored, with conclusions being developed as to what the authors of the various surviving accounts actually thought the king really was. In the process, the whole nature of historiography in the ancient world is analyzed, and a number of broad conclusions are developed. Anyone who has ever read Second Kings or the books of Daniel and Jeremiah of the Old Testament is familiar with the name of Nebuchadnezzar, the king of Babylon who conquered the kingdom of Judah and destroyed Solomon's temple. As the second member of the Chaldean dynasty of Mesopotamia (626-539 B.C.), he ruled for forty-three years (605-562 B.C.), during which time he also led military campaigns into Syria and Lebanon. He also organized a number of building projects that were to transform Babylon into one of the seven wonders of the ancient world. Among his noteworthy achievements were the construction of massive fortification walls around Babylon, the refurbishing of Marduk's temple in the city, and the building of huge palaces that served as the king's residences. Tales of these legendary achievements, as well as those of his father, Nabopolassar (626-605 B.C.), also found their way into the narratives of a number of Greek, Roman, and medieval historians and chronographers many centuries later. Unfortunately, much of the record of Nebuchadnezzar's achievements that was written in his own time has not survived. Instead, only secondary accounts of his military campaigns or his construction projects in Babylon written in Greek, Latin, Hebrew, or Arabic are available for analysis. These stories vary greatly in content and emphasis and, in many cases, distort much of what we know from Nebuchadnezzar's own sources. The Hebrews, for example, described Nebuchadnezzar's siege of Jerusalem in such a way as to consider it something that should never again be repeated. The Greeks, on the other hand, saw the building projects in Babylon as evidence of almost superhuman achievements, as monuments that were the result of efforts by a king who was almost godlike. Why, then, is there such diversity in the characterizations of Nebuchadnezzar? This book proposes answers to these questions.
9780486830230	http://books.google.com/books/content?id=MeVVDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Twelve Caesars	31	2018	10	12.43	40	One of antiquity's great historical resources, this chronicle portrays the lives and reigns of Julius Caesar and his 11 immediate successors.
9780571279326	http://books.google.com/books/content?id=06sqCwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Battling the Gods	9	2016	11	13.99	41	How new is atheism? In Battling the Gods, Tim Whitmarsh journeys into the ancient Mediterranean to recover the stories of those who first refused the divinities. Long before the Enlightenment sowed the seeds of disbelief in a deeply Christian Europe, atheism was a matter of serious public debate in the Greek world. But history is written by those who prevail, and the Age of Faith mostly suppressed the lively free-thinking voices of antiquity. Tim Whitmarsh brings to life the fascinating ideas of Diagoras of Melos, perhaps the first self-professed atheist; Democritus, the first materialist; and Epicurus and his followers. He shows how the early Christians came to define themselves against atheism, and so suppress the philosophy of disbelief. Battling the Gods is the first book on the origins of the secular values at the heart of the modern state. Authoritative and bold, provocative and humane, it reveals how atheism and doubt, far from being modern phenomena, have intrigued the human imagination for thousands of years.
9780822391531	http://books.google.com/books/content?id=OWfcoMnHU8gC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Goddess and the Nation	32	2010	10	31.25	42	Making the case for a new kind of visual history, The Goddess and the Nation charts the pictorial life and career of Bharat Mata, “Mother India,” the Indian nation imagined as mother/goddess, embodiment of national territory, and unifying symbol for the country’s diverse communities. Soon after Mother India’s emergence in the late nineteenth century, artists, both famous and amateur, began to picture her in various media, incorporating the map of India into her visual persona. The images they produced enabled patriotic men and women in a heterogeneous population to collectively visualize India, affectively identify with it, and even become willing to surrender their lives for it. Filled with illustrations, including 100 in color, The Goddess and the Nation draws on visual studies, gender studies, and the history of cartography to offer a rigorous analysis of Mother India’s appearance in painting, print, poster art, and pictures from the late nineteenth century to the present. By exploring the mutual entanglement of the scientifically mapped image of India and a (Hindu) mother/goddess, Sumathi Ramaswamy reveals Mother India as a figure who relies on the British colonial mapped image of her dominion to distinguish her from the other goddesses of India, and to guarantee her novel status as embodiment, sign, and symbol of national territory. Providing an exemplary critique of ideologies of gender and the science of cartography, Ramaswamy demonstrates that images do not merely reflect history; they actively make it. In The Goddess and the Nation, she teaches us about pictorial ways of learning the form of the nation, of how to live with it—and ultimately to die for it.
9781448163090	http://books.google.com/books/content?id=MNksBgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	A Tale of Love and Darkness	33	2015	4	9.49	43	Discover Amos Oz’s most iconic work in this extraordinary memoir that is at once a great family saga and a magical self-portrait of a writer who witnessed the birth of a nation *OVER 2 MILLION COPIES SOLD WORLDWIDE* ‘A hero of mine, a moral as well as literary giant’ Simon Schama Amos Oz's remarkable, moving story takes us on a seductive journey through his childhood and adolescence, along Jerusalem's war-torn streets in the 1940s and '50s and into a small apartment crowded with books in twelve languages and relatives speaking nearly as many. Caught between them is one small boy with the weight of generations on his shoulders. Oz dives into 120 years of family history and paradox, the saga of a Jewish love-hate affair with Europe that sweeps from Vilna and Odessa, via Poland and Prague, to Israel. Farce and heartbreak, history and humanity make up this story of clashing cultures and lives, of suffering and perseverance, of love and darkness. ‘Oz’s greatest work...not only his autobiography, but in a way the biography of Israel before it was created’ David Grossman, Observer
9780718196813	http://books.google.com/books/content?id=EBD6KEMrY5sC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Third Reich in Power, 1933 - 1939	4	2012	10	12.99	45	The Third Reich in Power examines how it was possible for a group of ideological obsessive to remould a society famous for its sophistication and complexity into a one-party state directed at war and race hate. Richard J. Evans shows how the Nazis won over the hearts and minds of German citizens, twisted science, religion and culture, and transformed the economy, education, law and order to achieve total dominance in German politics and society. Drawing on an extraordinary range of research, blending narrative, description and analysis he creates a picture of a dictatorship consumed by visceral hatreds and ambitions and driven by war.
9781623565251	http://books.google.com/books/content?id=00rsK2Y98gQC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	After Virtue	37	2013	12	26.38	49	Highly controversial when it was first published in 1981, Alasdair MacIntyre's After Virtue has since established itself as a landmark work in contemporary moral philosophy. In this book, MacIntyre sought to address a crisis in moral language that he traced back to a European Enlightenment that had made the formulation of moral principles increasingly difficult. In the search for a way out of this impasse, MacIntyre returns to an earlier strand of ethical thinking, that of Aristotle, who emphasised the importance of 'virtue' to the ethical life. More than thirty years after its original publication, After Virtue remains a work that is impossible to ignore for anyone interested in our understanding of ethics and morality today.
9780141904320	http://books.google.com/books/content?id=a9VxKgui0mEC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Thus Spoke Zarathustra	4	1974	12	9.49	50	'Enigmatic, vatic, emphatic, passionate . . . Nietzsche's works together make a unique statement in the literature of European ideas' A. C. Grayling Nietzsche was one of the most revolutionary thinkers in Western philosophy, and Thus Spoke Zarathustra remains his most influential work. It describes how the ancient Persian prophet Zarathustra descends from his solitude in the mountains to tell the world that God is dead and that the Superman, the human embodiment of divinity, is his successor. With blazing intensity, Nietzsche argues that the meaning of existence is not to be found in religious pieties or meek submission, but in an all-powerful life force: passionate, chaotic and free. Translated with an introduction by R. J. HOLLINGDALE
9780226738840	http://books.google.com/books/content?id=sUYDQIXSEtoC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Concept of the Political	38	2008	12	31.6	51	In this, his most influential work, legal theorist and political philosopher Carl Schmitt argues that liberalism’s basis in individual rights cannot provide a reasonable justification for sacrificing oneself for the state—a critique as cogent today as when it first appeared. George Schwab’s introduction to his translation of the 1932 German edition highlights Schmitt’s intellectual journey through the turbulent period of German history leading to the Hitlerian one-party state. In addition to analysis by Leo Strauss and a foreword by Tracy B. Strong placing Schmitt’s work into contemporary context, this expanded edition also includes a translation of Schmitt’s 1929 lecture “The Age of Neutralizations and Depoliticizations,” which the author himself added to the 1932 edition of the book. An essential update on a modern classic, The Concept of the Political, Expanded Edition belongs on the bookshelf of anyone interested in political theory or philosophy.
9780226748542	http://books.google.com/books/content?id=EvtTaONPMhMC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Natural Questions	38	2010	12	26.16	52	Lucius Annaeus Seneca (4 BCE–65 CE) was a Roman Stoic philosopher, dramatist, statesman, and adviser to the emperor Nero, all during the Silver Age of Latin literature. The Complete Works of Lucius Annaeus Seneca is a fresh and compelling series of new English-language translations of his works in eight accessible volumes. Edited by world-renowned classicists Elizabeth Asmis, Shadi Bartsch, and Martha C. Nussbaum, this engaging collection restores Seneca—whose works have been highly praised by modern authors from Desiderius Erasmus to Ralph Waldo Emerson—to his rightful place among the classical writers most widely studied in the humanities. Written near the end of Seneca’s life, Natural Questions is a work in which Seneca expounds and comments on the natural sciences of his day—rivers and earthquakes, wind and snow, meteors and comets—offering us a valuable look at the ancient scientific mind at work. The modern reader will find fascinating insights into ancient philosophical and scientific approaches to the physical world and also vivid evocations of the grandeur, beauty, and terror of nature.
9780486850801	http://books.google.com/books/content?id=Hw1pEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Story of Philosophy	31	2022	12	11.39	53	Pulitzer Prize–winning author Will Durant chronicles the lives and ideas of several key philosophical thinkers throughout history in this informative yet eminently readable text. An essential read for anyone fascinated by the development of Western philosophy.
9781775410645	http://books.google.com/books/content?id=BspB2DeQXa8C&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Subjection of Women	39	2009	12	5.04	54	John Stuart Mill's 1869 essay The Subjection of Women argues for equality between the sexes, putting forward ideas that were an affront to many at the time. His wife, Harriet Taylor Mill, is credited with co-authoring the essay. The Subjection of Women puts forward a detailed and passionate opposition to the social and legal inequalities imposed on women by society. Mill saw that he was going against the grain of the time, but argued that such inequality was a past relic from a time when might equaled right and that it had no place in the modern world. Inequality between the sexes limited human development as it made half of humanity unable to contribute to society outside of their own homes.
9780307430670	http://books.google.com/books/content?id=XmZxj84kdV0C&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Basic Writings of Existentialism	40	2007	12	14.34	56	Edited and with an Introduction by Gordon Marino Basic Writings of Existentialism, unique to the Modern Library, presents the writings of key nineteenth- and twentieth-century thinkers broadly united by their belief that because life has no inherent meaning humans can discover, we must determine meaning for ourselves. This anthology brings together into one volume the most influential and commonly taught works of existentialism. Contributors include Simone de Beauvoir, Albert Camus, Fyodor Dostoevsky, Ralph Ellison, Martin Heidegger, Søren Kierkegaard, Friedrich Nietzsche, Jean-Paul Sartre, and Miguel de Unamuno y Jugo.
9781139458894	http://books.google.com/books/content?id=DlVtfUxPD14C&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Arguing about Gods	41	2006	12	64.87	57	In this book, Graham Oppy examines arguments for and against the existence of God. He shows that none of these arguments is powerful enough to change the minds of reasonable participants in debates on the question of the existence of God. His conclusion is supported by detailed analyses of the arguments as well as by the development of a theory about the purpose of arguments and the criteria that should be used in judging whether or not arguments are successful. Oppy discusses the work of a wide array of philosophers, including Anselm, Aquinas, Descartes, Locke, Leibniz, Kant, Hume and, more recently, Plantinga, Dembski, White, Dawkins, Bergman, Gale and Pruss.
9780253004475	http://books.google.com/books/content?id=hB4XjaGLflMC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Phenomenological Interpretation of Kant's Critique of Pure Reason	42	1997	12	18.52	58	The eminent philosopher delivers an illuminating interpretation of Kant’s magnum opus in what is itself a significant work of Western philosophy. The text of Martin Heidegger’s 1927–28 university lecture course on Emmanuel Kant’s Critique of Pure Reason presents a close interpretive reading of the first two parts of this masterpiece of modern philosophy. In this course, Heidegger continues the task he enunciated in Being and Time as the problem of dismantling the history of ontology, using temporality as a clue. Heidegger demonstrates that the relation between philosophy, ontology, and fundamental ontology is rooted in the genesis of the modern mathematical sciences. He also shows that objectification of beings as beings is inseparable from knowledge a priori, the central problem of Kant’s Critique. He concludes that objectification rests on the productive power of imagination, a process that involves temporality, which is the basic constitution of humans as beings.
9789089642004	http://books.google.com/books/content?id=4Ff9Cb6ji4MC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Haphazard Reality	43	2010	13	30	59	Summary: Prof. dr. H.B.G. Casimir, fysicus van internationale faam, studeerde en werkte met drie grote figuren van de twintigste-eeuwse natuurkunde: Niels Bohr, Wolfgang Pauli en Paul Ehrenfest. Casimir, zelf een briljant theoreticus, laat in zijn autobiografie de lezer getuige zijn van de revolutionaire ontwikkelingen die leidden tot de kwantumfysica. De invloed en effecten daarvan op onze moderne samenleving zijn vele malen groter dan de eerste atoomfysici konden vermoeden.
9783319331386	http://books.google.com/books/content?id=6u16DAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Introduction to the History of Computing	20	2016	14	70.84	61	Tracing the story of computing from Babylonian counting boards to smartphones, this inspiring textbook provides a concise overview of the key events in the history of computing, together with discussion exercises to stimulate deeper investigation into this fascinating area. Features: provides chapter introductions, summaries, key topics, and review questions; includes an introduction to analogue and digital computers, and to the foundations of computing; examines the contributions of ancient civilisations to the field of computing; covers the first digital computers, and the earliest commercial computers, mainframes and minicomputers; describes the early development of the integrated circuit and the microprocessor; reviews the emergence of home computers; discusses the creation of the Internet, the invention of the smartphone, and the rise of social media; presents a short history of telecommunications, programming languages, operating systems, software engineering, artificial intelligence, and databases.
9781468467352	http://books.google.com/books/content?id=o0jUBwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Uncommon Sense	44	2013	12	98.09	62	J. Robert Oppenheimer, a leading physicist in the Manhattan Project, recognized that scientific inquiry and discovery could no longer be separated from their effect on political decision-making, social responsibility, and human endeavor in general. He openly addressed issues of common concern and as a scientist accepted the responsibility brought about by nuclear physics and the atom bomb. In this collection of essays and speeches, Oppenheimer discusses the shift in scientific awareness and its impact on education, the question of openness in a society forced to keep secrets, the conflict between individual concerns and public and political necessity, the future of science and its effects on future politics---in short, the common and uncommon sense we find in our modern day reality.
9783658120535	http://books.google.com/books/content?id=nQ3NCwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Dual-Process Theories in Moral Psychology	20	2016	12	54.49	63	This anthology offers a unique collection of contributions focusing on the discussion about the so-called dual-process theories within the field of moral psychology. In general, dual-process theories state that in cognitive systems, two sorts of processes can be differentiated: an affective, associative process and an analytical, rule-based process. This distinction recently entered the debate on the relationship between intuitive and rational approaches to explaining the phenomenon of moral judgment. The increasing interest in these theories raises questions concerning their general impact on social contexts. The anthology aims at presenting stepping-stones of an analysis of the merits and drawbacks of this development. For that purpose, the authors discuss general questions concerning the relationship between ethics and empirical sciences, methodological questions, reassessments of established terminology and societal implications of dual-process theories in moral psychology.
9781137556608	http://books.google.com/books/content?id=vfWODAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Remembering the Falklands War	20	2016	10	98.09	64	This book offers an empirically informed understanding of how identity and agency become wholly embedded within practices of media-remembering. It draws upon data collected from the British military, the BBC and Falkland Islanders during the 30th Anniversary of the Falklands war to uniquely offer multiple perspectives on a single ‘remembering’ phenomenon. The study offers an analysis of the convergence, interconnectedness and interdependence of media and remembering, specifically the production, interpretation and negotiation of remembering in the media ecology. In so doing it not only examines the role of media in the formation and sustaining of collective memory but also the ways those who remember or are remembered in media texts become implicated in these processes.
9783030123505	http://books.google.com/books/content?id=3DidDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Confronting the Existential Threat of Dementia	20	2019	3	59.94	65	This book explores how dementia acts as an existential threat, both to people diagnosed with the condition, and to their carers. The authors highlight how dementia not only gradually erodes our most fundamental abilities, but that it does so at a time of life when the resources of individuals, couples, and families are already stretched. While over time many people who are living with dementia are able to adapt to their diagnosis and acknowledge its impact on them, for many others it remains too threatening and painful to do this. The book draws on examples from clinical practice and experimental studies to argue that a range of responses, such as searching for long-dead parents or clinging to previous identities, all represent ways in which people living with dementia attempt to protect themselves against the emotional impact of the condition. Finally, the authors set out new ways of intervening to boost psychological resources and thereby support people in facing the existential threat of dementia.
9783319788197	http://books.google.com/books/content?id=v4pWDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Contemporary Masculinities	20	2018	9	65.39	67	This book assesses the construction of masculinities in relation to appearance, embodiment and emotions by drawing on perspectives in psychology, sociology, gender studies and public health. Brendan Gough questions conventional assumptions about masculinity and men’s health and responds to recent trends in critical studies of masculinities which discuss ‘positive’ or ‘healthy’ masculine identities. The book showcases discursively inflected qualitative research using data sources where men’s own accounts are prioritised: in-depth interviews and online discussion forums. Chapters discuss men’s appearance concerns and activities and examine male mental health, focusing on vulnerability and its management. Current trends and key concepts, including intersectionality, inequalities and embodiment are also considered throughout. This book will appeal to students and academics within social sciences and humanities interested in gender issues in general and masculinity in particular.
9789811569685	http://books.google.com/books/content?id=BFMEEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Self-Determination Theory and Healthy Aging	45	2020	15	98.09	68	This book pioneers evidence-based research on healthy aging through the application of self determination theory (SDT). Its uniqueness is located in the fact that to date, no other work has applied SDT to the empirical study of aging populations. The authors focus on how SDT drives healthy, successful and active aging, and note that the motivation factors underpinning healthy aging are often neglected, or altogether absent, in the existing literature. This edited volume is particularly timely given the expanding aging crisis in many North American, European and Asian contexts. The collection of chapters meets this challenge head-on in comparing these contexts vis-a-vis a broad international scope, and subsequent discussions on important specialty issues in aging, such as hearing and memory loss. The work offers global perspectives on aging, autonomy and associated life challenges, as well as factors relating to the sustainability of healthy aging in terms of physical and mental well-being. This book will be highly relevant to researchers in the SDT community, as well as specialists in aging and gerontology. It will also be of interest to lifespan psychologists and developmental psychologists.
9783319754444	http://books.google.com/books/content?id=LZNRDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Moral Certainty and the Foundations of Morality	20	2018	12	98.09	70	What lies at the foundation of our moral beliefs? If we dig down far enough do we find that our moral values have no ground at all to stand on, and so are apt to collapse upon serious philosophical investigation? This book seeks to answer these and related questions by positing an indubitable foundation for our moral beliefs – they arise from the phenomenon of ‘primary recognition’, and are fundamentally shaped by ‘basic moral certainties’. Drawing on philosophers such as Ludwig Wittgenstein and Knud Ejler Løgstrup, this book draws together insights from both Analytic and Continental philosophy to provide a convincing new picture of our moral foundations. And it does so in a way that eschews moral conservativism and opens the way for a rich understanding of the variety and particularity of our human moral systems, while also keeping a significant place for those moral beliefs that occur universally, across cultures.
9783030025359	http://books.google.com/books/content?id=4Ld9DwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Male Eating Disorders	20	2018	9	59.94	71	This book takes a novel approach to the study of male eating disorders – an area that is often dominated by clinical discourses. The study of eating disorders in men has purportedly suffered from a lack of dedicated attention to personal and socio-cultural aspects. Delderfield tackles this deficiency by spotlighting a set of personal accounts written by a group of men who have experiences of disordered eating. The text presents critical interpretations that aim to situate these experiences in the social and cultural context in which these disorders occur. This discursive work is underpinned by an eclectic scholarly engagement with social psychology and sociology literature around masculinities, embodiment and fatness, belonging, punishment, stigma, and control; leading to understandings about relationships with food, body and self. This is undertaken with a reflexive element, as the personal intersects with the professional. This text will appeal to students, scholars and clinicians in social sciences, humanities, and healthcare studies, including public health.
9783319479767	http://books.google.com/books/content?id=bHg5DwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Phenomenology of Suicide	20	2017	16	98.09	72	This book will help the reader to understand the suicidal mind from a phenomenological point of view, shedding light on the feelings of suicidal individuals and also those of clinicians. In accordance with the importance that the phenomenological approach attaches to subjectivity and sense of self as the starting points for knowledge, emphasis is placed on the need for the clinician to focus on the subjective experiences of the at-risk individual, to set aside prior assumptions, judgments, or interpretations, and to identify ways of bridging gaps in communication associated with negative emotions. The vital importance of empathy is stressed, drawing attention to the insights offered by neuroimaging studies and the role of mirror neurons in social cognition. It is widely acknowledged that when a clinician meets a person who wants to die by suicide, the clinician does not fully understand what is going on inside the mind of that individual. This book recognizes that any approach to suicide prevention must promote understanding of suicidal thoughts and feelings. The awareness that it fosters and the innovative perspectives that it presents will appeal to a wide readership.
9783030320829	http://books.google.com/books/content?id=T-69DwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Identity Structure Analysis and Teacher Mentorship	45	2019	17	54.49	73	This book examines the benefits of applying the Identity Structure Analysis (ISA) to teacher professional development. At present no government, local authority or school is actively applying Identity Structure Analysis to monitor school improvement: in a profession where turnover is extremely high, ISA is framed as a way for professional development to meet the needs of the specific teacher. Examining idiographic ISA analyses as well as practical advice for implementing professional development programs, the authors scrutinise how ISA can be used in conjunction with mentoring to offset teacher turnover. This practical volume will be of interest and value to scholars and researchers of teacher identity and professional development, as well as researchers and policymakers interested in reducing teacher turnover.
9783030250973	http://books.google.com/books/content?id=MnDJDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Aging and Human Nature	45	2020	15	130.79	76	This book focuses on ageing as a topic of philosophical, theological, and historical anthropology. It provides a systematic inventory of fundamental theoretical questions and assumptions involved in the discussion of ageing and old age. What does it mean for human beings to grow old and become more vulnerable and dependent? How can we understand the manifestations of ageing and old age in the human body? How should we interpret the processes of change in the temporal course of a human life? What impact does old age have on the social dimensions of human existence? In order to tackle these questions, the volume brings together internationally distinguished scholars from the fields of philosophy, theology, cultural studies, social gerontology, and ageing studies. The collection of their original articles makes a twofold contribution to contemporary academic discourse. On one hand, it helps to clarify and deepen our understanding of ageing and old age by examining it from the fundamental point of view of philosophical, theological, and historical anthropology. At the same time, it also enhances and expands the discourses of philosophical, theological, and historical anthropology by systematically taking into account that human beings are essentially ageing creatures.
9783031117329	http://books.google.com/books/content?id=E5uGEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Beyond Identities: Human Becomings in Weirding Worlds	45	2022	12	98.09	79	This book is an argument for moving beyond culturally/historically/ethnically/biologically-grounded identity as the necessary foundation of an authentic self. It highlights examples of people who are attempting to inhabit identities they feel are more appropriate to themselves, by deploring the damage done via claims about authentic identity. The sole theme of this book is “becoming beyond identity”. We are not fixed human beings but rather perpetually-dynamic human becomings. As intelligence is enabled or recognized beyond the merely human, we should welcome our continuing evolution from homosapiens, sapiens, into many varieties of intelligences on Earth and the cosmos. This book builds from tiny ripples into a tsunami of examples from conventional identity studies, to Confucian human becomings, to apotemnophilia, to DIY biohacking, to cyborgs, to artilects, to hiveminds, to intelligence in animals, plants and fungi from the Holocene through the beginnings of the precarious, climate change-driven Anthropocene Epoch, with hints far beyond and throughout the cosmos. From a lifetime of work in future studies, anticipation science and space studies, the author balances frank tales of his own experiences and beliefs concerning his uncertain and fluid identities with those of others who tell their stories. In addition to material from academic and popular sources, a few poems further illuminate the scene.
9781349953660	http://books.google.com/books/content?id=QY5aDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Body Disownership in Complex Posttraumatic Stress Disorder	20	2018	3	108.99	80	This book explores the long-term outcomes of severe and ongoing trauma—particularly complex posttraumatic stress disorder (C-PTSD)—from phenomenological and cognitive perspectives. For example, C-PTSD can result in impairments at the body-schema level. In order to survive, trauma victims may conduct their lives at the body-image level, thus producing a mismatch between body schema and body image. In turn, as in the case of somatoparaphrenia and body integrity identity disorder, this incongruity can result in body disownership, which will affect long-term outcomes of severe and ongoing trauma.
9783031273742	http://books.google.com/books/content?id=fkG8EAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Philosophy of Race	45	2023	12	76.29	81	Philosophy of Race: An Introduction provides plainly written access to a new subfield that has been in the background of philosophy since Plato and Aristotle. The second edition is updated to include contemporary developments such as digital racisms, metaphysical othering and metaphysical racism, and the rise of populist movements. Its focus has also been expanded to address non-white racial groups in the Americas, Europe, and beyond, such as the Roma and Uighur people. Part I provides an overview of ideas of race and ethnicity in the philosophical canon, egalitarian traditions, race in biology, and race in American and Continental Philosophy. Part II addresses race as it operates in life through colonialism and development, social constructions and institutions, racism, political philosophy, gender, and populist movements. This book constructs an outline that will serve as a resource for students, nonspecialists, and general readers in thinking, talking, and writing about philosophy of race.
9783319341170	http://books.google.com/books/content?id=2gQtDQAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Pride and Authenticity	20	2016	12	54.49	82	This book explores the morality of pride, a value that has been condemned through history and is still largely unwelcome in many societies. The author explores the nature of the self and free will, and how pride links to technology and rational theology. It refers to the work of Lionel Trilling, Allan Bloom, Charles Taylor and Heidegger on authenticity; Jacob Burckhardt, Stephen Toulmin, Max Weber and Mark Lilla on modernity; Christine Korsgaard on the self; John Rawls and Ruth Benedict on morality; and the Stoics and Kant on free will.
9783030337629	http://books.google.com/books/content?id=U2vDDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Beyond the Psychology Industry	45	2019	3	98.09	83	This book provides a scholarly yet accessible approach to critical psychology, specifically discussing therapeutic practices that are possible outside of the mainstream psychology industry. While there are many books that deconstruct or dismantle clinical psychology, few provide a compendium of potential alternatives to mainstream practice. Focusing on five main themes in reference to this objective: suffering, decolonization, dialogue, feminism and the arts, these pages explore types of personal inquiry, cultural knowledge or community action that might help explain and heal psychological pain beyond the confines of the therapy room. Chapters focus on the role of cultural knowledge, including spiritual traditions, relational being, art, poetry, feminism and indigenous systems in promoting healing and on community-based-initiatives, including open dialogue, justice-based collaboration and social prescribing. Beyond the Psychology Industry will be of interest to researchers, clinical psychologists, therapists, academics in mental health, and cultural psychologists.
9781587683626	http://books.google.com/books/content?id=ETsoBgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Ethics and Spirituality	59	2014	11	24.18	131	This volume compiles writings by leading moral theologians and ethicists on an important, emerging topic in the field of ethics. As spirituality asserts its broad humanistic interdisciplinarity, and moral theology emerges from its fixation on sin to address broader questions of human formation and Christian discipleship, the need for the two disciplines to be in dialogue is clear.
9783030455866	http://books.google.com/books/content?id=K9fsDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Overcoming Polarization in the Public Square	45	2020	12	87.19	84	This book describes how civic dialogue can serve as an antidote to a polarized public square. It argues that when pervasive polarization renders rational and fact-based argumentation ineffective, we first need to engage in a way that builds trust. Civic dialogue is a form of structured discourse that utilizes first-person narratives in order to promote trust, openness, and mutual understanding. By creating a dialogic structure that encourages listening and reflection, particularities and differences about fraught identities can be expressed in such a way that leads to the possibility of connecting through our fundamental, shared, and deeply felt humanity. Drawing on Plato, Buber, Gadamer, Dewey, cognitive bias research, as well as the work of dialogue practitioners, Lauren Swayne Barthold provides a sustained defense of civic dialogue as an effective strategy for avoiding futile political arguments and for creating pluralistic democratic communities.
9781641130042	http://books.google.com/books/content?id=N9g1DwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	SELF - Driving Positive Psychology and Wellbeing	46	2017	3	85.82	85	Research on the Self relates to various phenomena including self?esteem, self?concept, self?verification, self?awareness, identity, self?efficacy, passion, self?determination, goals etc. that are predictive of optimal functioning and well?being. Such a research endeavor is consistent with the positive psychology movement focusing on the scientific study of what makes people psychologically healthy, happy, and satisfied in their lives, as well as on their strengths and virtues. The positive psychology movement cultivates a sensible approach to optimal human functioning and well?being in various life contexts. Chapters in this volume will illustrate some of the best of the research on the interplay between the self and positive psychology, to show the potential of this research for transforming our societies. SELF – Driving Positive Psychology and Well?being thus provides a unique insight into self and its fundamental role for well?being. This volume is intended to develop both theoretical and methodological ideas and to present empirical evidence of various phenomenon important for well ?being. The scope of the volume is thus very broad, and provides a framework for the development of the chapter as authors see most appropriate.
9783030249182	http://books.google.com/books/content?id=G2SsDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Films of Lars von Trier and Philosophy	45	2019	18	59.94	89	The films of Lars von Trier offer unique opportunities for thinking deeply about how Philosophy and Cinema speak to one another. The book addresses von Trier’s films in order of their release. The earlier chapters discuss his Golden Heart trilogy and USA: Land of Opportunities series by addressing issues of potential misogyny, ethical critique, and racial justice. The later chapters focus on his Depression Trilogy and address the undermining of gender binaries, the psychoanalytic meaning of the sacrifice of children and depression, and philosophical questions provoked by the depiction of the end of the world. Taken together, the volume explores the topics of Philosophical Psychology, Social Theory, Political Theory, Theories of the Self, Philosophy of Race, and Feminist Thought, and opens a conversation about von Trier’s important work.
9783319954387	http://books.google.com/books/content?id=ATtpDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Learner Narratives of Translingual Identities	20	2018	19	98.09	91	This book addresses translingual identities through an innovative multimodal analysis of the language learning histories of a class of advanced learners of English in Japan who grew up between two or more languages. The author explores both the translingual experiences of those in the classroom and how they use language and gesture when describing their experiences to each other. This approach uses three perspectives: it looks at the worlds and identities the interviewees construct for themselves; at their interpersonal communication; and at the way they frame their experience. Finally, it offers some lessons based on the observations of the class which reveal the values they share and the key to their success as language learners. It will appeal to applied linguistic and educational researchers, particularly those with an interest in narrative approaches to exploring educational contexts, as well as language educators and policy makers interested in gaining a learner perspective on language learning.
9780132119177	http://books.google.com/books/content?id=5wBQEp6ruIAC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Pragmatic Programmer	47	1999	14	25.06	92	What others in the trenches say about The Pragmatic Programmer... “The cool thing about this book is that it’s great for keeping the programming process fresh. The book helps you to continue to grow and clearly comes from people who have been there.” — Kent Beck, author of Extreme Programming Explained: Embrace Change “I found this book to be a great mix of solid advice and wonderful analogies!” — Martin Fowler, author of Refactoring and UML Distilled “I would buy a copy, read it twice, then tell all my colleagues to run out and grab a copy. This is a book I would never loan because I would worry about it being lost.” — Kevin Ruland, Management Science, MSG-Logistics “The wisdom and practical experience of the authors is obvious. The topics presented are relevant and useful.... By far its greatest strength for me has been the outstanding analogies—tracer bullets, broken windows, and the fabulous helicopter-based explanation of the need for orthogonality, especially in a crisis situation. I have little doubt that this book will eventually become an excellent source of useful information for journeymen programmers and expert mentors alike.” — John Lakos, author of Large-Scale C++ Software Design “This is the sort of book I will buy a dozen copies of when it comes out so I can give it to my clients.” — Eric Vought, Software Engineer “Most modern books on software development fail to cover the basics of what makes a great software developer, instead spending their time on syntax or technology where in reality the greatest leverage possible for any software team is in having talented developers who really know their craft well. An excellent book.” — Pete McBreen, Independent Consultant “Since reading this book, I have implemented many of the practical suggestions and tips it contains. Across the board, they have saved my company time and money while helping me get my job done quicker! This should be a desktop reference for everyone who works with code for a living.” — Jared Richardson, Senior Software Developer, iRenaissance, Inc. “I would like to see this issued to every new employee at my company....” — Chris Cleeland, Senior Software Engineer, Object Computing, Inc. “If I’m putting together a project, it’s the authors of this book that I want. . . . And failing that I’d settle for people who’ve read their book.” — Ward Cunningham Straight from the programming trenches, The Pragmatic Programmer cuts through the increasing specialization and technicalities of modern software development to examine the core process--taking a requirement and producing working, maintainable code that delights its users. It covers topics ranging from personal responsibility and career development to architectural techniques for keeping your code flexible and easy to adapt and reuse. Read this book, and you'll learn how to Fight software rot; Avoid the trap of duplicating knowledge; Write flexible, dynamic, and adaptable code; Avoid programming by coincidence; Bullet-proof your code with contracts, assertions, and exceptions; Capture real requirements; Test ruthlessly and effectively; Delight your users; Build teams of pragmatic programmers; and Make your developments more precise with automation. Written as a series of self-contained sections and filled with entertaining anecdotes, thoughtful examples, and interesting analogies, The Pragmatic Programmer illustrates the best practices and major pitfalls of many different aspects of software development. Whether you're a new coder, an experienced programmer, or a manager responsible for software projects, use these lessons daily, and you'll quickly see improvements in personal productivity, accuracy, and job satisfaction. You'll learn skills and develop habits and attitudes that form the foundation for long-term success in your career. You'll become a Pragmatic Programmer.
9781449369897	http://books.google.com/books/content?id=vbQlDQAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Introduction to Machine Learning with Python	48	2016	14	41.96	94	Machine learning has become an integral part of many commercial applications and research projects, but this field is not exclusive to large companies with extensive research teams. If you use Python, even as a beginner, this book will teach you practical ways to build your own machine learning solutions. With all the data available today, machine learning applications are limited only by your imagination. You’ll learn the steps necessary to create a successful machine-learning application with Python and the scikit-learn library. Authors Andreas Müller and Sarah Guido focus on the practical aspects of using machine learning algorithms, rather than the math behind them. Familiarity with the NumPy and matplotlib libraries will help you get even more from this book. With this book, you’ll learn: Fundamental concepts and applications of machine learning Advantages and shortcomings of widely used machine learning algorithms How to represent data processed by machine learning, including which data aspects to focus on Advanced methods for model evaluation and parameter tuning The concept of pipelines for chaining models and encapsulating your workflow Methods for working with text data, including text-specific processing techniques Suggestions for improving your machine learning and data science skills
9781351816151	http://books.google.com/books/content?id=0g1mDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Real-Time Rendering, Fourth Edition	49	2018	14	90.46	96	Thoroughly updated, this fourth edition focuses on modern techniques used to generate synthetic three-dimensional images in a fraction of a second. With the advent of programmable shaders, a wide variety of new algorithms have arisen and evolved over the past few years. This edition discusses current, practical rendering methods used in games and other applications. It also presents a solid theoretical framework and relevant mathematics for the field of interactive computer graphics, all in an approachable style. New to this edition: new chapter on VR and AR as well as expanded coverage of Visual Appearance, Advanced Shading, Global Illumination, and Curves and Curved Surfaces.
9780827200593	http://books.google.com/books/content?id=4kTFoHYw-c8C&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Addiction and Spirituality	60	2012	3	29.27	132	Religious and secular counselors from a variety of disciplines share their basic approaches in working with addicted persons and their understandings of the spiritual dimension in treatment and recovery.
9780134865874	http://books.google.com/books/content?id=ZvSfDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Definitive Guide to DAX	50	2019	14	44.68	99	Now expanded and updated with modern best practices, this is the most complete guide to Microsoft’s DAX language for business intelligence, data modeling, and analytics. Expert Microsoft BI consultants Marco Russo and Alberto Ferrari help you master everything from table functions through advanced code and model optimization. You’ll learn exactly what happens under the hood when you run a DAX expression, and use this knowledge to write fast, robust code. This edition focuses on examples you can build and run with the free Power BI Desktop, and helps you make the most of the powerful syntax of variables (VAR) in Power BI, Excel, or Analysis Services. Want to leverage all of DAX’s remarkable capabilities? This no-compromise “deep dive” is exactly what you need. Perform powerful data analysis with DAX for Power BI, SQL Server, and Excel · Master core DAX concepts, including calculated columns, measures, and calculation groups · Work efficiently with basic and advanced table functions · Understand evaluation contexts and the CALCULATE and CALCULATETABLE functions · Perform time-based calculations · Use calculation groups and calculation items · Use syntax of variables (VAR) to write more readable, maintainable code · Express diverse and unusual relationships with DAX, including many-to-many relationships and bidirectional filters · Master advanced optimization techniques, and improve performance in aggregations · Optimize data models to achieve better compression · Measure DAX query performance with DAX Studio and learn how to optimize your DAX
9780321638007	http://books.google.com/books/content?id=kCTMFpEcIOwC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Advanced Programming in the UNIX Environment	51	2013	14	34.87	101	For more than twenty years, serious C programmers have relied on one book for practical, in-depth knowledge of the programming interfaces that drive the UNIX and Linux kernels: W. Richard Stevens’ Advanced Programming in the UNIX® Environment. Now, once again, Rich’s colleague Steve Rago has thoroughly updated this classic work. The new third edition supports today’s leading platforms, reflects new technical advances and best practices, and aligns with Version 4 of the Single UNIX Specification. Steve carefully retains the spirit and approach that have made this book so valuable. Building on Rich’s pioneering work, he begins with files, directories, and processes, carefully laying the groundwork for more advanced techniques, such as signal handling and terminal I/O. He also thoroughly covers threads and multithreaded programming, and socket-based IPC. This edition covers more than seventy new interfaces, including POSIX asynchronous I/O, spin locks, barriers, and POSIX semaphores. Most obsolete interfaces have been removed, except for a few that are ubiquitous. Nearly all examples have been tested on four modern platforms: Solaris 10, Mac OS X version 10.6.8 (Darwin 10.8.0), FreeBSD 8.0, and Ubuntu version 12.04 (based on Linux 3.2). As in previous editions, you’ll learn through examples, including more than ten thousand lines of downloadable, ISO C source code. More than four hundred system calls and functions are demonstrated with concise, complete programs that clearly illustrate their usage, arguments, and return values. To tie together what you’ve learned, the book presents several chapter-length case studies, each reflecting contemporary environments. Advanced Programming in the UNIX® Environment has helped generations of programmers write code with exceptional power, performance, and reliability. Now updated for today’s systems, this third edition will be even more valuable.
9783662029459	http://books.google.com/books/content?id=5TP6CAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	A Course in Computational Algebraic Number Theory	44	2013	20	62.12	103	A description of 148 algorithms fundamental to number-theoretic computations, in particular for computations related to algebraic number theory, elliptic curves, primality testing and factoring. The first seven chapters guide readers to the heart of current research in computational algebraic number theory, including recent algorithms for computing class groups and units, as well as elliptic curve computations, while the last three chapters survey factoring and primality testing methods, including a detailed description of the number field sieve algorithm. The whole is rounded off with a description of available computer packages and some useful tables, backed by numerous exercises. Written by an authority in the field, and one with great practical and teaching experience, this is certain to become the standard and indispensable reference on the subject.
9780387858203	http://books.google.com/books/content?id=2hFG21Cp2qcC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Recommender Systems Handbook	44	2010	14	183.36	104	The explosive growth of e-commerce and online environments has made the issue of information search and selection increasingly serious; users are overloaded by options to consider and they may not have the time or knowledge to personally evaluate these options. Recommender systems have proven to be a valuable way for online users to cope with the information overload and have become one of the most powerful and popular tools in electronic commerce. Correspondingly, various techniques for recommendation generation have been proposed. During the last decade, many of them have also been successfully deployed in commercial environments. Recommender Systems Handbook, an edited volume, is a multi-disciplinary effort that involves world-wide experts from diverse fields, such as artificial intelligence, human computer interaction, information technology, data mining, statistics, adaptive user interfaces, decision support systems, marketing, and consumer behavior. Theoreticians and practitioners from these fields continually seek techniques for more efficient, cost-effective and accurate recommender systems. This handbook aims to impose a degree of order on this diversity, by presenting a coherent and unified repository of recommender systems’ major concepts, theories, methodologies, trends, challenges and applications. Extensive artificial applications, a variety of real-world applications, and detailed case studies are included. Recommender Systems Handbook illustrates how this technology can support the user in decision-making, planning and purchasing processes. It works for well known corporations such as Amazon, Google, Microsoft and AT&T. This handbook is suitable for researchers and advanced-level students in computer science as a reference.
9781119403739	http://books.google.com/books/content?id=QvRgDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Human Impact on the Natural Environment	18	2018	14	53.99	108	A brand new edition of the definitive textbook on humankind’s impact on the Earth’s environment—now in full color This classic text explores the multitude of impacts that humans have had over time upon vegetation, animals, soils, water, landforms, and the atmosphere. It considers the ways in which climate changes and modifications in land cover may change the environment in coming decades. Thoroughly revised to cover the remarkable transformation in interest that humans are having in the environment, this book examines previously uncovered topics, such as rewilding, ecosystem services, techniques for study, novel and no analogue ecosystems, and more. It also presents the latest views on big themes such as human origins, the anthropocene, domestication, extinctions, and ecological invasions. Extensively re-written, Human Impact on the Natural Environment, Eighth Edition contains many new and updated statistical tables, figures, and references. It offers enlightening chapters that look at the past and present state of the world—examining our impact on the land itself and the creatures that inhabit it; the oceans, lakes, rivers and streams; and the climate and atmosphere. The book also takes a deep look at our future impact on the planet and its resources—our affect on the coastal environments, the cryosphere and the drylands, as well as the hydrological and geomorphological impacts. Fully updated to take account of recent advances in our understanding of global warming and other phenomena Offers current opinions on such topics as human origins, the anthropocene, domestication, extinctions, and ecological invasions Features a full-color presentation to allow for more and clearer photographs and diagrams Contains more international case studies than previous editions to balance UK examples Human Impact on the Natural Environment is essential reading for undergraduates in geography and environmental science, and for those who want a thorough, wide-ranging and balanced overview of the impacts of humans upon natural processes and systems from the Stone Age to the Anthropocene and who wish to understand the major environmental issues that concern the human race at the present time.
9780826199348	http://books.google.com/books/content?id=J2X0AwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Spiritual Competency in Psychotherapy	61	2014	3	65.62	133	"Reading the book Spiritual Competency in Psychotherapy was like having a series of extended conversations with a good friend about what really matters in psychotherapy and life. Philip Brownell generously shares his experiences, insights, knowledge, questions, and struggles about spirituality and psychotherapy in this book. By the time we finished reading it, we felt grateful for the gems of insight we discovered... Brownell is honest and authentic throughout his book as he portrays how religion and spirituality can be both a source of emotional distress and a powerful healing resource. As readers of the book enjoy their own ìconversationsî with Brownell, we are convinced they will be rewarded with rich insights into how spirituality can be integrated into psychotherapy in a mature, competent, and ethical manner."--P. Scott Richards and Peter W. Sanders, PsycCRITIQUES Historically, mental health clinicians were trained to refer clientsí spiritual issues to pastoral professionals. However, the current requirement for competence with diverse cultural concerns in counseling and psychotherapy may include those of a religious nature. Using a nonsectarian approach that can complement a wide range of psychotherapeutic orientations, this practical guide helps therapists and counselors gain competence in working with clients who are dealing with spiritual issues in their lives. Written by an experienced clinical psychologist who is also an ordained clergyman, the book describes how to work effectively and ethically with clients of all faiths who present spiritual questions, problems, and unfinished spiritual or religious business. The book offers counselors and psychotherapists who lack experience or comfort in dealing with spiritual issues (especially those who have not worked out their own approaches to spirituality) ways of understanding the nature of spirituality. It orients clinicians to respectfully help clients who have spiritual and religious issues. It provides basic information about Western and Eastern spiritual worldviews and provides a basic framework for competently addressing spiritual issues for clients of any faith. The book discusses four ways in which spirituality can inform psychotherapy, including spiritual work in the context of a therapeutic relationship, in the interpretation of experience, and in the movement to enactment. It addresses specific issues therapists may encounter such as clientsí uncertainties in faith, struggles with oppressively rigid faith communities, grief and loss, and abuse at the hands of religious community leaders. Specific recommendations for providing therapeutic help as well as case examples drawn from actual practice provide practical guidelines for enhancing spiritual competency in psychotherapy. Key Features: Provides practical guidelines for counseling clients about a variety of spiritual issues Includes approaches that can be incorporated into a wide range of psychotherapeutic modalities Helps clinicians to understand clientsí spiritual perspectives in order to suggest effective interventions Addresses specific spiritual or religious concerns that clients often make known, providing illustrative case examples Presents an open window through which the reader might gaze upon spiritual life so as to grasp its nature and more fully understand religious and spiritual people
9783985947492	http://books.google.com/books/content?id=bEk6EAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	A House of Pomegranates	72	2021	22	3.49	157	A House of Pomegranates - Oscar Wilde - A House of Pomegranates is a collection of four fairy tales by Oscar Wilde, first published in 1891; The Young King (about the illegitimate son of a king's daughter); The Birthday Of The Infanta (about a hunchbacked dwarf found in the woods by courtiers of the King of Spain); The Fisherman And His Soul (about a young Fisherman who finds a Mermaid and wants nothing more than to marry her, but he cannot); and, The Star-Child (an infant boy found abandoned in the woods by a poor woodcutter).
9781441999610	http://books.google.com/books/content?id=4v5VOTZ-vMcC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Geometric Methods and Applications	44	2011	20	87.19	109	This book is an introduction to the fundamental concepts and tools needed for solving problems of a geometric nature using a computer. It attempts to fill the gap between standard geometry books, which are primarily theoretical, and applied books on computer graphics, computer vision, robotics, or machine learning. This book covers the following topics: affine geometry, projective geometry, Euclidean geometry, convex sets, SVD and principal component analysis, manifolds and Lie groups, quadratic optimization, basics of differential geometry, and a glimpse of computational geometry (Voronoi diagrams and Delaunay triangulations). Some practical applications of the concepts presented in this book include computer vision, more specifically contour grouping, motion interpolation, and robot kinematics. In this extensively updated second edition, more material on convex sets, Farkas’s lemma, quadratic optimization and the Schur complement have been added. The chapter on SVD has been greatly expanded and now includes a presentation of PCA. The book is well illustrated and has chapter summaries and a large number of exercises throughout. It will be of interest to a wide audience including computer scientists, mathematicians, and engineers. Reviews of first edition: "Gallier's book will be a useful source for anyone interested in applications of geometrical methods to solve problems that arise in various branches of engineering. It may help to develop the sophisticated concepts from the more advanced parts of geometry into useful tools for applications." (Mathematical Reviews, 2001) "...it will be useful as a reference book for postgraduates wishing to find the connection between their current problem and the underlying geometry." (The Australian Mathematical Society, 2001)
9783662539330	http://books.google.com/books/content?id=FT5RDgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Enterprise Architecture at Work	20	2017	14	62.12	110	Lankhorst and his co‐authors present ArchiMate® 3.0, enterprise modelling language that captures the complexity of architectural domains and their relations and allows the construction of integrated enterprise architecture models. They provide architects with concrete instruments that improve their architectural practice. As this is not enough, they additionally present techniques and heuristics for communicating with all relevant stakeholders about these architectures. Since an architecture model is useful not only for providing insight into the current or future situation but can also be used to evaluate the transition from ‘as‐is’ to ‘to‐be’, the authors also describe analysis methods for assessing both the qualitative impact of changes to an architecture and the quantitative aspects of architectures, such as performance and cost issues. The modelling language presented has been proven in practice in many real‐life case studies and has been adopted by The Open Group as an international standard. So this book is an ideal companion for enterprise IT or business architects in industry as well as for computer or management science students studying the field of enterprise architecture. This fourth edition of the book has been completely reworked to be compatible with ArchiMate® 3.0, and it includes a new chapter relating this new version to other standards. New sections on capability analysis, risk analysis, and business architecture in general have also been introduced.
9780262284134	http://books.google.com/books/content?id=pyo3AgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Half-Real	52	2011	21	22.01	111	An in-depth analysis of game development and rules and fiction in video games—with concrete examples, including The Legend of Zelda, Grand Theft Auto, and more A video game is half-real: we play by real rules while imagining a fictional world. We win or lose the game in the real world, but we slay a dragon (for example) only in the world of the game. In this thought-provoking study, Jesper Juul examines the constantly evolving tension between rules and fiction in video games. Discussing games from Pong to The Legend of Zelda, from chess to Grand Theft Auto, he shows how video games are both a departure from and a development of traditional non-electronic games. The book combines perspectives from such fields as literary and film theory, computer science, psychology, economic game theory, and game studies, to outline a theory of what video games are, how they work with the player, how they have developed historically, and why they are fun to play. Locating video games in a history of games that goes back to Ancient Egypt, Juul argues that there is a basic affinity between games and computers. Just as the printing press and the cinema have promoted and enabled new kinds of storytelling, computers work as enablers of games, letting us play old games in new ways and allowing for new kinds of games that would not have been possible before computers. Juul presents a classic game model, which describes the traditional construction of games and points to possible future developments. He examines how rules provide challenges, learning, and enjoyment for players, and how a game cues the player into imagining its fictional world. Juul’s lively style and eclectic deployment of sources will make Half-Real of interest to media, literature, and game scholars as well as to game professionals and gamers.
9781461469407	http://books.google.com/books/content?id=V-O5BAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Search Methodologies	44	2013	7	98.09	112	The first edition of Search Methodologies: Introductory Tutorials in Optimization and Decision Support Techniques was originally put together to offer a basic introduction to the various search and optimization techniques that students might need to use during their research, and this new edition continues this tradition. Search Methodologies has been expanded and brought completely up to date, including new chapters covering scatter search, GRASP, and very large neighborhood search. The chapter authors are drawn from across Computer Science and Operations Research and include some of the world’s leading authorities in their field. The book provides useful guidelines for implementing the methods and frameworks described and offers valuable tutorials to students and researchers in the field. “As I embarked on the pleasant journey of reading through the chapters of this book, I became convinced that this is one of the best sources of introductory material on the search methodologies topic to be found. The book’s subtitle, “Introductory Tutorials in Optimization and Decision Support Techniques”, aptly describes its aim, and the editors and contributors to this volume have achieved this aim with remarkable success. The chapters in this book are exemplary in giving useful guidelines for implementing the methods and frameworks described.” Fred Glover, Leeds School of Business, University of Colorado Boulder, USA “[The book] aims to present a series of well written tutorials by the leading experts in their fields. Moreover, it does this by covering practically the whole possible range of topics in the discipline. It enables students and practitioners to study and appreciate the beauty and the power of some of the computational search techniques that are able to effectively navigate through search spaces that are sometimes inconceivably large. I am convinced that this second edition will build on the success of the first edition and that it will prove to be just as popular.” Jacek Blazewicz, Institute of Computing Science, Poznan University of Technology and Institute of Bioorganic Chemistry, Polish Academy of Sciences
9780132119160	http://books.google.com/books/content?id=Yq35BY5Fk3gC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Mythical Man-Month	53	1995	14	21.79	114	Few books on software project management have been as influential and timeless as The Mythical Man-Month. With a blend of software engineering facts and thought-provoking opinions, Fred Brooks offers insight for anyone managing complex projects. These essays draw from his experience as project manager for the IBM System/360 computer family and then for OS/360, its massive software system. Now, 20 years after the initial publication of his book, Brooks has revisited his original ideas and added new thoughts and advice, both for readers already familiar with his work and for readers discovering it for the first time. The added chapters contain (1) a crisp condensation of all the propositions asserted in the original book, including Brooks' central argument in The Mythical Man-Month: that large programming projects suffer management problems different from small ones due to the division of labor; that the conceptual integrity of the product is therefore critical; and that it is difficult but possible to achieve this unity; (2) Brooks' view of these propositions a generation later; (3) a reprint of his classic 1986 paper "No Silver Bullet"; and (4) today's thoughts on the 1986 assertion, "There will be no silver bullet within ten years."
9780471783831	http://books.google.com/books/content?id=3P2zY3X43EAC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Beginning Algorithms	18	2005	14	32.99	115	Beginning Algorithms A good understanding of algorithms, and the knowledge of when to apply them, is crucial to producing software that not only works correctly, but also performs efficiently. This is the only book to impart all this essential information-from the basics of algorithms, data structures, and performance characteristics to the specific algorithms used in development and programming tasks. Packed with detailed explanations and instructive examples, the book begins by offering you some fundamental data structures and then goes on to explain various sorting algorithms. You'll then learn efficient practices for storing and searching by way of hashing, trees, sets, and maps. The authors also share tips on optimization techniques and ways to avoid common performance pitfalls. In the end, you'll be prepared to build the algorithms and data structures most commonly encountered in day-to-day software development. What you will learn from this book The basics of algorithms, such as iteration and recursion Elementary data structures such as lists, stacks, and queues Basic and advanced sorting algorithms including insertion sort, quicksort, and shell sort Advanced data structures such as binary trees, ternary trees, and heaps Algorithms for string searching, string matching, hashing, and computational geometry How to use test-driven development techniques to ensure your code works as intended How to dramatically improve the performance of your code with hands-on techniques for profiling and optimization Who this book is for This book is for anyone who develops applications, or is just beginning to do so, and is looking to understand algorithms and data structures. An understanding of computer programming is beneficial. Wrox Beginning guides are crafted to make learning programming languages and technologies easier than you think, providing a structured, tutorial format that will guide you through all the techniques involved.
9781462510139	http://books.google.com/books/content?id=DP7jpzngHJ0C&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Handbook of the Psychology of Religion and Spirituality, Second Edition	54	2013	3	70.85	117	Widely regarded as the definitive reference, this volume comprehensively examines the psychological processes associated with religion and spirituality. Leading scholars from multiple psychological subdisciplines present developmental, cognitive, social psychological, cultural, and clinical perspectives on this core aspect of human experience. The forms and functions of religious practices and rituals, conversion experiences, and spiritual struggles are explored. Other key topics include religion as a meaning system, religious influences on prosocial and antisocial behavior, and connections to health, coping, and psychotherapy. New to This Edition *Two chapters on cross-cultural issues. *Chapters on spiritual goals, emotional values, and mindfulness. *Reflects significant theoretical and empirical developments in the field. *Many new authors and extensively revised chapters. *Robust index amplifies the volume's usefulness as a reference tool. A Choice Outstanding Academic Title
9781461690887	http://books.google.com/books/content?id=lMBnAgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Merging of Theology and Spirituality	55	2006	11	50.09	119	While acknowledging the inherent tension between evangelicals who emphasize theological propositions and those who emphasize personal experience, Alister McGrath believes that spirituality represents the interface between ideas and life, between Christian theology and human existence. The book explores the centrality of McGrath's theology in the development of his views on spirituality. McGrath does not approach spirituality from a theological void, but instead uses his theological perspective as the foundation. Through detailed examination of McGrath's previous work and the writing of other evangelicals, The Merging of Theology and Spirituality offers an overview of a unique thinker's contributions and a guide for future theological and spiritual exploration.
9781000958218	http://books.google.com/books/content?id=KLnLEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Changing Cultures of Ageing and Spirituality	56	2023	11	54.49	120	This book addresses important issues of ageing and spirituality and reflects on the impact of culture on both constructs. The papers are contemporary in that they include excerpts of cultural impact on spirituality from New Zealand, Singapore, India, United Kingdom, Australia and the United States. This book marks almost 20 years of international conferences on ageing and spirituality that commenced in January 2000. It opens the conversation to all who were part of this journey of ageing, including older people, practitioners in ageing and aged care, researchers, and those who reflect on the process of growing older. Chapters feature diverse perspectives, highlighting the need for inclusivity in conversations that surround ageing and recognize how development of cultures is influenced by the society where they emerge, and by minority groups within larger society. Chapters also note the occurrence of subcultures of ageing and aged care. The conference was held shortly before the onset of the COVID-19 pandemic, with the chapters being written often during times of lockdown. Their content reflects the importance of spirituality in times of isolation and can show ways of reaching out to vulnerable older people, of various faiths and cultures, whatever their situations. Changing Cultures of Ageing and Spirituality will be a key resource for academics, researchers, and advanced students of Theology, Divinity and Religious Studies, Gerontology, Sociology, Psychology, Mental Health, and Nursing. The chapters included in this book were originally published as a special issue of Journal of Religion, Spirituality & Aging.
9781846427541	http://books.google.com/books/content?id=dcPuw2pwqQgC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Children and Spirituality	58	2008	15	33.64	140	Brendan Hyde identifies four characteristics of children's spirituality: the felt sense, integrating awareness, weaving the threads of meaning, and spiritual questing. These characteristics can be observed in children if those who work with them know what to look for and are alert to the time, place and space in which children find themselves. This book provides ways in which schoolteachers and parents can nurture and foster these particular characteristics of children's spirituality. It also considers two factors, material pursuit and trivialising, which may inhibit children's expression of their spirituality. Children and Spirituality will be of great interest to educators, policy makers, parents, and others who work with and seek to nurture the spirituality of children.
9783031102745	http://books.google.com/books/content?id=ntWcEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Handbook of Positive Psychology, Religion, and Spirituality	45	2022	3	0	122	This handbook aims to bridge the gap between the fields of positive psychology and the psychology of religion and spirituality. It is the authoritative guide to the intersections among religion, spirituality, and positive psychology and includes the following sections: (1) historical and theoretical considerations, (2) methodological considerations, (3) cultural considerations, (4) developmental considerations, (5) empirical research on happiness and well-being in relation to religion and spirituality, (6) empirical research on character strengths and virtues in relation to religion and spirituality, (7) clinical and applied considerations, and (8) field unification and advancement. Leading positive psychologists and psychologists of religion/spirituality have coauthored the chapters, drawing on expertise from their respective fields. The handbook is useful for social and clinical scientists, practitioners in helping professions, practitioners in religious and spiritual fields, and students of psychology and religion/spirituality. This is an open access book.
9781000546422	http://books.google.com/books/content?id=14ZjEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Reading Religion and Spirituality in Jamaican Reggae Dancehall Dance	19	2022	18	42.5	125	This book explores the genealogy of Jamaican dancehall while questioning whether dancehall has a spiritual underscoring, foregrounding dance, and cultural expression. This study identifies the performance and performative (behavioural actions) that may be considered as representing spiritual ritual practices within the reggae/dancehall dance phenomenon. It does so by juxtaposing reggae/dancehall against Jamaican African/neo-African spiritual practices such as Jonkonnu masquerade, Revivalism and Kumina, alongside Christianity and post-modern holistic spiritual approaches. This book will be of great interest to students and scholars in performance studies, popular culture, music, theology, cultural studies, Jamaican/Caribbean culture, and dance specialists.
9781597521505	http://books.google.com/books/content?id=QlRLAwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Sexuality and Spirituality, Pursuing Integration	57	2005	11	24.23	126	In what ways do sexuality and spirituality intersect? How can we live in such a way as to integrate them? These are the fundamental issues that the author addresses in this helpful and practical work. Covering the wide diversity of sexual expression, Kraft treats both healthy and unhealthy practices in the context of marital, single, and celibate living. Some of the key issues explored are: gratification, abstinence, masturbation, homosexuality, abuse and addiction, pedophilia, and aging.
9781134731176	http://books.google.com/books/content?id=im59AwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	New Directions in the Study of Late Life Religiousness and Spirituality	19	2014	11	25.06	127	Examine the questions of “how,” “what,” and “why” associated with religiousness and spirituality in the lives of older adults! New Directions in the Study of Late Life Religiousness and Spirituality explores new ways of thinking about a topic that was once taboo but that has now attracted considerable attention from the gerontological community. It examines various approaches to methodology and definition that are used in the study of religion, spirituality, and aging. In addition, it explores the ways that gerontological research can highlight the role of religion and spirituality in the lives of older adults. The first section will introduce you to new ways of thinking about research methodology and data analysis that can be applied to studying the complexity of older adults' religious/spiritual practice and beliefs. You'll learn several approaches to the study of phenomena that are both personal and also deeply embedded in community. The second section addresses issues of definition, exploring important questions that call for critical reflection, such as: “What are we studying?” “What social and psychological influences shape our thinking about definition?” and “Do the definitions used by gerontologists match those held by older people?” The final section moves the study of religion, spirituality, and aging beyond a focus on health and mortality to examine well-being more broadly in the context of the life experiences of older adults. Here is a small sample of what you'll learn about in New Directions in the Study of Late Life Religiousness and Spirituality: structural equation modeling—a statistical method designed to capture the dynamics inherent in the passage of time feminist qualitative methods for studying spiritual resiliency in older women spirituality as a public health issue the differences between groups of older people in the way they define religion and spirituality the psychosocial implications of two types of religious orientation—“dwelling” and “seeking” older women's responses to the experience of widowhood and to the question of whether their religious beliefs were affected by the experience how social context influences our decisions and our interpretations of people's religious beliefs, behaviors, and experiences the ways that people caring for a spouse with dementia rely on religious coping a model that delineates three different ways people relate to God in coping—and a study that asks whether these types of coping produce different outcomes for caregivers how people adjust to bereavement as a function of their beliefs about an afterlife
9780857003744	http://books.google.com/books/content?id=goYcTM7ztqcC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Ageing and Spirituality across Faiths and Cultures	58	2010	3	33.64	120	Health and social care practitioners are increasingly called upon to provide care to elderly people from a number of different faiths and cultures. This collection of essays examines ageing in the context of the many faiths and cultures that make up Western society, and provides carers with the knowledge they need to deliver sensitive and appropriate care to people of all faiths. Chapters are written by authoritative figures from each of the world's major faith groups about the beliefs and practices of their older people. Christian, Muslim, Hindu, Jewish and Buddhist perspectives are covered, as well as those of ageing veterans and ageing religious sisters. Issues of appropriate care are also addressed, and the book includes recommendations for policy and practice. This accessible and inspiring book will be a useful text for academics, policy makers and practitioners in health and social care, aged care workers, pastoral carers, chaplains and religious professionals, in hospital, residential and other care settings.
9783319212456	http://books.google.com/books/content?id=5IvDCgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Semantics and Psychology of Spirituality	20	2015	3	217.99	129	This book examines what people mean when they say they are “spiritual”. It looks at the semantics of “spirituality”, the visibility of reasons for “spiritual” preference in biographies, in psychological dispositions, in cultural differences between Germany and the US, and in gender differences. It also examines the kind of biographical consequences that are associated with “spirituality”. The book reports the results of an online-questionnaire filled out by 773 respondents in Germany and 1113 in the US, personal interviews with a selected group of more than 100 persons, and an experiment. Based on the data collected, it reports results that are relevant for a number of scientific and practical disciplines. It makes a contribution to the semantics of everyday religious language and to the cross-cultural study of religion and to many related fields as well, because “spirituality” is evaluated in relation to personality, mysticism, well-being, religious styles, generativity, attachment, biography and atheism. The book draws attention to the – new and ever changing – ways in which people give names to their ultimate concern and symbolize their experiences of transcendence.
9781467456647	http://books.google.com/books/content?id=kga9DwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Kierkegaard and Spirituality	62	2019	11	28.26	134	We live spiritually when we live in the presence of God. The Danish philosopher Søren Kierkegaard is often read for his contributions to Christian theology, but he also has much to offer about spirituality—both Christian and more generally human. C. Stephen Evans assesses Kierkegaard’s belief that true spirituality should be seen as accountability: the grateful recognition of our existence as gift. Spirituality takes on a Christian flavor when one recognizes in Jesus Christ the human incarnation of the God who gives us being. In this clearly written and substantive book a leading scholar on Kierkegaard’s thought makes Kierkegaard’s contributions to spirituality accessible not only to philosophers and theologians but to pastors, spiritual directors, and lay Christians. The Kierkegaard and Christian Thought series, coedited by C. Stephen Evans and Paul Martens, aims to promote an enriched understanding of nineteenth-century philosopher-theologian Søren Kierkegaard in relation to other key figures in theology and key theological concepts.
9781317137597	http://books.google.com/books/content?id=E_kGDAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Explorations in Neuroscience, Psychology and Religion	19	2016	11	56.67	135	In the 1990s great strides were taken in clarifying how the brain is involved in behaviors that, in the past, had seldom been studied by neuroscientists or psychologists. This book explores the progress begun during that momentous decade in understanding why we behave, think and feel the way we do, especially in those areas that interface with religion. What is happening in the brain when we have a religious experience? Is the soul a product of the mind which is, in turn, a product of the brain? If so, what are the implications for the Christian belief in an afterlife? If God created humans for the purpose of having a relationship with him, should we expect to find that our spirituality is a biologically evolved human trait? What effect might a disease such as Alzheimer's have on a person's spirituality and relationship with God? Neuroscience and psychology are providing information relevant to each of these questions, and many Christians are worried that their religious beliefs are being threatened by this research. Kevin Seybold attempts to put their concerns to rest by presenting some of the scientific findings coming from these disciplines in a way that is understandable yet non-threatening to Christian belief.
9781108146081	http://books.google.com/books/content?id=j8xWDgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Psychology, Religion, and Spirituality	41	2017	11	30.52	136	Psychology, Religion, and Spirituality provides readers with a critical overview of what psychology tells us about religion and spirituality. It is concise without being simplistic, and the first such broad overview to be published for some years. Fraser Watts recognizes that 'religion' is complex and multi-faceted, taking different forms in different people and contexts. The book presents a broad view of psychology; whatever kind of psychology you are interested in, you will find it covered here, from biological to social, and from experimental to psychoanalytic. It focuses particularly on the varied concepts that psychologists have employed to make sense of religion and subjects them to critical examination. The book is also concerned with practical applications, helping those engaged in religious ministry. It will be of interest to undergraduates and general readers, as well as specialists in religious studies, psychology, and philosophy of religion.
9781846427671	http://books.google.com/books/content?id=c_bxaK8-s1IC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Ageing, Disability and Spirituality	58	2008	16	30.04	120	This collection examines theological and ethical issues of ageing, disability and spirituality, with an emphasis on how ageing affects people who have mental health and developmental disabilities. The book presents ways of moving towards more effective relationships between carers and older people with disabilities; ways in which to connect compassionately and beneficially with the person's spiritual dimension. The contributors highlight the importance of recognizing the personhood of all people regardless of age and of disability, whatever form it takes. They identify factors inherent in personhood and provide ways of affirming and promoting spiritual well-being for older people with disabilities. Valuable reading for practitioners in aged care, healthcare, chaplaincy, social and pastoral care, and diversional therapists, this book will also be of interest to older people, their families and friends.
9780826130068	http://books.google.com/books/content?id=80nmCQAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Understanding Pastoral Counseling	61	2015	3	95.9	137	What are the roles, functions, and identities of pastoral counselors today? What paradigms shape their understanding of the needs of others? How can pastoral counselors serve the needs of diverse individuals in both religious and secular environments? This foundational text reflects the continued and unfolding work of pastoral counseling in both clinical and traditional ministry settings. It addresses key issues in the history, current practices, and future directions of pastoral counseling and its place among allied helping professions. Written to incorporate current changes in the roles of pastoral counselors and models of training beyond the traditional seminary, the book builds on themes of pastoral counseling as a distinct way of being in the world, understanding client concerns and experiences, and intervening to promote the health and growth of clients. The text provides a foundational overview of the roles and functions of the modern pastoral counselor. It discusses spiritual perspectives on the issues that bring individuals to seek counseling and integrates them with the perspectives of allied mental health professions. The tools and methods pastoral counselors can employ for spiritual assessment are presented, and the book describes common spiritual and theological themes—both implicit and explicit—that arise in pastoral counseling. Included are chapters examining Christian, Jewish, Islamic, Native American, and Buddhist approaches to counseling as well as counseling individuals with diverse sexual identities. The book reflects the increasing need for pastoral counselors to serve effectively in a multicultural society, including service to individuals who are not affiliated with a specific religious denomination. The book also considers the emerging realities of distance counseling and integrated health care systems as current issues in the field. KEY FEATURES: Presents a contemporary approach to how pastoral counselors function as mental health professionals and spiritual leaders Serves as a state-of-the-art foundational text for pastoral counseling education Describes assessments and interventions that are shared with allied mental health professionals and those that are unique to pastoral counseling Provides an ecumenical and interfaith approach for a multicultural society, including individuals with diverse sexual identities Addresses counseling with individuals who do not affiliate with a specific faith tradition Includes Instructor's Guide and online Student Resources to enhance teaching and learning
9781532656897	http://books.google.com/books/content?id=XNXaDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Rationality, Humility, and Spirituality in Christian Life	57	2020	11	27.26	139	As Euro-American culture turns resolutely away from religiosity toward spirituality and becomes increasingly post-Christian, the ordinary, everyday practice of Christian life is ever more questioned and in need of scrutiny. In this interdisciplinary analysis, Christians are first called to comprehend the excessive rationality that modernity has built into both the cognitive and organizational structure of contemporary Christian life. They are then summoned to personify an authentic attitude of humility, and in particular, the virtue of intellectual humility that is most challenged and tested by religious convictions. Going forward, Christians are subsequently invited to live their faith more as an internally differentiated and open spirituality, rather than an externally determined and regulated religiosity. When we exhaust our rationality and are confronted with its limitations, we are humbled by our finitude and animated by our spirituality.
9780857004918	http://books.google.com/books/content?id=cgf2OeTucCMC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Psychology of Spirituality	58	2011	3	24.03	141	Spirituality is increasingly accepted as integral to human psychology, vital for physical and mental health. The Psychology of Spirituality is an accessible book that introduces the relationship between spirituality and psychology. The author sets out what spirituality is, the values it represents and how it can contribute to mental health and wellbeing. He then illustrates how knowledge of spirituality can provide a deeper understanding of people’s problems and can help them develop resilience and aid recovery. With reference to a new holistic or ‘psycho-spiritual’ paradigm, the book then covers stages of spiritual development: from having natural spiritual awareness in early childhood to the waning of interest in later childhood; largely conforming to group mentality in adolescence before discovering individuality; and then the final journey towards full personal and emotional maturity. Finally, the author outlines practical advice on how to explore and make use of spirituality, covering a range of spiritual skills and practices, including meditation and contemplation. Each chapter includes case examples and exercises to explore the ideas covered. This book will be compelling reading for psychologists, psychiatrists, chaplains, healthcare professionals, students, and anyone wanting to understand better the role of spirituality and psychology in the lives of all.
9781462542727	http://books.google.com/books/content?id=lEO3DwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Attachment in Religion and Spirituality	63	2020	3	59.95	142	Synthesizing diverse strands of theory and research, this compelling book explores the psychology of religion and spirituality through an innovative attachment lens. Pehr Granqvist examines the connections between early caregiving experiences, attachment patterns, and individual differences in religious cognition, experience, and behavior. The function of a deity as an attachment figure is analyzed, as are ways in which attachment facilitates the intergenerational transmission of religion. The book also shows how the attachment perspective can aid in understanding mystical experiences, connections between religion and mental health, and cultural differences between more and less religious societies. Granqvist's conversational writing style, concrete examples, and references to popular culture render complex concepts accessible.
9798216137924	http://books.google.com/books/content?id=o4_CEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Religion and Spirituality for Diverse Women	64	2014	11	68.19	143	This collection of essays considers the role of spirituality and religion in the lives of American women from various ethnic backgrounds, showing how faith empowers those in populations often marginalized in the United States. Religion and spirituality are sources of strength and resilience for many women, particularly ethnically diverse women. This thought-provoking text examines this psychological trend, exploring the specific ways in which women from diverse backgrounds have benefited from their faith traditions, the various spiritual pathways they have chosen, and the impact of those choices on their lives. Essays in this informative compilation show how women from African American, Latina, American Indian, Asian American, and Caucasian backgrounds recover from difficulties and traumas with the help of their faith. Contributors consider why women are more likely to endorse religious engagement than men; why ethnically marginalized women tap into spirituality for comfort more than any other population; and why many believers embrace religion as a coping mechanism throughout their lives—from adolescence to older adulthood. The work suggests ways for counselors, leaders, and religious figures to utilize this knowledge to bolster the well-being of those they serve.
9780674244016	http://books.google.com/books/content?id=jzbDDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Invention of the Restaurant	65	2020	10	28.29	147	Winner of the Louis Gottschalk Prize Winner of the Thomas J. Wilson Memorial Prize “Witty and full of fascinating details.” —Los Angeles Times Why are there restaurants? Why would anybody consider eating alongside perfect strangers in a loud and crowded room to be an enjoyable pastime? To find the answer, Rebecca Spang takes us back to France in the eighteenth century, when a restaurant was not a place to eat but a quasi-medicinal bouillon not unlike the bone broths of today. This is a book about the French revolution in taste—about how Parisians invented the modern culture of food, changing the social life of the world in the process. We see how over the course of the Revolution, restaurants that had begun as purveyors of health food became symbols of aristocratic greed. In the early nineteenth century, the new genre of gastronomic literature worked within the strictures of the Napoleonic state to transform restaurants yet again, this time conferring star status upon oysters and champagne. “An ambitious, thought-changing book...Rich in weird data, unsung heroes, and bizarre true stories.” —Adam Gopnik, New Yorker “[A] pleasingly spiced history of the restaurant.” —New York Times “A lively, engrossing, authoritative account of how the restaurant as we know it developed...Spang is...as generous in her helpings of historical detail as any glutton could wish.” —The Times
9780698163751	http://books.google.com/books/content?id=CqafAgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Third Plate	15	2014	9	15.44	148	“Not since Michael Pollan has such a powerful storyteller emerged to reform American food.” —The Washington Post Today’s optimistic farm-to-table food culture has a dark secret: the local food movement has failed to change how we eat. It has also offered a false promise for the future of food. In his visionary New York Times–bestselling book, chef Dan Barber, recently showcased on Netflix’s Chef’s Table, offers a radical new way of thinking about food that will heal the land and taste good, too. Looking to the detrimental cooking of our past, and the misguided dining of our present, Barber points to a future “third plate”: a new form of American eating where good farming and good food intersect. Barber’s The Third Plate charts a bright path forward for eaters and chefs alike, daring everyone to imagine a future for our national cuisine that is as sustainable as it is delicious.
9780691198965	http://books.google.com/books/content?id=FjeQDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Ancient Wine	66	2019	9	19.61	149	A richly illustrated account of the story of ancient viniculture The history of civilization is, in many ways, the history of wine. This book is the first comprehensive account of the earliest stages of the history and prehistory of viniculture, which extends back into the Neolithic period and beyond. Elegantly written and richly illustrated, Ancient Wine opens up whole new chapters in the fascinating story of wine by drawing on recent archaeological discoveries, molecular and DNA sleuthing, and the writings and art of ancient peoples. In a new afterword, the author discusses exciting recent developments in the understanding of ancient wine, including a new theory of how viniculture came to central and northern Europe.
9781603585620	http://books.google.com/books/content?id=EKqNBAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Heal Your Gut Cookbook	67	2014	22	30.24	150	More than 200 straightforward, nutrient-dense, delicious recipes! “This book provides easy, mouthwatering recipes. It offers practical ways to restore your gut to optimum function, and help you and your family take control of your gut health.”—Dr. Joseph Mercola The Heal Your Gut Cookbook was created by Gut and Psychology Syndrome (GAPS) Diet experts Hilary Boynton and Mary G. Brackett to help heal your gut and to manage the illnesses that stem from it. Pioneering British MD Dr. Natasha Campbell-McBride provides the book’s Foreword. GAPS addresses disorders, including: ADD/ADHD, autism, addictions, depression, and obsessive-compulsive disorder, stemming from or exacerbated by leaky gut and dysbiosis. It also refers to chronic gut-related physical conditions, including: Celiac disease Rheumatoid arthritis Diabetes type one Crohn’s disease Asthma Eczema Allergies Thyroid disorders and more! An evolution of the Specific Carbohydrate Diet, the GAPS Diet will appeal to followers of the Paleo Diet, who are still struggling for optimum health, as well as anyone interested in the health benefits of fermentation or the Weston A. Price approach to nutrition. In The Heal Your Gut Cookbook, readers will learn about the key cooking techniques and ingredients that form the backbone of the GAPS Diet: Working with stocks and broths Soaking nuts and seeds Using coconut Culturing raw dairy The authors offer encouraging, real-life perspectives on the life-changing improvements to the health of their families by following this challenging, but powerful, diet. The GAPS Diet is designed to restore the balance between beneficial and pathogenic intestinal bacteria and seal the gut through the elimination of grains, processed foods, and refined sugars and the carefully sequenced reintroduction of nutrient-dense foods. The Heal Your Gut Cookbook is a must-have if you are following the GAPS Diet, considering the GAPS Diet, or simply looking to improve your digestive health and―by extension―your physical and mental well-being.
9781607745174	http://books.google.com/books/content?id=sX8oAwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Bitter	68	2014	22	16.54	152	The champion of uncelebrated foods including fat, offal, and bones, Jennifer McLagan turns her attention to a fascinating, underappreciated, and trending topic: bitterness. What do coffee, IPA beer, dark chocolate, and radicchio all have in common? They’re bitter. While some culinary cultures, such as in Italy and parts of Asia, have an inherent appreciation for bitter flavors (think Campari and Chinese bitter melon), little attention has been given to bitterness in North America: we’re much more likely to reach for salty or sweet. However, with a surge in the popularity of craft beers; dark chocolate; coffee; greens like arugula, dandelion, radicchio, and frisée; high-quality olive oil; and cocktails made with Campari and absinthe—all foods and drinks with elements of bitterness—bitter is finally getting its due. In this deep and fascinating exploration of bitter through science, culture, history, and 100 deliciously idiosyncratic recipes—like Cardoon Beef Tagine, White Asparagus with Blood Orange Sauce, and Campari Granita—award-winning author Jennifer McLagan makes a case for this misunderstood flavor and explains how adding a touch of bitter to a dish creates an exciting taste dimension that will bring your cooking to life.
9781780233024	http://books.google.com/books/content?id=HUedAwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Beyond Bratwurst	69	2014	22	35.1	153	Thanks to Oktoberfest and the popularity of beer gardens, our thoughts on German food are usually relegated to beer, sausage, pretzels, and limburger cheese. But the inhabitants of modern-day Germany do not live exclusively on bratwurst. Defying popular perception of the meat and potatoes diet, Ursula Heinzelmann’s Beyond Bratwurst delves into the history of German cuisine and reveals the country’s long history of culinary innovation. Surveying the many traditions that make up German food today, Heinzelmann shows that regional variations of the country’s food have not only been marked by geographic and climatic differences between north and south, but also by Germany’s political, cultural, and socioeconomic history. She explores the nineteenth century’s back-to-the-land movement, which called for people to grow food on their own land for themselves and others, as well as the development of modern mass-market products, rationing and shortages under the Nazis, postwar hunger, and divisions between the East and West. Throughout, she illustrates how Germans have been receptive to influences from the countries around them and frequently reinvented their cuisine, developing a food culture with remarkable flexibility. Telling the story of beer, stollen, rye bread, lebkuchen, and other German favorites, the recipe-packed Beyond Bratwurst will find a place on the shelves of food historians, chefs, and spätzle lovers alike.
9781510720190	http://books.google.com/books/content?id=GEJ1EAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Fannie Farmer 1896 Cook Book	70	2012	22	8.94	154	A classic bestseller for over a century, the Fannie Farmer 1896 Cook Book contains an incredible offering of 1,380 recipes, from boiling an egg to preparing a calf’s head. Farmer’s instructions also go beyond recipes to include how to set the table for proper tea, full menu ideas for holiday dinners, housekeeping tips, and so much more. This book is known for pioneering the standardization of measurements in recipe instructions, which made the creation of better meals possible for even the most inexperienced of cooks. Farmer’s thorough text is chock full of fabulous Americana for cooks and non-cooks alike. This book is a great buy for cooks who want to get back to basics and enjoy the pleasures of traditional American cooking. Cooks who think they've done it all will discover classic recipes to share with friends and family, and total beginners will be comfortable with Farmer’s clear instructions for even the most basic meal prep. The Fannie Farmer Cook Book will be a valued addition to your cookbook collection.
9781405928137	http://books.google.com/books/content?id=Q560DAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Hygge	4	2016	22	14.99	155	Bring Hygge into your home this year with this beautiful and essential guide to the globally celebrated Danish art of happiness 'At these times it is crucial for me to have hygge. Hygge time with family and friends, hygge moments with myself and a hyggelig home. It's small moments that money cannot buy you, finding the magic in the ordinary.' _______ Whether it's listening to the rain with a cup of tea, or going on a long walk with a loved one, hygge can be harnessed all around us. We all know the feeling of hygge instinctively, but few of us ever manage to capture it for more than a moment. Now Danish actress and hygge aficionado Marie Tourell Søderberg has travelled the length and breadth of her home country to create the perfect guide to cooking, decorating and enjoying yourself, inspired the hygge way. Full of beautiful photographs and simple, practical steps and ideas to make your home comforting and content, this book is the easy way to introduce hygge into your life. 'Pretty, homey and intimate, scattered with reflections from ordinary Danes' GUARDIAN
9781628602388	http://books.google.com/books/content?id=Aqh3EAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Carnivore Cookbook	71	2020	23	13.01	156	Keto meets carnivore in this revolutionary new book by revered cookbook author and low-carb pioneer Maria Emmerich. Did you know that our ancestors were apex predators who were even more carnivorous than hyenas and big cats? That was only about 30,000 years ago. But since then, our diets have drastically changed due to the invention of agriculture about 7,000 years ago and, within the last 100 years or so, the introduction of millions of food additives, the development of a year-round produce supply, and the hybridization of fruits and vegetables, making them higher in sugar and lower in nutrients. The Carnivore Cookbook explores what our bodies were really designed to digest and gives compelling evidence that we were designed to be primarily meat-eaters. In this book, you will learn why all plants come with a downside. Antinutrients are chemicals and compounds that act as natural pesticides or defenses for the plants against being eaten. Maria explains how antinutrients can rob your body of minerals and other nutrients and lead to autoimmune issues and leaky gut. There is even a protocol for healing autoimmune issues called the Carnivore Autoimmune Protocol: a detailed system for stepping you through the various levels of carnivorous eating to find the point where your body responds best and is symptom free. You will also learn which foods are the highest in nutrient density to help your body heal. The Carnivore Cookbook includes more than 100 tasty meat-focused recipes featuring innovative ways to add flavor and variety. There are even carnivore meal plans with grocery lists to make the diet easy to follow.
9780857717313	http://books.google.com/books/content?id=QeeKDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Tastes of Byzantium	73	2010	10	22.61	158	For centuries, the food and culinary delights of the Byzantine empire - centred on Constantinople - have captivated the west, although it appeared that very little information had been passed down to us. Andrew Dalby's "Tastes of Byzantium" now reveals in astonishing detail, for the first time, what was eaten in the court of the Eastern Roman Empire - and how it was cooked. Fusing the spices of the Romans with the seafood and simple local food of the Aegean and Greek world, the cuisine of the Byzantines was unique and a precursor to much of the food of modern Turkey and Greece. Bringing this vanished cuisine to life in vivid and sensual detail, Dalby describes the sights and smells of Constantinople and its marketplaces, relates travellers' tales and paints a comprehensive picture of the recipes and customs of the empire and their relationship to health and the seasons, love and medicine. For food-lovers and historians alike, "Tastes of Byzantium" is both essential and riveting - an extraordinary illumination of everyday life in the Byzantine world.
9781642506594	http://books.google.com/books/content?id=EwE_EAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Baker Bettie’s Better Baking Book	74	2021	22	18.52	159	Learn Pastry Recipes from Professional Cook Baker Bettie “I wish I had this book when I started baking! It’s not only a collection of amazing recipes, but it answers the ‘why’ to your baking questions.”―Gemma Stafford, chef, author, and host of Bigger Bolder Baking #1 Bestseller in Professional Cooking, Pastry Baking, Cake Baking, Pies, Desserts, and Cookies Do you find baking difficult, or are you just not sure how it works? This cookbook is your new go-to baking book full of pastry recipes and more. Baking from scratch can be hard. The science of baking is a particular science that requires precise measurements and steps. But with professional cook Kristin Hoffman, aka Baker Bettie, the science behind baking becomes second nature! Baker Bettie’s Better Baking Book is like a lifetime’s worth of baking classes. This baking book lays a foundation of basic baking skills and tools for mastering cake, cookie, pie, and pastry recipes that are sure to boost your baking confidence. Learn top tips from a professional cook. Consider Baker Bettie’s Better Baking Book your at-home culinary and baking classes guide. This baking book goes beyond the recipe by teaching the science behind baking, from measurements, techniques, and step-by-step processes, to directions on how to use base recipes to create endless drool-worthy baked goods. This book ensures that you are able to tackle any baking task, such as pastry recipes, making cakes, baking pies, making cookies, and cake decorating with confidence! In this baking book, learn more about: The science of baking from a professional cook Foundational baking techniques and mixing methods How to bake from scratch How master formulas are used to bake a ton of delicious and easy recipes! If you enjoyed books like Beginner's Baking Bible, Small Batch Baking, or Nadiya Bakes, you’ll love Baker Bettie’s Better Baking Book!
9798216150268	http://books.google.com/books/content?id=swTHEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Street Food around the World	64	2013	22	100.29	160	In this encyclopedia, two experienced world travelers and numerous contributors provide a fascinating worldwide survey of street foods and recipes to document the importance of casual cuisine to every culture, covering everything from dumplings to hot dogs and kebabs to tacos. Street foods run deep throughout human history and show the movements of peoples and their foods across the globe. For example, mandoo, manti, momo, and baozi: all of these types of dumplings originated in Central Asia and spread across the Old World beginning in the 12th century. This encyclopedia surveys common street foods in about 100 countries and regions of the world, clearly depicting how "fast foods of the common people" fit into a country or a region's environments, cultural history, and economy. The entries provide engaging information about specific foods as well as coverage of vendor and food stall culture and issues. An appendix of recipes allows for hands-on learning and provides opportunities for readers to taste international street foods at home.
9781452140933	http://books.google.com/books/content?id=bMVHAwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Meringue Girls	75	2014	22	18.52	162	Discover the next big thing in desserts: “These recipes are what dreams are made of.” —Jamie Oliver In this essential guide to delicious and pretty (not to mention low-fat and gluten-free) meringues, more than sixty creative recipes are paired with inspiring photographs by renowned food photographer David Loftus. A basic meringue mixture is spun into tasty and colorful confections, from simple kisses to lemon tarts topped with glamorously bronzed peaks. A chapter on using up leftover egg yolks in luscious sauces and curds rounds out this compelling cookbook. From weekend dabblers to experts obsessed with technical perfection, bakers of every skill level will be sweet on Meringue Girls.
9780241960868	http://books.google.com/books/content?id=bR5YNB7CXSIC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Book of Dede Korkut	4	2011	1	9.49	26	The Book of Dede Korkut is a collection of twelve stories set in the heroic age of the Oghuz Turks, a nomadic tribe who had journeyed westwards through Central Asia from the ninth century onwards. The stories are peopled by characters as bizarre as they are unforgettable: Crazy Karchar, whose unpredictability requires an army of fleas to manage it; Kazan, who cheerfully pretends to necrophilia in order to escape from prison; the monster Goggle-eye; and the heroine Chichek, who shoots, races on horseback and wrestles her lover. Geoffrey Lewis's classic translation retains the odd and oddly appealing style of the stories, with their mixture of the colloquial, the poetic and the dignified, and magnificently conveys the way in which they bring to life a wild society and its inhabitants. This edition also includes an introduction, a map and explanatory notes.
9781625581488	http://books.google.com/books/content?id=pNbsAgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Metamorphoses of Publius Ovidius Naso	2	2013	24	2.23	164	Metamorphose is a Latin narrative poem in fifteen books by the Roman poet Ovid, describing the history of the world from its creation to the deification of Julius Caesar within a loose mythico-historical framework. Completed in AD 8, it is recognized as a masterpiece of Golden Age Latin literature.
9781607105473	http://books.google.com/books/content?id=6ihZDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Iliad & Odyssey	2	2012	24	8.94	7	No home library is complete without the classics! Iliad & Odyssey brings together the two essential Greek epics from the poet Homer in an omnibus edition-a keepsake to be read and treasured. The Iliad and The Odyssey are two of the oldest works of Western literature--yet these ancient myths still offer powerful lessons for our times. From the fascinating fall of Troy to Odysseus' perilous journey home, from the gods and goddesses to the Sirens and the suitors, the events and characters of these epic tales captivate us, teach us, and inspire us. Their influence can be seen far and wide, from James Joyce's Ulysses to the movie sensation Troy, starring Brad Pitt. Whether you've read Homer's original stories or you've only enjoyed their modern-day descendants, you'll love this Canterbury Classics edition of Iliad & Odyssey, and will be moved by these magical works. A classic keepsake for fans of Greek mythology, as well as all great literature, Iliad & Odyssey is the perfect addition to any library.
9781590178614	http://books.google.com/books/content?id=CHZoBAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Prometheus Bound	76	2015	25	13.47	165	Prometheus Bound is the starkest and strangest of the classic Greek tragedies, a play in which god and man are presented as radically, irreconcilably at odds. It begins with the shock of hammer blows as the Titan Prometheus is shackled to a rock in the Caucasus. This is his punishment for giving the gift of fire to humankind and for thwarting Zeus’s decision to exterminate the human race. Prometheus’s pain is unceasing, but he refuses to recant his commitment to humanity, to whom he has also brought the knowledge of writing, mathematics, medicine, and architecture. He hints that he knows how Zeus will be brought low in the future, but when Hermes demands that Prometheus divulge his secret, he refuses and is sent spinning into the abyss by a divine thunderbolt. To whom does humanity look for guidance: to the supreme deity or to the rebel Titan? What law controls the cosmos? Prometheus Bound, one of the great poetic achievements of the ancient world, appears here in a splendid new translation by Joel Agee that does full justice to the harsh and keening music of the original Greek.
9781466872615	http://books.google.com/books/content?id=djVkAwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Book of Images	77	2014	24	13.43	166	Now substantially revised by Edward Snow, whom Denise Levertov once called "far and away Rilke's best translator," this bilingual edition of The Book of Images contains a number of the great poet's previously untranslated pieces. Also included are several of Rilke's best-loved lyrics, such as "Autumn," "Childhood," "Lament," "Evening," and "Entrance."
9781728432588	http://books.google.com/books/content?id=05g0EAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Prophet	78	2021	24	4.03	167	Lebanese-American author Kahlil Gibran's The Prophet is one of the world's best-selling books of poetry. In twenty-six poetic essays, Gibran writes from the perspective of fictional prophet Almustafa, who has recently returned to his place of birth, Orphalese. The poems detail Almustafa's philosophies on important subjects such as crime and punishment, death, and marriage, as well as everyday subjects such as clothing and eating and drinking. Other poetic essays in The Prophet include "Joy and Sorrow," "Freedom," and "Good and Evil." This unabridged edition was first published in 1923.
9781328787286	http://books.google.com/books/content?id=D7nzDQAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Metamorphoses Of Ovid	79	2017	8	11.99	164	Through National Book Award-winning translator Allen Mandelbaum's poetic artistry, this gloriously entertaining achievement of literature — classical myths filtered through the worldly and far from reverent sensibility of the Roman poet Ovid — is revealed anew.Savage and sophisticated, mischievious and majestic, witty and wicked, The Metamorphoses weaves together every major mythological story to display a dazzling array of miraculous changes, from the time chaos is transformed into order at the moment of creation, to the time when the soul of Julius Caeser is turned into a star and set in the heavens. In its earthiness, its psychological acuity, this classic work continues to speak over the centuries to our time. "Reading Mandelbaum's extraordinary translation, one imagines Ovid in his darkest moods with the heart of Baudelaire...Brilliant."—Booklist
9781524874810	http://books.google.com/books/content?id=-ulDEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Self Love Poetry	80	2021	24	9.8	168	Readers have called her work “life changing,” “pandemic medicine,” and “part of my daily ritual.” Oprah Magazine and the Today Show have featured her work for its timely, uplifting wisdom. Now, Self Love Philosopher Melody Godfred shares her first poetry book, Self Love Poetry: For Thinkers & Feelers, a collection of 200 thought-provoking and heart-opening self love poems. In Self Love Poetry, Godfred explores concepts like authenticity, surrender, resilience, gratitude, believing in yourself, and of course, love, through 100 pairs of poems, each dedicated to a central theme. On the left side of the book are "thinker" poems that light up the analytical, more literal, left side of the brain, and on the right side are companion "feeler" poems that speak to the creative, more emotional right side of the brain. Combined, the poems electrify the mind, body and soul through a completely unique poetry experience that inspires each of us to embrace all parts of ourselves. This empowering poetry book will not only engage you to think and feel, but will make you feel seen, show you how to love yourself, and encourage you to seek out the hope and beauty in the world … and in yourself. It’s the perfect gift for yourself or someone you love, especially after a most difficult year.
9781317865094	http://books.google.com/books/content?id=FvrJAwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Lyrical Ballads	19	2014	8	43.59	169	Lyrical Ballads by William Wordsworth and Samuel Taylor Coleridge is a unique work of literature. first published in 1798, it marked a radical change in the direction of English Literature. Lyrical Ballads represented a movement away from the overwrought, highly formal and learned verse of the 18th century and in so doing ushered in a new, more democratic poetic era. Written in the language of the common man and addressing the concerns of the common man, Lyrical Ballads was the first - and remains the most - truly revolutionary collection of poetry, paving the way for the great Romantic poets - keats, Byron, Shelley et al. - and proving that, while there was no actual revolution on the ground, England could still be the most revolutionary of places. Lyrical Ballads was not a single phenomenon but a sequence of four editions spread over seven years; its appearance in English literature was not a historical moment but a sequence of moments - 1798, 1800, 1802, 1805. This edition - based on the 1805 edition, but looking back on each of the previous publications - shows how this collection developed, how it was refined and added to by the authors. No other edition on the market has such a wealth of key background information.
9788027233205	http://books.google.com/books/content?id=OU5ODwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	SONGS OF EXPERIENCE (With Illuminated Manuscript)	81	2017	26	1.99	170	Shewing the Two Contrary States of the Human Soul (first published in 1794), an expansion of Blake's first illuminated book Songs of Innocence. The poems and artwork were reproduced by copperplate engraving and colored with washes by hand. Blake republished Songs of Innocence and Experience several times, often changing the number and order of the plates. The spellings, punctuation and capitalizations are those of the original Blake manuscripts. William Blake (1757 – 1827) was a British poet, painter, visionary mystic, and engraver, who illustrated and printed his own books. Blake proclaimed the supremacy of the imagination over the rationalism and materialism of the 18th-century. Largely unrecognised during his lifetime, Blake is now considered a seminal figure in the history of both the poetry and visual arts of the Romantic Age.
9781616404475	http://books.google.com/books/content?id=IQm7jYmUnvgC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Songs of Kabir	83	2010	10	5.04	172	Songs of Kabir, translated into English and published by The India Society in 1914, is a selection of songs from the Hindu mystic Kabir which promotes his teachings of love, joy, and beauty. A progressive thinker for his time and a married man who lived a common life, Kabir sang of harmony between all peoples and attaining oneness with God. Considered heretical by Hindus and Muslims because of its rejection of organized religion, the Songs of Kabir give an interesting look into mystic ideals and culture.KABIR (1440-1518) was a Hindu mystic, poet and saint, blessed with the name of God as a baby by his teacher, the bhakti saint Ramananda (Kabir is the 37th name of God in Koran, meaning "The Great"). Influenced by both Hindu and Muslim theologies, Kabir's teachings produced solutions that were said to put believers of both religions in harmony, creating a path that all could follow. Kabir authored dozens of poems and songs, the most famous being Bijak, or "The Seedling," espousing his view on universal spirituality. Today, he has almost 10 million followers known as kabir panthis who spread his ideologies throughout India.
9781137273956	http://books.google.com/books/content?id=2TchAQAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Libya, the Responsibility to Protect and the Future of Humanitarian Intervention	20	2013	27	54.49	173	This book critically analyses the 2011 intervention in Libya arguing that the manner in which the intervention was sanctioned, prosecuted and justified has a number of troubling implications for the both the future of humanitarian intervention and international peace and security.
9781849809832	http://books.google.com/books/content?id=bVXLwD3Nz1EC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Role of Collective Bargaining in the Global Economy	84	2011	27	32.75	175	The book examines the ways in which collective bargaining addresses a variety of workplace concerns in the context of today.s global economy. Globalization can contribute to growth and development, but as the recent financial crisis demonstrated, it also puts employment, earnings and labourstandards at risk. This book examines the role that collective bargaining plays in ensuring that workers are able to obtain a fair share of the benefits arising from participation in the global economy and in providing a measure of security against the risk to employment and wages. It focuses on a commonly neglected side of the story and demonstrates the positivecontribution that collective bargaining can make to both economic and social goals. The various contributions examine how this fundamental principle and right at work is realized in different countries and how its practice can be reinforced across borders. They highlight the numerouschallenges in this regard and the critically important role that governments play in rebalancing bargaining power in a global economy. The chapters are written in an accessible style and deal with practical subjects, including employment security, workplace change and productivity and working time.
9783319498843	http://books.google.com/books/content?id=sYo0DgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Dynamics of Judicial Independence	20	2017	28	98.09	176	This book examines the legal principle of judicial independence in comparative perspective with the goal of advancing a better understanding of the idea of an independent judiciary more generally. From an initial survey of judicial systems in different countries, it is clear that the understanding and practice of judicial independence take a variety of forms. Scholarly literature likewise provides a range of views on what judicial independence means, with scholars often advocating a preferred conception of a model court for achieving ‘true judicial independence’ as part of a rule of law system. This book seeks to reorient the prevailing approach to the study of judicial independence by better understanding how judicial independence operates within domestic legal systems in its institutional and legal dimensions. It asks how and why different conceptualisations of judicial independence emerge over time by comparing detailed case studies of courts in two legally pluralistic states, which share inheritances of British rule and the common law. By tracing the development of judicial independence in the legal systems of Malaysia and Pakistan from the time of independence to the present, the book offers an insightful comparison of how judicial independence took shape and developed in these countries over time. From this comparison, it suggests a number of contextual factors that can be seen to play a role in the evolution of judicial independence. The study draws upon the significant divergence observed in the case studies to propose a refined understanding of the idea of an independent judiciary, termed the ‘pragmatic and context-sensitive theory’, which may be seen in contradistinction to a universal approach. While judicial independence responds to the core need of judges to be perceived as an impartial third party by constructing formal and informal constraints on the judge and relationships between judges and others, its meaning in a legal system is inevitably shaped by the judicial role along with other features at the domestic level. The book concludes that the adaptive and pragmatic qualities of judicial independence supply it with relevance and legitimacy within a domestic legal system.
9781135332099	http://books.google.com/books/content?id=6n2NAgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Alternative Dispute Resolution	19	2013	28	64.3	177	This book highlights the tremendous shift in the traditional arrangements for the delivery of civil justice in the Commonwealth Caribbean, from litigation to alternative dispute resolution (ADR) processes. Over the last quarter of a century, much learning has taken place on the topic of ADR and the literature on the subject is now voluminous. This book puts forward the thesis that the peculiar experiences of the developing world ought to help reshape our traditional notions of ADR. Furthermore, the impact of globalisation on the developing world has brought with it special and peculiar challenges to our notions of civil and criminal justice which are not replicated elsewhere. This book will appeal to a wide readership. The legal profession, students of law and politics, social scientists, mediators, the police, state officers and the public at large will find its contents of interest.
9780814748220	http://books.google.com/books/content?id=gDehBwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Legal Education and the Reproduction of Hierarchy	85	2004	28	30.29	178	In 1983 Harvard law professor Duncan Kennedy self-published a biting critique of the law school system called Legal Education and the Reproduction of Hierarchy. This controversial booklet was reviewed in several major law journals—unprecedented for a self-published work—and influenced a generation of law students and teachers. In this well-known critique, Duncan Kennedy argues that legal education reinforces class, race, and gender inequality in our society. However, Kennedy proposes a radical egalitarian alternative vision of what legal education should become, and a strategy, starting from the anarchist idea of workplace organizing, for struggle in that direction. Legal Education and the Reproduction of Hierarchy is comprehensive, covering everything about law school from the first day to moot court to job placement to life after law school. Kennedy's book remains one of the most cited works on American legal education. The visually striking original text is reprinted here, making it available to a new generation. The text is buttressed by commentaries by five prominent legal scholars who consider its meaning for today, as well as by an introduction and afterword by the author that describes the context in which Kennedy wrote the book, including a brief history of critical legal studies.
9781602061279	http://books.google.com/books/content?id=XoiMV6njzRYC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Rights of War and Peace	83	2007	28	10.09	179	The Rights of War and Peace establishes a system of international law based on the concept of natural law. Natural law, as Grotius describes it, is law that applies to all people, regardless of country or nationality. This law establishes concepts like "justifiable war" and "natural justice." Grotius discusses situations under which countries should go to war, and then further explains the proper way in which wars should be prosecuted. There are, he says, certain rules in warfare that must be observed, regardless of whether the parties involved have signed any specific agreement to do so. Philosophy and law students, as well as those with an interest in international politics, will be amazed at how modern many of Grotius's ideas seem and intrigued by this foray into international law that still has repercussions in the world today. HUGO GROTIUS (1583-1645) was born in the city of Delft in the Dutch Republic. Staggeringly intelligent, he entered the University of Leiden at age eleven and graduated at age fifteen. He was a philosopher and Christian apologist now remembered for his work in establishing a philosophical basis for international law.
9781108987776	http://books.google.com/books/content?id=X2B2EAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Politics and International Law	41	2022	27	48.33	180	International law shapes nearly every aspect of our lives. It affects the food we eat, the products we buy, the rights we hold, and the wars we fight. Yet international law is often believed to be the exclusive domain of well-heeled professionals with years of legal training. This text uses clear, accessible writing and contemporary political examples to explain where international law comes from, how actors decide whether to follow international law, and how international law is upheld using legal and political tools. Suitable for undergraduate and graduate students, this book is accessible to a wide audience and is written for anyone who wants to understand how global rules shape and transform international politics. Each chapter is framed by a case study that examines a current political issue, such as the bombing of Yemen or the use of chemical weapons in Syria, encouraging students to draw connections between theoretical concepts and real-world situations. The chapters are modular and self-contained, and each is paired with multiple Supplemental Cases: edited and annotated judicial opinions. Accompanied by ready-to-use PowerPoint slides and a testbank for instructors.
9789401771252	http://books.google.com/books/content?id=9ATxCAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Constitutions of Nations	20	2013	28	54.49	181	No description available
9781108107938	http://books.google.com/books/content?id=3PenDQAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Reexamining Customary International Law	41	2017	28	47.06	183	Reexamining Customary International Law takes on the complex issues and controversies surrounding the history, theory, and practice of customary international law as it reexamines customary law's increasingly important role in world affairs. It incorporates the expertise of distinguished authors to probe many difficult issues that remain unresolved concerning the doctrine of customary law. At the same time, this book engages in a profound exploration of the practical role of customary international law in a variety of important fields, including humanitarian law, human rights law, and air and space law.
9783662080658	http://books.google.com/books/content?id=OcQhBQAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	Key Aspects of German Business Law	44	2013	28	87.19	184	A clear and precise overview of the key aspects of German business law. Written by attorneys involved in the daily practice of business law in Germany, this book is aimed at people who wish to familiarise themselves quickly with the German legal system and the manner in which it influences business purchases, establishment, operations and liquidations. Throughout, special attention has been paid to highlighting and explaining the differences between the German legal system and that of the United States, although the intention is to provide information that will prove valuable to all foreigners, particularly business people and lawyers advising clients with an interest in doing business in Germany.
9780192506375	http://books.google.com/books/content?id=LGwuDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Paris Agreement on Climate Change	27	2017	28	36.35	187	The most important climate agreement in history, the Paris Agreement on Climate Change represents the commitment of the nations of the world to address and curb climate change. Signed in December 2015, it entered into force on 4th November 2016. Countries are moving into implementation, and efforts at all levels will be needed to fulfill its ambitious goals. The Paris Climate Agreement: Commentary and Analysis combines a comprehensive legal appraisal and critique of the new Agreement with a practical and structured commentary to and social drivers behind it, providing an overview of the pre-existing regime, and tracking the history of the negotiations. It examines the evolution of key concepts such as common but differentiated responsibilities, and analyses the legal form of the Agreement and the nature of its provisions. Part II comprises individual chapters on each Article of the Agreement, with detailed commentary of the provisions which highlights central aspects from the negotiating history and the legal nature of the obligations. It describes the institutional arrangements and considerations for national implementation, providing practical advice and prospects for future development. Part III reflects on the Paris Agreement as a whole: its strengths and weaknesses, its potential for further development, and its relationship with other areas of public international law and governance. The book is an invaluable resource for academics and practitioners, policy makers, and actors in the private sector and civil society, as they negotiate the implementation of the Agreement in domestic law and policy.
9780192515735	http://books.google.com/books/content?id=zU5WDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	An Introduction to Transnational Criminal Law	27	2018	28	37.32	192	National borders are permeable to all types of illicit action and contraband goods, whether it is trafficking humans, body parts, digital information, drugs, weapons, or money. Whilst criminals exist in a borderless world where territorial boundaries allow them to manipulate different markets in illicit goods, the authorities who pursue them can remain constrained inside their own jurisdictions. In a new edition of his ground-breaking work, Boister examines how states must cooperate to tackle some of the greatest security threats in this century so far, analyses to what extent vested interests have determined the course of global policy and law enforcement, and illustrates how responding to transnational crime itself becomes a form of international relations which reorders global political power and becomes, at least in part, an end in itself. Arguing that transnational criminal law is currently geared towards suppressing criminal activity, but is not as committed to ensuring justice, Boister suggests that it might be more strongly influenced by individual moral panics and a desire for criminal retribution than an interest in ensuring a proportional response to offences, protection of human rights, and the preservation of the rule of law.
9780192578921	http://books.google.com/books/content?id=kvqNDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Sources of International Law	27	2019	28	33.52	193	This new edition of Hugh Thirlway's authoritative text provides an introduction to one of the fundamental questions of the discipline: what is, and what is not, a source of international law. Traditionally, treaties between states and state practice were seen as the primary means with which to create international law. However, more recent developments have recognized customary international law, alongside international treaties and instruments, as a key foundation upon which international law is built. This book provides an insightful inquiry into all the recognized, or asserted, sources of international law. It investigates the impact of ethical principles on the creation of international law; whether 'soft law' norms come into being through the same sources as binding international law; and whether jus cogens norms, and those involving rights and obligations erga omnes have a unique place in the creation of international legal norms. It studies the notion of 'general principles of international law' within international law's sub-disciplines, and the evolving relationship between treaty-based law and customary international law. Re-examining the traditional model, it investigates the increasing role of international jurisprudence, and looks at the nature of international organisations and non-state actors as potential new sources of international law. This revised and updated book provides a perfect introduction to the law of sources, as well as innovative perspectives on new developments, making it essential reading for anyone studying or working in international law.
9783540490746	http://books.google.com/books/content?id=omeFeUOr4oUC&printsec=frontcover&img=1&zoom=1&edge=curl&source=gbs_api	The Principle of Indemnity in Marine Insurance Contracts	44	2007	28	152.59	194	This book discusses legal issues related to the principle of indemnity in marine insurance contracts as well as disputes that may arise in a representative sample of common and continental law jurisdictions. It offers a comparative examination of Australian, English, Canadian, French, Greek, Norwegian and U.S. law. It examines the scope for a legal reform and the potential of achieving a better, more flexible, and modern indemnification regime.
\.


--
-- Data for Name: cart; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cart (cartid, cusid) FROM stdin;
1	1
2	2
3	3
4	4
5	5
6	6
7	7
8	8
9	9
10	10
11	11
12	12
13	13
14	14
15	15
16	16
17	17
18	18
19	19
20	20
21	21
22	22
23	23
24	24
25	25
26	26
27	27
28	28
29	29
30	30
31	31
32	32
33	33
34	34
35	35
36	36
37	37
38	38
39	39
40	40
41	41
42	42
43	43
44	44
45	45
46	46
47	47
48	48
49	49
50	50
51	51
52	52
53	53
54	54
55	55
56	56
57	57
58	58
59	59
60	60
61	61
62	62
63	63
64	64
65	65
66	66
67	67
68	68
69	69
70	70
71	71
72	72
73	73
74	74
75	75
76	76
77	77
78	78
79	79
80	80
81	81
82	82
83	83
84	84
85	85
86	86
87	87
88	88
89	89
90	90
91	91
92	92
93	93
94	94
95	95
96	96
97	97
98	98
99	99
100	100
101	101
\.


--
-- Data for Name: cart_detail; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cart_detail (detid, cartid, isbn, quantity) FROM stdin;
\.


--
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer (cusid, email, cusname, phone, address, roles, pwd) FROM stdin;
1	suoya321@gmail.com	Niem	0832544608	2A Nguyen Sy Sach	Customer	$2b$12$WnpE5P2J7beO/mPMPFLG/.G2JdKIbjpfd/vyEWVVjjP.LlaD5aiyy
2	user1@example.com	Customer 1	08325440001	Address 1	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
3	user2@example.com	Customer 2	08325440002	Address 2	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
4	user3@example.com	Customer 3	08325440003	Address 3	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
5	user4@example.com	Customer 4	08325440004	Address 4	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
6	user5@example.com	Customer 5	08325440005	Address 5	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
7	user6@example.com	Customer 6	08325440006	Address 6	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
8	user7@example.com	Customer 7	08325440007	Address 7	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
9	user8@example.com	Customer 8	08325440008	Address 8	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
10	user9@example.com	Customer 9	08325440009	Address 9	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
11	user10@example.com	Customer 10	08325440010	Address 10	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
12	user11@example.com	Customer 11	08325440011	Address 11	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
13	user12@example.com	Customer 12	08325440012	Address 12	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
14	user13@example.com	Customer 13	08325440013	Address 13	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
15	user14@example.com	Customer 14	08325440014	Address 14	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
16	user15@example.com	Customer 15	08325440015	Address 15	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
17	user16@example.com	Customer 16	08325440016	Address 16	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
18	user17@example.com	Customer 17	08325440017	Address 17	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
19	user18@example.com	Customer 18	08325440018	Address 18	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
20	user19@example.com	Customer 19	08325440019	Address 19	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
21	user20@example.com	Customer 20	08325440020	Address 20	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
22	user21@example.com	Customer 21	08325440021	Address 21	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
23	user22@example.com	Customer 22	08325440022	Address 22	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
24	user23@example.com	Customer 23	08325440023	Address 23	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
25	user24@example.com	Customer 24	08325440024	Address 24	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
26	user25@example.com	Customer 25	08325440025	Address 25	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
27	user26@example.com	Customer 26	08325440026	Address 26	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
28	user27@example.com	Customer 27	08325440027	Address 27	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
29	user28@example.com	Customer 28	08325440028	Address 28	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
30	user29@example.com	Customer 29	08325440029	Address 29	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
31	user30@example.com	Customer 30	08325440030	Address 30	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
32	user31@example.com	Customer 31	08325440031	Address 31	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
33	user32@example.com	Customer 32	08325440032	Address 32	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
34	user33@example.com	Customer 33	08325440033	Address 33	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
35	user34@example.com	Customer 34	08325440034	Address 34	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
36	user35@example.com	Customer 35	08325440035	Address 35	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
37	user36@example.com	Customer 36	08325440036	Address 36	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
38	user37@example.com	Customer 37	08325440037	Address 37	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
39	user38@example.com	Customer 38	08325440038	Address 38	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
40	user39@example.com	Customer 39	08325440039	Address 39	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
41	user40@example.com	Customer 40	08325440040	Address 40	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
42	user41@example.com	Customer 41	08325440041	Address 41	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
43	user42@example.com	Customer 42	08325440042	Address 42	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
44	user43@example.com	Customer 43	08325440043	Address 43	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
45	user44@example.com	Customer 44	08325440044	Address 44	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
46	user45@example.com	Customer 45	08325440045	Address 45	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
47	user46@example.com	Customer 46	08325440046	Address 46	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
48	user47@example.com	Customer 47	08325440047	Address 47	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
49	user48@example.com	Customer 48	08325440048	Address 48	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
50	user49@example.com	Customer 49	08325440049	Address 49	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
51	user50@example.com	Customer 50	08325440050	Address 50	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
52	user51@example.com	Customer 51	08325440051	Address 51	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
53	user52@example.com	Customer 52	08325440052	Address 52	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
54	user53@example.com	Customer 53	08325440053	Address 53	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
55	user54@example.com	Customer 54	08325440054	Address 54	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
56	user55@example.com	Customer 55	08325440055	Address 55	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
57	user56@example.com	Customer 56	08325440056	Address 56	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
58	user57@example.com	Customer 57	08325440057	Address 57	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
59	user58@example.com	Customer 58	08325440058	Address 58	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
60	user59@example.com	Customer 59	08325440059	Address 59	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
61	user60@example.com	Customer 60	08325440060	Address 60	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
62	user61@example.com	Customer 61	08325440061	Address 61	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
63	user62@example.com	Customer 62	08325440062	Address 62	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
64	user63@example.com	Customer 63	08325440063	Address 63	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
65	user64@example.com	Customer 64	08325440064	Address 64	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
66	user65@example.com	Customer 65	08325440065	Address 65	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
67	user66@example.com	Customer 66	08325440066	Address 66	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
68	user67@example.com	Customer 67	08325440067	Address 67	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
69	user68@example.com	Customer 68	08325440068	Address 68	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
70	user69@example.com	Customer 69	08325440069	Address 69	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
71	user70@example.com	Customer 70	08325440070	Address 70	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
72	user71@example.com	Customer 71	08325440071	Address 71	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
73	user72@example.com	Customer 72	08325440072	Address 72	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
74	user73@example.com	Customer 73	08325440073	Address 73	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
75	user74@example.com	Customer 74	08325440074	Address 74	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
76	user75@example.com	Customer 75	08325440075	Address 75	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
77	user76@example.com	Customer 76	08325440076	Address 76	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
78	user77@example.com	Customer 77	08325440077	Address 77	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
79	user78@example.com	Customer 78	08325440078	Address 78	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
80	user79@example.com	Customer 79	08325440079	Address 79	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
81	user80@example.com	Customer 80	08325440080	Address 80	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
82	user81@example.com	Customer 81	08325440081	Address 81	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
83	user82@example.com	Customer 82	08325440082	Address 82	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
84	user83@example.com	Customer 83	08325440083	Address 83	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
85	user84@example.com	Customer 84	08325440084	Address 84	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
86	user85@example.com	Customer 85	08325440085	Address 85	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
87	user86@example.com	Customer 86	08325440086	Address 86	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
88	user87@example.com	Customer 87	08325440087	Address 87	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
89	user88@example.com	Customer 88	08325440088	Address 88	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
90	user89@example.com	Customer 89	08325440089	Address 89	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
91	user90@example.com	Customer 90	08325440090	Address 90	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
92	user91@example.com	Customer 91	08325440091	Address 91	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
93	user92@example.com	Customer 92	08325440092	Address 92	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
94	user93@example.com	Customer 93	08325440093	Address 93	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
95	user94@example.com	Customer 94	08325440094	Address 94	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
96	user95@example.com	Customer 95	08325440095	Address 95	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
97	user96@example.com	Customer 96	08325440096	Address 96	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
98	user97@example.com	Customer 97	08325440097	Address 97	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
99	user98@example.com	Customer 98	08325440098	Address 98	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
100	user99@example.com	Customer 99	08325440099	Address 99	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
101	user100@example.com	Customer 100	08325440100	Address 100	Customer	$2b$12$ngiqhIE.zOZpc8uUm7dcseODRnyVlTQv27zYVYOrAoIznpB6NLcty
\.


--
-- Data for Name: genres; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.genres (genreid, genre) FROM stdin;
1	Fiction
2	Juvenile Fiction
3	Psychology
4	Biography & Autobiography
5	Science
6	Technology & Engineering
7	Business & Economics
8	Literary Criticism
9	Social Science
10	History
11	Religion
12	Philosophy
13	Electronic books
14	Computers
15	Family & Relationships
16	Medical
17	Education
18	Performing Arts
19	Language Arts & Disciplines
20	Mathematics
21	Games & Activities
22	Cooking
23	Health & Fitness
24	Poetry
25	Drama
26	Art
27	Political Science
28	Law
\.


--
-- Data for Name: keywords; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.keywords (keyid, cusid, keyword) FROM stdin;
1	1	Unknown
2	1	Frederick P. Brooks Jr.
3	1	Performing Arts
4	1	Drama
5	2	Urban Sustainability in Theory and Practice
6	2	Brian D. Lepard
7	2	Religion
8	2	The Book of Dede Korkut
9	3	Religion
10	3	Half-Real
11	3	Ovid
12	4	Larry Culliford
13	4	Cooking
14	4	Computers
15	5	Political Science
16	5	Science
17	5	Poetry
18	5	Brendan Gough
19	6	Performing Arts
20	6	History
21	6	Science
22	7	William F. Kraft
23	7	Philosophy
24	7	Yochai Ataria
25	7	Fiction
26	7	Biography & Autobiography
27	8	Alpine Ballad
28	8	Kyriaki Noussia
29	8	Martin Heidegger
30	8	Songs of Kabir
31	8	W. Richard Stevens
32	9	Prometheus Bound
33	9	Hugo Grotius
34	9	Charles E. Curran
35	9	Einstein
36	10	Amos Oz
37	10	Literary Criticism
38	10	Learner Narratives of Translingual Identities
39	10	Sumathi Ramaswamy
40	10	History
41	11	Philosophy
42	11	Fiction
43	11	Naomi Zack
44	11	Maurizio Pompili
45	12	Psychology
46	12	Law
47	12	History
48	13	Reading Religion and Spirituality in Jamaican Reggae Dancehall Dance
49	13	Thermodynamics and Statistical Mechanics
50	13	Philosophy
51	13	Religion
52	13	Science
53	14	Graham Oppy
54	14	Philip Brownell, MDiv, PsyD
55	14	The Believing Brain
56	14	Ageing and Spirituality across Faiths and Cultures
57	15	Religion
58	15	History
59	15	Jean Gallier
60	15	Science
61	15	Psychology, Religion, and Spirituality
62	16	Cooking
63	16	Computers
64	16	H. B. G. Casimir
65	16	Philosophy
66	16	Susan Hayter
67	17	Unknown
68	17	History
69	17	Biography & Autobiography
70	18	Oliver Morgan
71	18	The Role of Collective Bargaining in the Global Economy
72	18	Literary Criticism
73	18	Homer
74	19	Hugo Grotius
75	19	Frederick P. Brooks Jr.
76	19	Hugh Thirlway
77	20	History
78	20	Marco Russo
79	20	Fiction
80	21	Neil Boister
81	21	Bitter
82	21	Philosophy
83	21	Richard J. Evans
84	21	Introduction to the History of Computing
85	22	Oliver Morgan
86	22	Law
87	22	The Pragmatic Programmer
88	22	Giancarlo Casale
89	23	Gerard O'Regan
90	23	Overcoming Polarization in the Public Square
91	23	The Films of Lars von Trier and Philosophy
92	24	Raymond F. Paloutzian
93	24	Hermann Broch
94	24	Business & Economics
95	25	Psychology, Religion, and Spirituality
96	25	Neil Boister
97	25	Neil Boister
98	25	Wundersmith
99	26	After Virtue
100	26	Fraser Watts
101	26	Alternative Dispute Resolution
102	26	Religion
103	26	존 스튜어트 밀(John Stuart Mill, 1806~1873)
104	27	History
105	27	C. Stephen Evans
106	27	Jim Dator
107	27	Basic Writings of Existentialism
108	28	Computers
109	28	Art
110	28	Leslie Johns
111	28	From the Indian Ocean to the Mediterranean
112	28	A House of Pomegranates
113	29	Elizabeth MacKinlay
114	29	Performing Arts
115	29	Recommender Systems Handbook
116	29	The Complete Stories
117	30	Mathematics
118	30	The Complete Stories
119	30	Philosophy
120	31	Psychology, Religion, and Spirituality
121	31	Serhii Plokhy
122	31	Juvenile Fiction
123	32	Fraser Watts
124	32	Encyclopedia of the World’s Biomes
125	32	Homer
126	32	Patrick E. McGovern
127	33	Human Impact on the Natural Environment
128	33	Paul James
129	33	Science
130	33	Jules Verne
131	33	Neil Boister
132	34	Reexamining Customary International Law
133	34	Fiction
134	34	Vasil Bykau
135	35	Chris McNab
136	35	History
137	35	Maria Emmerich
138	36	Law
139	36	Religion
140	36	Medical
141	36	Kristin Hoffman
142	36	Alpine Ballad
143	37	Psychology
144	37	Will Durant
145	37	Education
146	37	Fannie Merritt Farmer
147	38	The Prince and the Pauper
148	38	Technology & Engineering
149	38	The Disordered Cosmos
150	39	Poetry
151	39	Philosophy
152	39	Fiction
153	39	Religion
154	39	Andrew Hinde
155	40	Psychology
156	40	Bruce Kraig
157	40	Duncan Kennedy
158	41	Psychology
159	41	'H' Patten
160	41	Half-Real
161	41	Chris McNab
162	41	Fiction
163	42	Philosophy
164	42	History
165	42	Computers
166	42	Dual-Process Theories in Moral Psychology
167	42	The Adventures of Tom Sawyer
168	43	Hermann Broch
169	43	Cooking
170	43	Law
171	44	Fiction
172	44	Michael Shermer
173	44	The Definitive Guide to DAX
174	44	Philosophy of Race
175	45	Medical
176	45	Fannie Merritt Farmer
177	45	Philosophy
178	45	Social Science
179	46	Neil Boister
180	46	A. Hehir
181	46	Susan Hayter
182	46	NA NA
183	46	Psychology
184	47	Religion
185	47	Prometheus Bound
186	47	Altered Traits
187	47	Fiction
188	47	Cooking
189	48	Psychology
190	48	Jessica Townsend
191	48	Daniel Goleman
192	48	Altered Traits
193	48	Friedrich Nietzsche
194	49	Carl Schmitt
195	49	Andrew Dalby
196	49	Chris McNab
197	50	Susan Hayter
198	50	Oliver Morgan
199	50	Cooking
200	50	Cooking
201	51	Unknown
202	51	SELF - Driving Positive Psychology and Wellbeing
203	51	Computers
204	51	Marie Tourell Søderberg
205	51	Mark Twain
206	52	Handbook of Positive Psychology, Religion, and Spirituality
207	52	Overcoming Polarization in the Public Square
208	52	Philosophy
209	52	Dan Barber
210	53	Philosophy
211	53	Yochai Ataria
212	53	Religion
213	53	Family & Relationships
214	54	Psychology
215	54	Contemporary Masculinities
216	54	Rebecca L. Spang
217	54	Hygge
218	55	Pehr Granqvist
219	55	Jules Verne
220	55	Prometheus Bound
221	56	Drama
222	56	History
223	56	Paul Auster
224	56	Cooking
225	56	Language Arts & Disciplines
226	57	The Prophet
227	57	Fraser Watts
228	57	Reexamining Customary International Law
229	58	Psychology
230	58	W. Richard Stevens
231	58	Naomi Zack
232	58	Chanda Prescod-Weinstein
233	58	Family & Relationships
234	59	Basic Writings of Existentialism
235	59	Science
236	59	Thema Bryant-Davis
237	59	Cordula Brand
238	59	Friedrich Nietzsche
239	60	Philosophy
240	60	History
241	60	Enterprise Architecture at Work
242	60	Law
243	61	Cooking
244	61	History
245	61	Philosophy
246	61	Computers
247	61	Raymond F. Paloutzian
248	62	Urban Sustainability in Theory and Practice
249	62	Search Methodologies
250	62	Ernest Hemingway
251	62	The Carnivore Cookbook
252	62	Bruce Kraig
253	63	The Blitzkrieg Legend
254	63	John Clellon Holmes
255	63	Jean Gallier
256	63	Paul Rhodes
257	64	Hugh Thirlway
258	64	Key Aspects of German Business Law
259	64	Literary Criticism
260	64	A Study in Scarlet
261	64	Remembering the Falklands War
262	65	Kevin S. Seybold
263	65	History
264	65	History
265	66	Bitter
266	66	Phenomenology of Suicide
267	66	Lorne Neudorf
268	66	Ernest Hemingway
269	66	Science
270	67	Religion
271	67	Half-Real
272	67	Oliver Morgan
273	67	Philosophy
274	68	Ethnobotany in the New Europe
275	68	The Subjection of Women
276	68	Cordula Brand
277	68	Philosophy
278	68	Computers
279	69	Law
280	69	Graham Oppy
281	69	History
282	69	Sebouh Aslanian
283	70	Body Disownership in Complex Posttraumatic Stress Disorder
284	70	Leslie Johns
285	70	Law
286	70	Fannie Merritt Farmer
287	70	Ageing and Spirituality across Faiths and Cultures
288	71	Medical
289	71	Tomas Akenine-Möller
290	71	Moral Certainty and the Foundations of Morality
291	71	Kristin Hoffman
292	72	History
293	72	Philosophy
294	72	Social Science
295	72	Daniel Goleman
296	72	Carly Phillips
297	73	Vasil Bykau
298	73	The Third Reich in Power, 1933 - 1939
299	73	Duncan Kennedy
300	73	History
301	73	Computers
302	74	Religion
303	74	Carly Phillips
304	74	Susan H. Mcfadden
305	74	Psychology
306	74	Thus Spoke Zarathustra
307	75	Education
308	75	Ethnobotany in the New Europe
309	75	Homer
310	75	Ageing and Spirituality across Faiths and Cultures
311	75	Cordula Brand
312	76	Religion
313	76	Brendan Hyde
314	76	Dennis Hiebert
315	77	Frédéric Guay
316	77	Bruce Kraig
317	77	Social Science
318	77	Larry Culliford
319	77	Self Love Poetry
320	78	History
321	78	Technology & Engineering
322	78	Learner Narratives of Translingual Identities
323	78	Computers
324	78	Gerard O'Regan
325	79	Fiction
326	79	Kevin S. Seybold
327	79	Tastes of Byzantium
328	80	Gordon Marino
329	80	Philosophy
330	80	Semantics and Psychology of Spirituality
331	80	Psychology
332	81	Journey to the Center of the Earth
333	81	Religion
334	81	Religion
335	81	Religion
336	82	Pride and Authenticity
337	82	Jules Verne
338	82	The Odyssey of Homer
339	82	Religion
340	83	Law
341	83	Pride and Authenticity
342	83	Ovid
343	83	Graham Oppy
344	84	The Carnivore Cookbook
345	84	History
346	84	Maurizio Pompili
347	85	Oscar Wilde
348	85	The Black Death
349	85	Kierkegaard and Spirituality
350	85	History
351	86	Larry Culliford
352	86	Basic Writings of Existentialism
353	86	A House of Pomegranates
354	86	Combat Techniques
355	87	Fiction
356	87	Dennis Hiebert
357	87	Fiction
358	88	Philosophy
359	88	Suetonius
360	88	Psychology
361	89	Sumathi Ramaswamy
362	89	Alasdair MacIntyre
363	89	Frederick P. Brooks Jr.
364	89	Ethnobotany in the New Europe
365	89	Betsy Ng
366	90	Geometric Methods and Applications
367	90	'H' Patten
368	90	Law
369	91	Science
370	91	Religion
371	91	Hygge
372	92	Cordula Brand
373	92	Basic Writings of Existentialism
374	92	The Book of Images
375	92	Ovid
376	92	Ulrich Steinvorth
377	93	Brendan Gough
378	93	Ulrich Steinvorth
379	93	William F. Kraft
380	93	Andrew Dalby
381	93	Search Methodologies
382	94	Aeschylus
383	94	Biography & Autobiography
384	94	Science
385	94	Law
386	94	The Psychology of Spirituality
387	95	Thermodynamics and Statistical Mechanics
388	95	Computers
389	95	Duncan Kennedy
390	95	Poetry
391	95	Cordula Brand
392	96	History
393	96	Attachment in Religion and Spirituality
394	96	Health & Fitness
395	97	Battling the Gods
396	97	Alexander the Great
397	97	Contemporary Masculinities
398	97	Fiction
399	98	Hugo Grotius
400	98	The Concept of the Political
401	98	The Dynamics of Judicial Independence
402	99	Learner Narratives of Translingual Identities
403	99	Natural Questions
404	99	Classic and Advanced Ceramics
405	100	Beyond Bratwurst
406	100	Fiction
407	100	Religion
408	100	Sebouh Aslanian
\.


--
-- Data for Name: porder; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.porder (poid, cusid, total, address, phone, cusname, datepo) FROM stdin;
1	58	367.09	Address 1	08325440075	Customer 6	2024-03-17
2	42	247.29	Address 2	08325440079	Customer 99	2024-10-01
3	3	399.44	Address 3	08325440060	Customer 38	2024-11-28
4	61	88.41	Address 4	08325440086	Customer 63	2024-04-28
5	89	311.3	Address 5	08325440044	Customer 98	2024-03-30
6	87	669.69	Address 6	08325440055	Customer 39	2024-01-12
7	88	523.81	Address 7	08325440073	Customer 64	2023-12-16
8	51	138.98	Address 8	08325440012	Customer 25	2024-04-21
9	64	322.67	Address 9	08325440064	Customer 3	2024-08-26
10	6	253.11	Address 10	08325440073	Customer 96	2024-09-22
11	18	276.31	Address 11	08325440061	Customer 88	2024-01-09
12	56	196.18	Address 12	08325440046	Customer 59	2024-07-08
13	58	234.8	Address 13	08325440031	Customer 45	2024-11-27
14	64	643.64	Address 14	08325440039	Customer 4	2024-05-24
15	30	90.14	Address 15	08325440037	Customer 28	2024-06-20
16	55	256.09	Address 16	08325440035	Customer 16	2024-07-13
17	49	189.59	Address 17	08325440020	Customer 81	2024-04-17
18	49	307.74	Address 18	08325440027	Customer 39	2024-07-02
19	95	358.29	Address 19	08325440075	Customer 63	2024-06-25
20	74	280.51	Address 20	08325440083	Customer 55	2024-05-15
21	28	318.73	Address 21	08325440010	Customer 29	2024-05-28
22	24	733.95	Address 22	08325440047	Customer 85	2024-02-04
23	46	215.47	Address 23	08325440002	Customer 10	2024-01-04
24	85	85.79	Address 24	08325440089	Customer 83	2024-02-10
25	49	701.55	Address 25	08325440023	Customer 17	2024-09-24
26	42	45.64	Address 26	08325440084	Customer 80	2024-09-14
27	100	681.27	Address 27	08325440074	Customer 24	2024-04-21
28	92	1279.55	Address 28	08325440074	Customer 41	2024-06-19
29	86	415.71	Address 29	08325440036	Customer 62	2024-10-04
30	44	566.72	Address 30	08325440002	Customer 51	2024-10-14
31	20	478.45	Address 31	08325440003	Customer 86	2024-04-02
32	44	1907.4	Address 32	08325440091	Customer 69	2024-01-24
33	89	160.69	Address 33	08325440087	Customer 98	2024-09-04
34	85	502.99	Address 34	08325440026	Customer 31	2024-01-07
35	4	971.29	Address 35	08325440010	Customer 1	2024-08-30
36	18	328.33	Address 36	08325440091	Customer 48	2024-06-04
37	98	667.72	Address 37	08325440060	Customer 46	2024-01-03
38	81	173.35	Address 38	08325440004	Customer 9	2024-08-02
39	37	184.89	Address 39	08325440022	Customer 18	2024-02-13
40	83	297.19	Address 40	08325440081	Customer 47	2024-03-14
41	94	171.09	Address 41	08325440029	Customer 13	2024-10-27
42	4	545.25	Address 42	08325440041	Customer 33	2024-01-25
43	13	72.59	Address 43	08325440079	Customer 89	2024-03-20
44	95	69.49	Address 44	08325440052	Customer 37	2024-11-04
45	84	152.39	Address 45	08325440063	Customer 19	2024-02-20
46	52	332.82	Address 46	08325440048	Customer 21	2024-04-24
47	41	51.96	Address 47	08325440089	Customer 8	2024-04-28
48	66	218.79	Address 48	08325440084	Customer 23	2024-05-12
49	58	172.22	Address 49	08325440081	Customer 62	2024-08-24
50	42	599.41	Address 50	08325440008	Customer 51	2024-08-15
51	15	246.64	Address 51	08325440076	Customer 86	2024-08-28
52	56	1019.02	Address 52	08325440074	Customer 25	2024-12-04
53	15	502.47	Address 53	08325440062	Customer 58	2024-05-10
54	60	457.74	Address 54	08325440033	Customer 24	2024-02-16
55	7	241.74	Address 55	08325440001	Customer 22	2024-04-12
56	25	517.66	Address 56	08325440063	Customer 52	2024-08-04
57	35	214.7	Address 57	08325440009	Customer 41	2024-07-24
58	77	1960.24	Address 58	08325440092	Customer 32	2024-04-02
59	22	205.67	Address 59	08325440066	Customer 54	2024-03-03
60	73	140.04	Address 60	08325440071	Customer 28	2024-04-18
61	18	91.99	Address 61	08325440087	Customer 72	2024-06-30
62	42	252.29	Address 62	08325440046	Customer 28	2024-09-27
63	42	300.78	Address 63	08325440063	Customer 97	2024-09-14
64	9	445.16	Address 64	08325440099	Customer 60	2024-06-26
65	95	75.12	Address 65	08325440050	Customer 12	2024-01-06
66	80	177.92	Address 66	08325440077	Customer 31	2023-12-21
67	6	507.86	Address 67	08325440097	Customer 8	2024-09-05
68	40	287.44	Address 68	08325440049	Customer 92	2024-06-30
69	40	804.12	Address 69	08325440081	Customer 93	2024-06-11
70	92	462.96	Address 70	08325440010	Customer 80	2024-03-10
71	96	281.32	Address 71	08325440030	Customer 50	2024-02-05
72	94	351.7	Address 72	08325440025	Customer 2	2024-01-22
73	97	211.55	Address 73	08325440018	Customer 34	2024-09-16
74	95	590.2	Address 74	08325440035	Customer 64	2024-07-23
75	60	245.33	Address 75	08325440022	Customer 47	2024-07-17
76	22	101.56	Address 76	08325440005	Customer 46	2024-06-10
77	83	372.18	Address 77	08325440035	Customer 73	2024-01-27
78	49	323.94	Address 78	08325440012	Customer 67	2024-07-10
79	29	279.98	Address 79	08325440071	Customer 91	2024-11-05
80	93	192.21	Address 80	08325440086	Customer 32	2024-06-11
81	50	521.42	Address 81	08325440015	Customer 5	2024-08-02
82	95	462.16	Address 82	08325440064	Customer 73	2024-04-15
83	90	155.94	Address 83	08325440056	Customer 64	2024-07-07
84	28	196.28	Address 84	08325440001	Customer 13	2024-11-24
85	43	223.65	Address 85	08325440045	Customer 25	2024-06-04
86	69	606.12	Address 86	08325440063	Customer 29	2024-12-02
87	92	392.7	Address 87	08325440043	Customer 77	2024-05-12
88	96	396.11	Address 88	08325440015	Customer 16	2024-04-27
89	28	176.18	Address 89	08325440001	Customer 50	2024-08-23
90	14	222.69	Address 90	08325440011	Customer 45	2024-05-22
91	71	206.65	Address 91	08325440017	Customer 68	2024-05-19
92	43	411.4	Address 92	08325440082	Customer 36	2024-11-02
93	24	143.06	Address 93	08325440005	Customer 30	2024-02-04
94	79	83.97	Address 94	08325440029	Customer 55	2024-05-03
95	50	490.45	Address 95	08325440037	Customer 90	2024-11-07
96	79	55.7	Address 96	08325440093	Customer 75	2024-05-15
97	3	260.44	Address 97	08325440070	Customer 17	2024-07-03
98	78	572.1	Address 98	08325440005	Customer 66	2024-10-15
99	57	474.1	Address 99	08325440041	Customer 31	2024-04-17
100	7	175.14	Address 100	08325440076	Customer 3	2024-03-16
101	54	386.87	Address 101	08325440043	Customer 71	2024-11-10
102	85	231.17	Address 102	08325440054	Customer 12	2024-09-15
103	6	377.11	Address 103	08325440065	Customer 54	2023-12-27
104	58	139.07	Address 104	08325440037	Customer 80	2024-10-21
105	15	198.51	Address 105	08325440069	Customer 51	2024-01-17
106	20	245.71	Address 106	08325440018	Customer 87	2024-11-18
107	69	132.04	Address 107	08325440040	Customer 76	2024-03-17
108	94	166.99	Address 108	08325440032	Customer 90	2023-12-31
109	93	153.92	Address 109	08325440028	Customer 73	2024-11-05
110	38	242.28	Address 110	08325440059	Customer 65	2024-09-28
111	86	19.75	Address 111	08325440078	Customer 47	2024-08-04
112	71	536.01	Address 112	08325440072	Customer 26	2024-11-18
113	32	453.14	Address 113	08325440023	Customer 9	2024-04-11
114	99	273.58	Address 114	08325440050	Customer 98	2024-10-25
115	84	88.11	Address 115	08325440006	Customer 49	2024-12-05
116	71	1690.97	Address 116	08325440072	Customer 64	2024-04-28
117	18	417.55	Address 117	08325440005	Customer 9	2024-09-20
118	32	297.8	Address 118	08325440096	Customer 75	2023-12-17
119	21	722.16	Address 119	08325440084	Customer 23	2024-05-31
120	64	595.06	Address 120	08325440089	Customer 30	2024-03-27
\.


--
-- Data for Name: porder_detail; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.porder_detail (podeid, poid, isbn, quantity, price) FROM stdin;
1	1	9783030025359	1	59.94
2	1	9789089642004	5	150
3	1	9780199798797	5	157.15
4	2	9781602061279	5	50.45
5	2	9781641130042	2	171.64
6	2	9781616404475	5	25.2
7	3	9780486167589	2	28.9
8	3	9781468467352	1	98.09
9	3	9783658120535	5	272.45
10	4	9780241960868	3	28.47
11	4	9783030249182	1	59.94
12	5	9780471783831	5	164.95
13	5	9780827200593	5	146.35
14	6	9781607105473	2	17.88
15	6	9781468467352	5	490.45
16	6	9781845458140	4	161.36
17	7	9781108146081	2	61.04
18	7	9781510720190	3	26.82
19	7	9781441999610	5	435.95
20	8	9781541724693	4	17.96
21	8	9781845458140	3	121.02
22	9	9781849809832	5	163.75
23	9	9781504022293	1	18.52
24	9	9781780233024	4	140.4
25	10	9780134865874	2	89.36
26	10	9781849809832	5	163.75
27	11	9781602061279	3	30.27
28	11	9780192578921	1	33.52
29	11	9783319331386	3	212.52
30	12	9783031102745	5	0
31	12	9783319498843	2	196.18
32	13	9780826199348	1	65.62
33	13	9781603585620	5	151.2
34	13	9780241975442	2	17.98
35	14	9783736417281	5	4.95
36	14	9783540490746	3	457.77
37	14	9781351816151	2	180.92
38	15	9783985947492	5	17.45
39	15	9781448163090	1	9.49
40	15	9780226738840	2	63.2
41	16	9781134731176	5	125.3
42	16	9781317137597	2	113.34
43	16	9783985947492	5	17.45
44	17	9781909160309	4	26.12
45	17	9783319341170	3	163.47
46	18	9780241960868	1	9.49
47	18	9783319498843	3	294.27
48	18	9788027233205	2	3.98
49	19	9781587683626	4	96.72
50	19	9781441999610	3	261.57
51	20	9781728432588	2	8.06
52	20	9783319341170	5	272.45
53	21	9780826199348	4	262.48
54	21	9781416539322	3	50.28
55	21	9786558943334	3	5.97
56	22	9781139458894	4	259.48
57	22	9781137103499	5	458.35
58	22	9781728432588	4	16.12
59	23	9783985947492	1	3.49
60	23	9780262284134	2	44.02
61	23	9781612513584	4	167.96
62	24	9788027233205	1	1.99
63	24	9781476787831	5	83.8
64	25	9781909160309	1	6.53
65	25	9798216137924	3	204.57
66	25	9781137556608	5	490.45
67	26	9781775410645	3	15.12
68	26	9781108146081	1	30.52
69	27	9798216150268	5	501.45
70	27	9783030123505	3	179.82
71	28	9783662539330	2	124.24
72	28	9783540490746	5	762.95
73	28	9783319954387	4	392.36
74	29	9781119403739	3	161.97
75	29	9780520947573	5	201.7
76	29	9781628602388	4	52.04
77	30	9781137273956	5	272.45
78	30	9783319498843	3	294.27
79	31	9781137103499	3	275.01
80	31	9781476787831	5	83.8
81	31	9781575910796	3	119.64
82	32	9781461469407	5	490.45
83	32	9783030250973	5	653.95
84	32	9781538149294	2	763
85	33	9781603585620	5	151.2
86	33	9781448163090	1	9.49
87	34	9781441999610	4	348.76
88	34	9780199798797	3	94.29
89	34	9783030123505	1	59.94
90	35	9783319341170	1	54.49
91	35	9780387858203	5	916.8
92	36	9781405928137	3	44.97
93	36	9783319331386	4	283.36
94	37	9783031102745	4	0
95	37	9780307430670	4	57.36
96	37	9783540490746	4	610.36
97	38	9781780233024	1	35.1
98	38	9781000958218	2	108.98
99	38	9780827200593	1	29.27
100	39	9781467456647	5	141.3
101	39	9781317865094	1	43.59
102	40	9780826130068	3	287.7
103	40	9780141904320	1	9.49
104	41	9781108146081	2	61.04
105	41	9780262284134	5	110.05
106	42	9781462510139	2	141.7
107	42	9780826130068	4	383.6
108	42	9791168059979	3	19.95
109	43	9780827200593	1	29.27
110	43	9781416539322	2	33.52
111	43	9781524874810	1	9.8
112	44	9780241960868	5	47.45
113	44	9780307829450	4	22.04
114	45	9780486167589	3	43.35
115	45	9781532656897	4	109.04
116	46	9780857004918	5	120.15
117	46	9781846427671	2	60.08
118	46	9783540490746	1	152.59
119	47	9781909156838	1	9.99
120	47	9780571279326	3	41.97
121	48	9780718196813	3	38.97
122	48	9783030123505	3	179.82
123	49	9781462542727	2	119.9
124	49	9780226748542	2	52.32
125	50	9781441999610	5	435.95
126	50	9781000546422	3	127.5
127	50	9780241975442	4	35.96
128	51	9780307430670	2	28.68
129	51	9781137273956	4	217.96
130	52	9783031273742	3	228.87
131	52	9783030249182	5	299.7
132	52	9783319479767	5	490.45
133	53	9783031273742	5	381.45
134	53	9781845458140	3	121.02
135	54	9789401771252	3	163.47
136	54	9783030337629	3	294.27
137	55	9783031102745	3	0
138	55	9780486850801	4	45.56
139	55	9781461469407	2	196.18
140	56	9783031117329	4	392.36
141	56	9780132119177	5	125.3
142	57	9781642506594	1	18.52
143	57	9781461469407	2	196.18
144	58	9780132119160	1	21.79
145	58	9781506320755	5	1938.45
146	59	9780241960868	1	9.49
147	59	9783319754444	2	196.18
148	60	9781108146081	4	122.08
149	60	9781541724693	4	17.96
150	61	9780253004475	2	37.04
151	61	9780571258840	5	54.95
152	62	9780571279326	2	27.98
153	62	9781845458140	5	201.7
154	62	9780857717313	1	22.61
155	63	9781504022293	3	55.56
156	63	9781532656897	1	27.26
157	63	9781000958218	4	217.96
158	64	9781846427541	4	134.56
159	64	9783662029459	5	310.6
160	65	9791168059979	4	26.6
161	65	9789089642004	1	30
162	65	9781452140933	1	18.52
163	66	9781108107938	2	94.12
164	66	9781439193280	5	83.8
165	67	9781135332099	5	321.5
166	67	9783662029459	3	186.36
167	68	9781108987776	3	144.99
168	68	9780822391531	4	125
169	68	9783985947492	5	17.45
170	69	9781137103499	1	91.67
171	69	9781641130042	5	429.1
172	69	9781317137597	5	283.35
173	70	9798216137924	5	340.95
174	70	9781405928137	5	74.95
175	70	9781108107938	1	47.06
176	71	9783662539330	3	186.36
177	71	9789633860052	4	91.36
178	71	9789390960729	2	3.6
179	72	9789089642004	5	150
180	72	9780520947573	5	201.7
181	73	9780134865874	2	89.36
182	73	9781137117816	3	122.19
183	74	9783030250973	4	523.16
184	74	9781416539322	4	67.04
185	75	9791168059979	4	26.6
186	75	9781846427541	2	67.28
187	75	9780814748220	5	151.45
188	76	9781575910796	2	79.76
189	76	9781476787831	1	16.76
190	76	9781616404475	1	5.04
191	77	9780241975442	2	17.98
192	77	9783319331386	5	354.2
193	78	9783319954387	2	196.18
194	78	9781603585620	3	90.72
195	78	9781642506594	2	37.04
196	79	9781439193280	5	83.8
197	79	9789811569685	2	196.18
198	80	9783985947492	2	6.98
199	80	9780226738840	4	126.4
200	80	9781429972611	3	58.83
201	81	9781108987776	4	193.32
202	81	9780826199348	5	328.1
203	82	9781845458140	3	121.02
204	82	9783540490746	2	305.18
205	82	9780241975442	4	35.96
206	83	9781328787286	4	47.96
207	83	9781119403739	2	107.98
208	84	9791168059979	3	19.95
209	84	9781590178614	5	67.35
210	84	9789401771252	2	108.98
211	85	9780486830230	3	37.29
212	85	9783662029459	3	186.36
213	86	9783031273742	4	305.16
214	86	9781625581488	3	6.69
215	86	9781468467352	3	294.27
216	87	9780826199348	1	65.62
217	87	9783030250973	2	261.58
218	87	9781849809832	2	65.5
219	88	9781575910796	4	159.52
220	88	9781461469407	2	196.18
221	88	9781590178614	3	40.41
222	89	9781846427671	5	150.2
223	89	9780718196813	2	25.98
224	90	9780857003744	5	168.2
225	90	9783030320829	1	54.49
226	91	9781461469407	2	196.18
227	91	9783985947492	3	10.47
228	92	9781137556608	4	392.36
229	92	9786023857432	4	19.04
230	93	9780718196813	2	25.98
231	93	9780827200593	4	117.08
232	94	9780857004918	1	24.03
233	94	9783030025359	1	59.94
234	95	9783031102745	3	0
235	95	9783030337629	5	490.45
236	96	9780553897777	5	11
237	96	9781607105473	5	44.7
238	97	9781642506594	5	92.6
239	97	9781449369897	4	167.84
240	98	9780826130068	5	479.5
241	98	9781642506594	5	92.6
242	99	9781462542727	2	119.9
243	99	9783319331386	5	354.2
244	100	9781000958218	2	108.98
245	100	9781607745174	4	66.16
246	101	9783319498843	3	294.27
247	101	9781452140933	5	92.6
248	102	9781137117816	3	122.19
249	102	9789401771252	2	108.98
250	103	9781909160309	2	13.06
251	103	9781462542727	5	299.75
252	103	9781135332099	1	64.3
253	104	9780465097920	1	16.99
254	104	9781108146081	4	122.08
255	105	9789089642004	5	150
256	105	9780486850801	3	34.17
257	105	9780307430670	1	14.34
258	106	9781607105473	4	35.76
259	106	9781612513584	5	209.95
260	107	9781845458140	3	121.02
261	107	9780307829450	2	11.02
262	108	9781623565251	4	105.52
263	108	9780307829450	2	11.02
264	108	9781602061279	5	50.45
265	109	9780571258840	5	54.95
266	109	9780471783831	3	98.97
267	110	9781846427541	5	168.2
268	110	9781642506594	4	74.08
269	111	9781405928137	1	14.99
270	111	9786023857432	1	4.76
271	112	9788027233205	1	1.99
272	112	9783662080658	3	261.57
273	112	9783030320829	5	272.45
274	113	9781845458140	5	201.7
275	113	9781603585620	5	151.2
276	113	9781134731176	4	100.24
277	114	9781728432588	4	16.12
278	114	9781641130042	3	257.46
279	115	9781728432588	5	20.15
280	115	9780465097920	4	67.96
281	116	9783540490746	1	152.59
282	116	9781506320755	2	775.38
283	116	9781538149294	2	763
284	117	9781510720190	3	26.82
285	117	9780241960868	5	47.45
286	117	9781641130042	4	343.28
287	118	9781641130042	3	257.46
288	118	9781845458140	1	40.34
289	119	9783319212456	3	653.97
290	119	9798216137924	1	68.19
291	120	9781349953660	4	435.96
292	120	9780321638007	3	104.61
293	120	9781000958218	1	54.49
\.


--
-- Data for Name: publishers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.publishers (pubid, pubname, address, phone) FROM stdin;
1	Bantam	Not yet updated	1000000001
2	Simon and Schuster	Not yet updated	1000000002
3	Schocken	Not yet updated	1000000003
4	Penguin UK	Not yet updated	1000000004
5	anboco	Not yet updated	1000000005
6	Glagoslav Publications	Not yet updated	1000000006
7	Bantam Classics	Not yet updated	1000000007
8	테마여행신문 TTN Theme Travel News Korea	Not yet updated	1000000008
9	Faber & Faber	Not yet updated	1000000009
10	Open Road Media	Not yet updated	1000000010
11	Xist Publishing	Not yet updated	1000000011
12	Lebooks Editora	Not yet updated	1000000012
13	Diamond Pocket Books Pvt Ltd	Not yet updated	1000000013
14	Noura Books	Not yet updated	1000000014
15	Penguin	Not yet updated	1000000015
16	SAGE Publications	Not yet updated	1000000016
17	Hachette UK	Not yet updated	1000000017
18	John Wiley & Sons	Not yet updated	1000000018
19	Routledge	Not yet updated	1000000019
20	Springer	Not yet updated	1000000020
21	Courier Corporation	Not yet updated	1000000021
22	Macmillan	Not yet updated	1000000022
23	Elsevier	Not yet updated	1000000023
24	Berghahn Books	Not yet updated	1000000024
25	Univ of California Press	Not yet updated	1000000025
26	Naval Institute Press	Not yet updated	1000000026
27	Oxford University Press	Not yet updated	1000000027
28	Central European University Press	Not yet updated	1000000028
29	Rowman & Littlefield	Not yet updated	1000000029
30	Susquehanna University Press	Not yet updated	1000000030
31	Courier Dover Publications	Not yet updated	1000000031
32	Duke University Press	Not yet updated	1000000032
33	Random House	Not yet updated	1000000033
34	右灰文化傳播有限公司可提供下載列印	Not yet updated	1000000034
35	Amber Books Ltd	Not yet updated	1000000035
36	CP Publishing	Not yet updated	1000000036
37	A&amp;C Black	Not yet updated	1000000037
38	University of Chicago Press	Not yet updated	1000000038
39	The Floating Press	Not yet updated	1000000039
40	Modern Library	Not yet updated	1000000040
41	Cambridge University Press	Not yet updated	1000000041
42	Indiana University Press	Not yet updated	1000000042
43	Amsterdam University Press	Not yet updated	1000000043
44	Springer Science & Business Media	Not yet updated	1000000044
45	Springer Nature	Not yet updated	1000000045
46	IAP	Not yet updated	1000000046
47	Addison-Wesley Professional	Not yet updated	1000000047
48	"O'Reilly Media, Inc."	Not yet updated	1000000048
49	CRC Press	Not yet updated	1000000049
50	Microsoft Press	Not yet updated	1000000050
51	Addison-Wesley	Not yet updated	1000000051
52	MIT Press	Not yet updated	1000000052
53	Pearson Education	Not yet updated	1000000053
54	Guilford Press	Not yet updated	1000000054
55	University Press of America	Not yet updated	1000000055
56	Taylor & Francis	Not yet updated	1000000056
57	Wipf and Stock Publishers	Not yet updated	1000000057
58	Jessica Kingsley Publishers	Not yet updated	1000000058
59	Paulist Press	Not yet updated	1000000059
60	Chalice Press	Not yet updated	1000000060
61	Springer Publishing Company	Not yet updated	1000000061
62	Wm. B. Eerdmans Publishing	Not yet updated	1000000062
63	Guilford Publications	Not yet updated	1000000063
64	Bloomsbury Publishing USA	Not yet updated	1000000064
65	Harvard University Press	Not yet updated	1000000065
66	Princeton University Press	Not yet updated	1000000066
67	Chelsea Green Publishing	Not yet updated	1000000067
68	Ten Speed Press	Not yet updated	1000000068
69	Reaktion Books	Not yet updated	1000000069
70	Skyhorse	Not yet updated	1000000070
71	Victory Belt Publishing	Not yet updated	1000000071
72	Phoemixx Classics Ebooks	Not yet updated	1000000072
73	Bloomsbury Publishing	Not yet updated	1000000073
74	Mango Media Inc.	Not yet updated	1000000074
75	Chronicle Books	Not yet updated	1000000075
76	New York Review of Books	Not yet updated	1000000076
77	North Point Press	Not yet updated	1000000077
78	First Avenue Editions ™	Not yet updated	1000000078
79	HarperCollins	Not yet updated	1000000079
80	Andrews McMeel Publishing	Not yet updated	1000000080
81	e-artnow	Not yet updated	1000000081
82	Good Press	Not yet updated	1000000082
83	Cosimo, Inc.	Not yet updated	1000000083
84	Edward Elgar Publishing	Not yet updated	1000000084
85	NYU Press	Not yet updated	1000000085
\.


--
-- Data for Name: warehouse_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.warehouse_items (itemid, whid, isbn, quantity) FROM stdin;
2	2	9780553902549	188
3	1	9781476787831	183
4	2	9780307829450	136
5	1	9780241975442	184
6	1	9783736417281	193
7	1	9781909156838	139
8	2	9780553897777	179
9	1	9791168059979	157
10	1	9780571258840	146
11	1	9781504022293	126
12	2	9781623959326	162
13	2	9786558943334	173
14	2	9789390960729	104
15	2	9786023857432	164
16	2	9780399184406	132
17	1	9781416539322	200
18	2	9781506320755	140
19	1	9781541724693	143
20	2	9783527630189	192
21	2	9781317658351	175
22	2	9781444165661	182
23	1	9781137117816	110
24	2	9780486167589	131
25	1	9781429972611	125
26	1	9780128160978	105
27	2	9781845458140	163
28	1	9781439193280	113
29	2	9781137103499	159
30	2	9780520947573	122
31	1	9781612513584	150
32	1	9780199798797	122
33	2	9780465097920	140
34	2	9789633860052	124
35	1	9781538149294	177
36	2	9781575910796	131
37	1	9780486830230	193
38	1	9780571279326	178
39	1	9780822391531	193
40	2	9781448163090	135
41	2	9780718196813	105
42	1	9781909160309	163
43	1	9780989311298	199
44	2	9781623565251	102
45	1	9780141904320	181
46	1	9780226738840	132
47	1	9780226748542	114
48	1	9780486850801	102
49	2	9781775410645	174
50	1	9780307430670	153
51	1	9781139458894	196
52	1	9780253004475	187
53	2	9789089642004	159
54	2	9783319331386	104
55	2	9781468467352	194
56	1	9783658120535	158
57	2	9781137556608	193
58	2	9783030123505	187
59	2	9783319788197	117
60	2	9789811569685	152
61	1	9783319754444	114
62	2	9783030025359	103
63	1	9783319479767	166
64	2	9783030320829	172
65	2	9783030250973	187
66	1	9783031117329	108
67	2	9781349953660	105
68	1	9783031273742	173
69	2	9783319341170	117
70	1	9783030337629	134
71	1	9783030455866	180
72	2	9781641130042	169
73	2	9783030249182	182
74	1	9783319954387	155
75	1	9780132119177	187
76	1	9781449369897	109
77	2	9781351816151	114
78	2	9780134865874	166
79	1	9780321638007	109
80	1	9783662029459	149
81	2	9780387858203	146
82	1	9781119403739	118
83	2	9781441999610	119
84	1	9783662539330	133
85	2	9780262284134	110
86	2	9781461469407	199
87	1	9780132119160	174
88	1	9780471783831	137
89	2	9781462510139	185
90	1	9781461690887	194
91	1	9781000958218	183
92	1	9783031102745	158
93	1	9781000546422	169
94	2	9781597521505	139
95	2	9781134731176	196
96	2	9780857003744	191
97	2	9783319212456	143
98	2	9781587683626	164
99	2	9780827200593	178
100	2	9780826199348	117
101	1	9781467456647	179
102	2	9781317137597	161
103	1	9781108146081	116
104	2	9781846427671	140
105	2	9780826130068	170
106	1	9781532656897	128
107	1	9781846427541	139
108	1	9780857004918	157
109	1	9781462542727	159
110	1	9798216137924	133
111	2	9780674244016	172
112	2	9780698163751	134
113	1	9780691198965	200
114	2	9781603585620	185
115	1	9781607745174	123
116	1	9781780233024	181
117	1	9781510720190	119
118	1	9781405928137	133
119	2	9781628602388	146
120	1	9783985947492	173
121	1	9780857717313	114
122	2	9781642506594	174
123	2	9798216150268	171
124	1	9781452140933	158
125	2	9780241960868	162
126	2	9781625581488	192
127	1	9781607105473	138
128	2	9781590178614	150
129	2	9781466872615	171
130	2	9781728432588	142
131	1	9781328787286	140
132	1	9781524874810	178
133	1	9781317865094	114
134	2	9788027233205	102
135	1	9781616404475	112
136	1	9781137273956	199
137	2	9781849809832	113
138	2	9783319498843	135
139	1	9781135332099	110
140	2	9780814748220	188
141	1	9781602061279	163
142	1	9781108987776	101
143	2	9789401771252	188
144	1	9781108107938	147
145	2	9783662080658	152
146	1	9780192506375	151
147	2	9780192515735	129
148	1	9780192578921	198
149	2	9783540490746	184
\.


--
-- Data for Name: warehouses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.warehouses (whid, phone, address) FROM stdin;
1	1234567890	123 Warehouse St, City A
2	0987654321	456 Depot Rd, City B
\.


--
-- Name: authors_authorid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.authors_authorid_seq', 194, true);


--
-- Name: cart_cartid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cart_cartid_seq', 101, true);


--
-- Name: cart_detail_detid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cart_detail_detid_seq', 1, false);


--
-- Name: customer_cusid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customer_cusid_seq', 101, true);


--
-- Name: genres_genreid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.genres_genreid_seq', 28, true);


--
-- Name: keywords_keyid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.keywords_keyid_seq', 408, true);


--
-- Name: poder_detail_podeid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.poder_detail_podeid_seq', 293, true);


--
-- Name: porder_poid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.porder_poid_seq', 120, true);


--
-- Name: publishers_pubid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.publishers_pubid_seq', 85, true);


--
-- Name: warehouse_items_itemid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.warehouse_items_itemid_seq', 149, true);


--
-- Name: warehouses_whid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.warehouses_whid_seq', 2, true);


--
-- Name: authors authors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_pkey PRIMARY KEY (authorid);


--
-- Name: books books_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_pkey PRIMARY KEY (isbn);


--
-- Name: cart_detail cart_detail_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_detail
    ADD CONSTRAINT cart_detail_pkey PRIMARY KEY (detid);


--
-- Name: cart cart_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart
    ADD CONSTRAINT cart_pkey PRIMARY KEY (cartid);


--
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (cusid);


--
-- Name: genres genres_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_pkey PRIMARY KEY (genreid);


--
-- Name: keywords keywords_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.keywords
    ADD CONSTRAINT keywords_pkey PRIMARY KEY (keyid);


--
-- Name: porder_detail poder_detail_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.porder_detail
    ADD CONSTRAINT poder_detail_pkey PRIMARY KEY (podeid);


--
-- Name: porder porder_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.porder
    ADD CONSTRAINT porder_pkey PRIMARY KEY (poid);


--
-- Name: publishers publishers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publishers
    ADD CONSTRAINT publishers_pkey PRIMARY KEY (pubid);


--
-- Name: warehouse_items warehouse_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warehouse_items
    ADD CONSTRAINT warehouse_items_pkey PRIMARY KEY (itemid, whid);


--
-- Name: warehouses warehouses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warehouses
    ADD CONSTRAINT warehouses_pkey PRIMARY KEY (whid);


--
-- Name: books books_authorid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_authorid_fkey FOREIGN KEY (authorid) REFERENCES public.authors(authorid) NOT VALID;


--
-- Name: books books_genreid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_genreid_fkey FOREIGN KEY (genreid) REFERENCES public.genres(genreid);


--
-- Name: books books_publisherid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_publisherid_fkey FOREIGN KEY (publisherid) REFERENCES public.publishers(pubid);


--
-- Name: cart cart_cusid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart
    ADD CONSTRAINT cart_cusid_fkey FOREIGN KEY (cusid) REFERENCES public.customer(cusid);


--
-- Name: cart_detail cart_detail_cartid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_detail
    ADD CONSTRAINT cart_detail_cartid_fkey FOREIGN KEY (cartid) REFERENCES public.cart(cartid);


--
-- Name: cart_detail cart_detail_isbn_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cart_detail
    ADD CONSTRAINT cart_detail_isbn_fkey FOREIGN KEY (isbn) REFERENCES public.books(isbn);


--
-- Name: porder_detail poder_detail_poid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.porder_detail
    ADD CONSTRAINT poder_detail_poid_fkey FOREIGN KEY (poid) REFERENCES public.porder(poid);


--
-- Name: porder porder_cusid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.porder
    ADD CONSTRAINT porder_cusid_fkey FOREIGN KEY (cusid) REFERENCES public.customer(cusid);


--
-- Name: warehouse_items warehouse_items_whid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warehouse_items
    ADD CONSTRAINT warehouse_items_whid_fkey FOREIGN KEY (whid) REFERENCES public.warehouses(whid);


--
-- PostgreSQL database dump complete
--

