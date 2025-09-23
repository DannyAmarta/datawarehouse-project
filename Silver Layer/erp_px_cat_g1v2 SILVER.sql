INSERT INTO silver.erp_px_cat_g1v2(id, cat, subcat, maintenance)
SELECT 
id,
cat,
subcat,
maintenance
FROM bronze.erp_px_cat_g1v2

--?? WHY NO CHECK THIS
--WHERE id NOT IN 
--(SELECT cat_id FROM silver.crm_prd_info) 


--SELECT *
--FROM bronze.erp_px_cat_g1v2
--WHERE cat != TRIM(cat) OR subcat != TRIM(subcat) OR maintenance != TRIM(maintenance)

--SELECT DISTINCT cat_id
--FROM silver.crm_prd_info
