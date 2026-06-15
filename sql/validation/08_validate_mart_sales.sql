-- =========================================================
-- MART SALES VALIDATION
-- =========================================================

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_item_key) AS distinct_order_item_keys,

    COUNTIF(order_item_key IS NULL) AS missing_order_item_key,
    COUNTIF(order_date IS NULL) AS missing_order_date,
    COUNTIF(product_key IS NULL) AS missing_product_key,
    COUNTIF(distribution_center_key IS NULL) AS missing_distribution_center_key,

    SUM(revenue) AS total_revenue,
    SUM(cost) AS total_cost,
    SUM(gross_profit) AS total_gross_profit

FROM `powerful-axon-495208-t3.thelook_warehouse.mart_sales`;