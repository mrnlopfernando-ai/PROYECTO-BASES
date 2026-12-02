
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 06_redundant_columns.sql
-- OBJETIVO: Identificar informacion redundante
-- =====================================================

WITH ubicaciones AS (
    SELECT
        (regexp_match(
            "State",
            'Entity\["AdministrativeDivision", \{"([^"]+)"'
        ))[1] AS estado,

        (regexp_match(
            "CityEntity",
            'Entity\["City", \{"[^"]+", "([^"]+)"'
        ))[1] AS estado_en_ciudad,

        (regexp_match(
            "County",
            'Entity\["AdministrativeDivision", \{"[^"]+", "([^"]+)"'
        ))[1] AS estado_en_condado

    FROM public.staging_farmers_markets
),

comparaciones AS (
    SELECT
        'State vs CityEntity' AS comparacion,
        estado,
        estado_en_ciudad AS valor_comparado
    FROM ubicaciones

    UNION ALL

    SELECT
        'State vs County',
        estado,
        estado_en_condado
    FROM ubicaciones
)

SELECT
    comparacion,
    COUNT(*) FILTER (
        WHERE estado IS NOT NULL
          AND valor_comparado IS NOT NULL
    ) AS registros_comparables,

    COUNT(*) FILTER (
        WHERE LOWER(TRIM(estado)) =
              LOWER(TRIM(valor_comparado))
    ) AS coincidencias,

    COUNT(*) FILTER (
        WHERE estado IS NOT NULL
          AND valor_comparado IS NOT NULL
          AND LOWER(TRIM(estado)) <>
              LOWER(TRIM(valor_comparado))
    ) AS diferencias

FROM comparaciones
GROUP BY comparacion
ORDER BY comparacion;
