# End-to-End Medallion Architecture on Snowflake

## Overview

This project implements a modern Medallion Architecture data warehouse using dbt and Snowflake on top of the TPC-H dataset.

The pipeline transforms raw transactional data into analytics-ready business models and KPI reporting tables following Bronze → Silver → Gold layering principles.

This solution analytical end-goal is to enable business stakeholders, such as for example sales, logistics or operations manager, to analyze sales performance and logistics efficiency across customers, suppliers, regions and shipping operations.


# Architecture

### Bronze Layer
Raw ingestion of TPC-H source tables into Snowflake.

Tables:
- `customer`
- `orders`
- `lineitem`
- `supplier`
- `nation`
- `region`

This Bronze layer provides a reliable, governed, reproducible ingestion layer that supports reliable downstream analytical modeling. It preserves raw historical data while isolating analytical workloads from source system and enables controlled processing and governance that direct source querying would not provide.

### Silver Layer
Cleaned and enriched business data.

Tables:
- `customer_clean`
- `supplier_clean`
- `sales_enriched`

Transformations include:
- cleaning raw structures
- transforming raw codes into business meaning
- business-friendly naming
- geographic enrichment for customers ans suppliers

This layer transforms raw transactional data into clean reusable business entities. 

### Gold Layer
Consumption-ready analytical models for BI tools for sales and logistics performance analytics.

Star schema approach:
- `sales_fact`: Fact table that becomes the analyical center of the model, measuring net revenue, quantity, discounts, shipping metrics etc.
- `dim_customer`: Dimension table used for customer segmentation and regional and sales analysis, bringing valuable desctiptive business context.
- `dim_supplier`: Another dimension table used for supplier performance and logistics and shipping analysis, also bringing vauable descriptive business context this time with supplier info.
- `kpi_sales_summary`: aggregated table that answers direct business questions related to revenue trends, sales by region, by segment, top performing customers etc.
- `kpi_logistics_summary`: aggregated table that also ansewrs direct business questions like average delivery times, late shipment rates, shipping efficieny, supplier performance etc.

The layer is designed for direct use by BI dashboards, analysts, operational reporting and business stakeholders without requiring additional transformations.

## DAG

![image](lineage_graph.png)

# Tech Stack

| Tool | Purpose |
|------|---------|
| Snowflake | Cloud Data Warehouse |
| dbt | Data transformation & orchestration |
| SQL | Data modeling |



# Project Structure

```
medallion_project/
│
├── macros/
│   ├── tests/
|   |     └── valid_order_dates.sql
|   └── generate_schema_name.sql
│
├── models/
|   ├── bronze/
|   |     ├── customer.sql
|   |     ├── lineitem.sql
|   |     ├── nation.sql
|   |     ├── orders.sql
|   |     ├── region.sql
|   |     └── supplier.sql
|   ├── silver/
|   |     ├── customer_clean.sql
|   |     ├── sales_enriched.sql
|   |     ├── supplier_clean.sql
|   |     └── schema.yml
|   ├── gold/
|   |     ├── customer_dim.sql
|   |     ├── supplier_dim.sql
|   |     ├── kpi_logistics_summary.sql
|   |     ├── kpi_sales_summary.sql
|   |     ├── sales_fact.sql
|   |     └── schema.yml
|   └── sources.yml
|
├── seeds/
├── snapshots/
├── target/
├── tests/
├── dbt_project.yml
└── README.md
```

# Data Quality & Testing

### Custom Generic Tests
- `valid_order_dates`: Ensures commit, ship or receipt dates cannot occur before order date.

### Reusible Macros
- `generate_schema_name`: use only the schema explicitly provided to enforce clean Medallion layer schemas such as BRONZE, SILVER and GOLD


# How to Run
Dependencies:

- dbt-snowflake
- Python 3.11.9

Run from scratch:
```bash
dbt build --full-refresh
```

Run models:
```bash
 dbt run --select gold
```

Run test:
```bash
dbt test --select sales_enriched
```

Generate docs locally:
```bash
dbt docs generate
dbt docs serve
```

# Analytical Use Case

This project models sales and logistics performance data to support business analytics and operational reporting.

The Gold layer is designed for business analysts and BI dashboards to analyze:

- revenue performance
- customer segmentation
- supplier efficiency
- shipping performance
- delivery delays
- operational KPIs

The dimensional model enables direct analytical querying without requiring additional transformations.

## Consumer

The Gold layer is designed for:

- business analysts
- operations teams
- sales managers
- logistics managers
- BI dashboards

Sales questions:
- Which customer segments generate the most revenue over time?
- How does sales performance vary by region and segment?
- What are the monthly trends in revenue, orders and items sold?

Logistics questions:
- How does delivery performance vary by month?
- Which shipping modes are the most efficient?
- Which supplier and customer regions experience higher delays?
- What is the trend in late shipments over time?

# Future Improvements

- Incremental
- Snapshotting
- Orchestration with Airflow
- Production monitoring & alerting
- Gold layer
- More data quality checks