/* 
==========================================================================
Part-to-Whole Analysis
--------------------------------------------------------------------------
Purpose
    - To find the proportion of each part relative to the whole.
    - To see which categories contribute most to overall sales.
==========================================================================
*/

-- Which categories contribute the most to overall sales?
WITH category_sales AS(
	SELECT
	p.category,
	SUM(f.sales_amount) as total_sales
	FROM gold.fact_sales f
	LEFT JOIN gold.dim_products p
	ON f.product_key = p.product_key
	GROUP BY p.category
)
SELECT
*,
SUM(total_sales) OVER () AS overall_sales,
CONCAT(ROUND((CAST (total_sales AS FLOAT) / SUM(total_sales) OVER ()) * 100, 2), '%') AS percentage_of_total
FROM category_sales
ORDER BY total_sales DESC

-- Each country's percentage of revenue.
-- 1. JOIN(sales, customer) -> 2. SUM(sales) GROUP BY(country) -> 3. Percentage
WITH sales_per_country AS (
	SELECT
	c.country,
	SUM(f.sales_amount) AS sales_country
	FROM gold.fact_sales f
	LEFT JOIN gold.dim_customers c
	ON f.customer_key = c.customer_key
	GROUP BY c.country
)
SELECT
country,
CONCAT(ROUND((CAST(sales_country AS FLOAT) / SUM(sales_country) OVER()) * 100, 2), '%') AS percentage_sales
FROM sales_per_country
ORDER BY percentage_sales DESC