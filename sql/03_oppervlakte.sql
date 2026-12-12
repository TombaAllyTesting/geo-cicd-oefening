-- 1. Voeg de nieuwe kolom veilig toe (bestaande data blijft behouden)
ALTER TABLE wijken ADD COLUMN IF NOT EXISTS oppervlakte_m2 NUMERIC;

-- 2. Bereken direct de oppervlakte voor de wijken die je al getekend had
UPDATE wijken 
SET oppervlakte_m2 = ROUND(ST_Area(geom)::numeric, 2)
WHERE oppervlakte_m2 IS NULL AND geom IS NOT NULL;

-- 3. Maak een functie die bij elke nieuwe tekening of aanpassing de oppervlakte berekent
CREATE OR REPLACE FUNCTION bereken_oppervlakte()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.geom IS NOT NULL THEN
        NEW.oppervlakte_m2 := ROUND(ST_Area(NEW.geom)::numeric, 2);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 4. Koppel de functie als trigger aan de tabel 'wijken'
DROP TRIGGER IF EXISTS trg_wijken_oppervlakte ON wijken;
CREATE TRIGGER trg_wijken_oppervlakte
BEFORE INSERT OR UPDATE ON wijken
FOR EACH ROW EXECUTE FUNCTION bereken_oppervlakte();
