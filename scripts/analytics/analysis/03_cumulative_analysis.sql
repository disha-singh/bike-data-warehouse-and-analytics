/* 
=======================================================================================
Cumulative Analysis
---------------------------------------------------------------------------------------
Aggregate data progressively over time ; Aggregate [Cumulative measure] by [Date dimension]
---------------------------------------------------------------------------------------
Purpose
    - To calculate running totals or moving averages for key metrics.
    - To track performance over time cumulatively.
    - Useful for growth analysis or identifying long-terms terms.
=======================================================================================
*/

-- Calculate the total sales per month 
-- with the running total of sales over time
SELECT
order_date,
total_sales,
SUM(total_sales) OVER (ORDER BY YEAR(order_date)) AS running_total_sales
FROM (
	SELECT
	DATETRUNC(month, order_date) AS order_date,
	SUM(sales_amount) AS total_sales
	FROM gold.fact_sales
	WHERE order_date IS NOT NULL
	GROUP BY DATETRUNC(month, order_date)
)t
ORDER BY order_date

-- Calculate the total sales per month 
-- with the running total that restarts each year
SELECT
order_date,
total_sales,
SUM(total_sales) OVER (PARTITION BY YEAR(order_date) ORDER BY YEAR(order_date)) AS running_total_sales
FROM (
	SELECT
	DATETRUNC(month, order_date) AS order_date,
	SUM(sales_amount) AS total_sales
	FROM gold.fact_sales
	WHERE order_date IS NOT NULL
	GROUP BY DATETRUNC(month, order_date)
)t
ORDER BY order_date