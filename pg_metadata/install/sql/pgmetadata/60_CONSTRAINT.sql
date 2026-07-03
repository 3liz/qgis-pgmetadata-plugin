BEGIN;
--abort;
--
-- PostgreSQL database dump
--

-- Dumped from database version 13.4 (Debian 13.4-1.pgdg110+1)
-- Dumped by pg_dump version 13.4 (Debian 13.4-1.pgdg110+1)

SET statement_timeout = 0;
SET lock_timeout = 0;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

-- contact contact_pkey
ALTER TABLE ONLY pgmetadata.contact
    ADD CONSTRAINT contact_pkey PRIMARY KEY (id);


-- dataset_contact dataset_contact_fk_uid_contact_fk_uid_dataset_contact_role_key
ALTER TABLE ONLY pgmetadata.dataset_contact
    ADD CONSTRAINT dataset_contact_fk_uid_contact_fk_uid_dataset_contact_role_key UNIQUE (fk_uid_contact, fk_uid_dataset, contact_role);


-- dataset_contact dataset_contact_pkey
ALTER TABLE ONLY pgmetadata.dataset_contact
    ADD CONSTRAINT dataset_contact_pkey PRIMARY KEY (id);


-- dataset dataset_pkey
ALTER TABLE ONLY pgmetadata.dataset
    ADD CONSTRAINT dataset_pkey PRIMARY KEY (id);


-- dataset dataset_table_name_schema_name_key
ALTER TABLE ONLY pgmetadata.dataset
    ADD CONSTRAINT dataset_table_name_schema_name_key UNIQUE (table_name, schema_name);


-- dataset dataset_uid_key
ALTER TABLE ONLY pgmetadata.dataset
    ADD CONSTRAINT dataset_uid_key UNIQUE (uid);

-- dataset contact_uid_key
ALTER TABLE ONLY pgmetadata.contact
    ADD CONSTRAINT contact_uid_key UNIQUE (uid);


-- glossary glossary_field_code_key
ALTER TABLE ONLY pgmetadata.glossary
    ADD CONSTRAINT glossary_field_code_key UNIQUE (field, code);


-- glossary glossary_pkey
ALTER TABLE ONLY pgmetadata.glossary
    ADD CONSTRAINT glossary_pkey PRIMARY KEY (id);


-- html_template html_template_pkey
ALTER TABLE ONLY pgmetadata.html_template
    ADD CONSTRAINT html_template_pkey PRIMARY KEY (id);


-- html_template html_template_section_key
ALTER TABLE ONLY pgmetadata.html_template
    ADD CONSTRAINT html_template_section_key UNIQUE (section);


-- link link_pkey
ALTER TABLE ONLY pgmetadata.link
    ADD CONSTRAINT link_pkey PRIMARY KEY (id);


-- theme theme_code_key
ALTER TABLE ONLY pgmetadata.theme
    ADD CONSTRAINT theme_code_key UNIQUE (code);


-- theme theme_label_key
ALTER TABLE ONLY pgmetadata.theme
    ADD CONSTRAINT theme_label_key UNIQUE (label);


-- theme theme_pkey
ALTER TABLE ONLY pgmetadata.theme
    ADD CONSTRAINT theme_pkey PRIMARY KEY (id);


-- dataset_contact dataset_contact_fk_uid_contact_fkey
ALTER TABLE ONLY pgmetadata.dataset_contact
    ADD CONSTRAINT dataset_contact_fk_uid_contact_fkey FOREIGN KEY (fk_uid_contact) REFERENCES pgmetadata.contact(uid) ON DELETE RESTRICT;


-- dataset_contact dataset_contact_fk_uid_dataset_fkey
ALTER TABLE ONLY pgmetadata.dataset_contact
    ADD CONSTRAINT dataset_contact_fk_uid_dataset_fkey FOREIGN KEY (fk_uid_dataset) REFERENCES pgmetadata.dataset(uid) ON DELETE CASCADE;


-- link link_fk_uid_dataset_fkey
ALTER TABLE ONLY pgmetadata.link
    ADD CONSTRAINT link_fk_uid_dataset_fkey FOREIGN KEY (fk_uid_dataset) REFERENCES pgmetadata.dataset(uid) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--


COMMIT;