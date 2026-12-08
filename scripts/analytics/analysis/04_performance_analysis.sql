/* 
==========================================================================
Performance Analysis
--------------------------------------------------------------------------
Compare current to target : Current[Measure] - Target[Measure]
--------------------------------------------------------------------------
Purpose
	- To measure performance of products, customers, or regions over time.
	- For benchmarking and identifying high-performing entities.
	- Track yearly trends and growth.
==========================================================================
*/

-- Analyze the yearly performace of products by comparing their sales
-- to both the avergae sales performance of the product and the previous year's sales */
-- 1. Join -> 2. SUM sales, GROUP BY product NAME and order YEAR : Current Sales-> 3. AVG(Current Sales) Partition by product NAME
WITH yearly_product_sales AS (
	SELECT
	YEAR(f.order_date) AS order_year,
	p.product_name,
	SUM(f.sales_amount) AS current_sales
	FROM gold.fact_sales f
	LEFT JOIN gold.dim_products p
	ON f.product_key = p.product_key
	WHERE order_date is NOT NULL
	GROUP BY YEAR(f.order_date), p.product_name
),
with_avg AS (
	SELECT
	*,
	AVG(current_sales) OVER (PARTITION BY product_name) AS avg_sales,
	current_sales - AVG(current_sales) OVER (PARTITION BY product_name) AS diff_avg
	FROM yearly_product_sales
),
-- Year-Over-Year Analysis
with_previous AS (
	SELECT
	*,
	LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year ASC) AS previous_year_sales,
	current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year ASC) AS diff_previous_year
	FROM with_avg
)
SELECT
order_year,
product_name,
current_sales,
avg_sales,
diff_avg,
CASE 
	WHEN diff_avg < 0 THEN 'Below Average'
	WHEN diff_avg > 0 THEN 'Above Average'
	ELSE 'Average'
END avg_change,
previous_year_sales,
diff_previous_year,
CASE
	WHEN diff_previous_year > 0 THEN 'Increase'
	WHEN diff_previous_year < 0 THEN 'Decrease'
	ELSE 'No change'
END py_change
FROM with_previous
ORDER BY product_name, order_year

-- Which product & category generate the most revenue for each country?
-- Restated query (For each X, the top Y): For each country, which product (and its category) has
-- the highest total revenue?
-- 1. Join -> 2. Aggregate -> 3. Rank -> 4. Filter
WITH product_sales AS
(
    SELECT
        c.country,
        p.category,
        p.product_name,
        SUM(f.sales_amount) total_sales
    FROM gold.fact_sales f
    LEFT JOIN gold.dim_products  p ON f.product_key  = p.product_key
    LEFT JOIN gold.dim_customers c ON f.customer_key = c.customer_key
    GROUP BY c.country, p.category, p.product_name
),
ranked AS (
    SELECT *, RANK() OVER(PARTITION BY country ORDER BY total_sales DESC) as rnk
    FROM product_sales
)
SELECT 
country, 
category, 
product_name, 
total_sales
FROM ranked
where rnk = 1
ORDER BY total_sales DESC

-- Products never sold 
SELECT
p.product_key,
p.product_name,
p.category,
p.subcategory
FROM gold.dim_products p
LEFT JOIN gold.fact_sales f
ON f.product_key = p.product_key
WHERE f.product_key is NULL