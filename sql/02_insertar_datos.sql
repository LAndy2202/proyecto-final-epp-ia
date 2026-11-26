-- Inserta datos de referencia simulados para LAS DOS entidades.
BEGIN TRANSACTION;
INSERT OR REPLACE INTO areas VALUES (1, 'Mecanizado', 'Producción', 'Taller mecánico');
INSERT OR REPLACE INTO areas VALUES (2, 'Soldadura', 'Producción', 'Taller de soldadura');
INSERT OR REPLACE INTO areas VALUES (3, 'Laboratorio', 'Formación', 'Laboratorio técnico');
INSERT OR REPLACE INTO areas VALUES (4, 'Mantenimiento', 'Soporte', 'Taller de mantenimiento');
INSERT OR REPLACE INTO areas VALUES (5, 'Almacén', 'Logística', 'Almacén industrial');
INSERT OR REPLACE INTO actividades VALUES (1, 'Corte de materiales', 'Mecanizado', 'Alto');
INSERT OR REPLACE INTO actividades VALUES (2, 'Torneado', 'Mecanizado', 'Alto');
INSERT OR REPLACE INTO actividades VALUES (3, 'Montaje de componentes', 'Montaje', 'Medio');
INSERT OR REPLACE INTO actividades VALUES (4, 'Inspección de equipos', 'Inspección', 'Bajo');
INSERT OR REPLACE INTO actividades VALUES (5, 'Soldadura de piezas', 'Soldadura', 'Alto');
INSERT OR REPLACE INTO actividades VALUES (6, 'Limpieza técnica', 'Mantenimiento', 'Medio');
INSERT OR REPLACE INTO actividades VALUES (7, 'Operación de maquinaria', 'Producción', 'Alto');
INSERT OR REPLACE INTO actividades VALUES (8, 'Movimiento de materiales', 'Logística', 'Medio');
INSERT OR REPLACE INTO actividades VALUES (9, 'Práctica de laboratorio', 'Formación', 'Medio');
INSERT OR REPLACE INTO actividades VALUES (10, 'Verificación de calidad', 'Calidad', 'Bajo');
COMMIT;
