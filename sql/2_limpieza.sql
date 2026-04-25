USE ventas_db


CREATE VIEW ventas_limpias AS 
SELECT 
    ORDER_ID,
    TRY_CAST(ORDER_DATE AS DATE) AS FECHA,
    CITY,
    REGION,
    LOWER(CATEGORY) AS category,
    LOWER(SUB_CATEGORY) AS sub_category,
    PRODUCT_NAME,

    TRY_CAST(SALES AS FLOAT) AS sales,
    TRY_CAST(QUANTITY AS INT) AS quantity,
    TRY_CAST(PROFIT AS FLOAT) AS profit,
    TRY_CAST(DISCOUNT AS FLOAT) AS discount

FROM venta
WHERE
    TRY_CAST(SALES AS FLOAT) IS NOT NULL
    AND TRY_CAST(QUANTITY AS INT)IS NOT NULL
    AND TRY_CAST(PROFIT AS FLOAT) IS NOT NULL
    AND TRY_CAST(DISCOUNT AS FLOAT) IS NOT NULL
    AND TRY_CAST(ORDER_DATE AS DATE) IS NOT NULL;

    select* from ventas_limpias

    sp_helptext 'ventas_limpias';
    drop view ventas_limpias;