/* 
==========================================================================
Data Base Exploration
--------------------------------------------------------------------------
Purpose
    - Explore the structure of databases.
==========================================================================
*/

-- List of all tables in the database
SELECT
TABLE_CATALOG,
TABLE_SCHEMA,
TABLE_NAME,
TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES

-- All columns for a specific table (dim.customer)
SELECT *
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'dim_customers'