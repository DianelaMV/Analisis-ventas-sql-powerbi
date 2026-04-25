
/* VENTAS POR AÑO*/

SELECT 
    YEAR(fecha) AS año,
    SUM(sales) AS ventas
FROM ventas_limpias
GROUP BY YEAR(fecha)
ORDER BY  año;

select * from  ventas_limpias
use ventas_db

/* VENTAS POR mes*/
SELECT
    YEAR(fecha) AS año,
    MONTH(fecha) AS mes,
    SUM(sales) AS ventas
FROM ventas_limpias
GROUP BY YEAR(fecha), MONTH(fecha)
ORDER BY año,mes;

/* ganancias en el tiempo*/
SELECT 
    YEAR(fecha) AS año,
    MONTH(fecha) AS mes,
    SUM(profit) AS ganancia
FROM ventas_limpias
GROUP BY YEAR(fecha), MONTH(fecha)
ORDER BY año, mes;

/* crecimiento de ventas*/
with ventas_por_año as (
  select 
       YEAR(fecha) as año,
       sum(sales) as ventas
 from ventas_limpias
 group by year(fecha)
)
select 
   año,
   ventas,
   lag(ventas) over (order by año) as ventas_previas,
   ventas - lag(ventas) over (order by año) as crecimiento
from  ventas_por_año;