-- =========================================================
-- MART OPERATIONS VALIDATION
-- =========================================================

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_key) AS distinct_order_keys,
    COUNT(DISTINCT order_id) AS distinct_order_ids,

    COUNTIF(order_key IS NULL) AS missing_order_key,
    COUNTIF(order_id IS NULL) AS missing_order_id,
    COUNTIF(order_date IS NULL) AS missing_order_date,

    COUNTIF(total_items < 0) AS invalid_total_items,
    COUNTIF(total_revenue < 0) AS invalid_total_revenue,
    COUNTIF(total_cost < 0) AS invalid_total_cost,
    COUNTIF(total_gross_profit IS NULL) AS missing_gross_profit,

    COUNTIF(days_to_ship < 0) AS invalid_days_to_ship,
    COUNTIF(days_to_deliver_after_shipping < 0) AS invalid_days_to_deliver_after_shipping,
    COUNTIF(days_to_deliver_total < 0) AS invalid_days_to_deliver_total,
    COUNTIF(days_to_return_after_delivery < 0) AS invalid_days_to_return_after_delivery,

    COUNTIF(distribution_center_order_type = 'Single DC') AS single_dc_orders,
    COUNTIF(distribution_center_order_type = 'Multiple DCs') AS multiple_dc_orders,
    COUNTIF(distribution_center_order_type = 'Unknown') AS unknown_dc_orders,

    SUM(total_items) AS total_items,
    SUM(total_revenue) AS total_revenue,
    SUM(total_cost) AS total_cost,
    SUM(total_gross_profit) AS total_gross_profit

FROM `powerful-axon-495208-t3.thelook_warehouse.mart_operations`;