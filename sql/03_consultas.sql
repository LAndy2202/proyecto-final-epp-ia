-- Consultas de ambas entidades para evidenciar manejo de SQLite.
SELECT * FROM areas ORDER BY id_area;
SELECT * FROM actividades ORDER BY id_actividad;
SELECT riesgo_referencia, COUNT(*) AS total_actividades FROM actividades GROUP BY riesgo_referencia;
