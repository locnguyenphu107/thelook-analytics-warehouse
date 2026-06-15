-- =========================================================
-- MART PRODUCTS VALIDATION
-- =========================================================

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_key) AS distinct_product_keys,

    COUNTIF(product_key IS NULL) AS missing_product_key,
    COUNTIF(product_id IS NULL) AS missing_product_id,
    COUNTIF(distribution_center_key IS NULL) AS missing_distribution_center_key,

    COUNTIF(total_items_sold < 0) AS invalid_total_items_sold,
    COUNTIF(total_revenue < 0) AS invalid_total_revenue,
    COUNTIF(total_cost < 0) AS invalid_total_cost,
    COUNTIF(total_gross_profit IS NULL) AS missing_gross_profit,

    COUNTIF(product_sales_status = 'Not Sold') AS not_sold_products,
    COUNTIF(product_sales_status = 'Sold') AS sold_products,

    SUM(total_items_sold) AS total_items_sold,
    SUM(total_quantity_sold) AS total_quantity_sold,
    SUM(total_revenue) AS total_revenue,
    SUM(total_cost) AS total_cost,
    SUM(total_gross_profit) AS total_gross_profit

FROM `powerful-axon-495208-t3.thelook_warehouse.mart_products`;