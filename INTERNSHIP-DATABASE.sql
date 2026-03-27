--
-- PostgreSQL database dump
--

\restrict 6ReB8r2Fps8USstLURdDGaYndnrxtdcfgobWzTRR2XalQyyGbKBpwS3yiDqrZue

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-03-27 09:00:26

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
-- TOC entry 226 (class 1259 OID 16467)
-- Name: attendance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.attendance (
    attendance_id integer NOT NULL,
    intern_id integer,
    date date,
    status character varying(10)
);


ALTER TABLE public.attendance OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16466)
-- Name: attendance_attendance_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.attendance_attendance_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.attendance_attendance_id_seq OWNER TO postgres;

--
-- TOC entry 5052 (class 0 OID 0)
-- Dependencies: 225
-- Name: attendance_attendance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.attendance_attendance_id_seq OWNED BY public.attendance.attendance_id;


--
-- TOC entry 221 (class 1259 OID 16418)
-- Name: departments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.departments (
    dept_id integer NOT NULL,
    dept_name character varying(50),
    dept_floor character varying(20)
);


ALTER TABLE public.departments OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16417)
-- Name: departments_dept_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.departments_dept_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.departments_dept_id_seq OWNER TO postgres;

--
-- TOC entry 5053 (class 0 OID 0)
-- Dependencies: 220
-- Name: departments_dept_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.departments_dept_id_seq OWNED BY public.departments.dept_id;


--
-- TOC entry 222 (class 1259 OID 16430)
-- Name: interns; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.interns (
    intern_id integer NOT NULL,
    first_name character varying(20),
    sur_name character varying(20),
    dept_id integer,
    contact_no character varying(15),
    email character varying(50)
);


ALTER TABLE public.interns OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16395)
-- Name: internship_practicals; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.internship_practicals (
    intern_id integer NOT NULL,
    first_name character varying(20) NOT NULL,
    sur_name character varying(20) NOT NULL,
    contact_no character varying(15),
    email character varying(50) NOT NULL
);


ALTER TABLE public.internship_practicals OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16453)
-- Name: supervisors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.supervisors (
    supervisor_id integer NOT NULL,
    supervisor_name character varying(50),
    dept_id integer
);


ALTER TABLE public.supervisors OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16452)
-- Name: supervisors_supervisor_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.supervisors_supervisor_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.supervisors_supervisor_id_seq OWNER TO postgres;

--
-- TOC entry 5054 (class 0 OID 0)
-- Dependencies: 223
-- Name: supervisors_supervisor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.supervisors_supervisor_id_seq OWNED BY public.supervisors.supervisor_id;


--
-- TOC entry 4876 (class 2604 OID 16470)
-- Name: attendance attendance_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance ALTER COLUMN attendance_id SET DEFAULT nextval('public.attendance_attendance_id_seq'::regclass);


--
-- TOC entry 4874 (class 2604 OID 16421)
-- Name: departments dept_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments ALTER COLUMN dept_id SET DEFAULT nextval('public.departments_dept_id_seq'::regclass);


--
-- TOC entry 4875 (class 2604 OID 16456)
-- Name: supervisors supervisor_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supervisors ALTER COLUMN supervisor_id SET DEFAULT nextval('public.supervisors_supervisor_id_seq'::regclass);


--
-- TOC entry 5046 (class 0 OID 16467)
-- Dependencies: 226
-- Data for Name: attendance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.attendance (attendance_id, intern_id, date, status) FROM stdin;
1	1	2026-03-26	Present
2	2	2026-03-26	Absent
3	3	2026-03-26	Present
4	4	2026-03-26	Absent
\.


--
-- TOC entry 5041 (class 0 OID 16418)
-- Dependencies: 221
-- Data for Name: departments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.departments (dept_id, dept_name, dept_floor) FROM stdin;
1	SECURITY	1
2	ITS_ENGINEERING	2
3	NETWORKING	3
4	SYSTEMS	4
\.


--
-- TOC entry 5042 (class 0 OID 16430)
-- Dependencies: 222
-- Data for Name: interns; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.interns (intern_id, first_name, sur_name, dept_id, contact_no, email) FROM stdin;
1	Portia	Azama	1	0244617953	azamaportia@gmail.com
2	Kwame	Mensah	2	0247654321	kwame@email.com
3	Ama	Owusu	3	0241112222	ama@email.com
4	Kojo	Adjei	4	0243334444	kojo@email.com
\.


--
-- TOC entry 5039 (class 0 OID 16395)
-- Dependencies: 219
-- Data for Name: internship_practicals; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.internship_practicals (intern_id, first_name, sur_name, contact_no, email) FROM stdin;
1	Emmanuel	Kwame	0244444444	kwameemmanuel@gmail.com
2	Portia	Azama	0244617953	azamaportia@email.com
3	Ama	Owusu	0241112222	amaowusu@email.com
4	Kojo	Adjei	0243334444	kojoadjei@email.com
5	Nana	Mensah	0245556666	nanamensah@email.com
6	Abena	Agyemang	0247778888	abenaagyemang@email.com
7	Kofi	Boateng	0249990000	kofiboateng@email.com
8	Esi	Ankrah	0242223333	esianakrah@email.com
9	Yaw	Osei	0244445555	yawosei@email.com
10	Akua	Badu	0246667777	akuabadu@email.com
\.


--
-- TOC entry 5044 (class 0 OID 16453)
-- Dependencies: 224
-- Data for Name: supervisors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.supervisors (supervisor_id, supervisor_name, dept_id) FROM stdin;
1	Ebenezer	1
2	Edwin	2
3	Boateng	3
4	Hola	4
5	Ebenezer	1
6	Edwin	2
7	Boateng	3
8	Hola	4
\.


--
-- TOC entry 5055 (class 0 OID 0)
-- Dependencies: 225
-- Name: attendance_attendance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attendance_attendance_id_seq', 8, true);


--
-- TOC entry 5056 (class 0 OID 0)
-- Dependencies: 220
-- Name: departments_dept_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.departments_dept_id_seq', 4, true);


--
-- TOC entry 5057 (class 0 OID 0)
-- Dependencies: 223
-- Name: supervisors_supervisor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.supervisors_supervisor_id_seq', 8, true);


--
-- TOC entry 4886 (class 2606 OID 16473)
-- Name: attendance attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_pkey PRIMARY KEY (attendance_id);


--
-- TOC entry 4880 (class 2606 OID 16424)
-- Name: departments departments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_pkey PRIMARY KEY (dept_id);


--
-- TOC entry 4882 (class 2606 OID 16435)
-- Name: interns interns_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.interns
    ADD CONSTRAINT interns_pkey PRIMARY KEY (intern_id);


--
-- TOC entry 4878 (class 2606 OID 16403)
-- Name: internship_practicals internship_practicals_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.internship_practicals
    ADD CONSTRAINT internship_practicals_pkey PRIMARY KEY (intern_id);


--
-- TOC entry 4884 (class 2606 OID 16459)
-- Name: supervisors supervisors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supervisors
    ADD CONSTRAINT supervisors_pkey PRIMARY KEY (supervisor_id);


--
-- TOC entry 4888 (class 2606 OID 16480)
-- Name: attendance unique_attendance; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT unique_attendance UNIQUE (intern_id, date);


--
-- TOC entry 4891 (class 2606 OID 16474)
-- Name: attendance attendance_intern_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_intern_id_fkey FOREIGN KEY (intern_id) REFERENCES public.interns(intern_id);


--
-- TOC entry 4889 (class 2606 OID 16436)
-- Name: interns interns_dept_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.interns
    ADD CONSTRAINT interns_dept_id_fkey FOREIGN KEY (dept_id) REFERENCES public.departments(dept_id);


--
-- TOC entry 4890 (class 2606 OID 16460)
-- Name: supervisors supervisors_dept_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supervisors
    ADD CONSTRAINT supervisors_dept_id_fkey FOREIGN KEY (dept_id) REFERENCES public.departments(dept_id);


-- Completed on 2026-03-27 09:00:26

--
-- PostgreSQL database dump complete
--

\unrestrict 6ReB8r2Fps8USstLURdDGaYndnrxtdcfgobWzTRR2XalQyyGbKBpwS3yiDqrZue

