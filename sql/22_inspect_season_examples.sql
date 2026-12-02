
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 22_inspect_season_examples.sql
-- OBJETIVO: Inspeccionar ejemplos de fechas y horarios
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
)

SELECT
    "MarketID",
    "MarketName",
    season AS numero_temporada,
    date_value,
    time_value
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
ORDER BY season, "MarketID"
LIMIT 20;
