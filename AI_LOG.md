# AI_LOG · Team Challenge SQL (Murder Mystery y Shoppy)

Este registro no cuenta para la nota. Sirve para ver dónde vais solos y dónde os apoyáis. Si no habéis usado IA en una parte, dejad el nivel en 0: también es un dato útil.

**Grupo:** (nombres)

Alba Fernández
Brian Henry Iraizós
Raul Buisan Esporrin
Sonia

**Herramientas usadas:** (ChatGPT, Claude, Gemini, Copilot, el asistente de BigQuery... o ninguna)

Brian --> Gemini

> El repositorio es público: no pongáis datos personales, IDs de proyecto ni contraseñas en los prompts que copiéis aquí.

## Resumen por parte

Niveles: **0** sin IA · **1** consulta puntual, el trabajo es nuestro · **2** la IA escribe partes y las adaptamos · **3** casi todo lo escribe la IA

| Parte | Quién la ha llevado | Nivel de IA (0-3) | Nº de prompts | ¿Lo podríais repetir sin IA? (sí / en parte / no) |
|---|---|---|---|---|
| I · Murder Mystery | | | | |
| II · Diseño del modelo | | | | |
| II · Esquema SQL | | | | |
| II · Datos sintéticos y tests | Sonia | 2 | varios | El razonamiento sí, pero me tendría que volver a ayudar para saber ciertos comandos |
| III · BigQuery | Brian Iraizós| 3| varios| Parcialmente al entender sin  tener interiorizada la práctica, pero con gran apoyo de IA|

## Registro de prompts

Copiad este bloque por cada prompt que haya influido en vuestro trabajo.
Brian
1.  Cómo crear tablas
2. Cómo crear vistas
3. Cómo crear consultas
4. Qué hace test de calidad y qué esperar
5. Añadir pieza proveedor único

### Prompt 1

- **Objetivo:** qué queríais resolver: Cómo crear las tablas en SQL y cómo se reflejan en Big Query.
- **Prompt:** Cómo crear tablas en SQL y reflejar en Big query
- **Respuesta relevante:** Las sentencias en SQL
- **Cambios:** No hubieron cambios.
- **Comprobación:** Visualización en Big query y en consultas temporales o dentro de shoppy.db
- **Decisión propia:** Usar las sentencias propuestas


### Prompt 2

- **Objetivo:** qué queríais resolver: Cómo crear las vistas en SQL y cómo se reflejan en Big Query.
- **Prompt:** Cómo crear vistas en SQL y reflejar en Big query
- **Respuesta relevante:** Las sentencias en SQL
- **Cambios:** No hubieron cambios.
- **Comprobación:** Visualización en Big query
- **Decisión propia:** Usar las sentencias propuestas


### Prompt 3

- **Objetivo:** qué queríais resolver: Cómo crear las consultas en SQL y cómo se reflejan en Big Query.
- **Prompt:** Cómo hacer las consultas en SQL y reflejar en Big query
- **Respuesta relevante:** Las sentencias en SQL
- **Cambios:** No hubieron cambios.
- **Comprobación:** Consultas en los apartados correspondientes dentro de 03_shoppy_BigQuery.ipynb y creación de consultas en Big query
- **Decisión propia:** Usar las sentencias propuestas


### Prompt 4

- **Objetivo:** qué queríais resolver: Cómo verificar los test de calidad y que se ejecuten acorde a lo esperado con 0 errores.
- **Prompt:** Cómo hacer test de calidad en SQL
- **Respuesta relevante:** Las sentencias en SQL
- **Cambios:** No hubieron cambios.
- **Comprobación:** Que las filas den 0 errores, que es lo esperado.
- **Decisión propia:** Usar las sentencias propuestas


### Promt 5

- **Objetivo:** qué queríais resolver: Añadir una pieza con único proveedor ya que no existe ninguno.
- **Prompt:** Cómo añadir una pieza de único proveedor
- **Respuesta relevante:** Las sentencias en SQL
- **Cambios:** Añadir sentencias en generar_datos.py para generar un dato adicional
- **Comprobación:** Que en la consulta 3 muestra un resultado cuando antes no mostraba nada.
- **Decisión propia:** Incluir dato adicional
