"""Reconstruye una base SQLite reproducible a partir de los dos archivos SQL."""
from pathlib import Path
import sqlite3

ROOT = Path(__file__).resolve().parents[1]
DEST = ROOT / 'datos' / 'seguridad_industrial.db'
DEST.parent.mkdir(parents=True, exist_ok=True)
if DEST.exists():
    DEST.unlink()  # evita mantener tablas obsoletas en reconstrucciones
with sqlite3.connect(DEST) as connection:
    connection.executescript((ROOT / 'sql' / '01_crear_base_datos.sql').read_text(encoding='utf-8'))
    connection.executescript((ROOT / 'sql' / '02_insertar_datos.sql').read_text(encoding='utf-8'))
    n_areas = connection.execute('SELECT COUNT(*) FROM areas').fetchone()[0]
    n_actividades = connection.execute('SELECT COUNT(*) FROM actividades').fetchone()[0]
assert n_areas == 5 and n_actividades == 10
print('Base creada:', DEST, '| Áreas:', n_areas, '| Actividades:', n_actividades)
