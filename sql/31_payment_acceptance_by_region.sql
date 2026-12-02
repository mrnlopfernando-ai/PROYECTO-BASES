
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 31_payment_acceptance_by_region.sql
-- OBJETIVO: Comparar métodos de pago por estado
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

payment_counts AS (
    SELECT
        mr.region,
        pm.payment_name,
        COUNT(DISTINCT mp.market_id) AS accepting_markets
    FROM market_regions mr
    JOIN public.market_payment mp
        ON mp.market_id = mr.market_id
    JOIN public.payment_method pm
        ON pm.payment_id = mp.payment_id
    GROUP BY mr.region, pm.payment_name
),

ranked_payments AS (
    SELECT
        pc.region,
        pc.payment_name,
        pc.accepting_markets,
        rt.total_markets,

        ROUND(
            100.0 * pc.accepting_markets /
            rt.total_markets,
            2
        ) AS acceptance_percentage,

        DENSE_RANK() OVER (
            PARTITION BY pc.region
            ORDER BY pc.accepting_markets DESC
        ) AS payment_rank

    FROM payment_counts pc
    JOIN region_totals rt
        ON rt.region = pc.region
)

SELECT
    region,
    payment_rank,
    payment_name,
    accepting_markets,
    total_markets,
    acceptance_percentage

FROM ranked_payments
ORDER BY region, payment_rank, payment_name;
