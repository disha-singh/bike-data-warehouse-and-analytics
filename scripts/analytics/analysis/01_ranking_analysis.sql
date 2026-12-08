/* 
==========================================================================
Ranking Analysis
--------------------------------------------------------------------------
Purpose
    - To rank items based on performance.
    - Identify top performers or laggards.
==========================================================================
*/

-- Which 5 products generate the highest revenue?
SELECT TOP 5
p.product_key,
p.product_id,
p.product_name,
SUM(f.sales_amount) as total_revenue
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
ON f.product_key = p.product_key
GROUP BY p.product_key, p.product_id,p.product_name
ORDER BY total_revenue DESC

-- What are the 5 worst-performing products in terms of sales?
SELECT TOP 5
p.product_key,
p.product_id,
p.product_name,
SUM(f.sales_amount) as total_revenue
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
ON f.product_key = p.product_key
GROUP BY p.product_key, p.product_id,p.product_name
ORDER BY total_revenue ASC

-- Top 3 customer per country
-- 1. Join -> 2. Aggregate per customer -> 3. RANK BY country -> 4. Filter top 3 customers
WITH customer_spend AS (
    SELECT
    c.customer_key,
    c.first_name,
    c.last_name,
    c.country,
    SUM(f.sales_amount) AS total_spend
    FROM gold.fact_sales f
    LEFT JOIN gold.dim_customers c
    ON f.customer_key = c.customer_key
    GROUP BY c.customer_key, c.first_name, c.last_name, c.country
),
ranked AS (
    SELECT
    *, 
    ROW_NUMBER() OVER (PARTITION BY country ORDER BY total_spend DESC) as rank_customers
    FROM customer_spend
)
SELECT
customer_key,
first_name,
last_name,
country,
total_spend,
rank_customers
FROM ranked
WHERE rank_customers <= 3
ORDER BY country, rank_customers