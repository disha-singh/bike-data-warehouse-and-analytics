/* 
==========================================================================
Dimension Exploration
--------------------------------------------------------------------------
Purpose
    - To explore structure of dimension tables.
==========================================================================
*/

-- Explore all countries customers come from
SELECT DISTINCT country
FROM gold.dim_customers

-- Explore all categories of products
SELECT 
DISTINCT category, 
subcategory, 
product_name
FROM gold.dim_products
ORDER BY 1,2,3