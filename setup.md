# Setup del Entorno — Reto Unidad 1

## Requisitos previos
- Anaconda instalado
- Python 3.11

## Pasos de instalación

1. Clona el repositorio:
   git clone https://github.com/tu_usuario/reto_unidad1_luis_mora.git
   cd reto_unidad1_luis_mora

2. Crea el entorno virtual:
   conda create -n reto_u1 python=3.11

3. Actívalo:
   conda activate reto_u1

4. Instala las dependencias:
   pip install -r requirements.txt

5. Registra el entorno en Jupyter:
   python -m ipykernel install --user --name reto_u1 --display-name "Python (reto_u1)"

6. Abre Jupyter:
   jupyter notebook

7. Ejecuta los notebooks en este orden:
   - notebooks/01_numpy.ipynb
   - notebooks/02_sql_discovery.ipynb
   - notebooks/03_pandas_pipeline.ipynb

## Nota importante
No modificar el archivo original en data/ventas_techventas.csv