-- =========================================================
-- DIM_USERS
-- Grain:
-- 1 row = 1 user profile
--
-- Purpose:
-- Customer dimension used for customer analytics,
-- segmentation, geography, and acquisition source analysis.
-- =========================================================

CREATE OR REPLACE TABLE
`powerful-axon-495208-t3.thelook_warehouse.dim_users`
AS

SELECT
    ROW_NUMBER() OVER(ORDER BY id) AS user_key,

    id AS user_id,

    first_name,
    last_name,
    gender,
    age,

    city,
    state,
    country,

    traffic_source,

    created_at

FROM `bigquery-public-data.thelook_ecommerce.users`;