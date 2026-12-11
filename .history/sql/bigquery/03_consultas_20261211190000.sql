-- 1. Los cinco proveedores con más importe suministrado en 2025

SELECT
    id_proveedor,
    proveedor,
        ROUND(SUM(importe), 2) AS importe_total_2025
FROM `shoppy.vw_resumen_mensual_proveedor`
WHERE EXTRACT(YEAR FROM mes) = 2025
GROUP BY
    id_proveedor,
    proveedor
ORDER BY importe_total_2025 DESC
LIMIT 5;

-- 2. Las unidades suministradas por categoría y año.

-- 2. Las unidades suministradas por categoría y año
SELECT
    EXTRACT(YEAR FROM fecha) AS anio,
        categoria,
    SUM(cantidad) AS unidades_totales
FROM `shoppy.vw_suministros_detalle`
GROUP BY
    anio,
    categoria
ORDER BY
    anio,
    unidades_totales DESC;

-- 3. Las diez piezas de riesgo (un único proveedor) con más unidades: las que más nos dolería perder.
-- 4. Las diez piezas que llevan más días sin recibir un suministro, a 30 de noviembre de 2026.
-- 5. El proveedor principal (más importe) de cada categoría. Pista: función de ventana con `ROW_NUMBER()` y la cláusula `QUALIFY` de BigQuery.