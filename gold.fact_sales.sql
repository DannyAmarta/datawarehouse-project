--SELECT * FROM gold.fact_sales
CREATE VIEW gold.fact_sales AS
SELECT 
sd.sls_ord_num AS order_number,
pr.product_key,
cu.customer_key,
sd.sls_order_dt AS order_date,
sd.sls_ship_dt AS shipping_date,
sd.sls_due_dt AS due_date,
sd.sls_sales AS sales_amount,
sd.sls_quantity AS quantity,
sd.sls_price AS price
FROM silver.crm_sales_details sd
LEFT JOIN gold.dim_products pr
ON sls_prd_key = pr.product_number
LEFT JOIN gold.dim_customers cu
ON sls_cust_id = cu.customer_id

--test compatible left join no null is true/ good
SELECT *
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON c.customer_key = f.customer_key
--WHERE c.customer_key IS NULL
LEFT JOIN gold.dim_products p
ON p.product_key = f.product_key
WHERE p.product_key IS NULL

/*
SELECT *
FROM gold.dim_customers

SELECT *
FROM gold.dim_products

SELECT *
FROM silver.crm_sales_details
*/
