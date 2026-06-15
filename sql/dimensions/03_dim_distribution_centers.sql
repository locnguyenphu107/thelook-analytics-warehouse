-- =========================================================
-- DIM_DISTRIBUTION_CENTERS
-- Grain:
-- 1 row = 1 distribution center
--
-- Purpose:
-- Distribution center dimension used for operations,
-- fulfillment, and location-based performance analysis.
-- =========================================================

CREATE OR REPLACE TABLE
`powerful-axon-495208-t3.thelook_warehouse.dim_distribution_centers`
AS

SELECT
    ROW_NUMBER() OVER(ORDER BY id) AS distribution_center_key,

    id AS distribution_center_id,
    name,
    latitude,
    longitude

FROM `bigquery-public-data.thelook_ecommerce.distribution_centers`;