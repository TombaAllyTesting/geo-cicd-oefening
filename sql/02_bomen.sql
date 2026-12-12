CREATE TABLE IF NOT EXISTS bomen (
    id SERIAL PRIMARY KEY,
    soort VARCHAR(100),
    planjaar INT,
    geom GEOMETRY(Point, 28992)
);

CREATE INDEX IF NOT EXISTS idx_bomen_geom ON bomen USING GIST (geom);
