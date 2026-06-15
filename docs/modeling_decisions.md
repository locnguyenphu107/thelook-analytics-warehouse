# Modeling Decisions

## Overview

This document explains the key design decisions made when transforming the raw TheLook ecommerce dataset into a BI-ready dimensional warehouse.

The goal is to make the warehouse easy to query, scalable for reporting, and aligned with the business requirements defined in this project.

---

## Decision 1: Use a Star Schema

The warehouse uses a star schema to separate measurable business events from descriptive business attributes.

Fact tables store business events such as orders, order items, and customer events. Dimension tables store descriptive context such as users, products, dates, and distribution centers.

This design makes the warehouse easier to query for BI reporting and dashboard development.

---

## Decision 2: Use Surrogate Keys

Warehouse tables use surrogate keys such as `user_key`, `product_key`, `order_key`, and `date_key`.

The original source IDs are still retained as business keys, such as `user_id`, `product_id`, and `order_id`.

This separates the warehouse model from the raw source system and prepares the model for future Slowly Changing Dimension handling.

---

## Decision 3: Keep Both fact_orders and fact_order_items

Both `fact_orders` and `fact_order_items` are included because they represent different analytical grains.

`fact_orders` has one row per order and supports order-level reporting such as order count, order status, and fulfillment lifecycle analysis.

`fact_order_items` has one row per purchased item and supports item-level reporting such as revenue, units sold, product performance, and gross profit.

---

## Decision 4: Exclude inventory_items from Version 1

The `inventory_items` source table tracks individual inventory unit lifecycle activity.

Although it could support inventory analytics such as inventory aging, days to sell, and sell-through rate, inventory management was not part of the primary Version 1 business requirements.

Therefore, `inventory_items` was excluded from the initial warehouse model and remains a candidate for future expansion.

---

## Decision 5: Keep dim_products as a Standard Dimension in Version 1

`dim_products` is modeled as a standard product dimension in Version 1.

The model keeps product attributes such as product name, brand, category, department, SKU, cost, and retail price.

Slowly Changing Dimension Type 2 handling may be added later as a separate enhancement to track product attribute changes over time.

---

## Decision 6: Allow Nullable user_key in fact_events

The `fact_events` table allows `user_key` to be nullable because behavioral event data may include anonymous browsing activity.

This preserves valid anonymous events instead of incorrectly dropping them during transformation.

---

## Decision 7: Use dim_date for Time-Based Reporting

A dedicated `dim_date` table is included to standardize time-based analysis across orders, order items, and events.

This supports reporting by year, quarter, month, week, day, and weekday without repeatedly recalculating date attributes in BI tools.