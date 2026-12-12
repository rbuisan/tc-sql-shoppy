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

-- 3. Las diez piezas de riesgo (un único proveedor) con más unidades: las que más nos dolería perder

SELECT
    id_pieza,
    pieza,
    categoria,
    unico_proveedor,
    unidades_totales,
    ultimo_suministro
FROM `shoppy.vw_riesgo_proveedor_unico`
ORDER BY unidades_totales DESC
LIMIT 10;

-- 4. Las diez piezas que llevan más días sin recibir un suministro, a 30 de noviembre de 2026

SELECT
    id_pieza,
    pieza,
    categoria,
    MAX(fecha) AS ultimo_suministro,
    DATE_DIFF(DATE '2026-11-30', MAX(fecha), DAY) AS dias_sin_suministro
FROM `shoppy.vw_suministros_detalle`
GROUP BY
    id_pieza,
    pieza,
    categoria
ORDER BY dias_sin_suministro DESC
LIMIT 10;

-- 5. El proveedor principal (más importe) de cada categoría

WITH importe_por_categoria_proveedor AS (
    SELECT
        categoria,
        id_proveedor,
        proveedor,
        ROUND(SUM(importe), 2) AS importe_total
    FROM `shoppy.vw_suministros_detalle`
    GROUP BY
        categoria,
        id_proveedor,
        proveedor
)
SELECT
    categoria,
    id_proveedor,
    proveedor,
    importe_total
FROM importe_por_categoria_proveedor
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY categoria
    ORDER BY importe_total DESC
) = 1
ORDER BY importe_total DESC;