-- Proyecto académico con datos sintéticos. SQLite 3.
PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS areas (
 id_area INTEGER PRIMARY KEY,
 nombre_area TEXT NOT NULL UNIQUE,
 proceso TEXT NOT NULL,
 descripcion TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS actividades (
 id_actividad INTEGER PRIMARY KEY,
 nombre_actividad TEXT NOT NULL UNIQUE,
 categoria TEXT NOT NULL,
 riesgo_referencia TEXT NOT NULL CHECK (riesgo_referencia IN ('Bajo','Medio','Alto'))
);
CREATE INDEX IF NOT EXISTS idx_actividades_riesgo ON actividades(riesgo_referencia);
