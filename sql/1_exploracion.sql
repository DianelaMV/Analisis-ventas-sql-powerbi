

 USE ventas_db;
 GO


SELECT TOP 10 * FROM VENTA;

SELECT COUNT(*) AS TOTAL_FILAS
FROM VENTA

SELECT 
    COUNT(*) AS total_filas,

    COUNT(TRY_CAST(SALES AS FLOAT)) AS sales_validos,
    COUNT(TRY_CAST(QUANTITY AS INT)) AS quantity_validos,
    COUNT(TRY_CAST(PROFIT AS FLOAT)) AS profit_validos,
    COUNT(TRY_CAST(DISCOUNT AS FLOAT)) AS discount_validos,
    COUNT(TRY_CAST(ORDER_DATE AS DATE)) AS fechas_validas

FROM venta;


/*intenta convertir, y si falla devuelve null*/

SELECT *
FROM venta
WHERE 
    TRY_CAST(SALES AS FLOAT) IS NULL
    OR TRY_CAST(QUANTITY AS INT) IS NULL
    OR TRY_CAST(PROFIT AS FLOAT) IS NULL
    OR TRY_CAST(DISCOUNT AS FLOAT) IS NULL
    OR TRY_CAST(ORDER_DATE AS DATE) IS NULL;


SELECT DISTINCT CATEGORY FROM venta;
SELECT DISTINCT REGION FROM venta;
SELECT DISTINCT SHIP_MODE FROM venta;

SELECT 
    ORDER_ID,PRODUCT_NAME,
    COUNT(*) AS repeticiones
FROM venta
GROUP BY ORDER_ID, Product_Name
HAVING COUNT(*) > 1;

select * from venta where Order_ID= 'CA-2017-118017'

