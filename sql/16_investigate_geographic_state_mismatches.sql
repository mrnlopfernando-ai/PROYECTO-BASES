
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 16_investigate_geographic_state_mismatches.sql
-- OBJETIVO: Detectar discrepancias geográficas reales
--           en registros de estados de EE. UU.
-- =====================================================

WITH parsed AS (
    SELECT
        "MarketID",
        "MarketName",
        "State",
        "CityEntity",
        "County",

        (regexp_match(
            "State",
            'Entity\["AdministrativeDivision", \{"([^"]+)", "([^"]+)"\}\]'
        ))[1] AS state_name,

        (regexp_match(
            "State",
            'Entity\["AdministrativeDivision", \{"([^"]+)", "([^"]+)"\}\]'
        ))[2] AS state_country,

        (regexp_match(
            "CityEntity",
            'Entity\["City", \{"[^"]+", "([^"]+)", "([^"]+)"\}\]'
        ))[1] AS city_state,

        (regexp_match(
            "CityEntity",
            'Entity\["City", \{"[^"]+", "([^"]+)", "([^"]+)"\}\]'
        ))[2] AS city_country,

        (regexp_match(
            "County",
            'Entity\["AdministrativeDivision", \{"[^"]+", "([^"]+)", "([^"]+)"\}\]'
        ))[1] AS county_state,

        (regexp_match(
            "County",
            'Entity\["AdministrativeDivision", \{"[^"]+", "([^"]+)", "([^"]+)"\}\]'
        ))[2] AS county_country

    FROM public.staging_farmers_markets
),

checked AS (
    SELECT *,
        (
            city_state IS NOT NULL
            AND (
                city_state IS DISTINCT FROM state_name
                OR city_country IS DISTINCT FROM state_country
            )
        ) AS city_mismatch,

        (
            county_state IS NOT NULL
            AND (
                county_state IS DISTINCT FROM state_name
                OR county_country IS DISTINCT FROM state_country
            )
        ) AS county_mismatch

    FROM parsed
    WHERE state_name IS NOT NULL
      AND state_country = 'UnitedStates'
)

SELECT
    "MarketID",
    "MarketName",
    state_name,
    city_state,
    city_country,
    county_state,
    county_country,
    city_mismatch,
    county_mismatch

FROM checked
WHERE city_mismatch OR county_mismatch
ORDER BY "MarketID";
