-- =========================================================
-- MART PRODUCTS
-- Grain:
-- 1 row = 1 product
-- =========================================================

CREATE OR REPLACE TABLE `powerful-axon-495208-t3.thelook_warehouse.mart_products` AS

WITH product_sales AS (
    SELECT
        product_key,
        COUNT(DISTINCT order_item_key) AS total_items_sold,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(quantity) AS total_quantity_sold,
        SUM(revenue) AS total_revenue,
        SUM(cost) AS total_cost,
        SUM(gross_profit) AS total_gross_profit
    FROM `powerful-axon-495208-t3.thelook_warehouse.fact_order_items`
    GROUP BY product_key
)

SELECT
    -- Product
    p.product_key,
    p.product_id,
    p.name AS product_name,
    p.brand,
    p.category,
    p.department,
    p.sku,
    p.retail_price,
    p.cost AS product_cost,

    -- Distribution Center
    p.distribution_center_key,
    p.distribution_center_id,
    dc.name AS distribution_center_name,
    dc.latitude,
    dc.longitude,

    -- Sales metrics
    COALESCE(ps.total_items_sold, 0) AS total_items_sold,
    COALESCE(ps.total_orders, 0) AS total_orders,
    COALESCE(ps.total_quantity_sold, 0) AS total_quantity_sold,
    COALESCE(ps.total_revenue, 0) AS total_revenue,
    COALESCE(ps.total_cost, 0) AS total_cost,
    COALESCE(ps.total_gross_profit, 0) AS total_gross_profit,

    -- Calculated metrics
    SAFE_DIVIDE(ps.total_revenue, ps.total_orders) AS average_order_revenue,
    SAFE_DIVIDE(ps.total_revenue, ps.total_items_sold) AS average_selling_price,
    SAFE_DIVIDE(ps.total_gross_profit, ps.total_revenue) AS gross_margin,

    CASE
        WHEN COALESCE(ps.total_items_sold, 0) = 0 THEN 'Not Sold'
        ELSE 'Sold'
    END AS product_sales_status

FROM `powerful-axon-495208-t3.thelook_warehouse.dim_products` p

LEFT JOIN product_sales ps
    ON p.product_key = ps.product_key

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_distribution_centers` dc
    ON p.distribution_center_key = dc.distribution_center_key;