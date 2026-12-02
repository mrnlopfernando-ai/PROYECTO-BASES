
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 14_investigate_city_dependency_violation.sql
-- OBJETIVO: Identificar la excepción de CityName + State
-- =====================================================

WITH geography AS (
    SELECT
        "MarketID",
        TRIM("City") AS city_name,
        (regexp_match(
            "CityEntity",
            'Entity\["City", \{"[^"]+", "([^"]+)"'
        ))[1] AS city_state,
        "CityEntity" AS city_entity
    FROM public.staging_farmers_markets
)

SELECT
    city_name,
    city_state,
    COUNT(DISTINCT city_entity) AS entities_distintas,
    STRING_AGG(
        DISTINCT city_entity,
        E'\n'
        ORDER BY city_entity
    ) AS entidades_encontradas,
    COUNT(*) AS registros,
    STRING_AGG(
        DISTINCT "MarketID"::TEXT,
        ', '
        ORDER BY "MarketID"::TEXT
    ) AS market_ids

FROM geography
WHERE city_name IS NOT NULL
  AND city_state IS NOT NULL
  AND city_entity IS NOT NULL
GROUP BY city_name, city_state
HAVING COUNT(DISTINCT city_entity) > 1;
