-- DROP DATABASE IF EXISTS media;
-- -- Create Database
-- CREATE DATABASE media ENCODING = 'UTF8';

-- -- Create User dragibus
-- CREATE USER media WITH ENCRYPTED PASSWORD 'media';

-- GRANT CONNECT ON DATABASE media TO media;
-- GRANT USAGE ON SCHEMA public TO media;
-- GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO media;
-- GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO media;

-- \connect media

-- --Creation
-- CREATE SCHEMA IF NOT EXISTS "media";

-- GRANT ALL PRIVILEGES ON SCHEMA "media" TO media;
-- GRANT USAGE ON SCHEMA "media" TO media;
-- GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA "media" TO media;
-- GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA "media" TO media;

-- --set default schema
-- ALTER USER media SET search_path = "media";

-- SET search_path TO "media";

-- CREATE OR REPLACE LANGUAGE plpgsql;

-- Création de l'utilisateur media si non existant

-- Création de l'utilisateur media si non existant
DO
$do$
BEGIN
   IF NOT EXISTS (
      SELECT FROM pg_catalog.pg_user WHERE usename = 'media') THEN
      CREATE USER media WITH ENCRYPTED PASSWORD 'media';
   END IF;
END
$do$;

-- Création de la base media si non existante
DO
$do$
BEGIN
   IF NOT EXISTS (
      SELECT FROM pg_database WHERE datname = 'media') THEN
      CREATE DATABASE media
          WITH OWNER = media
          ENCODING = 'UTF8'
          LC_COLLATE = 'en_US.utf8'
          LC_CTYPE = 'en_US.utf8'
          TEMPLATE = template0;
   END IF;
END
$do$;

-- Connexion à la base media
\connect media

-- Création du schema "media" si non existant
CREATE SCHEMA IF NOT EXISTS "media";

GRANT ALL PRIVILEGES ON SCHEMA "media" TO media;
GRANT USAGE ON SCHEMA "media" TO media;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA "media" TO media;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA "media" TO media;

-- Définir le schema par défaut pour l'utilisateur media
ALTER USER media SET search_path = "media";

-- Créer le langage plpgsql si nécessaire
CREATE OR REPLACE LANGUAGE plpgsql;
