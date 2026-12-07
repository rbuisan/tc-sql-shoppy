-- 1. Comprobar que no haya PrimarY Key duplicadas

-- Proveedores
SELECT id_proveedor, COUNT(*) AS repeticiones
FROM proveedores
GROUP BY id_proveedor
HAVING COUNT(*) > 1;

-- Piezas
SELECT id_pieza, COUNT(*) AS repeticiones
FROM piezas
GROUP BY id_pieza
HAVING COUNT(*) > 1;

-- Suministros
SELECT id_suministro, COUNT(*) AS repeticiones
FROM suministros
GROUP BY id_suministro
HAVING COUNT(*) > 1;


-- 2. Comprobar que no existan campos vacios 

-- Proveedores
SELECT *
FROM proveedores
WHERE id_proveedor IS NULL
   OR nombre IS NULL
   OR TRIM(nombre) = '';

-- Piezas
SELECT *
FROM piezas
WHERE id_pieza IS NULL
   OR nombre IS NULL
   OR TRIM(nombre) = '';

-- Suministros
SELECT *
FROM suministros
WHERE id_suministro IS NULL
   OR id_proveedor IS NULL
   OR id_pieza IS NULL
   OR cantidad IS NULL
   OR precio IS NULL
   OR fecha IS NULL;


-- 3. Comprobamos que ninguna Foreign Key apunta a registros existentes en sus tablas

-- Suministros con proveedores inexistentes
SELECT s.*
FROM suministros s
LEFT JOIN proveedores p
    ON s.id_proveedor = p.id_proveedor
WHERE p.id_proveedor IS NULL;

-- Suministros con piezas inexistentes
SELECT s.*
FROM suministros s
LEFT JOIN piezas p
    ON s.id_pieza = p.id_pieza
WHERE p.id_pieza IS NULL;


-- 4. Comprobar si existen valores no permitidos

-- Cantidades no positivas
SELECT *
FROM suministros
WHERE cantidad <= 0;

-- Precios negativos
SELECT *
FROM suministros
WHERE precio < 0;

-- Fechas futuras
SELECT *
FROM suministros
WHERE fecha > CURRENT_DATE;
