-- Length of Stay Analysis Queries
-- Run: psql -d length_of_stay -f sql/01_analysis_queries.sql

-- LOS distribution overview
SELECT
    COUNT(*) AS total_discharges,
    ROUND(AVG(los), 2) AS mean_los,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY los)::numeric, 1) AS median_los,
    ROUND(PERCENTILE_CONT(0.9) WITHIN GROUP (ORDER BY los)::numeric, 1) AS p90_los,
    MIN(los) AS min_los,
    MAX(los) AS max_los,
    ROUND(STDDEV(los)::numeric, 2) AS stddev_los
FROM nhcs_discharges;

-- LOS by discharge destination (primary finding)
SELECT
    discharge_desc,
    COUNT(*) AS discharges,
    ROUND(AVG(los), 2) AS avg_los,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY los)::numeric, 1) AS median_los
FROM nhcs_discharges
GROUP BY discharge_desc
ORDER BY avg_los DESC;

-- Bed-days consumed by discharge destination (capacity view)
SELECT
    discharge_desc,
    COUNT(*) AS discharges,
    ROUND(AVG(los), 2) AS avg_los,
    SUM(los) AS total_bed_days,
    ROUND(SUM(los) * 100.0 / (SELECT SUM(los) FROM nhcs_discharges), 1) AS pct_of_capacity
FROM nhcs_discharges
GROUP BY discharge_desc
ORDER BY total_bed_days DESC;

-- LOS by discharge destination within age groups
SELECT
    age_group,
    discharge_desc,
    COUNT(*) AS discharges,
    ROUND(AVG(los), 2) AS avg_los
FROM nhcs_discharges
WHERE discharge_desc IN ('Routine/Home', 'ICF', 'SNF', 'Left AMA')
GROUP BY age_group, discharge_desc
ORDER BY age_group, avg_los DESC;

-- LOS by diagnosis category
SELECT
    diagnosis_category,
    COUNT(*) AS discharges,
    ROUND(AVG(los), 2) AS avg_los,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY los)::numeric, 1) AS median_los,
    ROUND(PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY los)::numeric, 1) AS p25_los,
    ROUND(PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY los)::numeric, 1) AS p75_los,
    ROUND(STDDEV(los)::numeric, 2) AS stddev_los
FROM nhcs_discharges
GROUP BY diagnosis_category
ORDER BY avg_los DESC;

-- LOS by age group
SELECT
    age_group,
    COUNT(*) AS discharges,
    ROUND(AVG(los), 2) AS avg_los,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY los)::numeric, 1) AS median_los
FROM nhcs_discharges
GROUP BY age_group
ORDER BY
    CASE age_group
        WHEN '0-1' THEN 1
        WHEN '1-17' THEN 2
        WHEN '18-34' THEN 3
        WHEN '35-49' THEN 4
        WHEN '50-64' THEN 5
        WHEN '65-74' THEN 6
        WHEN '75+' THEN 7
        ELSE 8
    END;

-- LOS variation by diagnosis
SELECT
    diagnosis_category,
    COUNT(*) AS discharges,
    ROUND(AVG(los), 2) AS avg_los,
    ROUND(STDDEV(los)::numeric, 2) AS stddev_los,
    ROUND((STDDEV(los) / NULLIF(AVG(los), 0) * 100)::numeric, 1) AS cv_percent
FROM nhcs_discharges
GROUP BY diagnosis_category
HAVING COUNT(*) >= 100
ORDER BY cv_percent DESC;
