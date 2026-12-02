
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 23_inspect_all_season_examples.sql
-- OBJETIVO: Obtener ejemplos de las cuatro temporadas
-- =====================================================

WITH seasons AS (
    SELECT
        s."MarketID",
        s."MarketName",
        v.season,
        v.date_value,
        v.time_value
    FROM public.staging_farmers_markets s
    CROSS JOIN LATERAL (
        VALUES
            (1, s."Season1Date", s."Season1Time"),
            (2, s."Season2Date", s."Season2Time"),
            (3, s."Season3Date", s."Season3Time"),
            (4, s."Season4Date", s."Season4Time")
    ) AS v(season, date_value, time_value)
),

ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY season
            ORDER BY "MarketID"
        ) AS rn
    FROM seasons
    WHERE (
        date_value IS NOT NULL
        AND TRIM(date_value) <> ''
        AND date_value NOT LIKE 'Missing[%'
    )
    OR (
        time_value IS NOT NULL
        AND TRIM(time_value) <> ''
        AND time_value NOT LIKE 'Missing[%'
    )
)

SELECT
    "MarketID",
    "MarketName",
    season AS numero_temporada,
    date_value,
    time_value
FROM ranked
WHERE rn <= 3
ORDER BY season, "MarketID";
