/* 
==========================================================================
Data Segmentation Analysis
--------------------------------------------------------------------------
[Measure] by [Measure]
--------------------------------------------------------------------------
Purpose
    - To find the proportion of each part relative to the whole.
    - To see which categories contribute most to overall sales.
==========================================================================
*/

-- Segment products into cost ranges and count how many products fall into each segment
WITH product_segment AS (
	SELECT
	product_key,
	product_name,
	product_cost,
	CASE
		WHEN product_cost < 100 THEN ' Below 100'
		WHEN product_cost BETWEEN 100 AND 500 THEN '100-500'
		WHEN product_cost BETWEEN 500 AND 1000 THEN '500-1000'
		ELSE 'Above 1000'
	END cost_range
	FROM gold.dim_products
)
SELECT 
cost_range,
COUNT(product_key) AS total_products
FROM product_segment
GROUP BY cost_range
ORDER BY total_products DESC

/* Group customers into three segments based on their spending behaviour:
	- VIP: Customers with atleast 12 months of history and spending more than 5000
	- Regular: Customer with atleast 12 months of history but spending 5000 or less.
	- New: Customers with a account less than 12 months old.
And find the total number of customers by each group.

1. JOIN(customer, sales) -> 2.SUM(sales) DATEDIFF() GROUP BY(customer) --> Segment -> COUNT(customer for each Segment)
*/
WITH customer_spending AS (
	SELECT
	c.customer_key,
	SUM(f.sales_amount) AS total_spending,
	MIN(order_date) first_order, MAX(order_date) last_order,
	DATEDIFF(month, MIN(order_date), MAX(order_date)) AS lifespan
	FROM gold.dim_customers c
	LEFT JOIN gold.fact_sales f
	ON c.customer_key = f.customer_key
	GROUP BY c.customer_key
)
SELECT
customer_segment,
COUNT(customer_key) AS total_customer
FROM (
	SELECT
	customer_key,
	CASE 
		WHEN lifespan >= 12 AND total_spending > 5000 THEN 'VIP'
		WHEN lifespan > 12 AND total_spending < 5000 THEN 'Regular'
		ELSE 'New'
	END customer_segment
	FROM customer_spending
)t
GROUP BY customer_segment
ORDER BY total_customer DESC

-- RFM scores: Recency, Frequency and Monetary value per customer
-- Recency(R): Days since last order    -   DATEDIFF
-- Frequency(F): Number of orders       -   COUNT
-- Monetary: Total spend                -   SUM
-- RFM scores: Recency, Frequency and Monetary value per customer
-- Recency(R): Days since last order    -   DATEDIFF
-- Frequency(F): Number of orders       -   COUNT
-- Monetary: Total spend                -   SUM
WITH customer_metrics AS (
    SELECT
    c. customer_key,
    c.first_name, 
    c.last_name,
    MAX(f.order_date) AS last_order,
    COUNT(DISTINCT f.order_number) AS frequency,
    SUM(f.sales_amount) AS monetary
    FROM gold.fact_sales f
    LEFT JOIN gold.dim_customers c
    ON f.customer_key = c.customer_key
    GROUP BY c.customer_key, c.first_name, c.last_name
),
rfm_base AS (
    SELECT
    *,
    DATEDIFF(day, last_order, 
        (SELECT MAX(order_date) FROM gold.fact_sales)) AS recency_days
        FROM customer_metrics
),
rfm_scores AS (
    SELECT
    *,
    NTILE(5) OVER(ORDER BY recency_days DESC) AS r_score,
    NTILE(5) OVER(ORDER BY frequency ASC) AS f_score,
    NTILE(5) OVER(ORDER BY monetary ASC) AS m_score
    FROM rfm_base
)
SELECT 
customer_key,
first_name,
last_name,
recency_days,
frequency,
monetary,
r_score, 
f_score,
m_score,
CASE 
    WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4 THEN 'Champions'
    WHEN r_score >= 3 AND f_score >= 3 THEN 'Loyal'
    WHEN r_score >= 4 AND f_score <= 2 THEN 'New'
    WHEN r_score <= 2 AND f_score >= 3 THEN 'At Risk'
    WHEN r_score <= 2 AND f_score <= 2 THEN 'Lost'
    ELSE 'Needs Attention'
END AS segment
FROM rfm_scores
ORDER BY monetary DESC