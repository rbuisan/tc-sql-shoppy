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
  pi.precio,
  s.cantidad * pi.precio AS importe
FROM `shoppy.suministros` AS s
JOIN `shoppy.proveedores` AS pr
  ON s.id_proveedor = pr.id_proveedor
JOIN `shoppy.piezas` AS pi
  ON s.id_pieza = pi.id_pieza
JOIN `shoppy.categorias` AS c
  ON pi.id_categoria = c.id_categoria;