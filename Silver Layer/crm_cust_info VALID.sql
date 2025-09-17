--Check for null or duplicate in primary key, no result is true 
SELECT
cst_id,
COUNT(*)
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1
-- Check for unwanted spaces, no result is true 
SELECT cst_firstname
FROM bronze.crm_cust_info
WHERE cst_firstname != TRIM(cst_firstname)

--Data Standarization and  Consistency
SELECT DISTINCT cst_marital_status
FROM silver.crm_cust_info

select *
from bronze.crm_cust_info
select *
from silver.crm_cust_info