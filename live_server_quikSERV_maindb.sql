--
-- rashidpppmna_finac_dbQL database dump
--

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-11-17 11:29:09

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
-- SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 231 (class 1255 OID 45631)
-- Name: get_company_by_serial(character varying); Type: FUNCTION; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE FUNCTION public.get_company_by_serial(slno character varying) RETURNS TABLE("CompanyId " bigint, "CompanyName" character varying, "CompanyNameFL" character varying, "Address1" text, "Address2" text, "Address3" text, "Phone" character varying, email character varying, "Web" character varying, "Currency" character varying, "CurrencySymbol" text, "SerialNumber " character varying, "DatabaseName" text, "VATNumber" text, "VatEnable" integer, "VATType" character varying, "isVatIncluded" integer, "ExpiryDate" timestamp without time zone, company_logo character varying, sale integer, receipt integer, payment integer, "CreatedDate" timestamp without time zone, "CreatedUser" character varying, "ModifiedDate" timestamp without time zone, "ModifiedUser" character varying)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        c."CompanyId ",
        c."CompanyName",
        c."CompanyNameFL",
        c."Address1",
        c."Address2",
        c."Address3",
        c."Phone",
        c.email,
        c."Web",
        c."Currency",
        c."CurrencySymbol",
        c."SerialNumber ",
        c."DatabaseName",
        c."VATNumber",
        c."VatEnable",
        c."VATType",
        c."isVatIncluded",
        c."ExpiryDate",
        c.company_logo,
        c.sale,
        c.receipt,
        c.payment,
        c."CreatedDate",
        c."CreatedUser",
        c."ModifiedDate",
        c."ModifiedUser"
    FROM public."tbl_company" c
    WHERE c."SerialNumber " = slno;
END;
$$;


ALTER FUNCTION public.get_company_by_serial(slno character varying) OWNER TO rashidpppmna_finac_db;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 224 (class 1259 OID 45743)
-- Name: cache; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 225 (class 1259 OID 45750)
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 230 (class 1259 OID 45775)
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection text NOT NULL,
    queue text NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 229 (class 1259 OID 45774)
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 4867 (class 0 OID 0)
-- Dependencies: 229
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- TOC entry 228 (class 1259 OID 45767)
-- Name: job_batches; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


ALTER TABLE public.job_batches OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 227 (class 1259 OID 45758)
-- Name: jobs; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


ALTER TABLE public.jobs OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 226 (class 1259 OID 45757)
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 4868 (class 0 OID 0)
-- Dependencies: 226
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- TOC entry 219 (class 1259 OID 45710)
-- Name: migrations; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 218 (class 1259 OID 45709)
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 4869 (class 0 OID 0)
-- Dependencies: 218
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- TOC entry 222 (class 1259 OID 45727)
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 223 (class 1259 OID 45734)
-- Name: sessions; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 217 (class 1259 OID 37713)
-- Name: tbl_company; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.tbl_company (
    "CompanyId " bigint NOT NULL,
    "CompanyName" character varying(255),
    "CompanyNameFL" character varying(255),
    "Address1" text,
    "Address2" text,
    "Address3" text,
    "Phone" character varying(200),
    email character varying(200),
    "Web" character varying(255),
    "Currency" character varying(255),
    "CurrencySymbol" text,
    "SerialNumber " character varying(255),
    "DatabaseName" text,
    "VATNumber" text,
    "VatEnable" integer,
    "VATType" character varying(255),
    "isVatIncluded" integer,
    "ExpiryDate" timestamp without time zone,
    company_logo character varying(255),
    sale integer,
    receipt integer,
    payment integer,
    "CreatedDate" timestamp without time zone,
    "CreatedUser" character varying(100),
    "ModifiedDate" timestamp without time zone,
    "ModifiedUser" character varying(100)
);


ALTER TABLE public.tbl_company OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 221 (class 1259 OID 45717)
-- Name: users; Type: TABLE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    email_verified_at timestamp(0) without time zone,
    password character varying(255) NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.users OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 220 (class 1259 OID 45716)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO rashidpppmna_finac_db;

--
-- TOC entry 4870 (class 0 OID 0)
-- Dependencies: 220
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4684 (class 2604 OID 45778)
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- TOC entry 4683 (class 2604 OID 45761)
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- TOC entry 4681 (class 2604 OID 45713)
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- TOC entry 4682 (class 2604 OID 45720)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4707 (class 2606 OID 45756)
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- TOC entry 4705 (class 2606 OID 45749)
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- TOC entry 4714 (class 2606 OID 45783)
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 4716 (class 2606 OID 45785)
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- TOC entry 4712 (class 2606 OID 45773)
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- TOC entry 4709 (class 2606 OID 45765)
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 4693 (class 2606 OID 45715)
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 4699 (class 2606 OID 45733)
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- TOC entry 4702 (class 2606 OID 45740)
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 4691 (class 2606 OID 37719)
-- Name: tbl_company tbl_company_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.tbl_company
    ADD CONSTRAINT tbl_company_pkey PRIMARY KEY ("CompanyId ");


--
-- TOC entry 4695 (class 2606 OID 45726)
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- TOC entry 4697 (class 2606 OID 45724)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: rashidpppmna_finac_db
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4686 (class 1259 OID 37721)
-- Name: idx_Company_CompanyId; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_Company_CompanyId" ON public.tbl_company USING btree ("CompanyId ") WITH (deduplicate_items='true');


--
-- TOC entry 4687 (class 1259 OID 37720)
-- Name: idx_Company_CompanyName; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_Company_CompanyName" ON public.tbl_company USING btree ("CompanyName") WITH (deduplicate_items='true');


--
-- TOC entry 4688 (class 1259 OID 37723)
-- Name: idx_Company_DatabaseName; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_Company_DatabaseName" ON public.tbl_company USING btree ("DatabaseName") WITH (deduplicate_items='true');


--
-- TOC entry 4689 (class 1259 OID 37722)
-- Name: idx_Company_SerialNumber ; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX "idx_Company_SerialNumber " ON public.tbl_company USING btree ("SerialNumber ") WITH (deduplicate_items='true');


--
-- TOC entry 4710 (class 1259 OID 45766)
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- TOC entry 4700 (class 1259 OID 45742)
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- TOC entry 4703 (class 1259 OID 45741)
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: rashidpppmna_finac_db
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


-- Completed on 2025-11-17 11:29:09

--
-- rashidpppmna_finac_dbQL database dump complete
--


