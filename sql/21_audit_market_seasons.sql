
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 21_audit_market_seasons.sql
-- OBJETIVO: Auditar la información de temporadas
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
    COUNT(*) AS total_mercados,

    COUNT(*) FILTER (
        WHERE date_value IS NOT NULL
          AND TRIM(date_value) <> ''
          AND date_value NOT LIKE 'Missing[%'
    ) AS mercados_con_fecha,

    COUNT(*) FILTER (
        WHERE time_value IS NOT NULL
          AND TRIM(time_value) <> ''
          AND time_value NOT LIKE 'Missing[%'
    ) AS mercados_con_horario,

    COUNT(*) FILTER (
        WHERE date_value IS NOT NULL
          AND TRIM(date_value) <> ''
          AND date_value NOT LIKE 'Missing[%'
          AND time_value IS NOT NULL
          AND TRIM(time_value) <> ''
          AND time_value NOT LIKE 'Missing[%'
    ) AS mercados_con_fecha_y_horario,

    COUNT(*) FILTER (
        WHERE (
            date_value IS NULL
            OR TRIM(date_value) = ''
            OR date_value LIKE 'Missing[%'
        )
        AND (
            time_value IS NULL
            OR TRIM(time_value) = ''
            OR time_value LIKE 'Missing[%'
        )
    ) AS mercados_sin_informacion

FROM seasons
GROUP BY season
ORDER BY season;
