--SELECT * FROM gold.dim_products
CREATE VIEW gold.dim_products AS
SELECT
ROW_NUMBER() OVER (ORDER BY pri.prd_start_dt, pri.prd_key) AS product_key,
pri.prd_id AS product_id,
pri.prd_key AS product_number,
pri.prd_nm AS product_name,
pri.cat_id AS category_id,
px.cat AS category,
px.subcat AS subcategory,
pri.prd_cost AS cost,
pri.prd_line AS product_line,
px.maintenance AS maintenance, 
pri.prd_start_dt AS start_date
FROM silver.crm_prd_info pri
LEFT JOIN silver.erp_px_cat_g1v2 px
ON pri.cat_id = px.id
WHERE prd_end_dt IS NULL -- FILTER ONLY NEW DATE 



--duplicate pk check
/*
SELECT COUNT(*), prd_id
FROM(
SELECT
pri.prd_id,
pri.cat_id,
pri.prd_key,
pri.prd_nm,
pri.prd_cost,
pri.prd_line,
pri.prd_start_dt,
pri.prd_end_dt,
px.cat,
px.subcat,
px.maintenance
FROM silver.crm_prd_info pri
LEFT JOIN silver.erp_px_cat_g1v2 px
ON pri.cat_id = px.id
)t
GROUP BY prd_id
HAVING COUNT(*) > 1
*/

/*
SELECT * 
FROM silver.crm_prd_info
SELECT * 
FROM silver.erp_px_cat_g1v2
*/
