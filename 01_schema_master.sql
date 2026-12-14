-- 01_schema_master.sql : CPCC master tables (Day 3)
-- Safe to run again. WARNING: it drops these tables and their data.

BEGIN;

-- Drop children first, then parents
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS country;
DROP TABLE IF EXISTS engine;
DROP TABLE IF EXISTS sector;
DROP TABLE IF EXISTS region;

CREATE TABLE region (
    region_id  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name       VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE country (
    country_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    region_id  INT NOT NULL REFERENCES region (region_id),
    name       VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE sector (
    sector_id  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name       VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE engine (
    engine_id  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name       VARCHAR(50) NOT NULL UNIQUE,
    layer      INT NOT NULL CHECK (layer BETWEEN 1 AND 5)
);

CREATE TABLE client (
    client_id  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    country_id INT NOT NULL REFERENCES country (country_id),
    sector_id  INT NOT NULL REFERENCES sector (sector_id),
    name       VARCHAR(150) NOT NULL UNIQUE,
    status     VARCHAR(20) NOT NULL DEFAULT 'active'
               CHECK (status IN ('prospect', 'active', 'inactive'))
);

-- ALTER practice: add a column to an existing table
ALTER TABLE client
    ADD COLUMN created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP;

COMMIT;
