
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 30_top_products_by_region.sql
-- OBJETIVO: Identificar los productos más ofrecidos
--           en cada estado o territorio
-- =====================================================

WITH market_regions AS (
    SELECT
        market_id,
        product_info_available,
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

known_market_totals AS (
    SELECT
        region,
        COUNT(*) AS known_markets
    FROM market_regions
    WHERE product_info_available = TRUE
    GROUP BY region
),

product_counts AS (
    SELECT
        mr.region,
        p.product_name,
        COUNT(DISTINCT mp.market_id) AS markets_offering
    FROM market_regions mr
    JOIN public.market_product mp
        ON mp.market_id = mr.market_id
    JOIN public.product p
        ON p.product_id = mp.product_id
    WHERE mr.product_info_available = TRUE
    GROUP BY mr.region, p.product_name
),

ranked_products AS (
    SELECT
        pc.region,
        pc.product_name,
        pc.markets_offering,
        kt.known_markets,

        ROUND(
            100.0 * pc.markets_offering /
            kt.known_markets,
            2
        ) AS percentage,

        DENSE_RANK() OVER (
            PARTITION BY pc.region
            ORDER BY pc.markets_offering DESC
        ) AS product_rank

    FROM product_counts pc
    JOIN known_market_totals kt
        ON kt.region = pc.region
)

SELECT
    region,
    product_rank,
    product_name,
    markets_offering,
    known_markets,
    percentage

FROM ranked_products
WHERE product_rank <= 5
ORDER BY region, product_rank, product_name;
