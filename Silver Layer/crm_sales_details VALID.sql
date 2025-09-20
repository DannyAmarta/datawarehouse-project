--date formating 
SELECT 
NULLIF(sls_order_dt, 0) AS sls_order_dt
FROM bronze.crm_sales_details
--WHERE sls_order_dt <= 0
--WHERE LEN(sls_order_dt) != 8 OR sls_order_dt > 20500101 OR sls_order_dt < 19000101
--WHERE sls_order_dt <= 0

SELECT 
sls_ship_dt
FROM bronze.crm_sales_details
WHERE LEN(sls_ship_dt) != 8 
OR sls_ship_dt > 20500101 
OR sls_ship_dt < 19000101
OR sls_ship_dt <= 0

SELECT 
sls_due_dt
FROM bronze.crm_sales_details
WHERE LEN(sls_ship_dt) != 8 
OR sls_due_dt > 20500101 
OR sls_due_dt < 19000101
OR sls_due_dt <= 0

--date validation 

SELECT 
*
FROM bronze.crm_sales_details
WHERE sls_order_dt > sls_ship_dt OR sls_order_dt > sls_due_dt

SELECT 
*
FROM silver.crm_sales_details
WHERE sls_order_dt > sls_ship_dt OR sls_order_dt > sls_due_dt

-- sales  = quantity * price, the price must be absolute 
--RULES: IF SALES IS NEGATIVE ZERO OR NULL DERIVE WITH QTY & PRICE
-- IF PRICE IS ZERO OR NULL CALCULATE USING SALES & QTY
-- IF PRICE IS NEGATIVE, CONVERT TO POSITIVE
SELECT DISTINCT 
        sls_sales AS old_sls_sales
      ,sls_quantity
      ,sls_price AS old_sls_price
,CASE WHEN sls_sales IS NULL OR sls_sales <=0 OR sls_sales != sls_quantity * ABS(sls_price)
    THEN sls_quantity * ABS(sls_price)
    ELSE sls_sales
END AS sls_sales
,CASE WHEN sls_price IS NULL OR sls_price <= 0 
    THEN sls_sales/ NULLIF(sls_quantity, 0)
    ELSE sls_price
END AS sls_price 
FROM bronze.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price
OR sls_sales IS NULL OR sls_quantity IS NULL OR sls_price IS NULL
OR sls_sales <= 0 OR sls_quantity <= 0 OR sls_price <= 0
ORDER BY sls_sales, sls_quantity, sls_price


SELECT DISTINCT 
        sls_sales 
      ,sls_quantity
      ,sls_price 
FROM bronze.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price
OR sls_sales IS NULL OR sls_quantity IS NULL OR sls_price IS NULL
OR sls_sales <= 0 OR sls_quantity <= 0 OR sls_price <= 0
ORDER BY sls_sales, sls_quantity, sls_price

SELECT DISTINCT 
        sls_sales 
      ,sls_quantity
      ,sls_price 
FROM silver.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price
OR sls_sales IS NULL OR sls_quantity IS NULL OR sls_price IS NULL
OR sls_sales <= 0 OR sls_quantity <= 0 OR sls_price <= 0
ORDER BY sls_sales, sls_quantity, sls_price


SELECT * FROM silver.crm_sales_details