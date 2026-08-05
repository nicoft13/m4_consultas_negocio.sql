Título: Extrayendo métricas clave con SQL

SELECT
    Month (fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY month (fecha_venta)
ORDER BY mes;

-- El mes 3 mostró un buen desempeño: aunque solo hubo 10 pedidos, el ticket promedio de $644 impulsó la facturación total a $6.444.--

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_generado
FROM ventas
GROUP BY id_producto
ORDER BY total_generado DESC;

--Productos como el 1 y el 3 generan la mayor parte de la facturación con pocas unidades. El producto 2, aunque es el más vendido, aporta muy poco dinero. Esto indica que los productos de alto precio son los que realmente sostienen los ingresos.

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY cantidad_pedidos DESC;

--Los clientes 1 y 5 destacan claramente: con solo dos compras cada uno generan $2.640 y $2.100 respectivamente. Son clientes de alto valor que conviene fidelizar porque su ticket promedio es muy superior al resto.

SELECT
    MONTH (fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    CASE
        WHEN SUM(cantidad * precio_unitario) > AVG (cantidad * precio_unitario)  THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparativa_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;

--El mes 3 se ubicó por encima del promedio mensual de facturación, alcanzando $6.444. Esto indica que fue un mes de buen desempeño comercial
