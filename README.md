# Bike Sales Data Warehouse
Data warehouse in SQL Server that combines ERP and CRM sales data into a model ready for reporting.

## Objective
Consolidate data from two source systems: **CRM** and **ERP** as CSV files, fix data quality issues and make it easy to query for analysis.

## Architecture
**Medallion Architecture:** The warehouse follows the Medallion Archiecture. The goal is to incrementally improve the structure and quality of each data layer (Bronze → Silver → Gold).

![Data architecture diagram](docs/data_architecture.png)

## Data Sources
CSV files from two systems: CRM and ERP.

## Tools
SQL Server, SQL Server Management Studio

## Repository Structure
```
datasets/       source CSV files
docs/           diagrams and data catalog
scripts/        bronze, silver and gold SQL scripts
tests/          data quality checks
```

## Next Steps
[WIP] Exploratory and advanced data analysis.

## Credits
Built by following **Data With Baraa's tutorial**.

[![Built with Data With Baraa](https://img.shields.io/badge/Built_with-Data_With_Baraa-F5B301?style=for-the-badge)](https://github.com/DataWithBaraa/sql-data-warehouse-project)