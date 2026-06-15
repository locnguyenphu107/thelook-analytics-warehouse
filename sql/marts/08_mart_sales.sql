-- =========================================================
-- MART SALES
-- Grain:
-- 1 row = 1 order item sales record
-- =========================================================

CREATE OR REPLACE TABLE `powerful-axon-495208-t3.thelook_warehouse.mart_sales` AS

SELECT
    -- Date
    d.date_key,
    d.full_date AS order_date,
    d.year,
    d.quarter,
    d.month,
    d.month_name,
    d.week,
    d.day_name,
    d.is_weekend,

    -- Order
    foi.order_key,
    foi.order_id,
    foi.order_item_key,
    foi.order_item_id,
    foi.status AS order_item_status,

    -- User
    foi.user_key,

    -- Product
    p.product_key,
    p.product_id,
    p.name AS product_name,
    p.brand,
    p.category,
    p.department,
    p.retail_price,
    p.cost AS product_cost,

    -- Distribution Center
    dc.distribution_center_key,
    dc.distribution_center_id,
    dc.name AS distribution_center_name,

    -- Measures
    foi.quantity,
    foi.revenue,
    foi.cost,
    foi.gross_profit,

    -- Calculated measures
    SAFE_DIVIDE(foi.gross_profit, foi.revenue) AS gross_margin

FROM `powerful-axon-495208-t3.thelook_warehouse.fact_order_items` foi

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_date` d
    ON foi.order_item_date_key = d.date_key

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_products` p
    ON foi.product_key = p.product_key

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_distribution_centers` dc
    ON p.distribution_center_key = dc.distribution_center_key;