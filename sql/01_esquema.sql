DROP TABLE IF EXISTS suministros;
DROP TABLE IF EXISTS piezas;
DROP TABLE IF EXISTS proveedores;
DROP TABLE IF EXISTS categorias;
CREATE TABLE categorias(
    id_categoria INTEGER PRIMARY KEY ,
    nombre TEXT NOT NULL UNIQUE --cada categoria tiene un nombre unico
);
CREATE TABLE proveedores(
    id_proveedor INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL UNIQUE,  -- razón social: no puede haber dos empresas con el mismo nombre legal
    direccion TEXT NOT NULL,
    ciudad TEXT NOT NULL,
    provincia TEXT NOT NULL 
);
CREATE TABLE piezas(
    id_pieza INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    color TEXT NOT NULL,
    precio NUMERIC(10,2) NOT NULL CHECK (precio >=0), --sin precios negativos 
    id_categoria  INTEGER NOT NULL REFERENCES categorias (id_categoria)
);
-- Cada fila es un lote. Se permite que una pieza sea entregada dos veces el mismo
-- día por si fuese necesario (dos pedidos distintos). Cada lote se distingue por
-- su id_suministro. Para detectar duplicados por error haría falta el número de
-- albarán, que no tenemos en el enunciado.
CREATE TABLE suministros(
    id_suministro INTEGER PRIMARY KEY,
    id_proveedor INTEGER NOT NULL REFERENCES proveedores (id_proveedor),
    id_pieza    INTEGER NOT NULL REFERENCES piezas (id_pieza),
    cantidad   INTEGER NOT NULL CHECK (cantidad >0), --positivas
    fecha DATE NOT NULL
);