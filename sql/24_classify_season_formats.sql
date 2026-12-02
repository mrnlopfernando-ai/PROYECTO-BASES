
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 24_classify_season_formats.sql
-- OBJETIVO: Clasificar formatos de fechas y horarios
-- =====================================================

WITH seasons AS (
    SELECT
        s."MarketID",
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
    season AS numero_temporada,

    COUNT(*) AS total_registros,

    COUNT(*) FILTER (
        WHERE date_value LIKE 'Interval[%'
    ) AS fechas_intervalo,

    COUNT(*) FILTER (
        WHERE date_value LIKE 'DateObject[%'
    ) AS fechas_individuales,

    COUNT(*) FILTER (
        WHERE date_value IS NULL
           OR TRIM(date_value) = ''
           OR date_value LIKE 'Missing[%'
    ) AS fechas_missing,

    COUNT(*) FILTER (
        WHERE date_value IS NOT NULL
          AND TRIM(date_value) <> ''
          AND date_value NOT LIKE 'Missing[%'
          AND date_value NOT LIKE 'Interval[%'
          AND date_value NOT LIKE 'DateObject[%'
    ) AS otros_formatos_fecha,

    COUNT(*) FILTER (
        WHERE time_value LIKE 'Missing[%'
           OR time_value IS NULL
           OR TRIM(time_value) = ''
    ) AS horarios_missing,

    COUNT(*) FILTER (
        WHERE time_value NOT LIKE 'Missing[%'
          AND time_value IS NOT NULL
          AND TRIM(time_value) <> ''
          AND POSITION(';' IN time_value) > 0
    ) AS horarios_multiples,

    COUNT(*) FILTER (
        WHERE time_value NOT LIKE 'Missing[%'
          AND time_value IS NOT NULL
          AND TRIM(time_value) <> ''
          AND POSITION(';' IN time_value) = 0
    ) AS horarios_simples

FROM seasons
GROUP BY season
ORDER BY season;
