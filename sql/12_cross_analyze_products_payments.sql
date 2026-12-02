
WITH per_market AS (
    SELECT
        s."MarketID",

        (
            SELECT COUNT(*)
            FROM (VALUES
                (s."BakedGoods"), (s."Cheese"), (s."Crafts"),
                (s."Flowers"), (s."Eggs"), (s."Seafood"),
                (s."Herbs"), (s."Vegetables"), (s."Honey"),
                (s."Jams"), (s."Maple"), (s."Meat"),
                (s."Nursery"), (s."Nuts"), (s."Plants"),
                (s."Poultry"), (s."Prepared"), (s."Soap"),
                (s."Trees"), (s."Wine"), (s."Coffee"),
                (s."Beans"), (s."Fruits"), (s."Grains"),
                (s."Juices"), (s."Mushrooms"), (s."PetFood"),
                (s."Tofu"), (s."WildHarvested")
            ) AS p(value)
            WHERE UPPER(TRIM(COALESCE(p.value, ''))) = 'TRUE'
        ) AS product_count,

        (
            SELECT COUNT(*)
            FROM (VALUES
                (s."Credit"), (s."WIC"), (s."WICcash"),
                (s."SFMNP"), (s."SNAP")
            ) AS m(value)
            WHERE UPPER(TRIM(COALESCE(m.value, ''))) = 'TRUE'
        ) AS payment_count

    FROM public.staging_farmers_markets s
)

SELECT
    COUNT(*) AS total_mercados,

    COUNT(*) FILTER (
        WHERE product_count > 1 AND payment_count > 1
    ) AS varios_productos_y_varios_pagos,

    COUNT(*) FILTER (
        WHERE product_count > 1 AND payment_count <= 1
    ) AS solo_varios_productos,

    COUNT(*) FILTER (
        WHERE product_count <= 1 AND payment_count > 1
    ) AS solo_varios_pagos,

    COUNT(*) FILTER (
        WHERE product_count <= 1 AND payment_count <= 1
    ) AS ninguno_de_los_dos

FROM per_market;
