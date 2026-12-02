
-- =====================================================
-- ARCHIVO: 15_inspect_maui_records.sql
-- OBJETIVO: Revisar los registros de la excepción Maui
-- =====================================================

SELECT
    "MarketID",
    "MarketName",
    TRIM("City") AS city_name,
    "CityEntity",
    "County",
    "State",
    "Address",
    "Coordinates"
FROM public.staging_farmers_markets
WHERE "MarketID" IN (1000636, 1007531)
ORDER BY "MarketID";
