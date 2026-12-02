
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 26_create_normalized_schema.sql
-- OBJETIVO: Crear el esquema relacional normalizado
-- =====================================================

BEGIN;

-- 1. Tabla principal de mercados
CREATE TABLE IF NOT EXISTS public.market (
    market_id BIGINT PRIMARY KEY,
    market_name TEXT,
    website TEXT,
    facebook TEXT,
    twitter TEXT,
    youtube TEXT,
    other_media TEXT,
    address TEXT,
    city TEXT,
    city_entity TEXT,
    county TEXT,
    state TEXT,
    zip TEXT,
    coordinates TEXT,
    location TEXT,
    organic TEXT,
    update_time TEXT,

    -- TRUE: conocemos los 29 atributos de productos.
    -- FALSE: los 29 atributos están Missing.
    product_info_available BOOLEAN NOT NULL
);

-- 2. Catálogo de productos
CREATE TABLE IF NOT EXISTS public.product (
    product_id SMALLINT PRIMARY KEY,
    product_name TEXT NOT NULL UNIQUE
);

-- 3. Relación entre mercados y productos
CREATE TABLE IF NOT EXISTS public.market_product (
    market_id BIGINT NOT NULL,
    product_id SMALLINT NOT NULL,

    PRIMARY KEY (market_id, product_id),

    FOREIGN KEY (market_id)
        REFERENCES public.market(market_id)
        ON DELETE CASCADE,

    FOREIGN KEY (product_id)
        REFERENCES public.product(product_id)
);

-- 4. Catálogo de métodos de pago
CREATE TABLE IF NOT EXISTS public.payment_method (
    payment_id SMALLINT PRIMARY KEY,
    payment_name TEXT NOT NULL UNIQUE
);

-- 5. Relación entre mercados y métodos de pago
CREATE TABLE IF NOT EXISTS public.market_payment (
    market_id BIGINT NOT NULL,
    payment_id SMALLINT NOT NULL,

    PRIMARY KEY (market_id, payment_id),

    FOREIGN KEY (market_id)
        REFERENCES public.market(market_id)
        ON DELETE CASCADE,

    FOREIGN KEY (payment_id)
        REFERENCES public.payment_method(payment_id)
);

-- 6. Temporadas de cada mercado
CREATE TABLE IF NOT EXISTS public.market_season (
    market_id BIGINT NOT NULL,
    season_number SMALLINT NOT NULL,
    date_expression TEXT,

    PRIMARY KEY (market_id, season_number),

    CHECK (season_number BETWEEN 1 AND 4),

    FOREIGN KEY (market_id)
        REFERENCES public.market(market_id)
        ON DELETE CASCADE
);

-- 7. Horarios individuales de cada temporada
CREATE TABLE IF NOT EXISTS public.market_season_schedule (
    market_id BIGINT NOT NULL,
    season_number SMALLINT NOT NULL,
    schedule_number SMALLINT NOT NULL,
    schedule_text TEXT NOT NULL,

    PRIMARY KEY (
        market_id,
        season_number,
        schedule_number
    ),

    CHECK (schedule_number > 0),

    FOREIGN KEY (market_id, season_number)
        REFERENCES public.market_season(
            market_id,
            season_number
        )
        ON DELETE CASCADE
);

COMMIT;
