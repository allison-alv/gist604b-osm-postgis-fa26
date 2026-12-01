-- Question: Which populated place polygons (places_a) represent cities or towns
-- so we can extract their boundary geometries for regional mapping and overlay analysis?


-- Query 1: Populated Place Polygons
-- Purpose: Extract city and town boundaries from populated place polygons

-- Requirements:
-- - Use places_a for polygon features
-- - Filter places where fclass IN ('city', 'town') and name is present
-- - Return raw polygon geometries with key identifiers
-- - (Optional) Clip to a specific region if needed

-- Expected Output:
-- - osm_id, name, fclass, geom

SELECT
    osm_id,
    name,
    fclass,
    geom
FROM
    places_a
WHERE
    fclass IN ('city', 'town')
    AND name IS NOT NULL;