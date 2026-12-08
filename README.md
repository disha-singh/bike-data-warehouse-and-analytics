# Bike Sales Data Warehouse and Analytics
A SQL Server data warehouse built from ERP and CRM sales, followed by SQL-based exploration and analysis of sales trends, product performance and customer behaviour.

## Overview
The project has two parts:
1. **Data warehouse:** Consolidates two source systems (CRM and ERP), clean the data and model it as star schema using Medallion Architecture (Bronze, Silver, Gold)
2. **Analytics:** Explore the Gold layer and answer business questions with SQL, using aggregation, window functions, CTEs and customer segmentation.

**Tools:** SQL Server, SQL Server Management Studio (SSMS)

**Data Sources:** CSV files from two systems: CRM and ERP.

## Part 1: Data Warehouse
### Objective
Consolidate data from two source systems: **CRM** and **ERP** as CSV files, fix data quality issues and make it easy to query for analysis.

### Architecture
**Medallion Architecture:** The warehouse follows the Medallion Archiecture. The goal is to incrementally improve the structure and quality of each data layer (Bronze → Silver → Gold).

| Layer                 | Purpose                                       |
|-----------------------|-----------------------------------------------|
| Bronze Layer          | Raw data loaded from CSV files, unchanged.    |
| Silver Layer          | Cleaned, standardized and normalized data.    |
| Gold Layer            | Business-ready star schema for reporting.     | 


![Data architecture diagram](docs/data_architecture.png)

## Part 2: Analytics
### Exploratory Data Analysis (EDA)
Queries in `script/analytics/eda` describe the data before analysis: tables and columns, dimension values, the date range and basic measures.

### Advance analytics - Business questions
Queries in `script/analytics/analysis` answer these questions:
| Analysis | Questions answered |
|---|---|
| **Ranking** | Top 5 and bottom 5 products by revenue; top 3 customers in each country |
| **Change over time** | How sales performance moves by year and month (`DATETRUNC`, `FORMAT`) |
| **Cumulative** | Monthly sales with a running total, overall and restarting each year |
| **Performance** | Each product's yearly sales versus its own average and the previous year; the top product and category in each country |
| **Part-to-whole** | Which categories drive overall sales; each country's share of revenue |
| **Segmentation** | Products grouped into cost ranges; customers split into VIP, Regular and New by spending and account age |

## Repository Structure
```
bike-data-warehouse-and-analytics/
├── datasets/           
├── docs/
│   ├── data_architecture.png
│   ├── data_catalog.md
│   ├── data_flow.png
│   ├── data_integration.png
│   ├── data_model.png
├── scripts/
│   ├── init_database.sql
│   ├── bronze/                     
│   ├── silver/                     
│   ├── gold/                                           
│   └── analytics/
│       ├── eda/              
│       │   ├── 01_database_exploration.sql
│       │   ├── 02_dimension_exploration.sql
│       │   ├── 03_date_range_exploration.sql
│       │   └── 04_measures_exploration.sql
│       │   └── 05_magnitude_exploration.sql
│       ├── analysis/          
│       |   ├── 01_ranking_analysis.sql
│       |   ├── 02_change_over_time_analysis.sql
│       |   ├── 03_cumulative_analysis.sql
│       |   ├── 04_performance_analysis.sql
│       |   ├── 05_part_to_whole_analysis.sql
│       |   └── 06_data_segmentation_analysis.sql
│       └── reports/                                    
│           ├── report_customers.sql
│           └── report_products.sql
├── tests/                                              
│   ├── quality_checks_gold.sql
│   └── quality_checks_silver.png          
├── README.md
└── LICENSE
```

## Credits
Built by following **Data With Baraa** tutorial.

[![Built with Data With Baraa](https://img.shields.io/badge/Built_with-Data_With_Baraa-F5B301?style=for-the-badge)](https://github.com/DataWithBaraa/sql-data-warehouse-project)