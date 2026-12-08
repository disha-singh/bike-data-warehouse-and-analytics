/* 
==========================================================================
Date Range Exploration
--------------------------------------------------------------------------
Purpose
    - To determine temporal boundaries of key data points.
    - To understand range of historical data.
==========================================================================
*/
-- Find the date of first and last order
SELECT MIN(order_date) first_order_date, 
MAX(order_date) last_order_date,
DATEDIFF(month, MIN(order_date), MAX(order_date)) AS order_range_years
FROM gold.fact_sales

-- Find youngest and oldest customers
SELECT MIN(birthdate) AS oldest_birthdate,
DATEDIFF(year, MIN(birthdate), GETDATE()) AS oldest_age,
MAX(birthdate) AS youngest_birthdate,
DATEDIFF(year, MAX(birthdate), GETDATE()) AS youngest_age
FROM gold.dim_customers