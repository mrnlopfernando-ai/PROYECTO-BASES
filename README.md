# PROYECTO-BASES
# 🌽 PROYECTO – BASES DE DATOS
## Análisis de mercados agrícolas en Estados Unidos

### 1. Información general del conjunto de datos

Este conjunto de datos contiene información sobre la ubicación, los horarios de operación, la presencia en redes sociales y el inventario de **8,677 mercados de agricultores locales** en Estados Unidos, incluidos Puerto Rico y las Islas Vírgenes de los Estados Unidos.

Además, cuenta con variables indicadoras que permiten clasificar los mercados según los métodos de pago que aceptan y los tipos de productos que ofrecen.

### 2. Fuente y recolección de datos

**Entidad responsable de la recolección:**

Departamento de Agricultura de los Estados Unidos (USDA).

**Necesidad que motivó la obtención de los datos:**

Promover el consumo de productos locales y fomentar la participación de la población estadounidense en los mercados agrícolas de todo el país.

**Fuente o repositorio:**

Wolfram Research, *U.S. Farmers Markets*, Wolfram Data Repository (2016).

[Consultar el conjunto de datos](https://doi.org/10.24097/wolfram.73520.data)

### 3. Actualización de los registros

La base de datos fue creada en octubre de 2026. Sin embargo, contiene registros que datan desde 2009 y presenta actualizaciones frecuentes, aproximadamente de manera mensual.

### 4. Dimensiones del conjunto de datos

| Característica | Cantidad |
|:---|---:|
| Registros (filas) | 8,677 |
| Variables (columnas) | 59 |

### 5. Clasificación de las variables

**5.1. Variables numéricas**

- `MarketID`
- `Coordinates`

**5.2. Variables categóricas o de clasificación**

- `MarketName`
- `City`
- `CityEntity`
- `County`
- `State`
- `Zip`
- `Location`
- `Credit`
- `WIC`
- `WICcash`
- `SFMNP`
- `SNAP`
- `Organic`
- `BakedGoods`
- `Cheese`
- `Crafts`
- `Flowers`
- `Eggs`
- `Seafood`
- `Herbs`
- `Vegetables`
- `Honey`
- `Jams`
- `Maple`
- `Meat`
- `Nursery`
- `Nuts`
- `Plants`
- `Poultry`
- `Prepared`
- `Soap`
- `Trees`
- `Wine`
- `Coffee`
- `Beans`
- `Fruits`
- `Grains`
- `Juices`
- `Mushrooms`
- `PetFood`
- `Tofu`
- `WildHarvested`

**5.3. Variables de texto libre**

Sí. El conjunto de datos contiene columnas con información descriptiva y textual.

**5.4. Variables temporales**

- `Season1Date`
- `Season1Time`
- `Season2Date`
- `Season2Time`
- `Season3Date`
- `Season3Time`
- `Season4Date`
- `Season4Time`
- `UpdateTime`

### 6. Objetivo del análisis

El objetivo principal del proyecto es analizar la distribución geográfica y las características comerciales de los mercados agrícolas de Estados Unidos.

Para ello, se estudiarán aspectos como:

- La distribución geográfica de los mercados.
- Los tipos de productos que ofrecen.
- Los métodos de pago que aceptan.
- Los periodos y horarios de operación.
- Otras características relevantes para identificar patrones y tendencias.

### 7. Consideraciones éticas y posibles sesgos

Al tratarse de información de dominio público, no se identifican riesgos significativos relacionados con el manejo de datos personales sensibles.

Sin embargo, existe un posible sesgo de selección, ya que la información proporcionada por los mercados fue voluntaria. Esto puede provocar que algunos registros contengan mayor nivel de detalle que otros y que la base de datos no represente de manera completamente uniforme a todos los mercados agrícolas.
