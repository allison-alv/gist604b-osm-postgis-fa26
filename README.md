# Assignment 5: OSM & PostGIS Spatial Analysis

**Student:** Allison Alvarado  
**Course:** GIST 604B – Open Source GIS  
**Module:** Module 5: OSM & Post GIS Spatial Analysis  
**University of Arizona**

## Project Description
This project builds a complete spatial analysis workflow combining OpenStreetMap (OSM), PostGIS, and Python across containerized database orchestration and Jupyter Notebooks. It uses Python and `shp2pgsql` to provision PostGIS databases and load Geofabrik OSM shapefiles, runs spatial SQL queries over Arizona and Colorado, and prepares outputs for visualization and interpretation.

## Tools and Technologies
- PostgreSQL / PostGIS (`postgis/postgis:15-3.3`) & Docker / Codespaces
- Python, Jupyter Notebooks, and `shp2pgsql`
- Spatial SQL (Common Table Expressions, `geography` type, spatial relationships, and area/length/density metrics)
- Geofabrik OpenStreetMap Shapefiles

## What I Did
- Forked `gist604b-osm-postgis-fa26`, launched a GitHub Codespace, and started the `postgis/postgis:15-3.3` database container on port `5432` via `docker compose up -d`.
- Developed and implemented a reusable Python setup workflow in `notebooks/setup_osm_postgis.ipynb` and `src/setup_osm_postgis.py` to create a database, enable PostGIS, download Geofabrik OSM shapefiles, and load them using `shp2pgsql`.
- Connected VS Code's PostgreSQL Explorer to the `arizona` database and tested prepared spatial SQL queries in `sql/arizona/` using `geography` measurements and Common Table Expressions (CTEs).
- Executed the SQL queries through `notebooks/osm_postgis_queries.ipynb` and inspected the query results.
- Adapted the workflow to Colorado (`notebooks/osm_postgis_colorado_alvarado.ipynb`), authored and tested three `.sql` queries (`alvarado_query1.sql`, `alvarado_query2.sql`, and `alvarado_query3.sql`) in `sql/colorado/`, and created visualizations and result interpretations for each query.

## How to View / Run
- **Start the PostGIS database:** Open a terminal in GitHub Codespaces and run `docker compose up -d`, then verify the `postgis/postgis:15-3.3` container on port `5432` with `docker ps`.
- **Connect in VS Code:** Open PostgreSQL Explorer (elephant icon), add a connection (`localhost`, port `5432`, user `postgres`, password `postgres`, database `arizona` or `colorado`), select lines in a `.sql` file, right-click, and choose **Run Query**.
- **View and run SQL queries:** Open the `.sql` files under `sql/arizona/` and `sql/colorado/` to inspect and test them directly.
- **Run the notebooks:** Open `notebooks/setup_osm_postgis.ipynb`, `notebooks/osm_postgis_queries.ipynb`, and `notebooks/osm_postgis_colorado_alvarado.ipynb`, select the Python kernel, and run the cells in sequence. Follow the steps to execute the SQL queries, and inspect the results in the notebook.


## Repository Structure

    .
    ├── .devcontainer/
    │   ├── Dockerfile
    │   └── devcontainer.json
    ├── notebooks/
    │   ├── setup_osm_postgis.ipynb
    │   └── osm_postgis_queries.ipynb
    ├── sql/
    │   └── arizona/
    │       ├── 01_osm_restaurant_distribution.sql
    │       ├── 02_osm_park_area_by_county.sql
    │       ├── 03_osm_restaurants_near_streets.sql
    │       ├── 04_osm_railway_density_by_county.sql
    │       └── 05_osm_county_amenity_synthesis.sql
    ├── src/
    │   └── setup_osm_postgis.py
    ├── docker-compose.yml
    ├── pyproject.toml
    ├── uv.lock
    └── README.md
