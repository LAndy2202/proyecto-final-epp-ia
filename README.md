# Proyecto final UTPL — Análisis exploratorio del cumplimiento de EPP

**Proyecto académico con datos 100 % sintéticos. No corresponde a inspecciones reales.**

## Contenido
- `datos/inspecciones_epp_sinteticas_1000.csv`: CSV inicial (1 000 registros, 13 atributos).
- `sql/01_crear_base_datos.sql`: crea las dos entidades `areas` y `actividades`.
- `sql/02_insertar_datos.sql`: inserta registros en **ambas** entidades.
- `sql/03_consultas.sql`: consultas de ambas entidades.
- `scripts/crear_base_datos.py`: genera la base SQLite.
- `datos/seguridad_industrial.db`: base de datos generada (5 áreas, 10 actividades).
- `notebooks/Proyecto_Final_EPP_IA.ipynb`: cuaderno **ejecutado** con Pandas, Matplotlib y Scikit-learn.
- `datos/dataset_final_epp.csv`: resultado final de integración (1 000 registros, 20 atributos).
- `figuras/`: 5 gráficos reales generados por el Notebook.
- `datos/metricas_modelos.csv`: métricas de los modelos.
- `wiki/INFORME_WIKI.md`: informe listo para copiar a la Wiki del repositorio.
- `GUIA_PASO_A_PASO.md`: instrucciones para Colab y GitHub.

## Ejecución en Google Colab
1. Abre https://colab.research.google.com/ y carga `notebooks/Proyecto_Final_EPP_IA.ipynb`.
2. Elige **Entorno de ejecución → Ejecutar todas**.
3. Cuando lo solicite, selecciona simultáneamente estos tres archivos en tu computadora: `inspecciones_epp_sinteticas_1000.csv`, `01_crear_base_datos.sql` y `02_insertar_datos.sql`. El cuaderno los ubicará en las carpetas correctas.
4. Se recrearán la base SQLite, el dataset integrado y los gráficos; al final se descargará `resultados_epp_para_github.zip`.
5. Los resultados originales ya están guardados dentro de este proyecto para inspección inmediata.

## Ejecución local (opcional)
En la carpeta raíz del proyecto:

```bash
python -m pip install -r requirements.txt
python scripts/crear_base_datos.py
jupyter notebook notebooks/Proyecto_Final_EPP_IA.ipynb
```

Ejecuta todas las celdas. No abras el Notebook desde una carpeta ajena a la raíz del proyecto.

## Desempeño demostrado (datos simulados)
Regresión logística: exactitud 74,00 %, F1 macro 0,6330; bosque aleatorio: exactitud 72,00 %, F1 macro 0,5173. No representa precisión de un sistema real de seguridad.
