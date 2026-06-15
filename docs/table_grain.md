# Table Grain

## fact_orders

1 row = 1 unique order transaction

---

## fact_order_items

1 row = 1 inventory item purchased within an order

---

## fact_events

1 row = 1 behavioral event occurring within a user session

---

## dim_users

1 row = 1 unique platform user profile identified by `id`

---

## dim_products

1 row = 1 unique product entity identified by `id` / `sku`