-- 1. Comprobar que no haya Primary Key duplicadas

-- Proveedores
SELECT id_proveedor, COUNT(*) AS repeticiones
FROM shoppy.proveedores
GROUP BY id_proveedor
HAVING COUNT(*) > 1;

-- Piezas
SELECT id_pieza, COUNT(*) AS repeticiones
FROM shoppy.piezas
GROUP BY id_pieza
HAVING COUNT(*) > 1;

-- Suministros
SELECT id_suministro, COUNT(*) AS repeticiones
FROM shoppy.suministros
GROUP BY id_suministro
HAVING COUNT(*) > 1;


-- 2. Comprobar que no existan campos vacíos o nulos

-- Proveedores
SELECT id_proveedor
FROM shoppy.proveedores
WHERE id_proveedor IS NULL
   OR nombre IS NULL
   OR TRIM(nombre) = '';

-- Piezas
SELECT id_pieza
FROM shoppy.piezas
WHERE id_pieza IS NULL
   OR nombre IS NULL
   OR TRIM(nombre) = '';

-- Suministros
SELECT id_suministro
FROM shoppy.suministros
WHERE id_suministro IS NULL
   OR id_proveedor IS NULL
   OR id_pieza IS NULL
   OR cantidad IS NULL
   OR precio IS NULL
   OR fecha IS NULL;


-- 3. Comprobar que ninguna Foreign Key apunta a registros inexistentes

-- Suministros con proveedores inexistentes
SELECT s.id_suministro
FROM shoppy.suministros s
LEFT JOIN shoppy.proveedores p
    ON s.id_proveedor = p.id_proveedor
WHERE p.id_proveedor IS NULL;

-- Suministros con piezas inexistentes
SELECT s.id_suministro
FROM shoppy.suministros s
LEFT JOIN shoppy.piezas p
    ON s.id_pieza = p.id_pieza
WHERE p.id_pieza IS NULL;


-- 4. Comprobar valores no permitidos

-- Cantidades no positivas
SELECT id_suministro
FROM shoppy.suministros
WHERE cantidad <= 0;

-- Precios negativos
SELECT id_suministro
FROM shoppy.suministros
WHERE precio < 0;

-- Fechas futuras
SELECT id_suministro
FROM shoppy.suministros
WHERE fecha > CURRENT_DATE('Europe/Madrid');


-- 5. Cuadre de filas respecto a SQLite (devuelve filas solo si hay descuadre)
WITH conteos AS (
  SELECT 'categorias' AS tabla, COUNT(*) AS filas_bq, 6 AS filas_sqlite FROM shoppy.categorias
  UNION ALL
  SELECT 'proveedores', COUNT(*), 30 FROM shoppy.proveedores
  UNION ALL
  SELECT 'piezas', COUNT(*), 100 FROM shoppy.piezas
  UNION ALL
  SELECT 'suministros', COUNT(*), 3000 FROM shoppy.suministros
)
SELECT tabla, filas_bq, filas_sqlite
FROM conteos
WHERE filas_bq != filas_sqlite;