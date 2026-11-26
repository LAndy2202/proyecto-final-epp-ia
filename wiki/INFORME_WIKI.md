# Desarrollo de un modelo de aprendizaje automático para analizar el cumplimiento de EPP en entornos industriales

**Universidad Técnica Particular de Loja (UTPL)**  
**Maestría en Inteligencia Artificial Aplicada**  
**Asignatura:** Herramientas para Inteligencia Artificial  
**Trabajo académico final (20 %)**  
**Plataforma colaborativa:** Google Colab / Jupyter Notebook compatible  
**Naturaleza de los datos:** exclusivamente sintéticos, generados para demostración académica.

## 1. Introducción

El control del uso de equipos de protección personal (EPP) es una actividad habitual de la gestión de seguridad y salud en el trabajo. La disponibilidad de registros estructurados permite explorar patrones de cumplimiento, aunque estos análisis requieren información consistente y procedimientos reproducibles. Este proyecto presenta una aplicación académica de inteligencia artificial construida con bibliotecas de software libre, cuya finalidad es integrar y explorar información procedente de dos orígenes diferentes, visualizar indicadores y evaluar una clasificación exploratoria del cumplimiento de EPP.

El problema planteado consiste en **integrar registros de inspección almacenados en un archivo CSV con catálogos organizados en una base SQLite**, a fin de elaborar un único conjunto de datos y desarrollar un análisis descriptivo y predictivo. Se escogió Google Colab por su compatibilidad con los cuadernos Jupyter y facilidad para compartirlos. Todo el procedimiento puede reproducirse también en JupyterLab.

El objetivo general es desarrollar un flujo reproducible de integración, análisis y clasificación exploratoria del cumplimiento de EPP utilizando Python, SQLite, Pandas, Matplotlib y Scikit-learn. Específicamente, se busca: (a) crear y poblar dos entidades en SQLite; (b) consultar ambas fuentes mediante Pandas; (c) fusionar registros empleando claves comunes; (d) generar visualizaciones; y (e) comparar dos algoritmos de clasificación. **Los registros no proceden de trabajadores reales:** todos los resultados corresponden únicamente a una simulación educativa.

## 2. Marco teórico de las tecnologías y librerías utilizadas

**Google Colab y Jupyter.** Los cuadernos computacionales combinan celdas de código con documentación y salidas, lo que facilita la trazabilidad de los experimentos y su presentación. Google Colab permite ejecutar cuadernos en un entorno alojado y JupyterLab constituye una alternativa local o remota (Google, s. f.; Project Jupyter, s. f.).

**Python y SQLite.** Python es el lenguaje principal de la implementación. El módulo estándar `sqlite3` facilita la creación de una base relacional integrada en un archivo; para este trabajo se definieron dos entidades independientes, `areas` y `actividades`, con claves primarias y restricciones de integridad (Python Software Foundation, s. f.).

**Pandas.** La biblioteca se utiliza para leer el CSV, ejecutar consultas SQL mediante `read_sql_query()`, relacionar tablas con `merge()` y generar resúmenes. Pandas facilita el manejo de datos tabulares y las operaciones de transformación (McKinney, 2010; The pandas development team, s. f.).

**NumPy y Matplotlib.** NumPy aporta las estructuras numéricas que utiliza el ecosistema científico; Matplotlib permite generar visualizaciones estadísticas estáticas, en este caso gráficos de barras y una matriz de confusión (Harris et al., 2020; Hunter, 2007).

**Scikit-learn.** Se utilizó para crear un proceso de preparación y clasificación que incluye codificación de categorías, escalado, partición estratificada de datos y evaluación de modelos. Se compararon regresión logística y bosque aleatorio, utilizando la métrica F1 macro como criterio de selección (Pedregosa et al., 2011).

## 3. Descripción de los datasets utilizados

Se trabajó con **dos orígenes de información complementarios y de estructura distinta**:

| Origen | Archivo / entidades | Contenido y propósito |
|---|---|---|
| CSV | `datos/inspecciones_epp_sinteticas_1000.csv` | 1 000 registros y 13 columnas: inspección, fecha, turno, área, actividad, temperatura, duración, capacitación, experiencia, supervisión, riesgo, EPP requerido y cumplimiento. |
| Base de datos SQLite | `datos/seguridad_industrial.db` | Dos entidades: `areas` (5 registros, 4 atributos) y `actividades` (10 registros, 4 atributos). Ambas se crean con `sql/01_crear_base_datos.sql` y se llenan con `sql/02_insertar_datos.sql`. |

La entidad `areas` contiene `id_area`, `nombre_area`, `proceso` y `descripcion`. La entidad `actividades` incluye `id_actividad`, `nombre_actividad`, `categoria` y `riesgo_referencia`. Los identificadores de ambas entidades permiten incorporar atributos descriptivos a los registros del CSV. El riesgo de referencia del catálogo no sustituye el nivel de riesgo de cada inspección, pues corresponden a conceptos distintos.

Los 1 000 registros del CSV fueron generados para fines académicos, al igual que las tablas SQLite. El CSV no tiene valores faltantes y presenta 729 registros de cumplimiento (72,9 %) y 271 de incumplimiento (27,1 %). Estas proporciones **no son cifras observadas en industrias reales**. La integración generó `datos/dataset_final_epp.csv` con **1 000 filas y 20 columnas**, sin pérdida de correspondencias entre las claves.

## 4. Descripción de los pasos realizados en el proyecto

**Paso 1. Preparación del entorno.** Se organizaron los archivos en las carpetas `datos/`, `sql/`, `scripts/`, `notebooks/` y `figuras/`, y se importaron las bibliotecas de Python.

**Paso 2. Carga y validación del CSV.** `pd.read_csv()` permitió leer el archivo inicial y comprobar cantidad de filas, unicidad de `id_inspeccion`, ausencia de valores faltantes y valores válidos de la variable objetivo.

**Paso 3. Creación e inserción de datos en SQLite.** El archivo `01_crear_base_datos.sql` define las tablas `areas` y `actividades`, sus claves primarias y restricciones. El archivo `02_insertar_datos.sql` inserta 5 áreas y 10 actividades mediante sentencias `INSERT`. El script `scripts/crear_base_datos.py` y el Notebook ejecutan ambos archivos SQL y validan los conteos.

**Paso 4. Consulta de las dos entidades con Pandas.** `pd.read_sql_query()` consulta de manera separada `areas` y `actividades`, y genera una consulta agregada por riesgo de referencia. El archivo `sql/03_consultas.sql` también documenta las consultas ejecutadas.

**Paso 5. Integración de información.** Con `merge(..., validate='many_to_one')` se relacionan las inspecciones con los catálogos por `id_area` e `id_actividad`. Se comprueba que ninguna observación queda sin correspondencia y se genera la variable `mes` a partir de la fecha. El resultado se exporta como `dataset_final_epp.csv`.

**Paso 6. Visualización de información.** Se generan cuatro gráficos descriptivos con Matplotlib, además de una matriz de confusión para el modelo seleccionado.

**Paso 7. Entrenamiento y evaluación de IA.** Los registros se dividen en entrenamiento (75 %) y prueba (25 %) de forma estratificada, con `random_state=42`. Se evalúan una regresión logística y un bosque aleatorio. El preprocesamiento se incluye en una `Pipeline` para evitar que se ajuste sobre los datos de prueba. Se excluyen atributos que podrían filtrar la etiqueta, entre ellos `epp_requerido`, y no se utiliza `epp_utilizado_correctamente` entre los predictores.

Los resultados obtenidos en esta ejecución fueron:

| Modelo | Exactitud | F1 macro |
|---|---:|---:|
| Regresión logística | 74,00 % | 0,6330 |
| Bosque aleatorio | 72,00 % | 0,5173 |

La regresión logística obtuvo el mayor F1 macro y fue seleccionada para el ejemplo. Este desempeño, especialmente el F1 macro, muestra que el conjunto todavía presenta dificultades de clasificación en una de las categorías; **no debe interpretarse como un sistema confiable de supervisión real**.

### 4.1. Breve descripción de las visualizaciones generadas

**Figura 1. Cumplimiento general.** El gráfico `figuras/01_cumplimiento_general.png` muestra 729 registros (72,9 %) de cumplimiento y 271 (27,1 %) de incumplimiento en los datos sintéticos.

**Figura 2. Cumplimiento por área.** `figuras/02_cumplimiento_por_area.png` compara cinco áreas. Laboratorio alcanza 77,1 % de cumplimiento y Soldadura 69,4 %; son diferencias internas de la simulación, no diferencias de riesgo comprobadas.

**Figura 3. Cumplimiento por turno.** `figuras/03_cumplimiento_por_turno.png` compara Mañana (70,4 %), Tarde (77,9 %) y Noche (66,1 %). Las cantidades de registros por turno no son idénticas, por lo que se usan porcentajes.

**Figura 4. Cumplimiento y capacitación.** `figuras/04_cumplimiento_capacitacion.png` presenta el cumplimiento por intervalos desde la última capacitación: 85,4 % (0–30 días), 88,6 % (31–90 días), 78,7 % (91–180 días) y 63,2 % (181 días o más). La relación visual no permite afirmar causalidad.

**Figura 5. Matriz de confusión.** `figuras/05_matriz_confusion.png` muestra aciertos y errores del modelo seleccionado sobre los datos de prueba y permite examinar si el desempeño difiere entre cumplimiento e incumplimiento.

Las figuras están disponibles en la carpeta `figuras/` del repositorio y pueden insertarse en esta página de Wiki mediante **Edit → insertar imagen**, o enlazarse desde los archivos del repositorio.

## 5. Conclusiones

La práctica permitió completar un flujo de trabajo que integra datos desde un CSV y desde dos entidades SQLite, utiliza Pandas para consultas y transformaciones y presenta resultados mediante Matplotlib. Se verificó que la integración mantuvo los 1 000 registros originales y produjo 20 atributos, lo cual demuestra la consistencia de las claves empleadas.

La creación de archivos SQL separados para la estructura y la carga de información facilita la reconstrucción de la base de datos. Asimismo, el uso de un Notebook ejecutable favorece la reproducibilidad y hace posible desarrollar el proyecto en Google Colab o JupyterLab.

Las visualizaciones permiten explorar de manera comprensible las diferencias de cumplimiento por área, turno y antigüedad de capacitación. Sin embargo, esas diferencias se produjeron en una muestra artificial y no constituyen evidencia de comportamientos reales de trabajadores o empresas.

En la evaluación exploratoria, la regresión logística logró 74,00 % de exactitud y F1 macro de 0,6330, superando al bosque aleatorio en esta configuración. Estos valores muestran que es posible implementar y comparar modelos, pero también que el desempeño sobre datos sintéticos no sustituye una validación con datos reales, suficientes y representativos.

En conclusión, el principal resultado del proyecto es metodológico: se desarrolló un procedimiento completo, verificable y reutilizable de integración, análisis, visualización y clasificación mediante herramientas de software libre. Como trabajo futuro, correspondería mejorar el diseño de las variables y emplear información real anonimizada, bajo criterios éticos y de protección de datos, antes de considerar cualquier aplicación operativa.

## 6. Bibliografía

Google. (s. f.). *Google Colaboratory: Frequently asked questions*. https://research.google.com/colaboratory/faq.html

Harris, C. R., Millman, K. J., van der Walt, S. J., et al. (2020). Array programming with NumPy. *Nature, 585*, 357–362. https://doi.org/10.1038/s41586-020-2649-2

Hunter, J. D. (2007). Matplotlib: A 2D graphics environment. *Computing in Science & Engineering, 9*(3), 90–95. https://doi.org/10.1109/MCSE.2007.55

McKinney, W. (2010). Data structures for statistical computing in Python. En S. van der Walt y J. Millman (Eds.), *Proceedings of the 9th Python in Science Conference* (pp. 56–61). https://doi.org/10.25080/Majora-92bf1922-00a

Pedregosa, F., Varoquaux, G., Gramfort, A., et al. (2011). Scikit-learn: Machine learning in Python. *Journal of Machine Learning Research, 12*, 2825–2830. https://jmlr.org/papers/v12/pedregosa11a.html

Project Jupyter. (s. f.). *JupyterLab documentation*. https://jupyterlab.readthedocs.io/en/stable/

Python Software Foundation. (s. f.). *sqlite3 — DB-API 2.0 interface for SQLite databases*. https://docs.python.org/3/library/sqlite3.html

The pandas development team. (s. f.). *pandas.read_sql_query*. https://pandas.pydata.org/docs/reference/api/pandas.read_sql_query.html
