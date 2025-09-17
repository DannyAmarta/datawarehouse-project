--SELECT * FROM gold.dim_customers
CREATE VIEW gold.dim_customers AS 
SELECT 
ROW_NUMBER() OVER(ORDER BY ci.cst_id) AS customer_key,
ci.cst_id AS customer_id,
ci.cst_key AS customer_number,
ci.cst_firstname AS first_name,
ci.cst_lastname AS last_name,
la.cntry AS country,
CASE WHEN COALESCE(cst_gndr, 'N/A') != 'N/A' THEN ci.cst_gndr 
	ELSE COALESCE(gen, 'N/A')
END AS gender,
ca.bdate AS birthdate,
ci.cst_marital_status AS marital_status,
ci.cst_create_date create_date
FROM silver.crm_cust_info ci
LEFT JOIN silver.erp_cust_az12 ca
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 la
ON ci.cst_key = la.cid


--No Duplicate
/*
SELECT COUNT(*), cst_key
FROM(
SELECT 
ci.cst_id,
ci.cst_key,
ci.cst_firstname,
ci.cst_lastname,
ci.cst_marital_status,
ci.cst_gndr,
ci.cst_create_date,
ca.bdate,
ca.gen,
la.cntry
FROM silver.crm_cust_info ci
LEFT JOIN silver.erp_cust_az12 ca
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 la
ON ci.cst_key = la.cid
)t 
GROUP BY cst_key
HAVING COUNT(*) > 1
*/

--gen and gndr
/*SELECT 
ci.cst_gndr,
ca.gen,
CASE WHEN cst_gndr != 'N/A' THEN ci.cst_gndr 
	WHEN gen != 'N/A' THEN ca.gen
	ELSE 'N/A'
END  new_gender
FROM silver.crm_cust_info ci
LEFT JOIN silver.erp_cust_az12 ca
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 la
ON ci.cst_key = la.cid
WHERE ci.cst_gndr != ca.gen*/

--check distinct value
--SELECT DISTINCT 
/*CASE WHEN COALESCE(cst_gndr, 'N/A') != 'N/A' THEN ci.cst_gndr 
	ELSE COALESCE(gen, 'N/A')
END new_gender,
FROM silver.crm_cust_info ci
LEFT JOIN silver.erp_cust_az12 ca
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 la
ON ci.cst_key = la.cid*/


--SELECT *
--FROM silver.erp_cust_az12
--SELECT *
--FROM silver.erp_loc_a101