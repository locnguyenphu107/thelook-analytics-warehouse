-- =========================================================
-- DIM_PRODUCTS
-- Grain:
-- 1 row = 1 product
--
-- Purpose:
-- Product dimension used for product, category,
-- brand, pricing, and distribution center analysis.
-- =========================================================

CREATE OR REPLACE TABLE
`powerful-axon-495208-t3.thelook_warehouse.dim_products`
AS

SELECT
    ROW_NUMBER() OVER(ORDER BY p.id) AS product_key,

    p.id AS product_id,
    p.cost,
    p.category,
    p.name,
    p.brand,
    p.retail_price,
    p.department,
    p.sku,

    dc.distribution_center_key,
    p.distribution_center_id

FROM `bigquery-public-data.thelook_ecommerce.products` AS p

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_distribution_centers` AS dc
    ON p.distribution_center_id = dc.distribution_center_id;