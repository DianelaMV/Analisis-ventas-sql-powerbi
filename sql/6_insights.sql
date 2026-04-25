USE ventas_db
select * from ventas_limpias

--venta por region top 1 --

SELECT * 
FROM (
    SELECT 
        REGION,
        PRODUCT_NAME,
        SUM(sales) as ventas,
        ROW_NUMBER() OVER(
           PARTITION BY REGION
           ORDER BY SUM(sales) DESC
           ) AS ranking
    FROM ventas_limpias
GROUP BY REGION,PRODUCT_NAME
) t
WHERE ranking = 1;

--REGION MAS RENTABLE
SELECT 
   REGION,
   SUM(profit) as ganancia
FROM ventas_limpias
GROUP BY REGION
ORDER BY ganancia DESC;
  
--PRODUCTOS QUE SE VENDEN PERO GANAN POCO
SELECT
    PRODUCT_NAME,
    SUM(sales) AS ventas,
    SUM(profit) AS ganancia,
    SUM(profit) * 1.0 / SUM(sales) AS margen
FROM ventas_limpias
GROUP BY PRODUCT_NAME
HAVING 
    SUM(sales) > 10000   -- venden mucho
    AND SUM(profit) * 1.0 / SUM(sales) < 0.1   -- ganan poco
ORDER BY ventas DESC;

------descuento vs ganancia --A partir de cierto nivel de descuento (~30%), la empresa comienza a generar pérdidas
SELECT 
    discount,
    SUM(profit) AS ganancia
FROM ventas_limpias
GROUP BY discount
ORDER BY discount;

--categorías más rentables
SELECT 
    category,
    SUM(profit) AS ganancia
FROM ventas_limpias
GROUP BY category
ORDER BY ganancia DESC;

--categoría que gana más en cada región

SELECT 
    REGION,
    CATEGORY,
    SUM(profit) AS ganancia
FROM ventas_limpias
GROUP BY REGION,CATEGORY
ORDER BY  REGION, ganancia DESC;





