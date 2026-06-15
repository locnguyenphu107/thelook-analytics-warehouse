-- =========================================================
-- FACT_ORDER_ITEMS
-- Grain:
-- 1 row = 1 purchased inventory item within an order
--
-- Purpose:
-- Item-level sales fact table used for revenue,
-- cost, gross profit, units sold, and product performance.
-- =========================================================

CREATE OR REPLACE TABLE
`powerful-axon-495208-t3.thelook_warehouse.fact_order_items`
AS

SELECT
    ROW_NUMBER() OVER(ORDER BY oi.id) AS order_item_key,

    oi.id AS order_item_id,
    oi.order_id,
    fo.order_key,

    u.user_key,
    p.product_key,
    d.date_key AS order_item_date_key,

    oi.status,

    1 AS quantity,
    oi.sale_price AS revenue,
    p.cost AS cost,
    oi.sale_price - p.cost AS gross_profit,

    oi.created_at,
    oi.shipped_at,
    oi.delivered_at,
    oi.returned_at

FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.fact_orders` AS fo
    ON oi.order_id = fo.order_id

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_users` AS u
    ON oi.user_id = u.user_id

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_products` AS p
    ON oi.product_id = p.product_id

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_date` AS d
    ON DATE(oi.created_at) = d.full_date;


/* For verification
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_item_key) AS distinct_order_item_keys,
    COUNT(DISTINCT order_item_id) AS distinct_order_item_ids,
    COUNTIF(order_key IS NULL) AS missing_order_key,
    COUNTIF(user_key IS NULL) AS missing_user_key,
    COUNTIF(product_key IS NULL) AS missing_product_key,
    COUNTIF(order_item_date_key IS NULL) AS missing_order_item_date_key
FROM `powerful-axon-495208-t3.thelook_warehouse.fact_order_items`;
*/