
/* REGIÓN MÁS VENDIDA*/
SELECT 
     REGION,
     SUM(sales) AS ventas
FROM ventas_limpias
GROUP BY REGION
ORDER BY ventas DESC;

/* QUE TIPOS DE PRODUCTOS DOMINAN*/

SELECT 
     category,
     SUM(sales) AS ventas
FROM ventas_limpias
GROUP BY CATEGORY
ORDER BY ventas DESC

SELECT
    sub_category,
   SUM(sales) AS ventas
FROM ventas_limpias
GROUP BY sub_category
ORDER BY ventas DESC;

/*PRODUCTOS MÁS VENDIDOS*/
SELECT
  PRODUCT_NAME,
  SUM(sales) AS ventas
FROM ventas_limpias
GROUP BY PRODUCT_NAME
ORDER BY ventas DESC;

/* RENTABILIDAD - AGRUPANDO GANANCIAS POR CATEGORÍA*/
SELECT 
     category,
     SUM(profit) AS ganancia
FROM ventas_limpias
GROUP BY category
ORDER BY ganancia DESC;

/*análisis por region y categoría */
SELECT 
    REGION,
    category,
    SUM(sales) AS ventas
FROM ventas_limpias
GROUP BY REGION, category
ORDER BY REGION, ventas DESC;







SELECT * FROM venta