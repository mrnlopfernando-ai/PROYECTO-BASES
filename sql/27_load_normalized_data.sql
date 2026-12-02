
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 27_load_normalized_data.sql
-- OBJETIVO: Poblar las siete tablas normalizadas
-- =====================================================

BEGIN;

-- =====================================================
-- 1. CARGAR MARKET
-- =====================================================

INSERT INTO public.market (
    market_id, market_name, website, facebook, twitter,
    youtube, other_media, address, city, city_entity,
    county, state, zip, coordinates, location,
    organic, update_time, product_info_available
)
SELECT
    s."MarketID",
    s."MarketName",
    s."Website",
    s."Facebook",
    s."Twitter",
    s."YouTube",
    s."OtherMedia",
    s."Address",
    s."City",
    s."CityEntity",
    s."County",
    s."State",
    s."Zip",
    s."Coordinates",
    s."Location",
    s."Organic",
    s."UpdateTime",
    (p.missing_count = 0)
FROM public.staging_farmers_markets s
CROSS JOIN LATERAL (
    SELECT COUNT(*) FILTER (
        WHERE value IS NULL
           OR TRIM(value) = ''
           OR value LIKE 'Missing[%'
    ) AS missing_count
    FROM (VALUES
        (s."BakedGoods"), (s."Beans"), (s."Cheese"),
        (s."Coffee"), (s."Crafts"), (s."Eggs"),
        (s."Flowers"), (s."Fruits"), (s."Grains"),
        (s."Herbs"), (s."Honey"), (s."Jams"),
        (s."Juices"), (s."Maple"), (s."Meat"),
        (s."Mushrooms"), (s."Nursery"), (s."Nuts"),
        (s."PetFood"), (s."Plants"), (s."Poultry"),
        (s."Prepared"), (s."Seafood"), (s."Soap"),
        (s."Tofu"), (s."Trees"), (s."Vegetables"),
        (s."WildHarvested"), (s."Wine")
    ) AS products(value)
) p
ON CONFLICT DO NOTHING;


-- =====================================================
-- 2. CARGAR CATALOGO DE PRODUCTOS
-- =====================================================

INSERT INTO public.product (product_id, product_name)
VALUES
    (1, 'BakedGoods'),
    (2, 'Beans'),
    (3, 'Cheese'),
    (4, 'Coffee'),
    (5, 'Crafts'),
    (6, 'Eggs'),
    (7, 'Flowers'),
    (8, 'Fruits'),
    (9, 'Grains'),
    (10, 'Herbs'),
    (11, 'Honey'),
    (12, 'Jams'),
    (13, 'Juices'),
    (14, 'Maple'),
    (15, 'Meat'),
    (16, 'Mushrooms'),
    (17, 'Nursery'),
    (18, 'Nuts'),
    (19, 'PetFood'),
    (20, 'Plants'),
    (21, 'Poultry'),
    (22, 'Prepared'),
    (23, 'Seafood'),
    (24, 'Soap'),
    (25, 'Tofu'),
    (26, 'Trees'),
    (27, 'Vegetables'),
    (28, 'WildHarvested'),
    (29, 'Wine')
ON CONFLICT DO NOTHING;


-- =====================================================
-- 3. CARGAR RELACIONES MERCADO-PRODUCTO
-- =====================================================

INSERT INTO public.market_product (market_id, product_id)
SELECT
    s."MarketID",
    p.product_id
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
) AS v(product_name, status)
JOIN public.product p
    ON p.product_name = v.product_name
WHERE UPPER(TRIM(v.status)) = 'TRUE'
ON CONFLICT DO NOTHING;


-- =====================================================
-- 4. CARGAR CATALOGO DE METODOS DE PAGO
-- =====================================================

INSERT INTO public.payment_method (payment_id, payment_name)
VALUES
    (1, 'Credit'),
    (2, 'WIC'),
    (3, 'WICcash'),
    (4, 'SFMNP'),
    (5, 'SNAP')
ON CONFLICT DO NOTHING;


-- =====================================================
-- 5. CARGAR RELACIONES MERCADO-METODO DE PAGO
-- =====================================================

INSERT INTO public.market_payment (market_id, payment_id)
SELECT
    s."MarketID",
    p.payment_id
FROM public.staging_farmers_markets s
CROSS JOIN LATERAL (
    VALUES
        ('Credit', s."Credit"),
        ('WIC', s."WIC"),
        ('WICcash', s."WICcash"),
        ('SFMNP', s."SFMNP"),
        ('SNAP', s."SNAP")
) AS v(payment_name, status)
JOIN public.payment_method p
    ON p.payment_name = v.payment_name
WHERE UPPER(TRIM(v.status)) = 'TRUE'
ON CONFLICT DO NOTHING;


-- =====================================================
-- 6. CARGAR TEMPORADAS
-- =====================================================

INSERT INTO public.market_season (
    market_id,
    season_number,
    date_expression
)
SELECT
    s."MarketID",
    v.season,
    CASE
        WHEN v.date_value IS NULL
          OR TRIM(v.date_value) = ''
          OR v.date_value LIKE 'Missing[%'
        THEN NULL
        ELSE v.date_value
    END
FROM public.staging_farmers_markets s
CROSS JOIN LATERAL (
    VALUES
        (1, s."Season1Date", s."Season1Time"),
        (2, s."Season2Date", s."Season2Time"),
        (3, s."Season3Date", s."Season3Time"),
        (4, s."Season4Date", s."Season4Time")
) AS v(season, date_value, time_value)
WHERE (
    v.date_value IS NOT NULL
    AND TRIM(v.date_value) <> ''
    AND v.date_value NOT LIKE 'Missing[%'
)
OR (
    v.time_value IS NOT NULL
    AND TRIM(v.time_value) <> ''
    AND v.time_value NOT LIKE 'Missing[%'
)
ON CONFLICT DO NOTHING;


-- =====================================================
-- 7. CARGAR HORARIOS INDIVIDUALES
-- =====================================================

WITH season_times AS (
    SELECT
        s."MarketID" AS market_id,
        v.season AS season_number,
        v.time_value
    FROM public.staging_farmers_markets s
    CROSS JOIN LATERAL (
        VALUES
            (1, s."Season1Time"),
            (2, s."Season2Time"),
            (3, s."Season3Time"),
            (4, s."Season4Time")
    ) AS v(season, time_value)
    WHERE v.time_value IS NOT NULL
      AND TRIM(v.time_value) <> ''
      AND v.time_value NOT LIKE 'Missing[%'
),

split_schedules AS (
    SELECT
        st.market_id,
        st.season_number,
        TRIM(x.schedule_text) AS schedule_text,
        x.ordinality
    FROM season_times st
    CROSS JOIN LATERAL
        UNNEST(STRING_TO_ARRAY(st.time_value, ';'))
        WITH ORDINALITY AS x(schedule_text, ordinality)
),

numbered_schedules AS (
    SELECT
        market_id,
        season_number,
        ROW_NUMBER() OVER (
            PARTITION BY market_id, season_number
            ORDER BY ordinality
        )::SMALLINT AS schedule_number,
        schedule_text
    FROM split_schedules
    WHERE schedule_text <> ''
)

INSERT INTO public.market_season_schedule (
    market_id,
    season_number,
    schedule_number,
    schedule_text
)
SELECT
    market_id,
    season_number,
    schedule_number,
    schedule_text
FROM numbered_schedules
ON CONFLICT DO NOTHING;


COMMIT;
