![Banner Práctica SQL](img/banner_tc_sql.png)

# Práctica SQL: Investigación, Modelado y Data Warehouse (Shoppy)

Proyecto práctico dividido en tres bloques: investigación SQL (*Murder Mystery*), diseño y construcción de la base de datos transaccional de **Shoppy** en SQLite, y su explotación analítica en **BigQuery**.

---

## Estructura del repositorio

```text
├── data/
│   ├── shoppy.db                 # Base de datos SQLite de Shoppy
│   └── sql-murder-mystery.db     # Base de datos del caso policial
├── docs/
│   ├── modelo_shoppy.drawio      # Diagrama editable del modelo
│   └── modelo_shoppy.png         # Imagen del modelo entidad-relación
├── img/
│   ├── banner_tc_sql.png
│   └── modelo_murder_mystery.png
├── sql/
│   ├── bigquery/                 # Scripts SQL para BigQuery
│   ├── 01_esquema.sql            # Creación de tablas y restricciones
│   └── 02_tests_calidad.sql      # Consultas de validación y calidad
├── 01_Murder_Mystery.ipynb       # Parte I: resolución del caso
├── 02_Modelo_Shoppy.ipynb        # Parte II: creación, datos sintéticos y tests
├── 03_Shoppy_BigQuery.ipynb      # Parte III: carga, vistas y análisis
├── generar_datos.py              # Generación de datos sintéticos
├── pyproject.toml                # Configuración del proyecto y dependencias
├── uv.lock                       # Versiones bloqueadas del entorno (uv)
└── AI_LOG.md                     # Registro detallado del uso de IA
```

---

## Resumen de partes

- **Parte I · Murder Mystery (`01_Murder_Mystery.ipynb`):** resolver el asesinato ocurrido el `2018-01-15` en *SQL City* identificando al autor material y al autor intelectual sobre `datos/sql-murder-mystery.db`.
- **Parte II · Base de datos Shoppy (`02_Modelo_Shoppy.ipynb`):** diseño normalizado (`docs/modelo_shoppy.png`), creación del esquema (`sql/01_esquema.sql`), carga de datos sintéticos y validación (`sql/02_tests_calidad.sql`) en `datos/shoppy.db`.
- **Parte III · Data Warehouse (`03_Shoppy_BigQuery.ipynb`):** migración de datos a BigQuery, creación de vistas analíticas para negocio (`sql/bigquery/`) y consultas controlando el consumo de bytes.

| | Aplicación (Parte II) | Data Warehouse (Parte III) |
|---|---|---|
| **Objetivo** | Operaciones diarias | Análisis y preguntas de negocio |
| **Modelo** | Normalizado | Desnormalizado (vistas anchas sin `JOIN`s) |
| **Claves** | Se hacen cumplir | Declaradas, sin enforcement |
| **Coste** | Sin coste | Por bytes leídos |

---
## Configuración (BigQuery)

ID del proyecto de BigQuery: shoppy-tc-grupo3

## Cómo ejecutarlo en VS Code

1. Abre la carpeta del proyecto en **Visual Studio Code** (con el entorno de Python/Jupyter y la extensión de SQLite si la usas para explorar `datos/*.db` o ejecutar `sql/*.sql`).

2. Sincroniza el entorno y genera los datos:

  ```bash
uv sync
uv run python generar_datos.py
   
4. Ejecuta las celdas de los notebooks en orden:
   - `01_Murder_Mystery.ipynb`
   - `02_Modelo_Shoppy.ipynb` (crea/puebla `datos/shoppy.db` y ejecuta las comprobaciones de calidad)
   - `03_Shoppy_BigQuery.ipynb`
