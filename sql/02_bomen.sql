CREATE TABLE bomen (
    id SERIAL PRIMARY KEY,
    soort VARCHAR(100),
    planjaar INT,
    geom GEOMETRY(Point, 28992)
);

INSERT INTO bomen (soort, planjaar, geom) 
VALUES 
    ('Zomereik', 2010, ST_GeomFromText('POINT(150050 450050)', 28992)),
    ('Beuk', 2018, ST_GeomFromText('POINT(150080 450020)', 28992));
