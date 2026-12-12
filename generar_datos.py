
import sqlite3
import random
import os

# 1. Importamos Faker que genera datos sintéticos
from faker import Faker
from datetime import date, timedelta

# Usamos seed para que los datos que generamos se puedan reproducir igual todas las veces

random.seed(42)
Faker.seed(42)

fake = Faker("es_ES")


# 2. CREAR BASE DE DATOS 

# Creamos la carpeta data si no existe
os.makedirs("data", exist_ok=True)

# Eliminamos la base de datos anterior si existe
if os.path.exists("data/shoppy.db"):
    os.remove("data/shoppy.db")

# Creamos la conexión con la base de datos
conn = sqlite3.connect("data/shoppy.db")

# Activamos las claves foráneas
conn.execute("PRAGMA foreign_keys = ON")

# Creamos el cursor para ejecutar consultas SQL
cursor = conn.cursor()

# # Eejcutamos archivo esquema.sql donde se encuentra las instrucciones de CREATE TABLE y gneneramos el cursor para consultas
with open("sql/01_esquema.sql", "r", encoding="utf-8") as archivo:
    esquema = archivo.read()

cursor.executescript(esquema)

print("Base de datos creada correctamente")


# 3. GENERAR CATEGORÍAS

# Creamos las categorías de nuestra tienda
categorias = [
    "Procesadores",
    "Memoria RAM",
    "Discos duros",
    "Tarjetas gráficas",
    "Placas base",
    "Fuentes de alimentación"
]

for categoria in categorias:
    cursor.execute(
        "INSERT INTO categorias (nombre) VALUES (?)",
        (categoria,)
    )


# 4. GENERAR PROVEEDORES

# Definimos las ciudades y provincias 
ciudades_provincias = [
    ("Madrid", "Madrid"),
    ("Barcelona", "Barcelona"),
    ("Valencia", "Valencia"),
    ("Sevilla", "Sevilla"),
    ("Zaragoza", "Zaragoza"),
    ("Málaga", "Málaga"),
    ("Bilbao", "Vizcaya"),
    ("A Coruña", "A Coruña"),
    ("Valladolid", "Valladolid"),
    ("Murcia", "Murcia")
]

# Generamos 30 proveedores ficticios
for i in range(30):

    nombre = fake.company()
    direccion = fake.address()

    ciudad, provincia = random.choice(ciudades_provincias)

    cursor.execute("""
        INSERT INTO proveedores (nombre, direccion, ciudad, provincia)
        VALUES (?, ?, ?, ?)
    """, (nombre, direccion, ciudad, provincia))


# 5. GENERAR PIEZAS

# Definimos nombres de piezas informáticas
nombres_piezas = [
    "Procesador Intel",
    "Procesador AMD",
    "Memoria DDR4",
    "Memoria DDR5",
    "Disco SSD",
    "Disco HDD",
    "Tarjeta gráfica NVIDIA",
    "Tarjeta gráfica AMD",
    "Placa base ATX",
    "Fuente modular"
]

# Definimos precios mínimos y máximos según la categoría
precios_categoria = {
    1: (100, 500),
    2: (20, 150),
    3: (30, 250),
    4: (150, 1000),
    5: (60, 300),
    6: (30, 200)
}

# Definimos posibles colores
colores = [
    "Negro",
    "Blanco",
    "Gris",
    "Rojo",
    "Azul"
]

# Generamos 100 piezas
for i in range(100):

    nombre = random.choice(nombres_piezas) + " " + str(i + 1)

    id_categoria = random.randint(1, 6)

    precio_min, precio_max = precios_categoria[id_categoria]

    precio = round(random.uniform(precio_min, precio_max), 2)

    color = random.choice(colores)

    cursor.execute("""
        INSERT INTO piezas (nombre, color, precio, id_categoria)
        VALUES (?, ?, ?, ?)
    """, (nombre, color, precio, id_categoria))


# 6. GENERAR SUMINISTROS

# Definimos el rango de fechas
fecha_inicio = date(2025, 1, 1)
fecha_fin = date.today()

# Generamos 3000 suministros
for i in range(3000):

    # Seleccionamos un proveedor y una pieza existentes
    id_proveedor = random.randint(1, 30)
    id_pieza = random.randint(1, 100)

    # Generamos una cantidad entre 1 y 100
    cantidad = random.randint(1, 100)

    # Generamos una fecha aleatoria dentro del intervalo
    dias = (fecha_fin - fecha_inicio).days

    fecha = fecha_inicio + timedelta(
        days=random.randint(0, dias)
    )

    cursor.execute("""
        INSERT INTO suministros
        (id_proveedor, id_pieza, cantidad, fecha)
        VALUES (?, ?, ?, ?)
    """, (
        id_proveedor,
        id_pieza,
        cantidad,
        fecha.isoformat()
    ))


# --- Crear pieza con un único proveedor ---

cursor.execute("""
    INSERT INTO piezas (nombre, color, precio, id_categoria)
    VALUES (?, ?, ?, ?)
""", ("Pieza Unico Proveedor", "Negro", 25.50, 1))

id_pieza_unica = cursor.lastrowid

cursor.execute("""
    INSERT INTO suministros (id_proveedor, id_pieza, cantidad, fecha)
    VALUES (?, ?, ?, ?)
""", (1, id_pieza_unica, 10, "2026-01-15"))

# 7. GUARDAR LOS DATOS GENERADOS

conn.commit()

print("\nRESUMEN DE DATOS GENERADOS")


# Comprobamos cuántos registros tiene cada tabla
tablas = [
    "categorias",
    "proveedores",
    "piezas",
    "suministros"
]

for tabla in tablas:

    cursor.execute(f"SELECT COUNT(*) FROM {tabla}")

    total = cursor.fetchone()[0]

    print(f"{tabla}: {total} registros")


# Comprobamos el rango de fechas de los suministros
cursor.execute("""
    SELECT MIN(fecha), MAX(fecha)
    FROM suministros
""")

print("\nRango de fechas:", cursor.fetchone())


# 8. CERRAR LA CONEXIÓN

conn.close()



