
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 03_date_ranges.sql
-- OBJETIVO: Identificar rangos de fechas
-- =====================================================

WITH date_fields AS (
    SELECT
        v.atributo,
        v.valor
    FROM public.staging_farmers_markets t
    CROSS JOIN LATERAL (
        VALUES
            ('Season1Date', t."Season1Date"),
            ('Season2Date', t."Season2Date"),
            ('Season3Date', t."Season3Date"),
            ('Season4Date', t."Season4Date"),
            ('UpdateTime', t."UpdateTime")
    ) AS v(atributo, valor)
),
date_matches AS (
    SELECT
        d.atributo,
        (m.partes)[1]::INTEGER AS anio,
        NULLIF((m.partes)[2], '')::INTEGER AS mes,
        NULLIF((m.partes)[3], '')::INTEGER AS dia
    FROM date_fields d
    CROSS JOIN LATERAL regexp_matches(
        d.valor,
        'DateObject\[\{([0-9]{4})(?:,\s*([0-9]{1,2}))?(?:,\s*([0-9]{1,2}))?',
        'g'
    ) AS m(partes)
),
fechas AS (
    SELECT
        atributo,
        MAKE_DATE(
            anio,
            COALESCE(mes, 1),
            COALESCE(dia, 1)
        ) AS fecha,
        CASE
            WHEN mes IS NULL THEN 'Solo año'
            WHEN dia IS NULL THEN 'Año y mes'
            ELSE 'Fecha completa'
        END AS precision
    FROM date_matches
)
SELECT
    atributo,
    precision,
    MIN(fecha) AS fecha_minima,
    MAX(fecha) AS fecha_maxima,
    COUNT(*) AS fechas_encontradas
FROM fechas
GROUP BY atributo, precision
ORDER BY atributo, precision;
