/* 
==========================================================================
Measures Exploration
--------------------------------------------------------------------------
Purpose
    - To calculate aggregated metrics (total, averages etc).
    - To identify overall trends and spot anomalies.
==========================================================================
*/

-- Find TOTAL Sales
SELECT 
SUM(sales_amount) AS total_sales 
FROM gold.fact_sales

-- Find how many items are sold
SELECT 
SUM(quantity)
FROM gold.fact_sales

-- Find the avg selling price
SELECT 
AVG(price) AS avg_price 
FROM gold.fact_sales

-- Find the total number of Orders
SELECT 
COUNT(order_number) AS total_orders
FROM gold.fact_sales

SELECT 
COUNT(DISTINCT order_number) total_orders
FROM gold.fact_sales

-- Find the total number of products
SELECT 
COUNT(DISTINCT product_key) AS total_products
FROM gold.dim_products

-- Find the total number of customers
SELECT 
COUNT(DISTINCT customer_key) 
FROM gold.dim_customers

-- Find the total number of customer that have placed order
SELECT 
COUNT(DISTINCT customer_key) 
FROM gold.fact_sales

-- Find if all customers have placed order
SELECT
c.customer_key,
c.first_name,
c.last_name
FROM gold.dim_customers c
LEFT JOIN gold.fact_sales f
ON c.customer_key = f.customer_key
WHERE f.customer_key IS NULL

-- Generate a Report that shows all key metrics of business
SELECT 'Total Sales' AS measure_name, SUM(sales_amount) AS measure_value FROM gold.fact_sales
UNION ALL
SELECT 'Total Quantity', SUM(quantity) FROM gold.fact_sales
UNION ALL
SELECT 'Average Price', AVG(price) FROM gold.fact_sales
UNION ALL
SELECT 'Total Num. Orders', COUNT(DISTINCT order_number) FROM gold.fact_sales
UNION ALL
SELECT 'Total Num. Products', COUNT(DISTINCT product_key) FROM gold.dim_products
UNION ALL
SELECT 'Total Num. Customers', COUNT(DISTINCT customer_key) FROM gold.dim_customers