
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 02_unique_attributes.sql
-- OBJETIVO: Identificar atributos con valores unicos
-- =====================================================

SELECT
    atributo,
    COUNT(*) AS total_registros,
    COUNT(DISTINCT valor) AS valores_distintos,
    COUNT(*) FILTER (
        WHERE valor IS NULL
    ) AS valores_nulos
FROM public.staging_farmers_markets t
CROSS JOIN LATERAL jsonb_each_text(to_jsonb(t))
    AS campos(atributo, valor)
GROUP BY atributo
HAVING COUNT(DISTINCT valor) = COUNT(*)
ORDER BY atributo;
