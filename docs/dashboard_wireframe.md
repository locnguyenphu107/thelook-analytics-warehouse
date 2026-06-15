# Dashboard Wireframe

## Purpose

This document defines the dashboard structure, layout, and business questions for the TheLook Ecommerce Analytics Warehouse project.

The dashboard is designed for business stakeholders to monitor sales performance, customer behavior, product performance, and operational efficiency.

Data Source:

```text
thelook_warehouse
```

Reporting Layer:

```text
mart_sales
mart_customers
mart_products
mart_operations
```

---

# Global Dashboard Design

## Global Filters

Available on all pages:

* Date Range
* Country
* Product Category
* Brand

Purpose:

Allow users to analyze performance across different business segments without creating separate reports.

---

# Page 1 — Executive Sales Overview

## Business Question

```text
How is the business performing?
```

## Data Source

```text
mart_sales
```

## KPI Cards

| KPI                 | Description                |
| ------------------- | -------------------------- |
| Total Revenue       | Total sales generated      |
| Gross Profit        | Revenue minus product cost |
| Gross Margin %      | Profitability efficiency   |
| Total Orders        | Distinct customer orders   |
| Average Order Value | Revenue per order          |

---

## Visualizations

### Revenue Trend

Chart Type:

```text
Time Series
```

Dimension:

```text
Order Month
```

Metric:

```text
Revenue
```

Purpose:

Track business growth over time.

---

### Revenue by Category

Chart Type:

```text
Horizontal Bar Chart
```

Dimension:

```text
Category
```

Metric:

```text
Revenue
```

Purpose:

Identify top-performing product categories.

---

### Revenue by Brand

Chart Type:

```text
Horizontal Bar Chart
```

Dimension:

```text
Brand
```

Metric:

```text
Revenue
```

Purpose:

Compare brand performance.

---

### Top Products

Chart Type:

```text
Table
```

Columns:

* Product Name
* Revenue
* Units Sold
* Gross Profit

Purpose:

Identify best-selling products.

---

# Page 2 — Customer Analytics

## Business Question

```text
Who are our customers?
```

## Data Source

```text
mart_customers
```

## KPI Cards

| KPI                 | Description                            |
| ------------------- | -------------------------------------- |
| Total Customers     | Total customer base                    |
| New Customers       | First-time buyers                      |
| Returning Customers | Repeat buyers                          |
| Average CLV         | Average customer lifetime value        |
| Purchase Frequency  | Average orders per purchasing customer |

---

## Visualizations

### Customer Type Distribution

Chart Type:

```text
Donut Chart
```

Dimension:

```text
Customer Type
```

Values:

```text
New vs Returning
```

Purpose:

Understand customer retention mix.

---

### Customer Distribution by Country

Chart Type:

```text
Geo Map
```

Dimension:

```text
Country
```

Metric:

```text
Customer Count
```

Purpose:

Identify geographic concentration.

---

### CLV Distribution

Chart Type:

```text
Histogram
```

Metric:

```text
Customer Lifetime Value
```

Purpose:

Understand customer value segmentation.

---

### Top Customers

Chart Type:

```text
Table
```

Columns:

* Customer ID
* Revenue
* Orders
* Gross Profit

Purpose:

Identify highest-value customers.

---

# Page 3 — Product Performance

## Business Question

```text
Which products drive growth?
```

## Data Source

```text
mart_products
```

## KPI Cards

| KPI                   | Description              |
| --------------------- | ------------------------ |
| Total Products Sold   | Units sold               |
| Total Product Revenue | Revenue generated        |
| Total Product Profit  | Gross profit generated   |
| Product Margin %      | Profitability percentage |

---

## Visualizations

### Revenue by Category

Chart Type:

```text
Bar Chart
```

Metric:

```text
Revenue
```

Purpose:

Evaluate category performance.

---

### Revenue by Brand

Chart Type:

```text
Bar Chart
```

Metric:

```text
Revenue
```

Purpose:

Evaluate brand contribution.

---

### Product Contribution

Chart Type:

```text
Treemap
```

Metric:

```text
Revenue
```

Purpose:

Visualize contribution distribution.

---

### Top Products

Chart Type:

```text
Table
```

Columns:

* Product Name
* Revenue
* Units Sold
* Margin %

Purpose:

Highlight best-performing products.

---

# Page 4 — Operations Analytics

## Business Question

```text
How efficiently are orders fulfilled?
```

## Data Source

```text
mart_operations
```

## KPI Cards

| KPI                   | Description                    |
| --------------------- | ------------------------------ |
| Total Orders          | Total order volume             |
| Return Rate           | Percentage of returned orders  |
| Cancellation Rate     | Percentage of cancelled orders |
| Average Shipping Time | Days from order to shipment    |
| Average Delivery Time | Days from shipment to delivery |

---

## Visualizations

### Order Status Distribution

Chart Type:

```text
Donut Chart
```

Dimension:

```text
Order Status
```

Purpose:

Monitor fulfillment outcomes and understand the distribution of completed, cancelled, returned, and processing orders.

---

### Delivery Time Trend

Chart Type:

```text
Time Series
```

Metric:

```text
Average Delivery Time
```

Purpose:

Track operational performance over time and identify fulfillment bottlenecks.

---

### Distribution Center Performance

Chart Type:

```text
Bar Chart
```

Dimension:

```text
Distribution Center
```

Metrics:

* Revenue
* Orders
* Average Delivery Time

Purpose:

Compare operational efficiency and business contribution across distribution centers.

---

### Return Rate by Distribution Center

Chart Type:

```text
Bar Chart
```

Dimension:

```text
Distribution Center
```

Metric:

```text
Return Rate
```

Purpose:

Identify distribution centers with unusually high return rates and potential fulfillment issues.

---

### Order Type Distribution

Chart Type:

```text
Donut Chart
```

Dimension:

```text
distribution_center_order_type
```

Values:

```text
Order Count
```

Purpose:

Analyze fulfillment complexity by comparing Single DC and Multi DC orders.


---

# Dashboard Navigation Flow

```text
Executive Overview
        ↓
Customer Analytics
        ↓
Product Performance
        ↓
Operations Analytics
```

This flow follows a standard executive reporting structure:

Business Performance
→ Customer Behavior
→ Product Drivers
→ Operational Efficiency
