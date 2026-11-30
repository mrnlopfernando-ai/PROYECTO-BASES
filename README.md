#  PROYECTO - BASES
## Análisis de mercados agrícolas de Estados Unidos

### 1. ¿Cuál es la información general contenida en el conjunto de datos?

Este conjunto de datos contiene información sobre la ubicación, los horarios de operación, la presencia en redes sociales y el inventario de **8,677 mercados de agricultores locales** en Estados Unidos, incluidos Puerto Rico y las Islas Vírgenes de los Estados Unidos. Además, cuenta con variables indicadoras que permiten clasificar los mercados según los métodos de pago que aceptan y los tipos de productos que ofrecen.

### 2. ¿Qué entidad u organismo es responsable de la recolección de la información?

El **Departamento de Agricultura de los Estados Unidos (USDA)**.

### 3. ¿Qué necesidad o problema motivó la obtención de estos datos?

Promover el consumo de productos locales e incentivar a la población estadounidense a comprar en los mercados agrícolas de todo el país.

### 4. ¿Cuál es la fuente o repositorio donde se aloja el archivo?

Wolfram Research, *U.S. Farmers Markets*, Wolfram Data Repository (2016).

[https://doi.org/10.24097/wolfram.73520.data](https://doi.org/10.24097/wolfram.73520.data)

### 5. ¿Con qué frecuencia se actualizan los registros?

La base de datos fue creada en octubre de 2026. Sin embargo, contiene registros desde el año 2009 y presenta actualizaciones frecuentes, aproximadamente de manera mensual.

### 6. ¿Cuál es el volumen total de registros (filas) y variables (columnas)?

- **Registros (filas):** 8,677.
- **Variables (columnas):** 59.

### 7. ¿Cuál es la definición técnica y el significado de cada campo?

Cada campo representa un atributo específico de los mercados agrícolas. Estos permiten identificar los mercados, conocer su ubicación, consultar sus horarios de operación, identificar los métodos de pago aceptados y conocer los productos que ofrecen.

### 8. ¿Qué atributos son de naturaleza numérica?

- `MarketID`
- `Coordinates`

### 9. ¿Qué campos representan categorías o etiquetas?

`MarketName`, `City`, `CityEntity`, `County`, `State`, `Zip`, `Location`, `Credit`, `WIC`, `WICcash`, `SFMNP`, `SNAP`, `Organic`, `BakedGoods`, `Cheese`, `Crafts`, `Flowers`, `Eggs`, `Seafood`, `Herbs`, `Vegetables`, `Honey`, `Jams`, `Maple`, `Meat`, `Nursery`, `Nuts`, `Plants`, `Poultry`, `Prepared`, `Soap`, `Trees`, `Wine`, `Coffee`, `Beans`, `Fruits`, `Grains`, `Juices`, `Mushrooms`, `PetFood`, `Tofu` y `WildHarvested`.

### 10. ¿Existen columnas con descripciones o texto libre?

Sí. El conjunto de datos contiene campos que almacenan información descriptiva y textual sobre los mercados.

### 11. ¿Qué atributos representan marcas de tiempo, fechas o periodos?

- `Season1Date`
- `Season1Time`
- `Season2Date`
- `Season2Time`
- `Season3Date`
- `Season3Time`
- `Season4Date`
- `Season4Time`
- `UpdateTime`

### 12. ¿Cuál es el objetivo principal de este análisis, y cómo se implementará?

El objetivo principal del proyecto es analizar la distribución geográfica y las características comerciales de los mercados agrícolas de Estados Unidos. Para ello, se estudiarán aspectos como los productos ofrecidos, los métodos de pago aceptados, los periodos de operación y otras características relevantes que permitan identificar patrones y tendencias.

### 13. ¿Existen riesgos de sesgo, manejo de datos sensibles o dilemas éticos asociados con el procesamiento de estos datos?

No se identifican riesgos éticos significativos relacionados con el manejo de datos personales sensibles, ya que se trata de información de dominio público. Sin embargo, existe un posible sesgo de selección debido a que la información proporcionada por los mercados fue voluntaria. Esto puede ocasionar que algunos registros tengan mayor nivel de detalle que otros y que la información no represente de manera completamente uniforme a todos los mercados agrícolas.
