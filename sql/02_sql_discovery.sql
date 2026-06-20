-- ============================================================
-- RETO INTEGRADOR UNIDAD 1 | TechVentas S.A.S.
-- SQL Discovery: 6 queries de exploracion de datos
-- Base de datos: techventas.db (SQLite)
-- ============================================================

-- Q1: productos unicos disponibles en el catalogo
SELECT DISTINCT producto AS nombre_producto
FROM ventas
WHERE producto IS NOT NULL AND producto != ''
ORDER BY nombre_producto;

-- Q2: pedidos del primer trimestre (enero-marzo 2024) con cantidad mayor a 5
SELECT order_id, fecha, cliente_id, producto, cantidad, precio_unitario, vendedor
FROM ventas
WHERE fecha BETWEEN '2024-01-01' AND '2024-03-31'
  AND cantidad > 5
ORDER BY fecha;

-- Q3: vendedores con ingreso bruto total mayor a $10,000
-- solo se consideran cantidades positivas para excluir el error del dataset
SELECT 
    vendedor,
    ROUND(SUM(cantidad * precio_unitario), 2) AS ingreso_bruto_total
FROM ventas
WHERE cantidad > 0
GROUP BY vendedor
HAVING SUM(cantidad * precio_unitario) > 10000
ORDER BY ingreso_bruto_total DESC;

-- Q4: por categoria: total pedidos, unidades vendidas y precio promedio
SELECT 
    categoria,
    COUNT(order_id)                    AS total_pedidos,
    SUM(cantidad)                      AS total_unidades_vendidas,
    ROUND(AVG(precio_unitario), 2)     AS precio_unitario_promedio
FROM ventas
WHERE cantidad > 0
GROUP BY categoria
ORDER BY total_pedidos DESC;

-- Q5: porcentaje de cumplimiento de meta semestral por vendedor
-- la meta semestral es meta_mensual multiplicada por 6 meses
SELECT 
    v.vendedor,
    v.zona,
    v.meta_mensual,
    ROUND(v.meta_mensual * 6, 2)                            AS meta_semestral,
    ROUND(SUM(ve.cantidad * ve.precio_unitario), 2)         AS ingreso_real,
    ROUND(
        SUM(ve.cantidad * ve.precio_unitario) / (v.meta_mensual * 6) * 100
    , 2)                                                     AS pct_cumplimiento
FROM vendedores v
LEFT JOIN ventas ve 
    ON v.vendedor = ve.vendedor 
    AND ve.cantidad > 0
GROUP BY v.vendedor, v.zona, v.meta_mensual
ORDER BY pct_cumplimiento DESC;

-- Q6: cliente con el mayor ingreso total en el primer semestre
SELECT 
    cliente_id,
    cliente_nombre,
    ROUND(SUM(cantidad * precio_unitario), 2) AS ingreso_total
FROM ventas
WHERE cantidad > 0
GROUP BY cliente_id, cliente_nombre
HAVING ingreso_total = (
    SELECT MAX(ingreso_por_cliente)
    FROM (
        SELECT SUM(cantidad * precio_unitario) AS ingreso_por_cliente
        FROM ventas
        WHERE cantidad > 0
        GROUP BY cliente_id
    )
);