# Reto Integrador Unidad 1 - TechVentas S.A.S.
Dev Senior Code | Master en Inteligencia Artificial

Pipeline completo de analisis de datos actuando como Data Analyst Junior
en TechVentas S.A.S., una distribuidora de tecnologia en Latinoamerica.

## Descripcion

Se analizo el primer semestre de ventas de la empresa construyendo un
pipeline completo que incluye algebra lineal con NumPy, exploracion con
SQL y limpieza y transformacion con Pandas.

## Dataset

60 transacciones | 10 clientes | 6 meses (enero-junio 2024) | 4 vendedores

Errores detectados y tratados:
- 1 registro con producto vacio (order_id 1043) eliminado
- 1 registro con cantidad negativa (order_id 1048) eliminado
- Encoding corrupto en nombre Ana Lopez normalizado

## Como ejecutar

Ver instrucciones detalladas en setup.md

Ejecutar los notebooks en este orden:
1. notebooks/01_numpy.ipynb
2. notebooks/02_sql_discovery.ipynb
3. notebooks/03_pandas_pipeline.ipynb

## Estructura del proyecto

reto_unidad1_luis_mora/
- data/ contiene el dataset original sin modificar
- notebooks/ contiene los 3 notebooks de analisis
- sql/ contiene las 6 queries en SQL puro
- output/ contiene la base de datos SQLite generada
- README.md descripcion e instrucciones
- setup.md pasos de configuracion del entorno
- requirements.txt dependencias del proyecto

## Autor
Luis Ubaldo Flores Pineda | Dev Senior Code Master en IA