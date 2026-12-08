/* 
==========================================================================
Quality Checks
==========================================================================
Script Purpose
    This script performs quality checks for data consistency, accuracy and standardization
    for Silver layer. It includes checks for:
    -	Null and duplication primary keys.
    -	Unwanted spaces in string fields.
    -	Data standardization and consistency.
    -	Invalid date ranges and orders.
    -	Data consistency between related fields.

Usage Notes:
    -	Run checks after loading data into Silver layer.
    -	Resolve any discrepancies found during checks.
==========================================================================
*/

-- ====================================================================
-- Checking 'silver.crm_cust_info'
-- ====================================================================
-- Check for NULLs or Duplicates in Primary Key
-- Expectation: No Results
SELECT 
cst_id, 
COUNT(*)
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1 or cst_id is NULL;

-- Check for unwanted spaces
-- Expectation: No Results
SELECT 
cst_key,
cst_firstname
cst_lastname
FROM silver.crm_cust_info
WHERE cst_key != TRIM(cst_key) 
OR cst_firstname != TRIM(cst_firstname)
OR cst_lastname != TRIM(cst_lastname);

-- Data Standardization & Consistency
SELECT DISTINCT 
cst_gndr,
cst_marital_status
FROM silver.crm_cust_info;

-- ====================================================================
-- Checking 'silver.crm_prd_info'
-- ====================================================================
-- Check for NULLs or Duplicates in Primary Key
-- Expectation: No Results
SELECT 
prd_id,
COUNT(*)
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 or prd_id IS NULL;

-- Check for unwanted spaces
-- Expectation: No Results
SELECT cst_firstname
FROM silver.crm_cust_info
WHERE cst_firstname != TRIM(cst_firstname)

-- Data Standardization & Consistency
SELECT DISTINCT prd_line
FROM silver.crm_prd_info

-- Check for NULLs or negative values in cost
-- Expectation: No results
SELECT
prd_cost
FROM silver.crm_prd_info
WHERE prd_cost < 0 or prd_cost IS NULL;

-- Check for invalid date orders (start date > end date)
-- Expectation: No results
SELECT *
FROM silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt

-- ====================================================================
-- Checking 'silver.crm_sales_details'
-- ====================================================================
-- Invalid date orders (order date > shipping/due dates)
-- Expectation: No results
SELECT *
FROM silver.crm_sales_details
WHERE sls_order_dt > sls_ship_dt
OR sls_order_dt > sls_due_dt

-- Check data consistency: sales = quantity * price
-- Expectation: No results
SELECT DISTINCT
sls_sales, 
sls_quantity, 
sls_sales
FROM silver.crm_sales_details 
WHERE sls_sales != sls_quantity * sls_price
OR sls_sales IS NULL OR sls_sales IS NULL OR sls_price IS NULL
OR sls_sales <= 0 OR sls_sales <= 0 OR sls_price <=0

-- ====================================================================
-- Checking 'silver.erp_cust_az12'
-- ====================================================================
-- Check for out-of-range-dates
-- Expectation: Birthdates between 1924-01-01 AND today
SELECT
DISTINCT bdate
FROM silver.erp_cust_az12
WHERE bdate < '1924-01-01' 
OR bdate > GETDATE();

-- Data standardization & consistency
SELECT
DISTINCT gen
FROM silver.erp_cust_az12;

-- ====================================================================
-- Checking 'silver.erp_loc_a101'
-- ====================================================================
SELECT
DISTINCT cntry
FROM silver.erp_loc_a101
ORDER BY cntry;

-- ====================================================================
-- Checking 'silver.erp_px_cat_g1v2'
-- ====================================================================
SELECT
*
FROM silver.erp_px_cat_g1v2
WHERE cat != TRIM(cat)
OR subcat != TRIM(subcat)
OR maintenance != TRIM(maintenance);

-- Data standardization & consistency
SELECT
DISTINCT maintenance
FROM silver.erp_px_cat_g1v2