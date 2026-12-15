--
-- PostgreSQL database dump
--

-- Dumped from database version 17.5 (Debian 17.5-1.pgdg110+1)
-- Dumped by pg_dump version 17.5 (Debian 17.5-1.pgdg110+1)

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

--
-- Name: tiger; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA tiger;


ALTER SCHEMA tiger OWNER TO postgres;

--
-- Name: tiger_data; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA tiger_data;


ALTER SCHEMA tiger_data OWNER TO postgres;

--
-- Name: topology; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA topology;


ALTER SCHEMA topology OWNER TO postgres;

--
-- Name: SCHEMA topology; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA topology IS 'PostGIS Topology schema';


--
-- Name: fuzzystrmatch; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS fuzzystrmatch WITH SCHEMA public;


--
-- Name: EXTENSION fuzzystrmatch; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION fuzzystrmatch IS 'determine similarities and distance between strings';


--
-- Name: postgis; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis WITH SCHEMA public;


--
-- Name: EXTENSION postgis; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis IS 'PostGIS geometry and geography spatial types and functions';


--
-- Name: postgis_tiger_geocoder; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis_tiger_geocoder WITH SCHEMA tiger;


--
-- Name: EXTENSION postgis_tiger_geocoder; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis_tiger_geocoder IS 'PostGIS tiger geocoder and reverse geocoder';


--
-- Name: postgis_topology; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis_topology WITH SCHEMA topology;


--
-- Name: EXTENSION postgis_topology; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis_topology IS 'PostGIS topology spatial types and functions';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: cle; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cle (
    id_conteneur integer NOT NULL,
    id_cle integer NOT NULL,
    id_contenu integer NOT NULL
);


ALTER TABLE public.cle OWNER TO postgres;

--
-- Name: code; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.code (
    id_conteneur integer NOT NULL,
    code character varying(4) NOT NULL,
    id_contenu integer NOT NULL
);


ALTER TABLE public.code OWNER TO postgres;

--
-- Name: localisation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.localisation (
    id_obj integer NOT NULL,
    recuperable boolean DEFAULT false NOT NULL,
    geom public.geometry(Point,2154) NOT NULL,
    zoom integer DEFAULT 15
);


ALTER TABLE public.localisation OWNER TO postgres;

--
-- Name: objets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.objets (
    id_obj integer NOT NULL,
    nom character varying(100) NOT NULL,
    depart boolean DEFAULT false NOT NULL,
    icon character varying(100) NOT NULL,
    popup_link character varying(400)
);


ALTER TABLE public.objets OWNER TO postgres;

--
-- Name: objets_id_obj_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.objets ALTER COLUMN id_obj ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.objets_id_obj_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: cle; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: code; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: localisation; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: objets; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: spatial_ref_sys; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: geocode_settings; Type: TABLE DATA; Schema: tiger; Owner: postgres
--



--
-- Data for Name: pagc_gaz; Type: TABLE DATA; Schema: tiger; Owner: postgres
--



--
-- Data for Name: pagc_lex; Type: TABLE DATA; Schema: tiger; Owner: postgres
--



--
-- Data for Name: pagc_rules; Type: TABLE DATA; Schema: tiger; Owner: postgres
--



--
-- Data for Name: topology; Type: TABLE DATA; Schema: topology; Owner: postgres
--



--
-- Data for Name: layer; Type: TABLE DATA; Schema: topology; Owner: postgres
--



--
-- Name: objets_id_obj_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.objets_id_obj_seq', 1, false);


--
-- Name: topology_id_seq; Type: SEQUENCE SET; Schema: topology; Owner: postgres
--

SELECT pg_catalog.setval('topology.topology_id_seq', 1, false);


--
-- Name: cle cle_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cle
    ADD CONSTRAINT cle_pkey PRIMARY KEY (id_conteneur);


--
-- Name: code code_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.code
    ADD CONSTRAINT code_pkey PRIMARY KEY (id_conteneur);


--
-- Name: localisation localisation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.localisation
    ADD CONSTRAINT localisation_pkey PRIMARY KEY (id_obj);


--
-- Name: objets objets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.objets
    ADD CONSTRAINT objets_pkey PRIMARY KEY (id_obj);


--
-- Name: cle cle_id_cle_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cle
    ADD CONSTRAINT cle_id_cle_fkey FOREIGN KEY (id_cle) REFERENCES public.objets(id_obj) ON DELETE RESTRICT;


--
-- Name: cle cle_id_conteneur_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cle
    ADD CONSTRAINT cle_id_conteneur_fkey FOREIGN KEY (id_conteneur) REFERENCES public.objets(id_obj) ON DELETE CASCADE;


--
-- Name: cle cle_id_contenu_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cle
    ADD CONSTRAINT cle_id_contenu_fkey FOREIGN KEY (id_contenu) REFERENCES public.objets(id_obj) ON DELETE CASCADE;


--
-- Name: code code_id_conteneur_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.code
    ADD CONSTRAINT code_id_conteneur_fkey FOREIGN KEY (id_conteneur) REFERENCES public.objets(id_obj) ON DELETE CASCADE;


--
-- Name: code code_id_contenu_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.code
    ADD CONSTRAINT code_id_contenu_fkey FOREIGN KEY (id_contenu) REFERENCES public.objets(id_obj) ON DELETE CASCADE;


--
-- Name: localisation localisation_id_obj_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.localisation
    ADD CONSTRAINT localisation_id_obj_fkey FOREIGN KEY (id_obj) REFERENCES public.objets(id_obj) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

