DO $$
BEGIN
    CREATE TYPE launch_type_enum AS ENUM ('AUTOMATION', 'MANUAL');
EXCEPTION
    WHEN duplicate_object THEN NULL;
END $$;

ALTER TABLE launch ADD COLUMN IF NOT EXISTS launch_type launch_type_enum;
UPDATE launch SET launch_type = 'AUTOMATION' WHERE launch_type IS NULL;
ALTER TABLE launch ALTER COLUMN launch_type SET DEFAULT 'AUTOMATION';
ALTER TABLE launch ALTER COLUMN launch_type SET NOT NULL;