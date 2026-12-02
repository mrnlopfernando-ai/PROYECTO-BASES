
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 25_count_season_schedule_segments.sql
-- OBJETIVO: Contar horarios individuales por temporada
-- =====================================================

WITH seasons AS (
    SELECT
        s."MarketID",
        v.season,
        v.time_value
    FROM public.staging_farmers_markets s
    CROSS JOIN LATERAL (
        VALUES
            (1, s."Season1Time"),
            (2, s."Season2Time"),
            (3, s."Season3Time"),
            (4, s."Season4Time")
    ) AS v(season, time_value)
),

schedule_segments AS (
    SELECT
        "MarketID",
        season,
        TRIM(segment) AS schedule_text
    FROM seasons
    CROSS JOIN LATERAL
        UNNEST(STRING_TO_ARRAY(time_value, ';')) AS segments(segment)
    WHERE time_value IS NOT NULL
      AND TRIM(time_value) <> ''
      AND time_value NOT LIKE 'Missing[%'
)

SELECT
    season AS numero_temporada,
    COUNT(*) AS horarios_individuales,
    COUNT(DISTINCT "MarketID") AS mercados_con_horario,
    COUNT(DISTINCT schedule_text) AS formatos_distintos
FROM schedule_segments
GROUP BY season
ORDER BY season;
