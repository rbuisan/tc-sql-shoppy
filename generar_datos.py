import sqlite3
import random
import os
# Importamos Faker que genera datos sintéticos
from faker import Faker
from datetime import date, timedelta



# Usamos seed para que los datos que generamos se puedan reproducir igual todas las veces

random.seed(42)
Faker.seed(42)

fake = Faker("es_ES")


# 2. CREAR BASE DE DATOS DESDE CERO


os.makedirs("data", exist_ok=True)

# Eliminar la base de datos anterior si existe
if os.path.exists("data/shoppy.db"):
    os.remove("data/shoppy.db")

conn = sqlite3.connect("data/shoppy.db")

conn.execute("PRAGMA foreign_keys = ON")

cursor = conn.cursor()

# Ejecutar el esquema SQL

with open("sql/01_esquema.sql", "r", encoding="utf-8") as archivo:
    esquema = archivo.read()

cursor.executescript(esquema)

print("Base de datos creada")



# Generamos las categorias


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



# Generamos ciudades_provincias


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

for i in range(30):

    nombre = fake.company()

    ciudad, provincia = random.choice(ciudades_provincias)

    cursor.execute("""
        INSERT INTO proveedores (nombre, ciudad, provincia)
        VALUES (?, ?, ?)
    """, (nombre, ciudad, provincia))


# Generamos piezas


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

for i in range(100):

    nombre = random.choice(nombres_piezas) + " " + str(i + 1)

    id_categoria = random.randint(1, 6)

    cursor.execute("""
        INSERT INTO piezas (nombre, id_categoria)
        VALUES (?, ?)
    """, (nombre, id_categoria))


# Generamos suministros


precios_categoria = {
    1: (100, 500),
    2: (20, 150),
    3: (30, 250),
    4: (150, 1000),
    5: (60, 300),
    6: (30, 200)
}

fecha_inicio = date(2025, 1, 1)
fecha_fin = date.today()

for i in range(3000):

    id_proveedor = random.randint(1, 30)
    id_pieza = random.randint(1, 100)

    cursor.execute("""
        SELECT id_categoria
        FROM piezas
        WHERE id_pieza = ?
    """, (id_pieza,))

    id_categoria = cursor.fetchone()[0]

    precio_min, precio_max = precios_categoria[id_categoria]

    precio = round(random.uniform(precio_min, precio_max), 2)

    cantidad = random.randint(1, 100)

    dias = (fecha_fin - fecha_inicio).days

    fecha = fecha_inicio + timedelta(
        days=random.randint(0, dias)
    )

    cursor.execute("""
        INSERT INTO suministros
        (id_proveedor, id_pieza, fecha, cantidad, precio)
        VALUES (?, ?, ?, ?, ?)
    """, (
        id_proveedor,
        id_pieza,
        fecha.isoformat(),
        cantidad,
        precio
    ))


# Guardamos con commit y comprobamos las tablas generada


conn.commit()

tablas = [
    "categorias",
    "proveedores",
    "piezas",
    "suministros"
]

print("\nRESUMEN DE DATOS GENERADOS")

for tabla in tablas:

    cursor.execute(f"SELECT COUNT(*) FROM {tabla}")

    total = cursor.fetchone()[0]

    print(f"{tabla}: {total} registros")


# Comprobar fechas
cursor.execute("""
    SELECT MIN(fecha), MAX(fecha)
    FROM suministros
""")

print("\nRango de fechas:", cursor.fetchone())
#Cerramos el proceso
conn.close()

