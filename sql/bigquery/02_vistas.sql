-- CREAR 3 VISTAS PARA FACILITAR ACCESO SIN TENER QUE ESCRIBIR TODA LA SINTAXIS CADA VEZ

-- 1 - VISTA SUMINISTROS
CREATE OR REPLACE VIEW `shoppy.vw_suministros_detalle` AS
SELECT
    s.id_suministro,
    s.fecha,
    DATE_TRUNC(s.fecha, MONTH) AS mes,
    s.id_proveedor,
    pr.nombre AS proveedor,
    pr.ciudad,
    pr.provincia,
    s.id_pieza,
    pi.nombre AS pieza,
    pi.color,
    c.nombre AS categoria,
    s.cantidad,
    ROUND(CAST(pi.precio AS NUMERIC), 2) AS precio,
    ROUND(CAST(s.cantidad * pi.precio AS NUMERIC), 2) AS importe
FROM `shoppy.suministros` AS s
JOIN `shoppy.proveedores` AS pr
    ON s.id_proveedor = pr.id_proveedor
JOIN `shoppy.piezas` AS pi
    ON s.id_pieza = pi.id_pieza
JOIN `shoppy.categorias` AS c
    ON pi.id_categoria = c.id_categoria;


-- 2 - VISTA RESUMEN DE CADA PROVEEDOR POR MES

CREATE OR REPLACE VIEW `shoppy.vw_resumen_mensual_proveedor` AS
SELECT
    mes,
    id_proveedor,
    proveedor,
    COUNT(*) AS lotes,
    SUM(cantidad) AS unidades,
    SUM(importe) AS importe
FROM `shoppy.vw_suministros_detalle`
GROUP BY
    mes,
    id_proveedor,
    proveedor;

-- 3 - VISTA RIESGO DE PROVEEDOR UNICO POR PIEZA

CREATE OR REPLACE VIEW `shoppy.vw_riesgo_proveedor_unico` AS
SELECT
    id_pieza,
    ANY_VALUE(pieza) AS pieza,
    ANY_VALUE(categoria) AS categoria,
    ANY_VALUE(proveedor) AS unico_proveedor,
    SUM(cantidad) AS unidades_totales,
    MAX(fecha) AS ultimo_suministro
FROM `shoppy.vw_suministros_detalle`
GROUP BY
    id_pieza
HAVING
    COUNT(DISTINCT id_proveedor) = 5;