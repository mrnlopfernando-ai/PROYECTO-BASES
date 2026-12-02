
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 17_audit_multivalued_statuses.sql
-- OBJETIVO: Analizar estados de productos y pagos
-- =====================================================

SELECT
    grupo,
    atributo,
    COUNT(*) AS total_registros,

    COUNT(*) FILTER (
        WHERE UPPER(TRIM(valor)) = 'TRUE'
    ) AS valor_true,

    COUNT(*) FILTER (
        WHERE UPPER(TRIM(valor)) = 'FALSE'
    ) AS valor_false,

    COUNT(*) FILTER (
        WHERE valor IS NULL
           OR TRIM(valor) = ''
           OR valor LIKE 'Missing[%'
    ) AS valor_missing

FROM public.staging_farmers_markets s

CROSS JOIN LATERAL (
    VALUES
        ('Productos', 'BakedGoods', s."BakedGoods"),
        ('Productos', 'Cheese', s."Cheese"),
        ('Productos', 'Crafts', s."Crafts"),
        ('Productos', 'Flowers', s."Flowers"),
        ('Productos', 'Eggs', s."Eggs"),
        ('Productos', 'Seafood', s."Seafood"),
        ('Productos', 'Herbs', s."Herbs"),
        ('Productos', 'Vegetables', s."Vegetables"),
        ('Productos', 'Honey', s."Honey"),
        ('Productos', 'Jams', s."Jams"),
        ('Productos', 'Maple', s."Maple"),
        ('Productos', 'Meat', s."Meat"),
        ('Productos', 'Nursery', s."Nursery"),
        ('Productos', 'Nuts', s."Nuts"),
        ('Productos', 'Plants', s."Plants"),
        ('Productos', 'Poultry', s."Poultry"),
        ('Productos', 'Prepared', s."Prepared"),
        ('Productos', 'Soap', s."Soap"),
        ('Productos', 'Trees', s."Trees"),
        ('Productos', 'Wine', s."Wine"),
        ('Productos', 'Coffee', s."Coffee"),
        ('Productos', 'Beans', s."Beans"),
        ('Productos', 'Fruits', s."Fruits"),
        ('Productos', 'Grains', s."Grains"),
        ('Productos', 'Juices', s."Juices"),
        ('Productos', 'Mushrooms', s."Mushrooms"),
        ('Productos', 'PetFood', s."PetFood"),
        ('Productos', 'Tofu', s."Tofu"),
        ('Productos', 'WildHarvested', s."WildHarvested"),

        ('Pagos', 'Credit', s."Credit"),
        ('Pagos', 'WIC', s."WIC"),
        ('Pagos', 'WICcash', s."WICcash"),
        ('Pagos', 'SFMNP', s."SFMNP"),
        ('Pagos', 'SNAP', s."SNAP")
) AS atributos(grupo, atributo, valor)

GROUP BY grupo, atributo
ORDER BY grupo, atributo;
