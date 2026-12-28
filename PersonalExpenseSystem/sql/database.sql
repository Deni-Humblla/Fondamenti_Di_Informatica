--
-- PostgreSQL database dump
--

\restrict rIUDAtn4njN9OZotXemVkWdSCp5XXcwrZiAmZ9MdZVjezmzW0dX0L9HKsI7GlVp

-- Dumped from database version 19.0
-- Dumped by pg_dump version 19.0

-- Started on 2026-12-22 10:55:45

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
-- TOC entry 6 (class 2615 OID 16394)
-- Name: GestioneSpesePersonali; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA "GestioneSpesePersonali";


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 231 (class 1259 OID 16429)
-- Name: budget; Type: TABLE; Schema: GestioneSpesePersonali; Owner: -
--

CREATE TABLE "GestioneSpesePersonali".budget (
    id_budget integer NOT NULL,
    id_categoria integer NOT NULL,
    mese integer NOT NULL,
    anno integer NOT NULL,
    importo_limite numeric(10,2) NOT NULL,
    CONSTRAINT budget_check CHECK (((mese >= 1) AND (mese <= 12))),
    CONSTRAINT budget_check_importo CHECK ((importo_limite > (0)::numeric))
);


--
-- TOC entry 230 (class 1259 OID 16427)
-- Name: budget_id_budget_seq; Type: SEQUENCE; Schema: GestioneSpesePersonali; Owner: -
--

ALTER TABLE "GestioneSpesePersonali".budget ALTER COLUMN id_budget ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME "GestioneSpesePersonali".budget_id_budget_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 227 (class 1259 OID 16396)
-- Name: categorie; Type: TABLE; Schema: GestioneSpesePersonali; Owner: -
--

CREATE TABLE "GestioneSpesePersonali".categorie (
    id_categoria integer NOT NULL,
    nome character varying NOT NULL,
    descrizione character varying
);


--
-- TOC entry 226 (class 1259 OID 16395)
-- Name: categorie_id_categoria_seq; Type: SEQUENCE; Schema: GestioneSpesePersonali; Owner: -
--

ALTER TABLE "GestioneSpesePersonali".categorie ALTER COLUMN id_categoria ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME "GestioneSpesePersonali".categorie_id_categoria_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 229 (class 1259 OID 16407)
-- Name: spese; Type: TABLE; Schema: GestioneSpesePersonali; Owner: -
--

CREATE TABLE "GestioneSpesePersonali".spese (
    id_spesa integer NOT NULL,
    id_categoria integer NOT NULL,
    importo numeric(10,2) NOT NULL,
    data_spesa date NOT NULL,
    descrizione character varying,
    CONSTRAINT spese_check CHECK ((importo > (0)::numeric))
);


--
-- TOC entry 228 (class 1259 OID 16405)
-- Name: spese_id_spesa_seq; Type: SEQUENCE; Schema: GestioneSpesePersonali; Owner: -
--

ALTER TABLE "GestioneSpesePersonali".spese ALTER COLUMN id_spesa ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME "GestioneSpesePersonali".spese_id_spesa_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 5086 (class 0 OID 16429)
-- Dependencies: 231
-- Data for Name: budget; Type: TABLE DATA; Schema: GestioneSpesePersonali; Owner: -
--

INSERT INTO "GestioneSpesePersonali".budget OVERRIDING SYSTEM VALUE VALUES (5, 1, 1, 2026, 300.00);
INSERT INTO "GestioneSpesePersonali".budget OVERRIDING SYSTEM VALUE VALUES (6, 2, 1, 2026, 120.00);
INSERT INTO "GestioneSpesePersonali".budget OVERRIDING SYSTEM VALUE VALUES (7, 3, 1, 2026, 100.00);
INSERT INTO "GestioneSpesePersonali".budget OVERRIDING SYSTEM VALUE VALUES (8, 4, 1, 2026, 50.00);
INSERT INTO "GestioneSpesePersonali".budget OVERRIDING SYSTEM VALUE VALUES (9, 5, 1, 2026, 200.00);
INSERT INTO "GestioneSpesePersonali".budget OVERRIDING SYSTEM VALUE VALUES (10, 1, 2, 2026, 300.00);
INSERT INTO "GestioneSpesePersonali".budget OVERRIDING SYSTEM VALUE VALUES (11, 2, 2, 2026, 120.00);
INSERT INTO "GestioneSpesePersonali".budget OVERRIDING SYSTEM VALUE VALUES (12, 3, 2, 2026, 100.00);
INSERT INTO "GestioneSpesePersonali".budget OVERRIDING SYSTEM VALUE VALUES (13, 4, 2, 2026, 80.00);
INSERT INTO "GestioneSpesePersonali".budget OVERRIDING SYSTEM VALUE VALUES (14, 5, 2, 2026, 200.00);


--
-- TOC entry 5082 (class 0 OID 16396)
-- Dependencies: 227
-- Data for Name: categorie; Type: TABLE DATA; Schema: GestioneSpesePersonali; Owner: -
--

INSERT INTO "GestioneSpesePersonali".categorie OVERRIDING SYSTEM VALUE VALUES (1, 'Alimentari', 'Spese per supermercati e generi alimentari');
INSERT INTO "GestioneSpesePersonali".categorie OVERRIDING SYSTEM VALUE VALUES (2, 'Trasporti', 'Carburante e trasporti pubblici');
INSERT INTO "GestioneSpesePersonali".categorie OVERRIDING SYSTEM VALUE VALUES (3, 'Abbigliamento', 'Acquisto di vestiti e calzature');
INSERT INTO "GestioneSpesePersonali".categorie OVERRIDING SYSTEM VALUE VALUES (4, 'Svago', 'Cinema, ristoranti e tempo libero');
INSERT INTO "GestioneSpesePersonali".categorie OVERRIDING SYSTEM VALUE VALUES (5, 'Bollette', 'Energia elettrica, acqua e gas');


--
-- TOC entry 5084 (class 0 OID 16407)
-- Dependencies: 229
-- Data for Name: spese; Type: TABLE DATA; Schema: GestioneSpesePersonali; Owner: -
--

INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (1, 1, 120.50, '2026-01-03', 'Spesa settimanale');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (2, 1, 85.00, '2026-01-10', 'Supermercato');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (3, 1, 95.00, '2026-01-20', 'Spesa alimentare');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (4, 2, 60.00, '2026-01-05', 'Rifornimento carburante');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (5, 2, 45.00, '2026-01-18', 'Abbonamento autobus');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (6, 3, 80.00, '2026-01-12', 'Acquisto scarpe');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (7, 4, 35.00, '2026-01-15', 'Cena al ristorante');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (8, 4, 15.00, '2026-01-22', 'Cinema');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (9, 5, 120.00, '2026-01-08', 'Bolletta energia elettrica');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (10, 5, 75.00, '2026-01-25', 'Bolletta gas');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (11, 1, 110.00, '2026-02-02', 'Spesa settimanale');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (12, 1, 90.00, '2026-02-09', 'Supermercato');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (13, 1, 70.00, '2026-02-19', 'Spesa alimentare');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (14, 2, 65.00, '2026-02-04', 'Rifornimento carburante');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (15, 2, 55.00, '2026-02-17', 'Abbonamento autobus');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (16, 3, 150.00, '2026-02-11', 'Acquisto giacca');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (17, 4, 40.00, '2026-02-14', 'Cena al ristorante');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (18, 4, 20.00, '2026-02-21', NULL);
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (19, 5, 105.00, '2026-02-07', 'Bolletta energia elettrica');
INSERT INTO "GestioneSpesePersonali".spese OVERRIDING SYSTEM VALUE VALUES (20, 5, 80.00, '2026-02-24', 'Bolletta gas');


--
-- TOC entry 5092 (class 0 OID 0)
-- Dependencies: 230
-- Name: budget_id_budget_seq; Type: SEQUENCE SET; Schema: GestioneSpesePersonali; Owner: -
--

SELECT pg_catalog.setval('"GestioneSpesePersonali".budget_id_budget_seq', 14, true);


--
-- TOC entry 5093 (class 0 OID 0)
-- Dependencies: 226
-- Name: categorie_id_categoria_seq; Type: SEQUENCE SET; Schema: GestioneSpesePersonali; Owner: -
--

SELECT pg_catalog.setval('"GestioneSpesePersonali".categorie_id_categoria_seq', 5, true);


--
-- TOC entry 5094 (class 0 OID 0)
-- Dependencies: 228
-- Name: spese_id_spesa_seq; Type: SEQUENCE SET; Schema: GestioneSpesePersonali; Owner: -
--

SELECT pg_catalog.setval('"GestioneSpesePersonali".spese_id_spesa_seq', 20, true);


--
-- TOC entry 4923 (class 2606 OID 16437)
-- Name: budget budget_pk; Type: CONSTRAINT; Schema: GestioneSpesePersonali; Owner: -
--

ALTER TABLE ONLY "GestioneSpesePersonali".budget
    ADD CONSTRAINT budget_pk PRIMARY KEY (id_budget);


--
-- TOC entry 4925 (class 2606 OID 16447)
-- Name: budget budget_unique_2; Type: CONSTRAINT; Schema: GestioneSpesePersonali; Owner: -
--

ALTER TABLE ONLY "GestioneSpesePersonali".budget
    ADD CONSTRAINT budget_unique_2 UNIQUE (id_categoria, mese, anno);


--
-- TOC entry 4917 (class 2606 OID 16404)
-- Name: categorie categorie_pk; Type: CONSTRAINT; Schema: GestioneSpesePersonali; Owner: -
--

ALTER TABLE ONLY "GestioneSpesePersonali".categorie
    ADD CONSTRAINT categorie_pk PRIMARY KEY (id_categoria);


--
-- TOC entry 4921 (class 2606 OID 16417)
-- Name: spese spese_pk; Type: CONSTRAINT; Schema: GestioneSpesePersonali; Owner: -
--

ALTER TABLE ONLY "GestioneSpesePersonali".spese
    ADD CONSTRAINT spese_pk PRIMARY KEY (id_spesa);


--
-- TOC entry 4919 (class 2606 OID 16425)
-- Name: categorie uq_categorie_nome; Type: CONSTRAINT; Schema: GestioneSpesePersonali; Owner: -
--

ALTER TABLE ONLY "GestioneSpesePersonali".categorie
    ADD CONSTRAINT uq_categorie_nome UNIQUE (nome);


--
-- TOC entry 4915 (class 1259 OID 16423)
-- Name: categorie_nome_idx; Type: INDEX; Schema: GestioneSpesePersonali; Owner: -
--

CREATE UNIQUE INDEX categorie_nome_idx ON "GestioneSpesePersonali".categorie USING btree (nome);


--
-- TOC entry 4927 (class 2606 OID 16448)
-- Name: budget budget_categorie_fk; Type: FK CONSTRAINT; Schema: GestioneSpesePersonali; Owner: -
--

ALTER TABLE ONLY "GestioneSpesePersonali".budget
    ADD CONSTRAINT budget_categorie_fk FOREIGN KEY (id_categoria) REFERENCES "GestioneSpesePersonali".categorie(id_categoria) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4926 (class 2606 OID 16418)
-- Name: spese spese_categorie_fk; Type: FK CONSTRAINT; Schema: GestioneSpesePersonali; Owner: -
--

ALTER TABLE ONLY "GestioneSpesePersonali".spese
    ADD CONSTRAINT spese_categorie_fk FOREIGN KEY (id_categoria) REFERENCES "GestioneSpesePersonali".categorie(id_categoria) ON UPDATE CASCADE ON DELETE CASCADE;


-- Completed on 2026-12-22 10:55:45

--
-- PostgreSQL database dump complete
--

\unrestrict rIUDAtn4njN9OZotXemVkWdSCp5XXcwrZiAmZ9MdZVjezmzW0dX0L9HKsI7GlVp

