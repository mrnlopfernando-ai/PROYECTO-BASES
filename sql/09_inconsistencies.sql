
-- =====================================================
-- PROYECTO: U.S. Farmers Markets
-- ARCHIVO: 09_inconsistencies.sql
-- OBJETIVO: Identificar inconsistencias en los datos
-- =====================================================

WITH boolean_values AS (
    SELECT "Credit" AS valor FROM public.staging_farmers_markets
    UNION ALL SELECT "WIC" FROM public.staging_farmers_markets
    UNION ALL SELECT "WICcash" FROM public.staging_farmers_markets
    UNION ALL SELECT "SFMNP" FROM public.staging_farmers_markets
    UNION ALL SELECT "SNAP" FROM public.staging_farmers_markets
    UNION ALL SELECT "Organic" FROM public.staging_farmers_markets
    UNION ALL SELECT "BakedGoods" FROM public.staging_farmers_markets
    UNION ALL SELECT "Cheese" FROM public.staging_farmers_markets
    UNION ALL SELECT "Crafts" FROM public.staging_farmers_markets
    UNION ALL SELECT "Flowers" FROM public.staging_farmers_markets
    UNION ALL SELECT "Eggs" FROM public.staging_farmers_markets
    UNION ALL SELECT "Seafood" FROM public.staging_farmers_markets
    UNION ALL SELECT "Herbs" FROM public.staging_farmers_markets
    UNION ALL SELECT "Vegetables" FROM public.staging_farmers_markets
    UNION ALL SELECT "Honey" FROM public.staging_farmers_markets
    UNION ALL SELECT "Jams" FROM public.staging_farmers_markets
    UNION ALL SELECT "Maple" FROM public.staging_farmers_markets
    UNION ALL SELECT "Meat" FROM public.staging_farmers_markets
    UNION ALL SELECT "Nursery" FROM public.staging_farmers_markets
    UNION ALL SELECT "Nuts" FROM public.staging_farmers_markets
    UNION ALL SELECT "Plants" FROM public.staging_farmers_markets
    UNION ALL SELECT "Poultry" FROM public.staging_farmers_markets
    UNION ALL SELECT "Prepared" FROM public.staging_farmers_markets
    UNION ALL SELECT "Soap" FROM public.staging_farmers_markets
    UNION ALL SELECT "Trees" FROM public.staging_farmers_markets
    UNION ALL SELECT "Wine" FROM public.staging_farmers_markets
    UNION ALL SELECT "Coffee" FROM public.staging_farmers_markets
    UNION ALL SELECT "Beans" FROM public.staging_farmers_markets
    UNION ALL SELECT "Fruits" FROM public.staging_farmers_markets
    UNION ALL SELECT "Grains" FROM public.staging_farmers_markets
    UNION ALL SELECT "Juices" FROM public.staging_farmers_markets
    UNION ALL SELECT "Mushrooms" FROM public.staging_farmers_markets
    UNION ALL SELECT "PetFood" FROM public.staging_farmers_markets
    UNION ALL SELECT "Tofu" FROM public.staging_farmers_markets
    UNION ALL SELECT "WildHarvested" FROM public.staging_farmers_markets
),

coordinates AS (
    SELECT
        regexp_match(
            "Coordinates",
            '^GeoPosition\[\{\s*(-?[0-9]+[.]?[0-9]*)\s*,\s*(-?[0-9]+[.]?[0-9]*)\s*\}\]$'
        ) AS partes
    FROM public.staging_farmers_markets
    WHERE "Coordinates" NOT LIKE 'Missing[%'
),

geography AS (
    SELECT
        (regexp_match(
            "State",
            'Entity\["AdministrativeDivision", \{"([^"]+)"'
        ))[1] AS estado,

        (regexp_match(
            "CityEntity",
            'Entity\["City", \{"[^"]+", "([^"]+)"'
        ))[1] AS estado_ciudad,

        (regexp_match(
            "County",
            'Entity\["AdministrativeDivision", \{"[^"]+", "([^"]+)"'
        ))[1] AS estado_condado

    FROM public.staging_farmers_markets
)

SELECT
    'Valores booleanos inesperados' AS revision,
    'Campos de productos y pagos' AS atributo,
    COUNT(*) AS registros_afectados
FROM boolean_values
WHERE valor IS NOT NULL
  AND valor NOT IN (
      'True', 'False', 'Missing["Unknown"]'
  )

UNION ALL

SELECT
    'Formato incorrecto de código postal',
    'Zip',
    COUNT(*)
FROM public.staging_farmers_markets
WHERE "Zip" NOT LIKE 'Missing[%'
  AND "Zip" !~ '^Entity\["ZIPCode", "[0-9]{5}"\]$'

UNION ALL

SELECT
    'Coordenadas invalidas o fuera de rango',
    'Coordinates',
    COUNT(*)
FROM coordinates
WHERE partes IS NULL
   OR partes[1]::NUMERIC NOT BETWEEN -90 AND 90
   OR partes[2]::NUMERIC NOT BETWEEN -180 AND 180

UNION ALL

SELECT
    'Formato de enlace no estandar',
    'Facebook',
    COUNT(*)
FROM public.staging_farmers_markets
WHERE "Facebook" IS NOT NULL
  AND TRIM("Facebook") <> ''
  AND "Facebook" NOT LIKE 'Missing[%'
  AND "Facebook" !~ '^Hyperlink\["https?://[^"]+"\]$'

UNION ALL

SELECT
    'Formato de enlace no estandar',
    'Twitter',
    COUNT(*)
FROM public.staging_farmers_markets
WHERE "Twitter" IS NOT NULL
  AND TRIM("Twitter") <> ''
  AND "Twitter" NOT LIKE 'Missing[%'
  AND "Twitter" !~ '^Hyperlink\["https?://[^"]+"\]$'

UNION ALL

SELECT
    'Formato de enlace no estandar',
    'YouTube',
    COUNT(*)
FROM public.staging_farmers_markets
WHERE "YouTube" IS NOT NULL
  AND TRIM("YouTube") <> ''
  AND "YouTube" NOT LIKE 'Missing[%'
  AND "YouTube" !~ '^Hyperlink\["https?://[^"]+"\]$'

UNION ALL

SELECT
    'Estado diferente al de CityEntity',
    'CityEntity',
    COUNT(*)
FROM geography
WHERE estado IS NOT NULL
  AND estado_ciudad IS NOT NULL
  AND estado <> estado_ciudad

UNION ALL

SELECT
    'Estado diferente al de County',
    'County',
    COUNT(*)
FROM geography
WHERE estado IS NOT NULL
  AND estado_condado IS NOT NULL
  AND estado <> estado_condado;
