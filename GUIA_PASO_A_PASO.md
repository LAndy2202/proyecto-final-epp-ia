# GUÍA PASO A PASO PARA ENTREGAR LA TAREA (UTPL)

**Ya se han creado y verificado todos los archivos académicos**. Lo único que falta es publicar el contenido bajo tu propia cuenta y pegar el informe en la Wiki.

## A. Descargar y revisar
1. Descarga `Trabajo_Final_EPP_UTPL_GitHub.zip` desde esta conversación.
2. En Windows, abre Descargas → clic derecho en ZIP → **Extraer todo**.
3. Dentro de la carpeta verifica que existan `README.md`, `datos`, `sql`, `scripts`, `notebooks`, `figuras` y `wiki`.
4. No cargues el archivo ZIP cerrado a la página principal de GitHub; hay que subir las carpetas y archivos interiores.

## B. Ejecutar el Notebook en Google Colab (recomendado para cumplir el requisito colaborativo)
1. Ingresa a https://colab.research.google.com/ y entra con tu cuenta.
2. Selecciona **Archivo → Subir notebook**.
3. Busca `notebooks/Proyecto_Final_EPP_IA.ipynb` dentro de la carpeta extraída.
4. Selecciona **Entorno de ejecución → Ejecutar todas**. Confirma únicamente si confías en el archivo descargado.
5. En la primera celda, Colab pedirá tres archivos. Selecciona los tres juntos: `datos/inspecciones_epp_sinteticas_1000.csv`, `sql/01_crear_base_datos.sql`, `sql/02_insertar_datos.sql`. En Windows puedes seleccionarlos con Ctrl, aunque estén en distintas carpetas tendrás que copiarlos previamente a una misma carpeta auxiliar para seleccionarlos juntos, o cargarlos uno a uno y volver a ejecutar la primera celda.
6. Observa salidas: 1 000 filas; 5 áreas; 10 actividades; 1 000 filas finales; 5 gráficos; comparativa de modelos.
7. La última celda crea un ZIP de resultados. Descárgalo si deseas conservar tu nueva ejecución.
8. Si alguna celda presenta un error, no continúes a GitHub hasta resolverlo.
9. En Colab selecciona **Archivo → Guardar una copia en Drive** (opcional); al compartir la copia asegúrate de que las personas con enlace tengan acceso de lector.

## C. Crear un repositorio GitHub
1. Ve a https://github.com/ e inicia sesión.
2. Pulsa el signo **+** → **New repository**.
3. Nombre: `proyecto-final-epp-ia-utpl`.
4. Selecciona **Public** y marca **Add a README** (si aparece); pulsa **Create repository**.
5. En el nuevo repositorio, pulsa **Add file → Upload files**. Desde la carpeta extraída, arrastra `datos`, `sql`, `scripts`, `notebooks`, `figuras`, `wiki` más `README.md`, `requirements.txt` y esta guía; conserva las carpetas si GitHub permite arrastrarlas. Si tu navegador no admite carpetas, crea las rutas por separado, o usa GitHub Desktop para publicar la carpeta entera.
6. Al pie pulsa **Commit changes**. Verifica que aparecen los archivos dentro de cada carpeta.
7. Abre el Notebook desde el repositorio: deben visualizarse celdas, tablas y gráficos ejecutados.

## D. Crear la Wiki requerida
1. En GitHub, abre el repositorio → pestaña **Wiki**. Si no aparece, ve a **Settings → General → Features** y activa **Wikis**.
2. En Wiki pulsa **Create the first page**. Ponle título `Informe académico final`.
3. En tu computadora, abre el archivo `wiki/INFORME_WIKI.md` con Bloc de notas y copia todo su contenido.
4. En el editor de Wiki selecciona Markdown y pega el texto. Comprueba los títulos y tablas.
5. Para incluir las figuras, edita la página y sube cada imagen con el editor (si la interfaz lo permite) o usa los vínculos directos de los archivos PNG desde el repositorio; las imágenes están en `figuras/`.
6. Pulsa **Save Page**. Abre la Wiki publicada en una ventana privada para comprobar visibilidad.

## E. Entregar en Canvas
1. Vuelve a la actividad `[AAAB1-20%] Trabajo académico final escrito`.
2. Pulsa **Presentar tarea**.
3. Si acepta URL, pega el enlace público al repositorio y el enlace a la Wiki. Si acepta archivos, adjunta el ZIP como respaldo y el PDF del informe si lo necesitas, además de escribir los enlaces en el comentario.
4. Verifica que el enlace abre el Notebook, archivos SQL y la Wiki sin iniciar sesión.
5. Pulsa **Enviar tarea** y confirma que Canvas indica entrega realizada antes del sábado 28/11/2026 a las 23:59.

## Lista final de rúbrica (10 puntos)
- [ ] SQL crea ambas entidades completas (2,5).
- [ ] SQL inserta datos en ambas entidades (2,5).
- [ ] Notebook consulta ambas entidades con `pd.read_sql_query` e integra los datos (2,5).
- [ ] Notebook contiene gráficos con Matplotlib y se visualizan correctamente (2,5).
- [ ] GitHub contiene CSV inicial, SQL, script, Notebook y CSV final.
- [ ] Wiki contiene introducción, marco teórico, datos, pasos, gráficos, conclusiones y bibliografía.
- [ ] Enlaces públicos y entrega de Canvas confirmada.
