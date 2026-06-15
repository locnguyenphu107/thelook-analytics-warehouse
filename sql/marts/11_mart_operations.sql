-- =========================================================
-- MART OPERATIONS
-- Grain:
-- 1 row = 1 order
-- =========================================================

CREATE OR REPLACE TABLE `powerful-axon-495208-t3.thelook_warehouse.mart_operations` AS

WITH order_item_summary AS (
    SELECT
        order_key,
        COUNT(DISTINCT order_item_key) AS total_items,
        COUNT(DISTINCT product_key) AS unique_products,
        SUM(revenue) AS total_revenue,
        SUM(cost) AS total_cost,
        SUM(gross_profit) AS total_gross_profit
    FROM `powerful-axon-495208-t3.thelook_warehouse.fact_order_items`
    GROUP BY order_key
),

distribution_center_summary AS (
    SELECT
        foi.order_key,
        COUNT(DISTINCT p.distribution_center_key) AS distribution_center_count,
        MIN(p.distribution_center_key) AS distribution_center_key
    FROM `powerful-axon-495208-t3.thelook_warehouse.fact_order_items` foi
    LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_products` p
        ON foi.product_key = p.product_key
    GROUP BY foi.order_key
)

SELECT
    -- Order
    fo.order_key,
    fo.order_id,
    fo.user_key,
    fo.status AS order_status,
    fo.num_of_item,

    -- Date
    d.date_key AS order_date_key,
    d.full_date AS order_date,
    d.year,
    d.quarter,
    d.month,
    d.month_name,
    d.week,
    d.day_name,

    -- Lifecycle timestamps
    fo.created_at,
    fo.shipped_at,
    fo.delivered_at,
    fo.returned_at,

    -- Distribution center
    dcs.distribution_center_key,
    dc.distribution_center_id,
    dc.name AS distribution_center_name,

    -- Order item summary
    COALESCE(ois.total_items, 0) AS total_items,
    COALESCE(ois.unique_products, 0) AS unique_products,
    COALESCE(ois.total_revenue, 0) AS total_revenue,
    COALESCE(ois.total_cost, 0) AS total_cost,
    COALESCE(ois.total_gross_profit, 0) AS total_gross_profit,

    -- Operational timing
    DATE_DIFF(DATE(fo.shipped_at), DATE(fo.created_at), DAY) AS days_to_ship,
    DATE_DIFF(DATE(fo.delivered_at), DATE(fo.shipped_at), DAY) AS days_to_deliver_after_shipping,
    DATE_DIFF(DATE(fo.delivered_at), DATE(fo.created_at), DAY) AS days_to_deliver_total,
    DATE_DIFF(DATE(fo.returned_at), DATE(fo.delivered_at), DAY) AS days_to_return_after_delivery,

    -- Flags
    CASE WHEN fo.shipped_at IS NOT NULL THEN 1 ELSE 0 END AS is_shipped,
    CASE WHEN fo.delivered_at IS NOT NULL THEN 1 ELSE 0 END AS is_delivered,
    CASE WHEN fo.returned_at IS NOT NULL THEN 1 ELSE 0 END AS is_returned,

    CASE
        WHEN dcs.distribution_center_count > 1 THEN 'Multiple DCs'
        WHEN dcs.distribution_center_count = 1 THEN 'Single DC'
        ELSE 'Unknown'
    END AS distribution_center_order_type

FROM `powerful-axon-495208-t3.thelook_warehouse.fact_orders` fo

LEFT JOIN order_item_summary ois
    ON fo.order_key = ois.order_key

LEFT JOIN distribution_center_summary dcs
    ON fo.order_key = dcs.order_key

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_distribution_centers` dc
    ON dcs.distribution_center_key = dc.distribution_center_key

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_date` d
    ON fo.order_date_key = d.date_key;