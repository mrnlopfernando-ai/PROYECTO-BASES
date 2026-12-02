
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 18_validate_product_missingness_pattern.sql
-- OBJETIVO: Comprobar el patrón de valores Missing
-- =====================================================

WITH per_market AS (
    SELECT
        s."MarketID",

        (
            SELECT COUNT(*)
            FROM (VALUES
                (s."BakedGoods"), (s."Beans"),
                (s."Cheese"), (s."Coffee"),
                (s."Crafts"), (s."Eggs"),
                (s."Flowers"), (s."Fruits"),
                (s."Grains"), (s."Herbs"),
                (s."Honey"), (s."Jams"),
                (s."Juices"), (s."Maple"),
                (s."Meat"), (s."Mushrooms"),
                (s."Nursery"), (s."Nuts"),
                (s."PetFood"), (s."Plants"),
                (s."Poultry"), (s."Prepared"),
                (s."Seafood"), (s."Soap"),
                (s."Tofu"), (s."Trees"),
                (s."Vegetables"), (s."WildHarvested"),
                (s."Wine")
            ) AS p(value)
            WHERE p.value IS NULL
               OR TRIM(p.value) = ''
               OR p.value LIKE 'Missing[%'
        ) AS product_missing_count,

        (
            SELECT COUNT(*)
            FROM (VALUES
                (s."Credit"), (s."WIC"),
                (s."WICcash"), (s."SFMNP"),
                (s."SNAP")
            ) AS m(value)
            WHERE m.value IS NULL
               OR TRIM(m.value) = ''
               OR m.value LIKE 'Missing[%'
        ) AS payment_missing_count

    FROM public.staging_farmers_markets s
)

SELECT
    product_missing_count,
    payment_missing_count,
    COUNT(*) AS numero_mercados

FROM per_market
GROUP BY product_missing_count, payment_missing_count
ORDER BY product_missing_count, payment_missing_count;
