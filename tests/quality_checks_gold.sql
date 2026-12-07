/* 
==========================================================================
Quality Checks
==========================================================================
Script Purpose
    This script performs quality checks for data integrity, consistency and accuracy
    for Gold layer. It includes checks for:
    - Uniqueness of surrogate keys in dimension tables.
    - Referential integrity between fact and dimesnion tables.
    - Validation of relationships in the data model for analytical purposes.

Usage Notes:
    -	Run checks after loading data into Gold layer.
    -	Resolve any discrepancies found during checks.
==========================================================================
*/

-- ====================================================================
-- Checking 'gold.dim_customers'
-- ====================================================================
-- Check for Uniqueness of customer keys in gold.dim_customers
-- Expectation: No Results
SELECT 
customer_key,
COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1

-- ====================================================================
-- Checking 'gold.dim_products'
-- ====================================================================
-- Check for Uniqueness of customer keys in gold.dim_products
-- Expectation: No Results
SELECT 
product_key,
COUNT(*) AS duplicate_count
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1

-- ====================================================================
-- Checking 'gold.fact_sales'
-- ====================================================================
-- Check data model connectivity between fact and dimensions
SELECT 
*
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON f.customer_key = c.customer_key
LEFT JOIN gold.dim_products p
ON f.product_key = p.product_key
WHERE p.product_key IS NULL OR c.customer_key IS NULL