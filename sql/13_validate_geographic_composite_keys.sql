
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 13_validate_geographic_composite_keys.sql
-- OBJETIVO: Validar llaves geográficas compuestas
-- =====================================================

WITH geography AS (
    SELECT
        TRIM("City") AS city_name,
        (regexp_match(
            "CityEntity",
            'Entity\["City", \{"[^"]+", "([^"]+)"'
        ))[1] AS city_state,
        "CityEntity" AS city_entity,

        (regexp_match(
            "County",
            'Entity\["AdministrativeDivision", \{"([^"]+)", "([^"]+)"'
        ))[1] AS county_name,
        (regexp_match(
            "County",
            'Entity\["AdministrativeDivision", \{"([^"]+)", "([^"]+)"'
        ))[2] AS county_state,
        "County" AS county_entity

    FROM public.staging_farmers_markets
),

city_groups AS (
    SELECT
        city_name,
        city_state,
        COUNT(DISTINCT city_entity) AS entities_distintas
    FROM geography
    WHERE city_name IS NOT NULL
      AND city_state IS NOT NULL
      AND city_entity IS NOT NULL
    GROUP BY city_name, city_state
),

county_groups AS (
    SELECT
        county_name,
        county_state,
        COUNT(DISTINCT county_entity) AS entities_distintas
    FROM geography
    WHERE county_name IS NOT NULL
      AND county_state IS NOT NULL
      AND county_entity IS NOT NULL
    GROUP BY county_name, county_state
)

SELECT
    'Ciudad + estado -> CityEntity' AS dependencia,
    COUNT(*) AS combinaciones_evaluadas,
    COUNT(*) FILTER (
        WHERE entities_distintas > 1
    ) AS combinaciones_que_no_cumplen
FROM city_groups

UNION ALL

SELECT
    'Condado + estado -> County',
    COUNT(*),
    COUNT(*) FILTER (
        WHERE entities_distintas > 1
    )
FROM county_groups;
