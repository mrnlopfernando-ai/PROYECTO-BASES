
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 05_categorical_duplicates.sql
-- OBJETIVO: Identificar duplicados categoricos
-- =====================================================

WITH categorias AS (

    SELECT 'MarketName' AS atributo, "MarketName" AS valor
    FROM public.staging_farmers_markets

    UNION ALL

    SELECT 'City', "City"
    FROM public.staging_farmers_markets

    UNION ALL

    SELECT 'County', "County"
    FROM public.staging_farmers_markets

    UNION ALL

    SELECT 'State', "State"
    FROM public.staging_farmers_markets

    UNION ALL

    SELECT 'Location', "Location"
    FROM public.staging_farmers_markets
),

conteo_categorias AS (
    SELECT
        atributo,
        LOWER(TRIM(valor)) AS categoria,
        COUNT(*) AS cantidad_registros,
        COUNT(DISTINCT TRIM(valor)) AS variantes
    FROM categorias
    WHERE valor IS NOT NULL
      AND TRIM(valor) <> ''
      AND valor NOT LIKE 'Missing[%'
    GROUP BY atributo, LOWER(TRIM(valor))
    HAVING COUNT(*) > 1
)

SELECT *
FROM (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY atributo
            ORDER BY cantidad_registros DESC
        ) AS posicion
    FROM conteo_categorias
) AS ranking
WHERE posicion <= 10
ORDER BY atributo, cantidad_registros DESC;
