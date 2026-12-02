
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 28_validate_normalized_load.sql
-- OBJETIVO: Verificar la carga de las siete tablas
-- =====================================================

SELECT 'market' AS tabla, COUNT(*) AS registros
FROM public.market

UNION ALL

SELECT 'product', COUNT(*)
FROM public.product

UNION ALL

SELECT 'market_product', COUNT(*)
FROM public.market_product

UNION ALL

SELECT 'payment_method', COUNT(*)
FROM public.payment_method

UNION ALL

SELECT 'market_payment', COUNT(*)
FROM public.market_payment

UNION ALL

SELECT 'market_season', COUNT(*)
FROM public.market_season

UNION ALL

SELECT 'market_season_schedule', COUNT(*)
FROM public.market_season_schedule

ORDER BY tabla;
