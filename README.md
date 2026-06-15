# TheLook Ecommerce Analytics Warehouse

![BigQuery](https://img.shields.io/badge/BigQuery-SQL-blue)
![Architecture](https://img.shields.io/badge/Architecture-Star%20Schema-green)
![Modeling](https://img.shields.io/badge/Modeling-Dimensional-orange)
![Dashboard](https://img.shields.io/badge/Dashboard-Looker%20Studio-purple)
![License](https://img.shields.io/badge/License-MIT-yellow)

**End-to-end analytics solution for ecommerce business intelligence.** Built on BigQuery using dimensional modeling, reporting marts, and interactive dashboards to enable self-service analytics across sales, customers, products, and operations.

---

## Table of Contents
1. [Problem Statement](#problem-statement)
2. [Architecture](#architecture)
3. [Star Schema Design](#star-schema-design)
4. [Warehouse Components](#warehouse-components)
5. [Executive Dashboard](#executive-dashboard)
6. [Key Business Insights](#key-business-insights)
7. [Skills Demonstrated](#skills-demonstrated)
8. [How to Reproduce](#how-to-reproduce)
9. [Repository Structure](#repository-structure)

---

## Problem Statement

Raw transactional tables in `bigquery-public-data.thelook_ecommerce` are difficult for business users to query directly:
- **Low discoverability** — stakeholders don't know which tables to join
- **High complexity** — multiple joins required for simple analyses
- **Risk of errors** — inconsistent business logic across ad-hoc queries
- **No reusable metrics** — KPI definitions scattered or undefined

**Solution:** Design a **dimensional warehouse** with validated dimensions, atomic facts, and pre-joined reporting marts, then publish an **executive dashboard** for instant self-service analytics.

This project builds on [TheLook Ecommerce Data Validation](https://github.com/locnguyenphu107/ecommerce-data-validation) (Phase 1), which confirmed the source data was analytically reliable.

---

## Architecture

The warehouse follows a classic **Kimball-style star schema**, transforming raw source data into business-ready analytics through four layers:

```mermaid
flowchart TD
    A["Source Tables<br/>bigquery-public-data.thelook_ecommerce<br/>(orders, order_items, users, products, events, etc)"]
    B["Dimensions<br/>dim_date, dim_users<br/>dim_products, dim_distribution_centers"]
    C["Facts<br/>fact_orders, fact_order_items<br/>fact_events"]
    D["Reporting Marts<br/>mart_sales, mart_customers<br/>mart_products, mart_operations"]
    E["Looker Studio<br/>Executive Dashboard<br/>(4-page interactive BI)"]
    
    A --> B
    A --> C
    B --> C
    C --> D
    D --> E
    
    style A fill:#e1f5ff
    style B fill:#f3e5f5
    style C fill:#fff3e0
    style D fill:#f1f8e9
    style E fill:#fce4ec
```

Each layer serves a specific purpose:
- **Dimensions**: Reusable descriptive attributes (who, what, where, when)
- **Facts**: Immutable business events and measures (revenue, order counts, behavioral events)
- **Marts**: Pre-joined, business-team-specific analytical tables for BI tools
- **Dashboard**: Interactive visualizations with global filters and drill-down capability

---

## Star Schema Design

The warehouse core is a **four-dimensional star schema** supporting multi-grain analysis:

![Warehouse Schema](diagrams/warehouse_schema.png)

### Fact Tables (3)

| Table | Grain | Purpose | Rows |
|-------|-------|---------|------|
| **fact_orders** | 1 row = 1 unique order | Order-level analytics: order count, fulfillment tracking, status distribution | 125.1K |
| **fact_order_items** | 1 row = 1 purchased inventory item | Item-level revenue analytics: units sold, revenue, **Gross Profit**, product performance | 181.2K |
| **fact_events** | 1 row = 1 customer behavioral event | Session & funnel analysis: event sequences, traffic sources, user journeys | 500K+ |

### Dimension Tables (4)

| Table | Grain | Purpose | Rows |
|-------|-------|---------|------|
| **dim_date** | 1 row = 1 calendar date | Time-based reporting: years, quarters, months, weekdays (generated from order date range) | 1,095 |
| **dim_users** | 1 row = 1 unique user | Customer segmentation: demographics, geography, traffic source | 100K |
| **dim_products** | 1 row = 1 unique product | Product analytics: category, brand, pricing, inventory | 29.1K |
| **dim_distribution_centers** | 1 row = 1 warehouse location | Fulfillment analytics: DC performance, geography | 3 |

**Key Design Decisions:**
- ✅ **Surrogate keys** (user_key, product_key) separate warehouse from source systems
- ✅ **Separate fact_orders & fact_order_items** — different analytical grains serve different use cases
- ✅ **Nullable user_key in fact_events** — preserves anonymous pre-login browsing activity
- ✅ **Generated dim_date** — standardizes all time-based reporting across facts
- ✅ **Validation scripts** — automated quality checks on every table

---

## Warehouse Components

### Dimensions (4 tables)
- `sql/dimensions/01_dim_date.sql` — Calendar dimension with fiscal attributes
- `sql/dimensions/02_dim_users.sql` — Customer dimension with demographics & acquisition source
- `sql/dimensions/03_dim_distribution_centers.sql` — Warehouse location dimension
- `sql/dimensions/04_dim_products.sql` — Product dimension with pricing & category

### Facts (3 tables)
- `sql/facts/05_fact_orders.sql` — Order-level transactional fact table
- `sql/facts/06_fact_order_items.sql` — Item-level revenue fact table (primary revenue grain)
- `sql/facts/07_fact_events.sql` — Behavioral events for funnel & session analysis

### Reporting Marts (4 tables)
- `sql/marts/08_mart_sales.sql` — Pre-joined sales analysis: revenue, margin, AOV by date/product/category/DC
- `sql/marts/09_mart_customers.sql` — Customer segment analysis: CLV, purchase frequency, retention by cohort/source
- `sql/marts/10_mart_products.sql` — Product performance: revenue, units, margin, sell-through rate by category/brand
- `sql/marts/11_mart_operations.sql` — Fulfillment operations: order status, return/cancellation rates, delivery times by DC

### Validation (4 scripts)
- `sql/validation/08_validate_mart_sales.sql` — Row counts, key uniqueness, NULL checks, financial reconciliation
- `sql/validation/09_validate_mart_customers.sql` — Customer segment distribution, CLV sanity checks
- `sql/validation/10_validate_mart_products.sql` — Product coverage, margin calculations, null investigation
- `sql/validation/11_validate_mart_operations.sql` — Order status distribution, timing validations, DC performance

**Build Order** (see `sql/00_build_order.md`):
1. dim_date → dim_users → dim_distribution_centers → dim_products
2. fact_orders → fact_order_items → fact_events
3. mart_sales → mart_customers → mart_products → mart_operations

---

## Executive Dashboard

Interactive 4-page dashboard published in **Looker Studio**, consuming all four reporting marts:

### Page 1: Dashboard Overview
![Dashboard Overview](images/01_dashboard_overview.png)

Executive-level KPIs and navigation to deeper dives:
- **Key Metrics**: 100K total customers | 125.1K total orders | 29.1K products | 181.2K order items
- **Quick Links**: Sales Analytics | Customer Analytics | Product Performance | Operations Analytics

---

### Page 2: Sales Performance
![Executive Sales](images/02_executive_sales.png)

Revenue & profitability analysis by category, brand, and time:
- **KPI Cards**: **Revenue** ($2.70M) | **Gross Profit** ($1.40M) | **Gross Margin %** (51.8%) | **Order Count** (31.6K) | **AOV** ($85.50)
- **Charts**: Revenue trend over time | Top product categories | Top brands | Top individual products (table)
- **Drill-down**: Filter by date range, category, brand

---

### Page 3: Customer Analytics
![Customer Analytics](images/03_customer_analytics.png)

Customer segmentation, acquisition, and lifetime value:
- **KPI Cards**: **Total Customers** (100K) | **New Customers** (50.1K) | **Returning** (5.0B) | **Avg CLV** ($107.80) | **Orders/Customer** (1.3)
- **Charts**: Customer type distribution (pie) | Geography (top countries) | CLV histogram | Traffic source contribution
- **Deep Dive**: Top customers table with revenue, orders, CLV, acquisition source

---

### Page 4: Product Performance
![Product Performance](images/04_product_performance.png)

Product-level revenue, units, and profitability:
- **KPI Cards**: **Total Products** (29.1K) | **Sold Products** (22.9K / 78.8%) | **Product Revenue** ($2.70M) | **Product Gross Profit** ($1.40M) | **Margin %** (50%)
- **Charts**: Revenue by category | **Gross Profit** by category | Revenue by brand | Product contribution (treemap) | Sales status (pie: sold vs never sold)
- **Product Table**: Name, brand, category, units sold, revenue, **Gross Profit**, margin %

---

### Page 5: Operations Analytics
![Operations Analytics](images/05_operations_analytics.png)

Fulfillment & logistics performance:
- **KPI Cards**: **Total Orders** (125.1K) | **Return Rate** (10%) | **Cancellation Rate** (10%) | **Avg Shipping Time** (1.5 days) | **Avg Delivery Time** (4.0 days)
- **Charts**: Order status distribution (pie) | Order fulfillment type (single DC vs multi-DC) | Return & cancellation trends over time
- **DC Performance Table**: Distribution center, total orders, return rate, cancellation rate, avg shipping/delivery time

---

## Key Business Insights

This section goes **beyond charts** — translating data into decisions:

### 💰 Sales Performance

- **Revenue**: $2.70M | **Gross Profit**: $1.40M | **Gross Margin %**: 51.8%
- **Outerwear & Coats** ($330.2K) is the top revenue category, closely followed by **Jeans** ($327.7K)
- **Diesel** is the top brand by revenue (~$49.9K), outpacing Nike ($43.5K) and The North Face ($40.1K)

**Insight**: Two categories account for ~24% of revenue. Inventory prioritization for these categories at top DCs could reduce stockouts and boost turns.

---

### 👥 Customer Analytics
- **100K customers**: 50.1% first-time buyers | 30.1% returning | 19.8% no purchase
- **Avg CLV**: $107.80 | **Purchase Frequency**: 1.3 orders/customer
- **Search dominates acquisition** with 70.1K users — nearly 4× **Organic** (18K) and 14× **Facebook** (5.9K)
- **Top markets**: China (22.5K customers) | USA (14.5K) | Brazil (9.9K)

**Insight**: Extremely high first-time buyer ratio (50.1%) + low purchase frequency (1.3) suggests strong acquisition but weak retention. Email nurture, loyalty programs, or targeted re-engagement could meaningfully lift CLV from $107 toward the returning customer level.

**Insight**: Search drives 4× more customers than any other channel. Paid search investment has the highest expected ROI for customer acquisition.

---

### 📦 Product Performance
- **29.1K product SKUs**: 22.9K (78.8%) have sold at least once
- **Margin %**: 50% — healthy and consistent across categories
- **Outerwear & Coats** leads both revenue and **Gross Profit** rankings

**Insight**: 21.2% of catalog (6.2K SKUs) has never sold. Review pricing, visibility, or deprecate slow-movers to reduce catalog noise and improve inventory efficiency.

---

### 🚚 Operations Analytics
- **Return Rate**: 10% | **Cancellation Rate**: 10% | **Avg Shipping Time**: 1.5 days | **Avg Delivery Time**: 4.0 days
- **72.3% of orders** fulfilled by a Single DC — operationally efficient; 27.7% cross-DC
- **Return & cancellation trends** are growing alongside order volume (potential quality or fulfillment issue to monitor)

**Insight**: Both return and cancellation rates are rising. Investigate root causes (product quality, customer expectations mismatch, fulfillment errors) before trends accelerate.

---

### 🎯 Business Recommendations

1. **Inventory Strategy**: Outerwear & Coats + Jeans dominate revenue. Allocate deeper safety stock at top DCs for these categories to reduce stockouts during peak demand.

2. **Customer Retention**: 50.1% first-time buyers spend an avg $107. A retention program (email, loyalty points, seasonal promotions) could recapture repeat buyers and lift CLV to $150+.

3. **Marketing ROI**: Search channels drive 4× more customers than social media. Reallocate ad spend from low-performing channels (Email, Display) toward Search.

4. **Catalog Rationalization**: 21.2% of SKUs never sold. Deprecate, reprice, or sunset slow-movers. Focus merchandising on high-sell-through products.

5. **Operations Quality**: Return & cancellation rates are rising. Audit fulfillment accuracy, shipping carrier performance, and product-description accuracy before customer satisfaction erodes.

---

## Skills Demonstrated

- **SQL** — BigQuery Standard SQL with CTEs, window functions, surrogate keys, referential integrity
- **Data Warehousing** — Dimensional modeling, fact/dimension separation, grain definition, conformed dimensions
- **Star Schema Design** — Balanced between atomic grain and queryability; surrogate/natural keys; slowly-changing dimensions planning
- **Analytics Engineering** — dbt-ready structure; validation framework; lineage documentation; KPI definitions
- **Data Validation** — Automated quality checks; NULL handling; referential integrity; financial reconciliation
- **Business Intelligence** — Looker Studio dashboard design; cross-table drill-down; KPI cards; trend visualization

---

## How to Reproduce

### Prerequisites
- Google Cloud account with BigQuery access
- `bigquery-public-data.thelook_ecommerce` dataset available (free public data)
- Optional: Looker Studio account for dashboard publishing

### Build the Warehouse

**Step 1**: Create a new dataset in BigQuery (e.g., `thelook_warehouse`)

**Step 2**: Run SQL files in dependency order (see `sql/00_build_order.md`):

```bash
# 1. Dimensions
bq query --use_legacy_sql=false < sql/dimensions/01_dim_date.sql
bq query --use_legacy_sql=false < sql/dimensions/02_dim_users.sql
bq query --use_legacy_sql=false < sql/dimensions/03_dim_distribution_centers.sql
bq query --use_legacy_sql=false < sql/dimensions/04_dim_products.sql

# 2. Facts
bq query --use_legacy_sql=false < sql/facts/05_fact_orders.sql
bq query --use_legacy_sql=false < sql/facts/06_fact_order_items.sql
bq query --use_legacy_sql=false < sql/facts/07_fact_events.sql

# 3. Marts
bq query --use_legacy_sql=false < sql/marts/08_mart_sales.sql
bq query --use_legacy_sql=false < sql/marts/09_mart_customers.sql
bq query --use_legacy_sql=false < sql/marts/10_mart_products.sql
bq query --use_legacy_sql=false < sql/marts/11_mart_operations.sql
```

**Step 3**: Validate data quality:

```bash
bq query --use_legacy_sql=false < sql/validation/08_validate_mart_sales.sql
bq query --use_legacy_sql=false < sql/validation/09_validate_mart_customers.sql
bq query --use_legacy_sql=false < sql/validation/10_validate_mart_products.sql
bq query --use_legacy_sql=false < sql/validation/11_validate_mart_operations.sql
```

**Step 4** (Optional): Publish Looker Studio dashboard
- Connect Looker Studio to BigQuery dataset
- Import saved dashboard from `images/` folder screenshots or recreate using the mart schemas

---

## Repository Structure

```
thelook-ecommerce-analytics-warehouse/
├── README.md                          # This file
├── sql/
│   ├── 00_build_order.md              # Dependency order for table creation
│   ├── dimensions/
│   │   ├── 01_dim_date.sql
│   │   ├── 02_dim_users.sql
│   │   ├── 03_dim_distribution_centers.sql
│   │   └── 04_dim_products.sql
│   ├── facts/
│   │   ├── 05_fact_orders.sql
│   │   ├── 06_fact_order_items.sql
│   │   └── 07_fact_events.sql
│   ├── marts/
│   │   ├── 08_mart_sales.sql
│   │   ├── 09_mart_customers.sql
│   │   ├── 10_mart_products.sql
│   │   └── 11_mart_operations.sql
│   └── validation/
│       ├── 08_validate_mart_sales.sql
│       ├── 09_validate_mart_customers.sql
│       ├── 10_validate_mart_products.sql
│       └── 11_validate_mart_operations.sql
├── docs/
│   ├── business_requirements.md       # Stakeholder questions & objectives
│   ├── modeling_decisions.md          # Architecture decisions & rationale
│   ├── table_grain.md                 # Grain definitions for all tables
│   ├── star_schema_design.md          # Conceptual schema overview
│   ├── kpi_definitions.md             # Single source of truth for metrics
│   ├── flow.md                        # Data warehouse design methodology
│   └── dashboard_wireframe.md         # Dashboard mockup & page descriptions
├── diagrams/
│   ├── warehouse_schema.dbml          # DBML source for schema diagram
│   ├── warehouse_schema.png           # Rendered ER diagram
│   ├── mart_lineage.dbml              # DBML source for lineage diagram
│   └── mart_lineage.png               # Rendered lineage diagram
└── images/
    ├── 01_dashboard_overview.png      # Executive dashboard overview
    ├── 02_executive_sales.png         # Sales performance dashboard
    ├── 03_customer_analytics.png      # Customer analytics dashboard
    ├── 04_product_performance.png     # Product performance dashboard
    └── 05_operations_analytics.png    # Operations analytics dashboard
```

---

## Related Projects

- **Phase 1: Data Validation** — [TheLook Ecommerce Data Validation](https://github.com/locnguyenphu107/thelook-ecommerce-validation)
  - Comprehensive validation framework for the source datasets
  - Confirmed data quality & referential integrity
  - Baseline for warehouse design decisions

---

## License

MIT License — feel free to use, modify, and distribute.

---

**Built with ❤️ for self-service business intelligence.**
