-- =========================================================
-- FACT_ORDERS
-- Grain:
-- 1 row = 1 order
--
-- Purpose:
-- Order-level fact table used for order count,
-- order status, fulfillment lifecycle, and customer analysis.
-- =========================================================

CREATE OR REPLACE TABLE
`powerful-axon-495208-t3.thelook_warehouse.fact_orders`
AS

SELECT
    ROW_NUMBER() OVER(ORDER BY o.order_id) AS order_key,

    o.order_id,

    u.user_key,
    d.date_key AS order_date_key,

    o.status,
    o.num_of_item,

    o.created_at,
    o.shipped_at,
    o.delivered_at,
    o.returned_at

FROM `bigquery-public-data.thelook_ecommerce.orders` AS o

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_users` AS u
    ON o.user_id = u.user_id

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_date` AS d
    ON DATE(o.created_at) = d.full_date;