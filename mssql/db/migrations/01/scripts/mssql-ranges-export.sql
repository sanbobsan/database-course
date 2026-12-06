-- Классная работа
-- Перенос ТОЛЬКО используемых единиц измерения
-- Есть DDL, но не попадает в основу бд

-- ВЕРСИЯ БД: 01

SELECT 'ALTER TABLE dwh.dim_ranges' + CHAR(13) + CHAR(10)
     + 'ADD COLUMN IF NOT EXISTS is_active BOOLEAN NOT NULL DEFAULT FALSE;' 

WITH size_ids AS (
    SELECT SizeID as size_id
    FROM product
    UNION
    SELECT sizeid as size_id
    FROM journal
),
base_size_ids AS (
    SELECT DISTINCT s.BaseSizeID
    FROM size_ids p
    RIGHT JOIN size s ON s.ID = p.size_id
    WHERE s.BaseSizeID IS NOT NULL
)
SELECT 'UPDATE dwh.dim_ranges SET is_active = TRUE WHERE external_id = '
     + CAST(id AS VARCHAR(20))
     + ';' AS sql
FROM bm_classifierSizes s
RIGHT JOIN base_size_ids b ON b.BaseSizeID = s.ID;


DO $$
BEGIN
    ALTER TABLE dwh.dim_ranges
    ADD COLUMN IF NOT EXISTS is_active BOOLEAN NOT NULL DEFAULT FALSE;

    UPDATE dwh.dim_ranges SET is_active = TRUE WHERE external_id = 111;
    UPDATE dwh.dim_ranges SET is_active = TRUE WHERE external_id = 126;
    UPDATE dwh.dim_ranges SET is_active = TRUE WHERE external_id = 163;
    UPDATE dwh.dim_ranges SET is_active = TRUE WHERE external_id = 642;
    UPDATE dwh.dim_ranges SET is_active = TRUE WHERE external_id = 796;
END $$