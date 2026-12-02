
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 19_count_normalized_relationships.sql
-- OBJETIVO: Calcular relaciones para el modelo 4FN
-- =====================================================

WITH attributes AS (
    SELECT
        s."MarketID",
        'Productos' AS grupo,
        v.nombre,
        v.valor
    FROM public.staging_farmers_markets s
    CROSS JOIN LATERAL (
        VALUES
            ('BakedGoods', s."BakedGoods"),
            ('Beans', s."Beans"),
            ('Cheese', s."Cheese"),
            ('Coffee', s."Coffee"),
            ('Crafts', s."Crafts"),
            ('Eggs', s."Eggs"),
            ('Flowers', s."Flowers"),
            ('Fruits', s."Fruits"),
            ('Grains', s."Grains"),
            ('Herbs', s."Herbs"),
            ('Honey', s."Honey"),
            ('Jams', s."Jams"),
            ('Juices', s."Juices"),
            ('Maple', s."Maple"),
            ('Meat', s."Meat"),
            ('Mushrooms', s."Mushrooms"),
            ('Nursery', s."Nursery"),
            ('Nuts', s."Nuts"),
            ('PetFood', s."PetFood"),
            ('Plants', s."Plants"),
            ('Poultry', s."Poultry"),
            ('Prepared', s."Prepared"),
            ('Seafood', s."Seafood"),
            ('Soap', s."Soap"),
            ('Tofu', s."Tofu"),
            ('Trees', s."Trees"),
            ('Vegetables', s."Vegetables"),
            ('WildHarvested', s."WildHarvested"),
            ('Wine', s."Wine")
    ) AS v(nombre, valor)

    UNION ALL

    SELECT
        s."MarketID",
        'Metodos de pago',
        v.nombre,
        v.valor
    FROM public.staging_farmers_markets s
    CROSS JOIN LATERAL (
        VALUES
            ('Credit', s."Credit"),
            ('WIC', s."WIC"),
            ('WICcash', s."WICcash"),
            ('SFMNP', s."SFMNP"),
            ('SNAP', s."SNAP")
    ) AS v(nombre, valor)
)

SELECT
    grupo,
    COUNT(*) AS relaciones_evaluadas,
    COUNT(*) FILTER (
        WHERE UPPER(TRIM(valor)) = 'TRUE'
    ) AS relaciones_true,
    COUNT(*) FILTER (
        WHERE UPPER(TRIM(valor)) = 'FALSE'
    ) AS relaciones_false,
    COUNT(*) FILTER (
        WHERE valor IS NULL
           OR TRIM(valor) = ''
           OR valor LIKE 'Missing[%'
    ) AS relaciones_missing
FROM attributes
GROUP BY grupo
ORDER BY grupo;
