
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 20_inspect_staging_schema.sql
-- OBJETIVO: Obtener la estructura de la tabla original
-- =====================================================

SELECT
    ordinal_position,
    column_name,
    data_type,
    character_maximum_length,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'staging_farmers_markets'
ORDER BY ordinal_position;
