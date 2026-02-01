-- Length of Stay Analysis: Database Setup
-- Run from project root: psql -d length_of_stay -f sql/00_database_setup.sql
-- (First create database: createdb length_of_stay)

-- Tables

DROP TABLE IF EXISTS nhcs_discharges CASCADE;
CREATE TABLE nhcs_discharges (
    puf_id VARCHAR(20) PRIMARY KEY,
    year INTEGER,
    age INTEGER,
    age_group VARCHAR(20),
    sex INTEGER,
    los INTEGER,
    discharge_status INTEGER,
    discharge_desc VARCHAR(100),
    dx1 VARCHAR(10),
    dx2 VARCHAR(10),
    dx3 VARCHAR(10),
    diagnosis_category VARCHAR(50),
    pd1 VARCHAR(10),
    survey_weight DECIMAL(20, 10)
);

-- Indexes

CREATE INDEX idx_nhcs_los ON nhcs_discharges(los);
CREATE INDEX idx_nhcs_diagnosis_category ON nhcs_discharges(diagnosis_category);
CREATE INDEX idx_nhcs_age_group ON nhcs_discharges(age_group);
CREATE INDEX idx_nhcs_discharge_status ON nhcs_discharges(discharge_status);

-- Import data

\COPY nhcs_discharges(puf_id, year, age, age_group, sex, los, discharge_status, discharge_desc, dx1, dx2, dx3, diagnosis_category, pd1, survey_weight) FROM 'data/processed/nhcs_inpatient_clean.csv' WITH (FORMAT csv, HEADER true);

-- Verify

SELECT COUNT(*) AS total_discharges FROM nhcs_discharges;
