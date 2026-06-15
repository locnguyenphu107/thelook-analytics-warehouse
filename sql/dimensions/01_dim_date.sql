-- =========================================================
-- DIM_DATE
-- Grain:
-- 1 row = 1 calendar date
--
-- Purpose:
-- Standard date dimension for joining facts by order,
-- item, and event dates.
-- =========================================================

CREATE OR REPLACE TABLE
`powerful-axon-495208-t3.thelook_warehouse.dim_date`
AS

WITH date_range AS (
    SELECT
        DATE_SUB(MIN(DATE(created_at)), INTERVAL 1 YEAR) AS min_date,
        DATE_ADD(MAX(DATE(created_at)), INTERVAL 1 YEAR) AS max_date
    FROM `bigquery-public-data.thelook_ecommerce.orders`
),

date_series AS (
    SELECT day 
    FROM UNNEST(
        GENERATE_DATE_ARRAY(
            (SELECT min_date FROM date_range), 
            (SELECT max_date FROM date_range)
        )
    ) AS day
)

SELECT
    CAST(FORMAT_DATE('%Y%m%d', day) AS INT64) AS date_key,
    day AS full_date,

    EXTRACT(YEAR FROM day) AS year,
    EXTRACT(QUARTER FROM day) AS quarter,

    EXTRACT(MONTH FROM day) AS month,
    FORMAT_DATE('%B', day) AS month_name,

    EXTRACT(WEEK FROM day) AS week,

    EXTRACT(DAY FROM day) AS day,
    FORMAT_DATE('%A', day) AS day_name,

    CASE
        WHEN EXTRACT(DAYOFWEEK FROM day) IN (1, 7) THEN TRUE
        ELSE FALSE
    END AS is_weekend

FROM date_series;

/*
-- Verification
SELECT
    MIN(full_date) AS min_date,
    MAX(full_date) AS max_date,
    COUNT(*) AS total_dates
FROM `powerful-axon-495208-t3.thelook_warehouse.dim_date`;
*/