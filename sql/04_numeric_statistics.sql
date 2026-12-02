
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 04_numeric_statistics.sql
-- OBJETIVO: Calcular estadisticas numericas
-- =====================================================

SELECT
    'MarketID' AS atributo,
    COUNT("MarketID") AS registros,
    MIN("MarketID")::NUMERIC AS minimo,
    MAX("MarketID")::NUMERIC AS maximo,
    ROUND(AVG("MarketID"::NUMERIC), 6) AS promedio
FROM public.staging_farmers_markets

UNION ALL

SELECT
    'Latitud',
    COUNT((regexp_match(
        "Coordinates",
        'GeoPosition\[\{\s*(-?[0-9]+[.]?[0-9]*)'
    ))[1]),
    MIN(((regexp_match(
        "Coordinates",
        'GeoPosition\[\{\s*(-?[0-9]+[.]?[0-9]*)'
    ))[1])::NUMERIC),
    MAX(((regexp_match(
        "Coordinates",
        'GeoPosition\[\{\s*(-?[0-9]+[.]?[0-9]*)'
    ))[1])::NUMERIC),
    ROUND(AVG(((regexp_match(
        "Coordinates",
        'GeoPosition\[\{\s*(-?[0-9]+[.]?[0-9]*)'
    ))[1])::NUMERIC), 6)
FROM public.staging_farmers_markets
WHERE "Coordinates" LIKE 'GeoPosition%'

UNION ALL

SELECT
    'Longitud',
    COUNT((regexp_match(
        "Coordinates",
        'GeoPosition\[\{\s*-?[0-9]+[.]?[0-9]*\s*,\s*(-?[0-9]+[.]?[0-9]*)'
    ))[1]),
    MIN(((regexp_match(
        "Coordinates",
        'GeoPosition\[\{\s*-?[0-9]+[.]?[0-9]*\s*,\s*(-?[0-9]+[.]?[0-9]*)'
    ))[1])::NUMERIC),
    MAX(((regexp_match(
        "Coordinates",
        'GeoPosition\[\{\s*-?[0-9]+[.]?[0-9]*\s*,\s*(-?[0-9]+[.]?[0-9]*)'
    ))[1])::NUMERIC),
    ROUND(AVG(((regexp_match(
        "Coordinates",
        'GeoPosition\[\{\s*-?[0-9]+[.]?[0-9]*\s*,\s*(-?[0-9]+[.]?[0-9]*)'
    ))[1])::NUMERIC), 6)
FROM public.staging_farmers_markets
WHERE "Coordinates" LIKE 'GeoPosition%';
