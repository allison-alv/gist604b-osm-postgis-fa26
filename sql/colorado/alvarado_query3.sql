-- Question: Which cities or towns have the highest count of nearby hospitals and clinics within 1,000 meters?

-- Query 3: Populated Places Near Healthcare Facilities
-- Purpose: Identify cities and towns with high proximity to hospitals and clinics

-- Requirements:
-- - Use places_a for populated place polygon features
-- - Use pois for point features
-- - Filter POIs where fclass IN ('hospital', 'clinic')
-- - Use ST_DWithin to find healthcare facilities within 1,000 meters of populated place boundaries
-- - Use a CTE to isolate healthcare facility locations
-- - Count the number of UNIQUE healthcare facilities near each place (avoid double counting)
-- - Exclude places with no name
-- - Filter to include only places with more than 5 nearby healthcare facilities
-- - Group by place name ONLY (aggregate geometries using ST_Union)
-- - Order results by facility count (highest first)
-- - Include geom column for spatial visualization in GeoPandas

WITH healthcare_pois AS (
    SELECT
        geom
    FROM
        pois
    WHERE
        fclass IN ('hospital', 'clinic')
)

SELECT
    pl.name AS place_name,
    COUNT(DISTINCT h.geom) AS nearby_healthcare_count,
    ST_Union(pl.geom) AS geom
FROM
    places_a AS pl
JOIN
    healthcare_pois AS h
    ON ST_DWithin(h.geom::geography, pl.geom::geography, 1000)
WHERE
    pl.name IS NOT NULL
    AND pl.fclass IN ('city', 'town')
GROUP BY
    pl.name
HAVING
    COUNT(DISTINCT h.geom) > 5
ORDER BY
    nearby_healthcare_count DESC;