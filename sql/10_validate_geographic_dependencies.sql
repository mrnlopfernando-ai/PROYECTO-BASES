
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 10_validate_geographic_dependencies.sql
-- OBJETIVO: Validar dependencias geograficas
-- =====================================================

WITH geography AS (
    SELECT
        TRIM("City") AS city_name,

        (regexp_match(
            "CityEntity",
            'Entity\["City", \{"[^"]+", "([^"]+)"'
        ))[1] AS city_state,

        (regexp_match(
            "County",
            'Entity\["AdministrativeDivision", \{"([^"]+)", "([^"]+)"'
        ))[1] AS county_name,

        (regexp_match(
            "County",
            'Entity\["AdministrativeDivision", \{"([^"]+)", "([^"]+)"'
        ))[2] AS county_state

    FROM public.staging_farmers_markets
),

violations AS (
    SELECT
        'City -> State' AS dependencia,
        city_name AS atributo,
        COUNT(DISTINCT city_state) AS estados_distintos,
        STRING_AGG(
            DISTINCT city_state, ', '
            ORDER BY city_state
        ) AS estados
    FROM geography
    WHERE city_name IS NOT NULL
      AND city_state IS NOT NULL
    GROUP BY city_name
    HAVING COUNT(DISTINCT city_state) > 1

    UNION ALL

    SELECT
        'County -> State',
        county_name,
        COUNT(DISTINCT county_state),
        STRING_AGG(
            DISTINCT county_state, ', '
            ORDER BY county_state
        )
    FROM geography
    WHERE county_name IS NOT NULL
      AND county_state IS NOT NULL
    GROUP BY county_name
    HAVING COUNT(DISTINCT county_state) > 1
)

SELECT *
FROM violations
ORDER BY dependencia, atributo;
