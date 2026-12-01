-- Question: How many kilometers of railway are located within each county?

-- Query 2: Railway Length by County
-- Purpose: Calculate the total length of railways in each county

-- Requirements:
-- - Use adminareas_a for counties (fclass = 'admin_level6')
-- - Use railways for railway line features
-- - Use ST_Intersects to join railways to counties
-- - Use ST_Intersection to clip railway geometries to county boundaries
-- - Use ST_Length(geom::geography) for accurate geodesic distance on WGS84
-- - Convert meters to kilometers (divide by 1,000)
-- - Group results by county name
-- - Include geom column for spatial visualization

-- Expected Output:
-- - county_name
-- - railway_length_km
-- - geom

SELECT
    aa.name AS county_name,
    COALESCE(SUM(ST_Length(ST_Intersection(r.geom, aa.geom)::geography)) / 1000, 0) AS railway_length_km,
    aa.geom
FROM
    adminareas_a AS aa
JOIN
    railways AS r ON ST_Intersects(aa.geom, r.geom)
WHERE
    aa.fclass = 'admin_level6'
GROUP BY
    aa.name,
    aa.geom
ORDER BY
    railway_length_km DESC;