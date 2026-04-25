SELECT
   SUM(sales) AS total_ventas,
   SUM(quantity) AS total_unidades,
   SUM(profit) AS ganancia_total,
   AVG(discount) AS descuento_promedio
FROM ventas_limpias;

/*VOLUMEN DE PEDIDOS*/
SELECT
 COUNT(DISTINCT ORDER_ID) AS total_ordenes
FROM ventas_limpias;

/* cuánto gasta  en promedio un cliente por orden*/
SELECT
   SUM(sales) / COUNT(DISTINCT ORDER_ID) AS ticket_promedio
FROM ventas_limpias;
