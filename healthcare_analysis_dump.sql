--
-- PostgreSQL database dump
--

\restrict YTLbTHLjoJkzMZxRB6GEgBcKih7ijd0QxolgmREG2iVNW6wm7AQJf54IRxtUbI2

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-08-11 08:17:53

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
-- TOC entry 224 (class 1259 OID 16487)
-- Name: clinical_manifestation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clinical_manifestation (
    disorder_id integer,
    organ_affected character varying,
    immediate_symptom character varying
);


ALTER TABLE public.clinical_manifestation OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16482)
-- Name: diagnosis; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.diagnosis (
    disorder_id integer,
    patient_id integer,
    age integer,
    treatment_success_rate numeric,
    medicine_name character varying,
    drug_component character varying,
    target_cell_location character varying
);


ALTER TABLE public.diagnosis OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16475)
-- Name: disease_discovery; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.disease_discovery (
    discovery_id integer NOT NULL,
    disorder_id integer,
    first_reported_date date,
    discovering_institution character varying,
    lead_researcher character varying,
    journal_name character varying,
    doi character varying,
    medical_news_url text
);


ALTER TABLE public.disease_discovery OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16474)
-- Name: disease_discovery_discovery_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.disease_discovery_discovery_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.disease_discovery_discovery_id_seq OWNER TO postgres;

--
-- TOC entry 5029 (class 0 OID 0)
-- Dependencies: 221
-- Name: disease_discovery_discovery_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.disease_discovery_discovery_id_seq OWNED BY public.disease_discovery.discovery_id;


--
-- TOC entry 220 (class 1259 OID 16447)
-- Name: disorder; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.disorder (
    disorder_id integer NOT NULL,
    disorder_name character varying,
    gene character varying,
    category character varying,
    inheritance_pattern character varying,
    discovery_year integer,
    primary_clinical_features text
);


ALTER TABLE public.disorder OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16446)
-- Name: disorder_disorder_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.disorder_disorder_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.disorder_disorder_id_seq OWNER TO postgres;

--
-- TOC entry 5030 (class 0 OID 0)
-- Dependencies: 219
-- Name: disorder_disorder_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.disorder_disorder_id_seq OWNED BY public.disorder.disorder_id;


--
-- TOC entry 4870 (class 2604 OID 16478)
-- Name: disease_discovery discovery_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disease_discovery ALTER COLUMN discovery_id SET DEFAULT nextval('public.disease_discovery_discovery_id_seq'::regclass);


--
-- TOC entry 4869 (class 2604 OID 16450)
-- Name: disorder disorder_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.disorder ALTER COLUMN disorder_id SET DEFAULT nextval('public.disorder_disorder_id_seq'::regclass);


--
-- TOC entry 5023 (class 0 OID 16487)
-- Dependencies: 224
-- Data for Name: clinical_manifestation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clinical_manifestation (disorder_id, organ_affected, immediate_symptom) FROM stdin;
1	Brain	Developmental delay, seizures, microcephaly
2	Brain	Intellectual disability, seizures, delayed speech
3	Brain	Hypotonia, macrocephaly, developmental delay
4	Central Nervous System	Motor impairment, cognitive dysfunction
5	Bone Marrow & Immune System	Recurrent fever, anemia, skin inflammation
6	Small Intestine	Protein-losing enteropathy, abdominal pain
7	Eyes & Nervous System	Juvenile cataracts, spastic paraplegia
8	Brain & Inner Ear	Hearing loss, developmental delay
9	Brain	Speech delay, feeding difficulty, hypotonia
10	Lungs & Joints	Pulmonary hemorrhage, arthritis
11	Brain	Severe hypotonia, seizures
12	Cerebral Cortex	Developmental delay, lissencephaly
13	Bone Marrow	Pancytopenia, ataxia
14	Liver & Nervous System	Movement disorder, liver dysfunction
15	Peripheral Arteries	Arterial calcification, limb pain
\.


--
-- TOC entry 5022 (class 0 OID 16482)
-- Dependencies: 223
-- Data for Name: diagnosis; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.diagnosis (disorder_id, patient_id, age, treatment_success_rate, medicine_name, drug_component, target_cell_location) FROM stdin;
1	1001	8	45.20	Supportive Therapy	Symptomatic Care	Central Nervous System
2	1002	5	42.80	Supportive Therapy	Symptomatic Care	Neuronal Spliceosome
3	1003	6	40.50	Supportive Therapy	Symptomatic Care	Developing Brain
4	1004	10	36.70	Metabolic Support	Vitamin Supplementation	Neuronal Cytoplasm
5	1005	62	82.40	Ruxolitinib	JAK1/JAK2 Inhibitor	Bone Marrow
6	1006	15	96.10	Eculizumab	Complement C5 Monoclonal Antibody	Complement System
7	1007	12	58.30	Dietary Therapy	Plasmalogen Metabolism Support	Peroxisome
8	1008	9	54.60	Supportive Therapy	Vitamin Supplementation	Mitochondria
9	1009	7	71.50	Speech Therapy	Rehabilitative Therapy	Cell Nucleus
10	1010	23	79.80	Prednisone	Glucocorticoid	Immune Cells
11	1011	3	37.20	Supportive Therapy	Neuroprotective Care	Neurons
12	1012	4	46.90	Physical Therapy	Rehabilitation	Cerebral Cortex
13	1013	18	63.40	Stem Cell Transplant	Hematopoietic Stem Cells	Bone Marrow
14	1014	6	55.80	Supportive Therapy	Metabolic Management	Endoplasmic Reticulum
15	1015	45	74.60	Sodium Thiosulfate	Calcification Inhibitor	Peripheral Arteries
\.


--
-- TOC entry 5021 (class 0 OID 16475)
-- Dependencies: 222
-- Data for Name: disease_discovery; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.disease_discovery (discovery_id, disorder_id, first_reported_date, discovering_institution, lead_researcher, journal_name, doi, medical_news_url) FROM stdin;
1	1	\N	\N	\N	\N	\N	\N
2	2	\N	\N	\N	\N	\N	\N
3	3	\N	\N	\N	\N	\N	\N
4	4	\N	\N	\N	\N	\N	\N
5	5	2020-10-27	National Institutes of Health (NHGRI & NIAMS)	David B. Beck et al.	The New England Journal of Medicine	10.1056/NEJMoa2026834	https://www.nejm.org/doi/full/10.1056/NEJMoa2026834
6	6	2017-02-08	University of Bonn	Olivera Kurolap et al.	The New England Journal of Medicine	10.1056/NEJMoa1610029	https://www.nejm.org/doi/full/10.1056/NEJMoa1610029
7	7	2020-05-27	National Institutes of Health	Manju A. Kurian et al.	American Journal of Human Genetics	\N	\N
8	8	2021-03-18	Baylor College of Medicine	James R. Lupski et al.	American Journal of Human Genetics	\N	\N
9	9	2015-07-16	University of Adelaide	Jozef Gecz et al.	American Journal of Human Genetics	\N	\N
10	10	2015-02-12	University of Cambridge	Hal M. Hoffman et al.	Nature Genetics	\N	\N
11	11	2016-06-09	University of Cologne	Ingo Helbig et al.	American Journal of Human Genetics	\N	\N
12	12	2016-04-21	University of Michigan	Mohamed Mirzaa et al.	American Journal of Human Genetics	\N	\N
13	13	2016-08-11	National Institutes of Health	Neelam Giri et al.	Nature Genetics	\N	\N
14	14	2012-09-27	Baylor College of Medicine	Hudson H. Freeze et al.	American Journal of Human Genetics	10.1016/j.ajhg.2012.09.008	https://www.cell.com/ajhg/fulltext/S0002-9297(12)00415-0
15	15	2011-05-18	National Institutes of Health	Mark J. St. Hilaire et al.	The New England Journal of Medicine	10.1056/NEJMoa1015996	https://www.nejm.org/doi/full/10.1056/NEJMoa1015996
\.


--
-- TOC entry 5019 (class 0 OID 16447)
-- Dependencies: 220
-- Data for Name: disorder; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.disorder (disorder_id, disorder_name, gene, category, inheritance_pattern, discovery_year, primary_clinical_features) FROM stdin;
1	RNU4-2-related Neurodevelopmental Disorder	RNU4-2	Neurodevelopmental (Non-coding snRNA)	Autosomal Dominant (De Novo)	2024	Microcephaly, severe intellectual disability, speech impairment, seizures, facial dysmorphism
2	RNU2-2-related Neurodevelopmental Disorder	RNU2-2	Neurodevelopmental (Non-coding snRNA)	Autosomal Dominant (De Novo)	2025	Intellectual disability, microcephaly, developmental delay, seizures, spliceosome defect
3	RNU5B1-related Neurodevelopmental Disorder	RNU5B1	Neurodevelopmental (Non-coding snRNA)	Autosomal Dominant (De Novo)	2025	Hypotonia, macrocephaly, growth failure, global developmental delays
4	RPS6KC1-related Neurodevelopmental Disease	RPS6KC1	Neurodevelopmental / Metabolic	Autosomal Recessive	2025	Lipid/protein metabolic disruption, broad cognitive and motor neurological impairment
5	VEXAS Syndrome	UBA1	Autoinflammatory / Hematologic	Somatic (X-linked Mosaicism)	2020	Adult-onset autoinflammation, recurrent fevers, skin lesions, chondritis, macrocytic anemia, bone marrow vacuoles
6	CHAPLE Disease (CD55 Deficiency)	CD55	Immunodeficiency / Autoinflammatory	Autosomal Recessive	2017	Complement hyperactivation, protein-losing enteropathy, severe abdominal pain, vascular thrombosis
7	FAR1 Deficiency	FAR1	Metabolic / Peroxisomal	Autosomal Recessive	2020	Plasmalogen biosynthesis defect, early-onset spastic paraplegia, juvenile cataracts, microcephaly
8	KARS1-related Neurodevelopmental Disorder	KARS1	Metabolic / Synthetase	Autosomal Recessive	2021	Progressive leukodystrophy, microcephaly, sensorineural hearing loss, visual loss, severe neurodevelopmental disorder
9	KAT6A Syndrome	KAT6A	Chromatin Remodeling / Neurodevelopmental Disorder	Autosomal Dominant (De Novo)	2015	Microcephaly, speech impairment, feeding difficulty, hypotonia, cardiac and gastrointestinal anomalies
10	COPA Syndrome	COPA	Autoinflammatory / Autoimmune	Autosomal Dominant	2015	Intracellular COPI transport defect, pulmonary hemorrhage, interstitial lung disease, arthritis
11	TBCD-related Encephalopathy	TBCD	Neurodegenerative / Tubulinopathy	Autosomal Recessive	2016	Early-onset encephalopathy, severe brain atrophy, hypotonia, cortical blindness, seizures
12	CRADD-related Lissencephaly (MIGIS)	CRADD	Neurodevelopmental / Brain Structure	Autosomal Recessive	2016	Frontal megalencephaly, pachygyria, developmental delay, impaired caspase-8 apoptosis signaling
13	SAMD9L-related Autoinflammatory Syndrome	SAMD9L	Hematologic / Immunodeficiency	Autosomal Dominant	2016	Ataxia-pancytopenia, bone marrow failure, neurological regression, predisposition to myelodysplastic syndrome
14	NGLY1 Deficiency	NGLY1	Deglycosylation Disorder	Autosomal Recessive	2012	Alacrima, global developmental delay, movement disorders (chorea), liver dysfunction
15	ACDC Disease (CD73 Deficiency)	NT5E	Cardiovascular / Metabolic	Autosomal Recessive	2011	Extensive calcification of lower-extremity arteries and joint capsules, severe peripheral artery disease
\.


--
-- TOC entry 5031 (class 0 OID 0)
-- Dependencies: 221
-- Name: disease_discovery_discovery_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.disease_discovery_discovery_id_seq', 1, false);


--
-- TOC entry 5032 (class 0 OID 0)
-- Dependencies: 219
-- Name: disorder_disorder_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.disorder_disorder_id_seq', 1, false);


-- Completed on 2026-08-11 08:17:53

--
-- PostgreSQL database dump complete
--

\unrestrict YTLbTHLjoJkzMZxRB6GEgBcKih7ijd0QxolgmREG2iVNW6wm7AQJf54IRxtUbI2

