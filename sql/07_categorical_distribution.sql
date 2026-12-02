
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 07_categorical_distribution.sql
-- OBJETIVO: Analizar distribuciones categoricas
-- =====================================================

WITH categorias AS (
    SELECT
        campos.atributo,
        CASE
            WHEN campos.valor IS NULL THEN 'SQL NULL'
            WHEN campos.valor = 'Missing["Unknown"]' THEN 'Unknown'
            WHEN campos.valor = 'Missing["NotAvailable"]' THEN 'Not Available'
            WHEN campos.atributo = 'State' THEN
                COALESCE(
                    (regexp_match(
                        campos.valor,
                        'Entity\["AdministrativeDivision", \{"([^"]+)"'
                    ))[1],
                    campos.valor
                )
            ELSE TRIM(campos.valor)
        END AS categoria
    FROM public.staging_farmers_markets t
    CROSS JOIN LATERAL jsonb_each_text(to_jsonb(t))
        AS campos(atributo, valor)
    WHERE campos.atributo IN (
        'State', 'Location',
        'Credit', 'WIC', 'WICcash', 'SFMNP', 'SNAP',
        'Organic', 'BakedGoods', 'Cheese', 'Crafts',
        'Flowers', 'Eggs', 'Seafood', 'Herbs',
        'Vegetables', 'Honey', 'Jams', 'Maple',
        'Meat', 'Nursery', 'Nuts', 'Plants',
        'Poultry', 'Prepared', 'Soap', 'Trees',
        'Wine', 'Coffee', 'Beans', 'Fruits',
        'Grains', 'Juices', 'Mushrooms', 'PetFood',
        'Tofu', 'WildHarvested'
    )
)

SELECT
    atributo,
    categoria,
    COUNT(*) AS cantidad_registros,
    ROUND(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER (PARTITION BY atributo),
        2
    ) AS porcentaje
FROM categorias
GROUP BY atributo, categoria
ORDER BY atributo, cantidad_registros DESC;
