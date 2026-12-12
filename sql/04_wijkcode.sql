-- 1. Voeg een extra unieke code (UUID) en de automatische wijknaam-kolom toe
ALTER TABLE wijken ADD COLUMN IF NOT EXISTS wijk_uuid UUID DEFAULT gen_random_uuid();
ALTER TABLE wijken ADD COLUMN IF NOT EXISTS auto_naam VARCHAR(100);

-- 2. Vul beide kolommen direct voor de wijken die je al eerder hebt getekend
UPDATE wijken 
SET wijk_uuid = gen_random_uuid() 
WHERE wijk_uuid IS NULL;

UPDATE wijken 
SET auto_naam = 'wijk-' || id 
WHERE auto_naam IS NULL;

-- 3. Maak een triggerfunctie die 'wijk-' + het ID invult bij nieuwe objecten
CREATE OR REPLACE FUNCTION vul_auto_wijknaam()
RETURNS TRIGGER AS $$
BEGIN
    -- Omdat 'id' een SERIAL is, heeft PostGIS deze al gegenereerd vóór de BEFORE INSERT trigger
    IF NEW.auto_naam IS NULL OR NEW.auto_naam = '' THEN
        NEW.auto_naam := 'wijk-' || NEW.id;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 4. Koppel de trigger aan de tabel 'wijken'
DROP TRIGGER IF EXISTS trg_wijken_auto_naam ON wijken;
CREATE TRIGGER trg_wijken_auto_naam
BEFORE INSERT OR UPDATE ON wijken
FOR EACH ROW EXECUTE FUNCTION vul_auto_wijknaam();