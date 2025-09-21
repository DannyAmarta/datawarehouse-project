INSERT INTO silver.erp_loc_a101(cid, cntry)
SELECT 
REPLACE(cid, '-', '') cid
,CASE WHEN TRIM(cntry) = 'DE' THEN 'Germany'
	WHEN TRIM(cntry) IN ('US', 'USA') THEN 'United State'
	WHEN TRIM(cntry) = '' OR cntry IS NULL THEN 'N/A'
	ELSE TRIM(cntry)
END cntry
FROM bronze.erp_loc_a101

--WHERE REPLACE(cid, '-', '') NOT IN 
--(SELECT cst_key FROM silver.crm_cust_info)
SELECT *
FROM silver.erp_loc_a101