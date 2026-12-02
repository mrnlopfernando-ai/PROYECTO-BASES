
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 29_market_distribution_by_region.sql
-- OBJETIVO: Distribución de mercados por estado
-- =====================================================

WITH market_regions AS (
    SELECT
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

region_counts AS (
    SELECT
        region,
        COUNT(*) AS total_markets
    FROM market_regions
    GROUP BY region
)

SELECT
    region,
    total_markets,
    ROUND(
        100.0 * total_markets /
        SUM(total_markets) OVER (),
        2
    ) AS percentage,
    DENSE_RANK() OVER (
        ORDER BY total_markets DESC
    ) AS regional_rank

FROM region_counts
ORDER BY regional_rank, region;
