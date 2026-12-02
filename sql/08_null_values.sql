
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 08_null_values.sql
-- OBJETIVO: Identificar valores nulos y faltantes
-- =====================================================

SELECT
    atributo,
    COUNT(*) AS total_registros,

    COUNT(*) FILTER (
        WHERE valor IS NULL
    ) AS nulos_sql,

    COUNT(*) FILTER (
        WHERE valor = 'Missing["NotAvailable"]'
    ) AS no_disponibles,

    COUNT(*) FILTER (
        WHERE valor = 'Missing["Unknown"]'
    ) AS desconocidos,

    COUNT(*) FILTER (
        WHERE valor LIKE 'Missing[%'
    ) AS marcadores_missing,

    COUNT(*) FILTER (
        WHERE valor IS NULL
           OR valor LIKE 'Missing[%'
           OR TRIM(valor) = ''
    ) AS total_faltantes

FROM public.staging_farmers_markets t

CROSS JOIN LATERAL jsonb_each_text(to_jsonb(t))
    AS campos(atributo, valor)

GROUP BY atributo
ORDER BY total_faltantes DESC, atributo;
