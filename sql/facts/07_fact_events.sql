-- =========================================================
-- FACT_EVENTS
-- Grain:
-- 1 row = 1 customer event
--
-- Purpose:
-- Event-level fact table used for customer behavior,
-- traffic source analysis, and funnel activity.
--
-- Note:
-- user_key is allowed to be NULL because anonymous events
-- can exist before a user signs up or logs in.
-- =========================================================

CREATE OR REPLACE TABLE
`powerful-axon-495208-t3.thelook_warehouse.fact_events`
AS

SELECT
    ROW_NUMBER() OVER(ORDER BY e.id) AS event_key,

    e.id AS event_id,

    u.user_key,
    d.date_key AS event_date_key,

    e.sequence_number,
    e.session_id,
    e.created_at,
    e.ip_address,
    e.city,
    e.state,
    e.postal_code,
    e.browser,
    e.traffic_source,
    e.uri,
    e.event_type

FROM `bigquery-public-data.thelook_ecommerce.events` AS e

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_users` AS u
    ON e.user_id = u.user_id

LEFT JOIN `powerful-axon-495208-t3.thelook_warehouse.dim_date` AS d
    ON DATE(e.created_at) = d.full_date;