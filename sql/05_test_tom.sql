-- 1. Maak de tabel veilig aan (lowercase is standaard in Postgres om gedoe met hoofdletters in GeoServer/QGIS te voorkomen)
CREATE TABLE IF NOT EXISTS test_tom (
    id SERIAL PRIMARY KEY,
    naam VARCHAR(100),
    hoogte DOUBLE PRECISION,
    geom GEOMETRY(Point, 28992)
);

-- 2. Voeg een ruimtelijke index toe voor snelle weergave in QGIS en GeoServer
CREATE INDEX IF NOT EXISTS idx_test_tom_geom ON test_tom USING GIST (geom);
