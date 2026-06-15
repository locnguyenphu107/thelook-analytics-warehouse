# Star Schema Design

## Overview

The purpose of this warehouse is to transform the validated TheLook ecommerce dataset into a BI-ready dimensional model that supports executive reporting, customer analytics, product performance analysis, and operational monitoring.

The warehouse follows a star schema design, separating business events into fact tables and descriptive attributes into dimension tables.

---

# Fact Tables

Fact tables capture measurable business events and contain foreign keys linking to dimensions.

| Table            | Grain                                              | Source Table |
| ---------------- | -------------------------------------------------- | ------------ |
| fact_orders      | 1 row = 1 order                                    | orders       |
| fact_order_items | 1 row = 1 purchased inventory item within an order | order_items  |
| fact_events      | 1 row = 1 customer event                           | events       |

## fact_orders

### Purpose

Stores order-level information for order volume, fulfillment tracking, and operational reporting.

### Example Metrics

* Order Count
* Number of Items per Order

---

## fact_order_items

### Purpose

Stores item-level sales transactions and serves as the primary fact table for revenue analysis.

### Example Metrics

* Revenue
* Quantity Sold
* Product Profitability
* Average Selling Price

---

## fact_events

### Purpose

Stores customer behavioral events for funnel and engagement analysis.

### Example Metrics

* Event Count
* Session Count
* Conversion Funnel Metrics

---

# Dimension Tables

Dimension tables provide descriptive business context for facts.

| Table                    | Grain                         | Source Table         |
| ------------------------ | ----------------------------- | -------------------- |
| dim_users                | 1 row = 1 user profile        | users                |
| dim_products             | 1 row = 1 product             | products             |
| dim_distribution_centers | 1 row = 1 distribution center | distribution_centers |
| dim_date                 | 1 row = 1 calendar date       | Generated            |

## dim_users

### Purpose

Provides customer demographic, geographic, and acquisition attributes.

### Example Attributes

* First Name
* Last Name
* Age
* Gender
* City
* State
* Country
* Traffic Source

---

## dim_products

### Purpose

Provides product classification and merchandising attributes.

### Example Attributes

* Product Name
* Brand
* Category
* Department
* Retail Price
* Cost

---

## dim_distribution_centers

### Purpose

Provides fulfillment and geographic context for inventory and order operations.

### Example Attributes

* Distribution Center Name
* Latitude
* Longitude

---

## dim_date

### Purpose

Provides standardized calendar attributes for time-based reporting.

### Example Attributes

* Date
* Day
* Week
* Month
* Quarter
* Year
* Weekday

---

# Conceptual Star Schema

```text
                dim_date
                    |
                    |
dim_users ---- fact_order_items ---- dim_products
                    |
                    |
      dim_distribution_centers
```

Behavioral analytics are modeled separately:

```text
dim_users ---- fact_events ---- dim_date
```

---

# Supported Business Questions

The model is designed to support:

### Sales Performance

* Revenue trend over time
* Revenue by category
* Revenue by brand
* Average order value

### Customer Analytics

* New vs returning customers
* Customer lifetime value
* Purchase frequency
* Customer retention

### Product Analytics

* Top-performing products
* Category performance
* Product contribution to revenue

### Operations Analytics

* Distribution center performance
* Order status distribution
* Fulfillment monitoring

```
```
