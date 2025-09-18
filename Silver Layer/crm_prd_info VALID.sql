
--PRD INFO QUERY CHECKING 
SELECT prd_key
FROM bronze.crm_prd_info
WHERE prd_key != TRIM(prd_key)

SELECT prd_cost
FROM bronze.crm_prd_info
WHERE prd_cost IS NULL
-- NULL IF 0
SELECT prd_cost
FROM silver.crm_prd_info
WHERE prd_cost IS NULL

SELECT DISTINCT prd_line 
FROM bronze.crm_prd_info
--RENAME DOANG
SELECT DISTINCT prd_line 
FROM silver.crm_prd_info

--broken date 
SELECT *
FROM bronze.crm_prd_info
WHERE prd_end_dt < prd_start_dt

SELECT *
FROM silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt

SELECT *
FROM bronze.crm_prd_info

SELECT *
FROM silver.crm_prd_info
