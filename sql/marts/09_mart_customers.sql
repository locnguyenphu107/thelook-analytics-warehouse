-- =========================================================
-- MART CUSTOMERS
-- Grain:
-- 1 row = 1 customer
-- =========================================================

CREATE OR REPLACE TABLE `powerful-axon-495208-t3.thelook_warehouse.mart_customers` AS

WITH order_summary AS (
    SELECT
        user_key,
        COUNT(DISTINCT order_id) AS total_orders,
        MIN(created_at) AS first_order_at,
        MAX(created_at) AS last_order_at
    FROM `powerful-axon-495208-t3.thelook_warehouse.fact_orders`
    GROUP BY user_key
),

sales_summary AS (
    SELECT
        user_key,
        SUM(revenue) AS total_revenue,
        SUM(cost) AS total_cost,
        SUM(gross_profit) AS total_gross_profit,
        COUNT(DISTINCT order_item_key) AS total_items_purchased
    FROM `powerful-axon-495208-t3.thelook_warehouse.fact_order_items`
    GROUP BY user_key
)

SELECT
    -- Customer
    u.user_key,
    u.user_id,
    u.first_name,
    u.last_name,
    u.gender,
    u.age,
    u.city,
    u.state,
    u.country,
    u.traffic_source,
    u.created_at AS user_created_at,

    -- Order behavior
    COALESCE(os.total_orders, 0) AS total_orders,
    os.first_order_at,
    os.last_order_at,

    -- Sales behavior
    COALESCE(ss.total_items_purchased, 0) AS total_items_purchased,
    COALESCE(ss.total_revenue, 0) AS customer_lifetime_value,
    COALESCE(ss.total_cost, 0) AS total_cost,
    COALESCE(ss.total_gross_profit, 0) AS total_gross_profit,

    -- Calculated metrics
    SAFE_DIVIDE(ss.total_revenue, os.total_orders) AS average_order_value,
    SAFE_DIVIDE(ss.total_items_purchased, os.total_orders) AS average_items_per_order,

    DATE_DIFF(DATE(os.last_order_at), DATE(os.first_order_at), DAY) AS customer_lifespan_days,

    CASE
        WHEN COALESCE(os.total_orders, 0) = 0 THEN 'No Purchase'
        WHEN os.total_orders = 1 THEN 'New Customer'
        ELSE 'Returning Customer'
    END AS customer_type

FROM `powerful-axon-495208-t3.thelook_warehouse.dim_users` u

LEFT JOIN order_summary os
    ON u.user_key = os.user_key

LEFT JOIN sales_summary ss
    ON u.user_key = ss.user_key;


