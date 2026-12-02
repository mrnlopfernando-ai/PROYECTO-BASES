
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 32_season_coverage_by_region.sql
-- OBJETIVO: Comparar temporadas de operación por región
-- =====================================================

WITH market_regions AS (
    SELECT
        market_id,
        CASE
            WHEN state LIKE 'Entity["AdministrativeDivision",%' THEN
                (regexp_match(
                    state,
                    'Entity\["AdministrativeDivision", \{"([^"]+)"'
                ))[1]

            WHEN state LIKE 'Entity["Country",%' THEN
                (regexp_match(
                    state,
                    'Entity\["Country", "([^"]+)"'
                ))[1]

            WHEN state IS NULL
              OR TRIM(state) = ''
              OR state LIKE 'Missing[%'
                THEN 'Sin información'

            ELSE state
        END AS region
    FROM public.market
),

region_totals AS (
    SELECT
        region,
        COUNT(*) AS total_markets
    FROM market_regions
    GROUP BY region
),

season_numbers AS (
    SELECT season_number
    FROM (VALUES (1), (2), (3), (4)) AS s(season_number)
),

season_counts AS (
    SELECT
        rt.region,
        sn.season_number,
        rt.total_markets,
        COUNT(DISTINCT ms.market_id) AS markets_with_season

    FROM region_totals rt
    CROSS JOIN season_numbers sn

    LEFT JOIN market_regions mr
        ON mr.region = rt.region

    LEFT JOIN public.market_season ms
        ON ms.market_id = mr.market_id
       AND ms.season_number = sn.season_number

    GROUP BY
        rt.region,
        sn.season_number,
        rt.total_markets
),

ranked_seasons AS (
    SELECT
        region,
        season_number,
        total_markets,
        markets_with_season,

        ROUND(
            100.0 * markets_with_season /
            total_markets,
            2
        ) AS coverage_percentage,

        DENSE_RANK() OVER (
            PARTITION BY region
            ORDER BY markets_with_season DESC
        ) AS season_rank

    FROM season_counts
)

SELECT
    region,
    season_number,
    total_markets,
    markets_with_season,
    coverage_percentage,
    season_rank

FROM ranked_seasons
ORDER BY region, season_number;
