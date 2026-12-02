AUTOR 224052 FERNANDO ENRIQUE MORENO LÓPEZ
# PROYECTO - BASES DE DATOS 

## Análisis de mercados agrícolas de Estados Unidos

# 1. Selección del conjunto de datos

### 1.1. Información general del conjunto de datos

El conjunto de datos **U.S. Farmers Markets** contiene información sobre la ubicación, los horarios de operación, la presencia en redes sociales y los productos ofrecidos por **8,677 mercados agrícolas locales** en Estados Unidos, incluidos Puerto Rico y las Islas Vírgenes de los Estados Unidos.

Además, incorpora variables indicadoras que permiten clasificar los mercados según los métodos de pago que aceptan y los tipos de productos que ofrecen.

El conjunto de datos cuenta con 59 atributos que permiten analizar características geográficas, comerciales y operativas de los mercados agrícolas.

### 1.2. Entidad u organismo responsable de la recolección

El organismo responsable de la información original es el **Departamento de Agricultura de los Estados Unidos (USDA)**, a través de su división Agricultural Marketing Service (AMS).

### 1.3. Necesidad o problema que motivó la obtención de los datos

La información forma parte de los directorios de alimentos locales del USDA, cuyo propósito es facilitar a los consumidores la identificación de mercados agrícolas y el acceso a información sobre sus ubicaciones, horarios, productos disponibles y métodos de pago aceptados.

Asimismo, permite a los productores y administradores de mercados dar visibilidad a sus establecimientos y facilitar su conexión con consumidores interesados en adquirir productos locales.

### 1.4. Fuente o repositorio donde se aloja el archivo

El conjunto de datos utilizado se obtuvo de **Wolfram Research**, dentro de Wolfram Data Repository, bajo el nombre *U.S. Farmers Markets*.

- **Repositorio:** Wolfram Data Repository.
- **Fecha de creación del recurso:** 19 de octubre de 2016.
- **Fuente original:** USDA, Local Food Directories: National Farmers Market Directory.
- **Fecha de los metadatos de la fuente original:** 3 de octubre de 2016.
- **Licencia indicada:** Public Domain.

Enlaces de acceso:

- [U.S. Farmers Markets - Wolfram Data Repository](https://datarepository.wolframcloud.com/resources/U.S.-Farmers-Markets)
- [Identificador DOI del conjunto de datos](https://doi.org/10.24097/wolfram.73520.data)
- [National Farmers Market Directory - USDA](https://www.ams.usda.gov/local-food-directories/farmersmarkets)

### 1.5. Frecuencia de actualización de los registros

La versión utilizada corresponde al recurso publicado en Wolfram Data Repository en octubre de 2016.

No se especifica una periodicidad fija de actualización para esta versión del conjunto de datos. El atributo `UpdateTime` contiene información sobre la fecha de actualización de los registros individuales, pero esto no permite afirmar que la base completa se actualice con una frecuencia mensual.

De acuerdo con los valores examinados, existen fechas de actualización que van desde registros que indican únicamente el año 2009 hasta registros con fecha y hora en agosto de 2016.

El directorio original del USDA permite que los administradores de los mercados actualicen su información, por lo que debe distinguirse entre la versión histórica analizada y el directorio que actualmente mantiene la institución.

### 1.6. Volumen total de registros y variables

El conjunto de datos contiene:

- **Registros (filas):** 8,677.
- **Variables (columnas):** 59.

Estas dimensiones fueron verificadas durante la carga de los datos en PostgreSQL.

### 1.7. Diccionario de datos

A continuación se presenta la descripción técnica y el significado de cada uno de los 59 atributos del conjunto de datos.

| Atributo | Definición técnica y significado |
|---|---|
| `MarketID` | Identificador numérico único asignado a cada mercado agrícola. |
| `MarketName` | Nombre comercial del mercado agrícola. |
| `Website` | Dirección del sitio web oficial del mercado, cuando está disponible. |
| `Facebook` | Dirección o referencia al perfil del mercado en Facebook. |
| `Twitter` | Dirección o referencia al perfil del mercado en Twitter. |
| `YouTube` | Dirección o referencia al canal del mercado en YouTube. |
| `OtherMedia` | Información sobre otros medios o plataformas digitales asociados al mercado. |
| `Address` | Dirección física del mercado agrícola. |
| `City` | Nombre de la ciudad donde se encuentra el mercado. |
| `CityEntity` | Representación estructurada de la entidad geográfica correspondiente a la ciudad. |
| `County` | Condado al que pertenece el mercado, representado mediante una entidad geográfica. |
| `State` | Estado de Estados Unidos donde se encuentra el mercado. |
| `Zip` | Código postal correspondiente a la ubicación del mercado. |
| `Season1Date` | Periodo de operación correspondiente a la primera temporada del mercado. |
| `Season1Time` | Días y horarios de operación durante la primera temporada. |
| `Season2Date` | Periodo de operación correspondiente a la segunda temporada. |
| `Season2Time` | Días y horarios de operación durante la segunda temporada. |
| `Season3Date` | Periodo de operación correspondiente a la tercera temporada. |
| `Season3Time` | Días y horarios de operación durante la tercera temporada. |
| `Season4Date` | Periodo de operación correspondiente a la cuarta temporada. |
| `Season4Time` | Días y horarios de operación durante la cuarta temporada. |
| `Coordinates` | Coordenadas geográficas del mercado, representadas mediante latitud y longitud. |
| `Location` | Tipo de lugar o establecimiento físico donde opera el mercado. |
| `Credit` | Indicador de si el mercado acepta pagos con tarjetas de crédito. |
| `WIC` | Indicador de participación o aceptación del programa Women, Infants, and Children (WIC). |
| `WICcash` | Indicador de aceptación de los beneficios en efectivo del programa WIC. |
| `SFMNP` | Indicador de participación en el Senior Farmers Market Nutrition Program. |
| `SNAP` | Indicador de aceptación del programa Supplemental Nutrition Assistance Program. |
| `Organic` | Indicador de si el mercado reporta ofrecer productos orgánicos. |
| `BakedGoods` | Indicador de disponibilidad de productos horneados. |
| `Cheese` | Indicador de disponibilidad de queso. |
| `Crafts` | Indicador de disponibilidad de artesanías. |
| `Flowers` | Indicador de disponibilidad de flores. |
| `Eggs` | Indicador de disponibilidad de huevos. |
| `Seafood` | Indicador de disponibilidad de productos del mar. |
| `Herbs` | Indicador de disponibilidad de hierbas y plantas aromáticas. |
| `Vegetables` | Indicador de disponibilidad de verduras y vegetales. |
| `Honey` | Indicador de disponibilidad de miel. |
| `Jams` | Indicador de disponibilidad de mermeladas y conservas. |
| `Maple` | Indicador de disponibilidad de productos derivados del arce, como jarabe de maple. |
| `Meat` | Indicador de disponibilidad de carne. |
| `Nursery` | Indicador de disponibilidad de productos de vivero. |
| `Nuts` | Indicador de disponibilidad de nueces y frutos secos. |
| `Plants` | Indicador de disponibilidad de plantas. |
| `Poultry` | Indicador de disponibilidad de aves de corral y sus productos. |
| `Prepared` | Indicador de disponibilidad de alimentos preparados. |
| `Soap` | Indicador de disponibilidad de jabones. |
| `Trees` | Indicador de disponibilidad de árboles. |
| `Wine` | Indicador de disponibilidad de vino. |
| `Coffee` | Indicador de disponibilidad de café. |
| `Beans` | Indicador de disponibilidad de frijoles y otras legumbres. |
| `Fruits` | Indicador de disponibilidad de frutas. |
| `Grains` | Indicador de disponibilidad de granos y cereales. |
| `Juices` | Indicador de disponibilidad de jugos. |
| `Mushrooms` | Indicador de disponibilidad de hongos y setas. |
| `PetFood` | Indicador de disponibilidad de alimentos para mascotas. |
| `Tofu` | Indicador de disponibilidad de tofu. |
| `WildHarvested` | Indicador de disponibilidad de productos recolectados de manera silvestre. |
| `UpdateTime` | Fecha o marca de tiempo correspondiente a la última actualización registrada para el mercado. |

En los atributos indicadores, los valores originales pueden ser `True`, `False` o `Missing["Unknown"]`. Por lo tanto, un valor desconocido no debe interpretarse automáticamente como una respuesta negativa.

### 1.8. Atributos de naturaleza numérica

Los atributos que contienen información numérica son:

- `MarketID`: identificador numérico que permite distinguir cada mercado. Aunque está representado mediante un número, no constituye una variable cuantitativa de medición.
- `Coordinates`: contiene dos componentes numéricos, latitud y longitud, que permiten representar geográficamente la ubicación de cada mercado.

El atributo `Zip` contiene códigos postales numéricos, pero se considera categórico porque funciona como una etiqueta de identificación geográfica y no como una cantidad medible.

### 1.9. Campos que representan categorías o etiquetas

El conjunto de datos contiene diferentes atributos categóricos:

**Información geográfica:**

`City`, `CityEntity`, `County`, `State`, `Zip` y `Location`.

**Información de identificación y contacto:**

`MarketName`, `Website`, `Facebook`, `Twitter`, `YouTube`, `OtherMedia` y `Address`.

**Métodos de pago y programas de asistencia:**

`Credit`, `WIC`, `WICcash`, `SFMNP` y `SNAP`.

**Características y productos ofrecidos:**

`Organic`, `BakedGoods`, `Cheese`, `Crafts`, `Flowers`, `Eggs`, `Seafood`, `Herbs`, `Vegetables`, `Honey`, `Jams`, `Maple`, `Meat`, `Nursery`, `Nuts`, `Plants`, `Poultry`, `Prepared`, `Soap`, `Trees`, `Wine`, `Coffee`, `Beans`, `Fruits`, `Grains`, `Juices`, `Mushrooms`, `PetFood`, `Tofu` y `WildHarvested`.

### 1.10. Columnas con descripciones o texto libre

Sí. El conjunto de datos contiene campos de naturaleza textual que almacenan información descriptiva o referencias externas.

Entre ellos se encuentran `MarketName`, `Address`, `City`, `Website`, `Facebook`, `Twitter`, `YouTube` y `OtherMedia`.

También existen atributos que contienen representaciones textuales estructuradas, como `CityEntity`, `County`, `State`, `Zip`, `Coordinates` y los periodos de operación.

### 1.11. Atributos que representan fechas, marcas de tiempo o periodos

Los atributos temporales son:

- `Season1Date`
- `Season1Time`
- `Season2Date`
- `Season2Time`
- `Season3Date`
- `Season3Time`
- `Season4Date`
- `Season4Time`
- `UpdateTime`

Los primeros ocho campos permiten representar los periodos y horarios de operación de los mercados durante distintas temporadas. `UpdateTime` registra información temporal relacionada con la actualización de cada mercado.

### 1.12. Objetivo principal del análisis y forma de implementación

El objetivo principal del proyecto es analizar la distribución geográfica y las características comerciales de los mercados agrícolas de Estados Unidos.

Se busca identificar patrones relacionados con su ubicación, productos ofrecidos, métodos de pago aceptados y periodos de operación.

Para alcanzar este objetivo, se utilizará SQL y PostgreSQL para realizar la limpieza, transformación y normalización de los datos. Posteriormente, se diseñará un esquema relacional que permita realizar consultas analíticas sobre las distintas entidades identificadas.

Entre las posibles entidades que se estudiarán durante la normalización se encuentran:

- Mercados agrícolas.
- Ubicaciones geográficas.
- Temporadas y horarios de operación.
- Métodos de pago y programas de asistencia.
- Productos y categorías ofrecidas.

### 1.13. Consideraciones éticas, sesgos y manejo de información

El conjunto de datos contiene información pública de establecimientos comerciales, incluyendo sus nombres, direcciones, coordenadas geográficas y medios de contacto.

No se identifican campos destinados a almacenar datos personales sensibles de consumidores. Sin embargo, el procesamiento de la información requiere considerar los siguientes aspectos:

- **Sesgo de selección:** los registros del directorio son proporcionados voluntariamente por los mercados o sus administradores, por lo que la cobertura puede no ser completamente representativa de todos los mercados existentes.
- **Información incompleta:** algunos establecimientos presentan campos sin información o con valores desconocidos.
- **Actualización de registros:** algunos datos pueden estar desactualizados, dependiendo de la última fecha en que fueron revisados por sus responsables.
- **Duplicación de información:** pueden existir establecimientos con nombres similares o registros que requieran revisión para determinar si corresponden al mismo mercado.
- **Precisión geográfica:** las coordenadas y direcciones deben conservarse con cuidado para evitar errores en la representación de las ubicaciones.

Por lo anterior, los resultados del análisis deberán interpretarse considerando las limitaciones de cobertura, actualización y calidad de los datos originales.

---

# 2. Limpieza y carga preliminar de datos

## 2.1. Preparación de la base de datos y tabla de staging

Para llevar a cabo el proyecto se utilizó PostgreSQL como sistema de gestión de bases de datos y DBeaver como herramienta para administrar la conexión, ejecutar consultas SQL y realizar la importación inicial del archivo CSV.

Se creó una base de datos denominada `farmers_markets` y, dentro del esquema `public`, se creó la tabla `staging_farmers_markets`.

La tabla de staging contiene los 59 atributos originales del conjunto de datos.

### Estructura inicial

Se utilizaron los siguientes tipos de datos:

- `MarketID`: `BIGINT`.
- Los 58 atributos restantes: `TEXT`.

Se decidió conservar los valores originales en formato textual durante esta etapa, ya que varios campos contienen representaciones especiales provenientes de Wolfram Language, como:

- `Entity[...]`
- `GeoPosition[...]`
- `DateObject[...]`
- `Interval[...]`
- `Hyperlink[...]`
- `Missing["NotAvailable"]`
- `Missing["Unknown"]`

Conservar estas representaciones permite examinar la información original antes de aplicar transformaciones y conversiones a tipos de datos específicos.

La creación de la tabla se encuentra documentada en el siguiente script:

[`sql/01_create_staging.sql`](sql/01_create_staging.sql).

## 2.2. Procedimiento de carga de datos

La carga inicial se realizó mediante el asistente **Data Transfer** de DBeaver, utilizando el archivo `U.S.-Farmers-Markets.csv`.

Los pasos seguidos fueron:

1. Crear la base de datos `farmers_markets`.
2. Crear la tabla `staging_farmers_markets` mediante SQL.
3. Seleccionar el archivo CSV original como fuente de importación.
4. Configurar los parámetros de lectura del archivo:
   - Formato: CSV.
   - Codificación: UTF-8.
   - Separador de columnas: coma (`,`).
   - Carácter de comillas: comillas dobles (`"`).
   - Carácter de escape: vacío.
   - Encabezados: primera fila del archivo.
5. Seleccionar `public.staging_farmers_markets` como tabla de destino.
6. Ejecutar la transferencia de datos.
7. Verificar la cantidad de registros y la unicidad de `MarketID`.

Durante los intentos iniciales de importación se identificó una carga duplicada. Para corregirla, se vació la tabla de staging mediante `TRUNCATE TABLE` y se realizó nuevamente la importación completa.

### Validación de la carga final

Los resultados obtenidos mediante consultas SQL fueron:

| Indicador | Resultado |
|---|---:|
| Total de registros | 8,677 |
| Valores distintos de `MarketID` | 8,677 |
| `MarketID` nulos | 0 |
| Identificadores repetidos | 0 |
| Columnas | 59 |

La carga final fue validada mediante consultas de conteo total, identificación de valores distintos y búsqueda de identificadores repetidos.

Por lo tanto, la tabla de staging contiene 8,677 registros correspondientes a 8,677 identificadores distintos.

**Nota de reproducibilidad:** la importación se realizó mediante el asistente gráfico de DBeaver. El procedimiento se describe en esta sección, pero todavía debe incorporarse un mecanismo de carga reproducible mediante script para automatizar la importación del CSV sin depender de la interfaz gráfica.

## 2.3. Scripts SQL utilizados

## 2.3. Scripts SQL utilizados

Los scripts del proyecto se encuentran organizados en la carpeta `sql/` del repositorio de GitHub. Se desarrollaron consultas para la creación de la tabla de staging, el análisis exploratorio, la validación de dependencias y la construcción del esquema normalizado.

| Archivo | Objetivo |
|---|---|
| `01_create_staging.sql` | Crear la tabla inicial de staging con los 59 atributos originales. |
| `02_unique_attributes.sql` | Identificar atributos cuyos valores son completamente únicos. |
| `03_date_ranges.sql` | Extraer fechas almacenadas como texto y determinar sus rangos mínimos y máximos. |
| `04_numeric_statistics.sql` | Calcular valores mínimos, máximos y promedios de los atributos numéricos y las coordenadas geográficas. |
| `05_categorical_duplicates.sql` | Identificar valores categóricos repetidos y posibles variantes de escritura. |
| `06_redundant_columns.sql` | Comparar información geográfica entre diferentes atributos para identificar redundancias. |
| `07_categorical_distribution.sql` | Obtener frecuencias y porcentajes de las categorías presentes en los atributos categóricos. |
| `08_null_values.sql` | Contabilizar valores nulos, marcadores de ausencia de información y cadenas vacías. |
| `09_inconsistencies.sql` | Identificar posibles inconsistencias en valores booleanos, códigos postales, coordenadas, enlaces y atributos geográficos. |
| `10_validate_geographic_dependencies.sql` | Evaluar si los nombres de ciudades y condados permiten identificar un estado de manera unívoca. |
| `11_analyze_multivalued_attributes.sql` | Analizar cuántos mercados registran múltiples productos y métodos de pago. |
| `12_cross_analyze_products_payments.sql` | Examinar la coexistencia de múltiples productos y métodos de pago dentro de los mercados. |
| `13_validate_geographic_composite_keys.sql` | Evaluar las combinaciones de nombres geográficos y estados como posibles llaves compuestas. |
| `14_investigate_city_dependency_violation.sql` | Identificar las excepciones en la dependencia entre ciudad, estado y entidad geográfica. |
| `15_inspect_maui_records.sql` | Inspeccionar los registros de Maui que presentan una excepción geográfica. |
| `16_investigate_geographic_state_mismatches.sql` | Identificar discrepancias entre los estados y las entidades geográficas registradas. |
| `17_audit_multivalued_statuses.sql` | Analizar los valores `True`, `False` y `Missing` de productos y métodos de pago. |
| `18_validate_product_missingness_pattern.sql` | Comprobar si los valores faltantes de productos aparecen simultáneamente en los mercados. |
| `19_count_normalized_relationships.sql` | Contabilizar las relaciones positivas de productos y métodos de pago que se utilizarán en el esquema normalizado. |
| `20_inspect_staging_schema.sql` | Obtener la estructura y los tipos de datos de las 59 columnas de staging. |
| `21_audit_market_seasons.sql` | Analizar la disponibilidad de fechas y horarios en las cuatro temporadas. |
| `22_inspect_season_examples.sql` | Inspeccionar ejemplos de fechas y horarios de operación. |
| `23_inspect_all_season_examples.sql` | Obtener ejemplos de las cuatro temporadas para comparar sus representaciones. |
| `24_classify_season_formats.sql` | Clasificar los formatos de fechas y horarios y contabilizar sus distintas representaciones. |
| `25_count_season_schedule_segments.sql` | Contabilizar los horarios individuales después de separar las cadenas que contienen varios horarios. |
| `26_create_normalized_schema.sql` | Crear las siete tablas del esquema relacional implementado y sus restricciones. |
| `27_load_normalized_data.sql` | Cargar los datos desde la tabla de staging hacia las siete tablas normalizadas. |
| `28_validate_normalized_load.sql` | Validar las cantidades de registros cargados en las tablas normalizadas. |

Los scripts se ejecutaron sobre la base de datos `farmers_markets`, utilizando PostgreSQL y DBeaver. Los resultados de las consultas exploratorias se documentan en las secciones correspondientes de este README.

## 2.4. Análisis exploratorio con SQL

El análisis exploratorio se realizó mediante consultas SQL en PostgreSQL. Su propósito fue conocer la estructura, distribución y calidad de los datos antes de comenzar el proceso de normalización.

### A. Atributos con valores únicos

**Objetivo:** Identificar las columnas cuyos valores no se repiten entre los registros del conjunto de datos.

**Procedimiento:** Se utilizó una consulta que analiza cada atributo de la tabla, calcula la cantidad de valores distintos y la compara con el total de registros.

**Resultados:**

Únicamente se identificó un atributo con valores completamente únicos:

| Atributo | Total de registros | Valores distintos | Valores nulos |
|---|---:|---:|---:|
| MarketID | 8,677 | 8,677 | 0 |

**Interpretación:**

`MarketID` permite identificar individualmente cada uno de los mercados agrícolas registrados. Por lo tanto, puede considerarse una clave candidata para el diseño del esquema relacional.

No se identificaron otras columnas cuyos valores fueran completamente únicos.

### B. Rango de fechas

**Objetivo:** Determinar las fechas mínimas y máximas presentes en los atributos temporales.

**Procedimiento:** Se analizaron los campos `Season1Date`, `Season2Date`, `Season3Date`, `Season4Date` y `UpdateTime`.

Debido a que estos atributos se encontraban almacenados como texto y contenían expresiones como `DateObject[...]` e `Interval[...]`, se utilizaron expresiones regulares para extraer los componentes de año, mes y día.

Posteriormente, se utilizaron las funciones de fechas de PostgreSQL para obtener los valores mínimos y máximos.

**Resultados:**

Los rangos correspondientes a las fechas completas identificadas fueron:

| Atributo | Fecha mínima | Fecha máxima | Fechas encontradas |
|---|---|---|---:|
| Season1Date | 2010-04-01 | 2020-08-01 | 8,993 |
| Season2Date | 2011-09-01 | 2018-06-30 | 794 |
| Season3Date | 2012-01-01 | 2017-10-26 | 144 |
| Season4Date | 2015-05-01 | 2017-01-15 | 11 |
| UpdateTime | 2010-04-07 | 2016-08-23 | 6,207 |

Adicionalmente, se encontraron valores con diferentes niveles de precisión:

- `Season1Date`: 1,643 apariciones con precisión de año y mes, y 2 únicamente con año.
- `Season2Date`: 47 apariciones con precisión de año y mes.
- `Season3Date`: 10 apariciones con precisión de año y mes.
- `UpdateTime`: 2,470 apariciones que contienen únicamente el año.

**Interpretación:**

Los resultados muestran que los mercados presentan distintos periodos de operación y que algunos registros incluyen varias temporadas.

También se identificó que los campos temporales no siguen un único nivel de precisión. Algunos contienen fechas completas, mientras que otros solamente indican el año o el año y mes.

En los valores que contienen únicamente el año o el año y mes, se utilizó el primer día del año o del mes como representación técnica para poder realizar las comparaciones. Esto no significa que dicha fecha corresponda al día exacto del evento.

Además, los conteos de fechas encontradas representan apariciones de `DateObject`, por lo que los intervalos pueden aportar más de una fecha por registro.

### C. Estadísticas numéricas

**Objetivo:** Calcular los valores mínimos, máximos y promedios de los atributos numéricos para conocer sus rangos y características generales.

**Procedimiento:** Se utilizaron las funciones de agregación `MIN()`, `MAX()`, `AVG()` y `COUNT()` de PostgreSQL.

Debido a que las coordenadas estaban almacenadas como expresiones de texto (`GeoPosition`), se extrajeron sus componentes mediante expresiones regulares y se convirtieron a valores numéricos.

**Resultados:**

| Atributo | Registros | Mínimo | Máximo | Promedio |
|---|---:|---:|---:|---:|
| Latitud | 8,648 | 17.7099 | 64.86275 | 39.168435 |
| Longitud | 8,648 | -166.54 | -64.7043 | -90.963754 |
| MarketID | 8,677 | 1,000,001 | 2,000,036 | 1,009,412.242134 |

**Interpretación:**

Se identificaron 8,648 registros con coordenadas geográficas que pudieron extraerse y convertirse correctamente a valores numéricos.

Los rangos de latitud y longitud permiten observar la extensión geográfica de los mercados incluidos en el conjunto de datos.

Por otra parte, `MarketID` presenta valores numéricos entre 1,000,001 y 2,000,036. Sin embargo, al tratarse de un identificador, su promedio no tiene una interpretación cuantitativa significativa.

### D. Duplicados categóricos

**Objetivo:** Identificar valores categóricos que aparecen repetidamente en diferentes registros y detectar posibles diferencias en su escritura.

**Procedimiento:** Se analizaron los atributos `MarketName`, `City`, `County`, `State` y `Location`.

Se utilizaron las funciones `COUNT()`, `COUNT(DISTINCT)` y `ROW_NUMBER()`. También se aplicaron `LOWER()` y `TRIM()` para agrupar valores que presentan diferencias de mayúsculas, minúsculas o espacios exteriores.

**Resultados:**

Algunos de los valores repetidos más frecuentes fueron:

**Ciudades:**

| Categoría | Cantidad de registros |
|---|---:|
| New York | 130 |
| Washington | 62 |
| Chicago | 60 |
| Philadelphia | 51 |
| Columbia | 34 |

**Condados:**

| Categoría | Cantidad de registros |
|---|---:|
| Los Angeles County | 125 |
| Cook County | 108 |
| New York County | 58 |
| Middlesex County | 57 |

**Tipos de ubicación:**

| Categoría | Cantidad de registros |
|---|---:|
| Local government building grounds | 945 |
| Private business parking lot | 716 |
| Other | 585 |
| Closed-off public street | 279 |

**Nombres de mercados:**

| Categoría | Cantidad de registros | Variantes de escritura |
|---|---:|---:|
| El Mercado Familiar | 34 | 2 |
| Main Street Farmers Market | 10 | 2 |
| Winter Farmers Market and Meal for Hope | 9 | 1 |

**Interpretación:**

La repetición de valores en atributos como ciudad, condado y tipo de ubicación es esperada, ya que diferentes mercados pueden compartir características geográficas o comerciales.

También se identificaron nombres de mercados repetidos y algunas variantes de escritura. Sin embargo, la coincidencia de nombres no implica necesariamente que los registros correspondan al mismo establecimiento.

Por lo tanto, estos resultados deberán considerarse durante la limpieza, especialmente para distinguir diferencias de escritura de posibles registros duplicados.

### E. Columnas redundantes

**Objetivo:** Identificar atributos que contienen información repetida o parcialmente redundante, para evaluar posibles mejoras en la estructura de la base de datos.

**Procedimiento:** Se comparó la información geográfica contenida en `State`, `CityEntity` y `County`.

Mediante expresiones regulares se extrajo el nombre del estado de cada atributo y se contabilizaron las coincidencias y diferencias entre ellos.

**Resultados:**

| Comparación | Registros comparables | Coincidencias | Diferencias |
|---|---:|---:|---:|
| State vs CityEntity | 8,202 | 8,201 | 1 |
| State vs County | 8,153 | 8,151 | 2 |

**Interpretación:**

Se identificó una importante redundancia parcial en la información geográfica.

Tanto `CityEntity` como `County` contienen información sobre el estado que también se encuentra almacenada en `State`.

Esta repetición sugiere que, durante el proceso de normalización, será conveniente evaluar la separación de las entidades geográficas para evitar almacenar innecesariamente la misma información en distintos atributos.

No se propone eliminar columnas en esta etapa, ya que cada una representa un nivel geográfico diferente y existen discrepancias que requieren revisión.

### F. Distribución categórica

**Objetivo:** Contar el número de registros correspondientes a cada categoría de los atributos cualitativos para conocer las características predominantes de los mercados agrícolas.

**Procedimiento:** Se utilizaron las funciones `COUNT()` y funciones de ventana para calcular las frecuencias y porcentajes de las categorías.

Se analizaron principalmente los atributos relacionados con la ubicación geográfica, los métodos de pago aceptados y los productos ofrecidos.

**Resultados:**

**Distribución por estado:**

| Estado | Mercados | Porcentaje |
|---|---:|---:|
| California | 764 | 8.80% |
| New York | 673 | 7.76% |
| Michigan | 342 | 3.94% |
| Ohio | 335 | 3.86% |
| Illinois | 328 | 3.78% |
| Massachusetts | 323 | 3.72% |

**Distribución por tipo de ubicación:**

| Categoría | Mercados | Porcentaje |
|---|---:|---:|
| Not Available | 5,707 | 65.77% |
| Local government building grounds | 945 | 10.89% |
| Private business parking lot | 716 | 8.25% |
| Other | 585 | 6.74% |
| Closed-off public street | 279 | 3.22% |

**Métodos de pago y programas de asistencia:**

La siguiente tabla presenta la cantidad y proporción de mercados que registran el valor `True` en cada atributo.

| Atributo | Mercados con True | Porcentaje |
|---|---:|---:|
| Credit | 4,861 | 56.02% |
| WIC | 2,644 | 30.47% |
| WICcash | 1,295 | 14.92% |
| SFMNP | 2,752 | 31.72% |
| SNAP | 2,727 | 31.43% |

**Productos ofrecidos:**

| Producto | Mercados con True | Porcentaje |
|---|---:|---:|
| Vegetables | 5,461 | 62.94% |
| BakedGoods | 4,974 | 57.32% |
| Honey | 4,571 | 52.68% |
| Jams | 4,536 | 52.28% |
| Fruits | 4,510 | 51.98% |
| Herbs | 4,478 | 51.61% |

**Interpretación:**

California y New York son los estados con mayor cantidad de mercados registrados dentro de la muestra analizada.

En cuanto a los métodos de pago, se observa que la aceptación de tarjetas de crédito es más frecuente que la participación en los programas WIC, WICcash, SFMNP y SNAP.

Entre los productos, las verduras, los productos horneados, la miel, las mermeladas y las frutas presentan las mayores frecuencias de disponibilidad reportada.

También se identificó una cantidad considerable de valores `Unknown` en los atributos de productos. Por lo tanto, los porcentajes deben interpretarse considerando que una parte de la información no está confirmada.

En los atributos de productos, 3,044 registros (35.08%) presentan el valor `Unknown`. En `Organic`, esta cantidad asciende a 5,089 registros (58.65%).

Los porcentajes de las tablas se calcularon respecto al total de 8,677 registros.

### G. Valores nulos

**Objetivo:** Contabilizar los valores nulos y faltantes de cada columna para identificar los atributos con mayor ausencia de información.

**Procedimiento:** Se utilizó `COUNT(*) FILTER()` para contabilizar los diferentes tipos de valores faltantes.

Debido a que los datos originales contienen expresiones como `Missing["NotAvailable"]` y `Missing["Unknown"]`, fue necesario distinguir estos marcadores de los valores `NULL` propios de PostgreSQL. También se contabilizaron las cadenas vacías.

**Resultados:**

Se identificaron los siguientes atributos con mayor cantidad de valores faltantes:

| Atributo | Valores faltantes | Porcentaje |
|---|---:|---:|
| Season4Date | 8,671 | 99.93% |
| Season4Time | 8,671 | 99.93% |
| Season3Time | 8,603 | 99.15% |
| Season3Date | 8,599 | 99.10% |
| YouTube | 8,528 | 98.28% |
| Season2Time | 8,263 | 95.23% |
| Season2Date | 8,248 | 95.06% |
| OtherMedia | 8,032 | 92.57% |
| Twitter | 7,700 | 88.74% |
| Location | 5,707 | 65.77% |
| Organic | 5,089 | 58.65% |
| Facebook | 4,895 | 56.41% |
| Website | 3,466 | 39.94% |
| Season1Date | 3,300 | 38.03% |
| Season1Time | 3,155 | 36.36% |

También se identificaron valores faltantes en `Zip` (959), `County` (478), `CityEntity` (432), `Address` (284), `City` (39) y `Coordinates` (29).

**Observaciones adicionales:**

- Ninguna de las 59 columnas presentó valores `NULL` reales de PostgreSQL.
- En `Facebook` se identificaron 4,886 cadenas vacías y 9 marcadores `Missing["NotAvailable"]`.
- En `City` se identificaron 39 cadenas vacías.
- Los atributos de productos presentan 3,044 registros con `Missing["Unknown"]`, mientras que `Organic` presenta 5,089.

**Interpretación:**

La ausencia de valores `NULL` reales no significa que toda la información esté disponible. El conjunto de datos utiliza diferentes representaciones textuales para indicar información faltante o desconocida.

La falta de información es especialmente elevada en los campos de temporadas posteriores y redes sociales.

Por lo tanto, será necesario estandarizar los valores faltantes durante el proceso de limpieza y conservar la distinción entre información no disponible y datos desconocidos.

### H. Identificación de inconsistencias

**Objetivo:** Identificar posibles errores de formato, valores inesperados y discrepancias entre los atributos del conjunto de datos.

**Procedimiento:** Se realizaron verificaciones mediante consultas SQL para revisar:

- Valores distintos de `True`, `False` y `Missing["Unknown"]` en los atributos de productos y métodos de pago.
- Formatos de códigos postales.
- Validez sintáctica y rangos geográficos de las coordenadas.
- Estructura de los enlaces de Facebook, Twitter y YouTube.
- Coincidencia de los estados indicados en `State`, `CityEntity` y `County`.

**Resultados:**

| Revisión | Atributo | Registros afectados |
|---|---|---:|
| Valores booleanos inesperados | Campos de productos y pagos | 0 |
| Formato incorrecto de código postal | Zip | 0 |
| Coordenadas inválidas o fuera de rango | Coordinates | 0 |
| Formato de enlace no estándar | Facebook | 758 |
| Formato de enlace no estándar | Twitter | 114 |
| Formato de enlace no estándar | YouTube | 52 |
| Estado diferente al de CityEntity | CityEntity | 1 |
| Estado diferente al de County | County | 2 |

**Interpretación:**

No se identificaron valores inesperados en los atributos booleanos analizados. Asimismo, los códigos postales y las coordenadas que se pudieron evaluar cumplieron con los patrones establecidos en las consultas.

Las principales observaciones se encontraron en los atributos relacionados con redes sociales:

- Facebook presentó 758 registros cuyo contenido no sigue el formato estandarizado de enlace utilizado en la consulta.
- Twitter presentó 114 registros con esta característica.
- YouTube presentó 52 registros con esta característica.

Estos resultados no implican necesariamente que todos los enlaces sean inválidos, ya que algunos campos pueden contener nombres de perfiles u otras referencias textuales.

Por otra parte, se identificaron tres discrepancias geográficas: una entre `State` y `CityEntity`, y dos entre `State` y `County`.

Estos casos deberán revisarse antes de realizar las transformaciones correspondientes.

## 2.5. Conclusiones del análisis exploratorio

El análisis exploratorio permitió identificar diferentes características y problemas de calidad presentes en el conjunto de datos original.

Entre los hallazgos más importantes se encuentran:

1. `MarketID` es el único atributo que presenta valores completamente únicos y permite identificar individualmente los mercados.
2. Los atributos temporales contienen diferentes formatos y niveles de precisión, por lo que necesitan transformaciones antes de utilizarlos como fechas en un esquema relacional.
3. Las coordenadas permiten estudiar la distribución geográfica de los mercados, aunque 29 registros no cuentan con coordenadas interpretables.
4. Existe información geográfica repetida entre `State`, `CityEntity` y `County`, lo que deberá considerarse durante el diseño de las entidades.
5. Los atributos relacionados con productos y métodos de pago permiten analizar las características comerciales de los mercados.
6. Se identificaron cantidades importantes de información faltante, especialmente en horarios, temporadas y redes sociales.
7. Se detectaron diferencias de formato en algunos enlaces y tres discrepancias entre atributos geográficos.


# 3. Normalización

## 3.1. Identificación de dependencias funcionales

La tabla original `staging_farmers_markets` contiene información de 8,677 mercados agrícolas. Durante el análisis exploratorio se comprobó que el atributo `MarketID` presenta 8,677 valores distintos y ningún valor nulo.

Por lo tanto, `MarketID` funciona como identificador único de cada mercado y determina los demás atributos registrados en la tabla.

La principal dependencia funcional identificada es:

**MarketID → Todos los demás atributos**

Esta dependencia comprende:

- **Identificación:** `MarketName`.
- **Contacto:** `Website`, `Facebook`, `Twitter`, `YouTube` y `OtherMedia`.
- **Información geográfica:** `Address`, `City`, `CityEntity`, `County`, `State`, `Zip` y `Coordinates`.
- **Operación:** `Location`, `Season1Date`, `Season1Time`, `Season2Date`, `Season2Time`, `Season3Date`, `Season3Time`, `Season4Date` y `Season4Time`.
- **Métodos de pago:** `Credit`, `WIC`, `WICcash`, `SFMNP` y `SNAP`.
- **Productos:** los atributos correspondientes a los productos ofrecidos por cada mercado.
- **Actualización:** `UpdateTime`.

Esta dependencia permite considerar a `MarketID` como la clave candidata principal de la relación original.

## 3.2. Identificación preliminar de dependencias multivaluadas

Además de las dependencias funcionales, la información del conjunto de datos permite identificar distintos grupos de características que pueden asociarse independientemente con cada mercado.

Se consideran inicialmente las siguientes dependencias multivaluadas:

- `MarketID ↠ Product`: un mercado puede ofrecer varios tipos de productos.
- `MarketID ↠ PaymentMethod`: un mercado puede aceptar distintos métodos de pago o programas de asistencia.
- `MarketID ↠ Season`: un mercado puede presentar diferentes temporadas de operación.
- `Season ↠ Schedule`: cada temporada puede contener diferentes días y horarios de operación.

Estas relaciones deberán representarse mediante tablas independientes durante el proceso de descomposición, conservando la información de disponibilidad y los valores desconocidos.

El objetivo es evitar la generación de combinaciones innecesarias entre productos, métodos de pago y horarios, y conseguir un esquema que cumpla con la cuarta forma normal (4NF).

3.3  Diagrama Entidad-Relación 

## 3.3. Diagrama Entidad-Relación

A partir del análisis de las dependencias funcionales y multivaluadas, se diseñó un esquema relacional compuesto por siete tablas. La descomposición busca separar los conjuntos de productos, métodos de pago y temporadas asociados a cada mercado, evitando almacenar múltiples valores independientes dentro de una misma relación.

El siguiente diagrama representa la estructura implementada en PostgreSQL:

```mermaid
erDiagram
    market ||--o{ market_product : offers
    product ||--o{ market_product : includes

    market ||--o{ market_payment : accepts
    payment_method ||--o{ market_payment : includes

    market ||--o{ market_season : has
    market_season ||--o{ market_season_schedule : contains

    market {
        BIGINT market_id PK
        TEXT market_name
        TEXT website
        TEXT facebook
        TEXT twitter
        TEXT youtube
        TEXT other_media
        TEXT address
        TEXT city
        TEXT city_entity
        TEXT county
        TEXT state
        TEXT zip
        TEXT coordinates
        TEXT location
        TEXT organic
        TEXT update_time
        BOOLEAN product_info_available
    }

    product {
        SMALLINT product_id PK
        TEXT product_name UK
    }

    market_product {
        BIGINT market_id PK, FK
        SMALLINT product_id PK, FK
    }

    payment_method {
        SMALLINT payment_id PK
        TEXT payment_name UK
    }

    market_payment {
        BIGINT market_id PK, FK
        SMALLINT payment_id PK, FK
    }

    market_season {
        BIGINT market_id PK, FK
        SMALLINT season_number PK
        TEXT date_expression
    }

    market_season_schedule {
        BIGINT market_id PK, FK
        SMALLINT season_number PK, FK
        SMALLINT schedule_number PK
        TEXT schedule_text
    }
```

### 3.3.1. Descripción de las entidades

El esquema está compuesto por las siguientes siete tablas:

**1. `market`**

Es la tabla principal del modelo y almacena la información general de los 8,677 mercados agrícolas. Su llave primaria es `market_id`, que corresponde al atributo original `MarketID`.

Contiene información de identificación, contacto, ubicación geográfica, características del mercado y fecha de actualización.

Adicionalmente, incluye el atributo `product_info_available`, que permite identificar si existe información conocida para los 29 atributos de productos de un mercado.

**2. `product`**

Contiene el catálogo de los 29 tipos de productos identificados en el conjunto de datos original.

Su llave primaria es `product_id`, mientras que `product_name` tiene una restricción de unicidad.

**3. `market_product`**

Es una tabla intermedia que relaciona los mercados con los productos que ofrecen.

Está formada por las llaves foráneas `market_id` y `product_id`, que conjuntamente constituyen su llave primaria.

Se almacenan únicamente las relaciones cuyo valor original era `True`.

**4. `payment_method`**

Contiene el catálogo de los cinco métodos de pago y programas de asistencia identificados en el conjunto de datos: Credit, WIC, WICcash, SFMNP y SNAP.

Su llave primaria es `payment_id` y `payment_name` tiene una restricción de unicidad.

**5. `market_payment`**

Relaciona los mercados con los métodos de pago que aceptan.

Utiliza `market_id` y `payment_id` como llaves foráneas y ambas columnas conforman su llave primaria compuesta.

Se almacenan únicamente las relaciones cuyo valor original era `True`.

**6. `market_season`**

Almacena las temporadas de operación de cada mercado. Un mercado puede tener hasta cuatro temporadas.

Su llave primaria está compuesta por `market_id` y `season_number`. La columna `date_expression` conserva la representación original de las fechas para evitar perder información sobre sus diferentes formatos y niveles de precisión.

**7. `market_season_schedule`**

Almacena individualmente los horarios correspondientes a cada temporada.

Su llave primaria está compuesta por `market_id`, `season_number` y `schedule_number`. Las dos primeras columnas también forman una llave foránea compuesta que referencia a `market_season`.

La columna `schedule_text` conserva la descripción original de cada horario, después de separar los distintos horarios que estaban almacenados en una misma cadena de texto.

### 3.3.2. Relaciones entre las entidades

Las relaciones principales del modelo son las siguientes:

- Un mercado puede ofrecer varios productos y un producto puede estar disponible en varios mercados. Esta relación muchos a muchos se representa mediante `market_product`.
- Un mercado puede aceptar varios métodos de pago y un mismo método puede ser aceptado por diferentes mercados. Esta relación muchos a muchos se representa mediante `market_payment`.
- Un mercado puede tener varias temporadas de operación. Cada temporada pertenece a un único mercado.
- Una temporada puede contener varios horarios individuales, mientras que cada horario pertenece a una sola temporada.

Las relaciones se implementaron mediante llaves primarias, llaves foráneas y restricciones de integridad referencial.

### 3.3.3. Tratamiento de los valores desconocidos

Durante el análisis exploratorio se identificó que los 29 atributos de productos presentan dos situaciones: mercados con información conocida para todos los productos y mercados cuyos 29 atributos están marcados como desconocidos.

Para conservar esta distinción, se incorporó `product_info_available` en la tabla `market`:

- `TRUE`: existe información conocida para los 29 atributos de productos.
- `FALSE`: los 29 atributos de productos presentan valores desconocidos.

En `market_product` solamente se registran los productos cuyo valor original era `True`. Por lo tanto, cuando `product_info_available` es `TRUE`, la ausencia de una relación indica que el mercado no reportó ofrecer ese producto. Cuando es `FALSE`, no es posible determinar si lo ofrece o no.

Para los métodos de pago, los cinco atributos originales no presentaron valores faltantes. Por esta razón, `market_payment` registra únicamente los métodos cuyo valor original era `True`.

Este tratamiento permite evitar que la ausencia de una relación se interprete incorrectamente como una respuesta negativa cuando realmente representa información desconocida.

### 3.3.4. Validación de la implementación

Después de crear las siete tablas, se realizó la carga de información desde `staging_farmers_markets`.

Los resultados obtenidos mediante consultas de validación fueron los siguientes:

| Tabla | Registros cargados |
|---|---:|
| `market` | 8,677 |
| `product` | 29 |
| `market_product` | 75,297 |
| `payment_method` | 5 |
| `market_payment` | 14,279 |
| `market_season` | 6,138 |
| `market_season_schedule` | 7,683 |

También se verificó la distribución del indicador `product_info_available`:

| Disponibilidad de información | Mercados |
|---|---:|
| TRUE | 5,633 |
| FALSE | 3,044 |
| **Total** | **8,677** |

Las cantidades obtenidas coincidieron con los resultados del análisis exploratorio previo, por lo que se validó cuantitativamente la carga inicial de las siete tablas.

Los scripts utilizados para crear, cargar y validar el esquema se encuentran en la carpeta `sql/` del repositorio.

- `26_create_normalized_schema.sql`: creación de las siete tablas y sus restricciones.
- `27_load_normalized_data.sql`: carga de los datos desde la tabla de staging.
- `28_validate_normalized_load.sql`: validación de las cantidades de registros cargados.

## 3.4. Validación de dependencias funcionales

Durante el proceso de normalización se analizaron distintas dependencias funcionales para identificar qué atributos permiten determinar otros valores dentro del conjunto de datos.

### 3.4.1. Dependencia funcional principal

La dependencia funcional principal identificada es:

\[
MarketID \rightarrow Todos\ los\ atributos\ del\ mercado
\]

Esta dependencia se justifica porque cada uno de los 8,677 registros tiene un identificador `MarketID` único y no nulo.

En consecuencia, `MarketID` funciona como llave primaria de la entidad `market`.

En el esquema normalizado también se identifican las siguientes dependencias:

| Dependencia funcional | Justificación |
|---|---|
| `product_id → product_name` | Cada identificador de producto corresponde a un nombre único. |
| `payment_id → payment_name` | Cada identificador de método de pago corresponde a un nombre único. |
| `(market_id, season_number) → date_expression` | Cada mercado tiene como máximo un registro para cada número de temporada. |
| `(market_id, season_number, schedule_number) → schedule_text` | Cada horario individual queda identificado dentro de una temporada de un mercado. |

Estas dependencias se corresponden con las llaves primarias definidas en las tablas del esquema normalizado.

### 3.4.2. Dependencias geográficas

También se analizaron las relaciones entre ciudades, condados y estados para evaluar si los nombres geográficos podían utilizarse como identificadores.

Los resultados fueron los siguientes:

| Dependencia evaluada | Resultado | Conclusión |
|---|---|---|
| `City → State` | 633 nombres de ciudades aparecen asociados a más de un estado. | No es una dependencia funcional válida. |
| `County → State` | 295 nombres de condados aparecen asociados a más de un estado. | No es una dependencia funcional válida. |
| `(CityName, State) → CityEntity` | Una combinación presenta más de una entidad geográfica. | No se cumple completamente. |
| `(CountyName, State) → County` | Cero incumplimientos en 2,242 combinaciones evaluadas. | Se cumple en los casos evaluados. |

La excepción encontrada para las ciudades corresponde a Maui, Hawaii. El valor original de `City` aparece como Maui en dos registros, mientras que `CityEntity` identifica dos ciudades distintas: Lahaina y Kihei.

Esto indica que el atributo `City` no siempre representa el nombre de una ciudad y puede contener una referencia a una región geográfica más amplia.

Por lo tanto, no se considera adecuado utilizar únicamente `City` como identificador de una entidad geográfica.

Respecto a los condados, la combinación de nombre y estado no presentó incumplimientos entre las 2,242 combinaciones que pudieron evaluarse mediante las expresiones utilizadas. Este resultado debe interpretarse dentro del alcance de los registros que pudieron analizarse.

### 3.4.3. Discrepancias geográficas identificadas

Durante la validación también se localizaron tres registros con diferencias entre la ubicación indicada en `State` y las entidades geográficas asociadas.

| MarketID | Mercado | Discrepancia identificada |
|---:|---|---|
| 1000401 | Emmons County Farmers Market | El estado indica South Dakota, mientras que el condado indica North Dakota. |
| 1002594 | COFFO Harvest Farmers' Market | El estado indica Florida, mientras que `CityEntity` indica Camaguey, Cuba. |
| 1006283 | Scottsville Farmers Market | El estado indica Virginia, mientras que el condado indica New York. |

Estos registros se conservaron sin modificaciones en la tabla de staging. No se realizaron correcciones arbitrarias, ya que no se dispone de información suficiente para determinar con certeza cuál de las ubicaciones es correcta.

Los resultados muestran la importancia de conservar y documentar las excepciones encontradas durante la transformación de los datos.

## 3.5. Identificación de dependencias multivaluadas

El análisis de los atributos de productos y métodos de pago permitió identificar dos grupos de información que pueden asociarse independientemente a cada mercado.

Las dependencias multivaluadas consideradas son:

\[
MarketID \twoheadrightarrow Product
\]

\[
MarketID \twoheadrightarrow PaymentMethod
\]

Estas dependencias representan el hecho de que un mercado puede ofrecer varios tipos de productos y aceptar diferentes métodos de pago, sin que un producto específico tenga que estar asociado a un método de pago particular.

### 3.5.1. Análisis de productos y métodos de pago

Se identificaron 29 atributos relacionados con productos y cinco atributos relacionados con métodos de pago.

Los resultados del análisis fueron:

| Grupo de atributos | Mercados con más de un valor | Porcentaje | Máximo por mercado |
|---|---:|---:|---:|
| Productos | 5,564 | 64.12% | 28 |
| Métodos de pago | 3,795 | 43.74% | 5 |

También se analizó cuántos mercados presentan simultáneamente múltiples valores en ambos grupos:

| Clasificación | Mercados | Porcentaje |
|---|---:|---:|
| Varios productos y varios métodos de pago | 3,683 | 42.45% |
| Varios productos, pero no varios métodos de pago | 1,881 | 21.68% |
| Varios métodos de pago, pero no varios productos | 112 | 1.29% |
| Ninguno de los dos | 3,001 | 34.59% |
| **Total** | **8,677** | **100%** |

Estos resultados muestran que ambos grupos de atributos pueden contener múltiples valores asociados a un mismo mercado.

La independencia entre los grupos se considera una propiedad del modelo conceptual: los métodos de pago describen cómo se realizan las transacciones, mientras que los productos describen qué ofrece el establecimiento. Los conteos de coexistencia apoyan la identificación de los grupos multivaluados, aunque por sí solos no constituyen una demostración formal de independencia.

### 3.5.2. Tratamiento de valores desconocidos

Se realizó una auditoría de los estados de los 29 atributos de productos y los cinco métodos de pago.

Los resultados agregados fueron:

| Grupo | Valores evaluados | True | False | Missing |
|---|---:|---:|---:|---:|
| Productos | 251,633 | 75,297 | 88,060 | 88,276 |
| Métodos de pago | 43,385 | 14,279 | 29,106 | 0 |

En los atributos de productos se identificó que la ausencia de información sigue un patrón particular:

| Situación | Mercados |
|---|---:|
| Los 29 atributos tienen información conocida | 5,633 |
| Los 29 atributos están marcados como `Missing` | 3,044 |
| **Total** | **8,677** |

No se encontraron mercados con valores faltantes únicamente en algunos de los 29 atributos de productos.

En cambio, los cinco atributos correspondientes a métodos de pago presentan información completa.

Para conservar esta distinción, se incorporó el atributo `product_info_available` en la tabla `market`.

Este atributo permite diferenciar entre mercados con información conocida y mercados cuya información sobre productos es desconocida.

### 3.5.3. Dependencias multivaluadas de temporadas y horarios

También se identificaron conjuntos de información temporal asociados a los mercados:

\[
MarketID \twoheadrightarrow Season
\]

\[
(MarketID, SeasonNumber) \twoheadrightarrow Schedule
\]

Cada mercado puede tener hasta cuatro temporadas de operación, y cada temporada puede contener varios horarios.

El análisis de las temporadas identificó los siguientes registros:

| Temporada | Horarios individuales | Mercados con horario |
|---|---:|---:|
| 1 | 7,084 | 5,522 |
| 2 | 506 | 414 |
| 3 | 86 | 74 |
| 4 | 7 | 6 |
| **Total** | **7,683** | **6,016** |

Debido a que algunos horarios se encontraban almacenados en una misma cadena separados por punto y coma, se decidió dividirlos en registros individuales.

Las fechas originales se conservaron como texto para evitar perder información sobre sus diferentes niveles de precisión, ya que pueden contener expresiones `DateObject[...]` e `Interval[...]`.

## 3.6. Proceso de descomposición y normalización

A partir de los análisis realizados, se diseñó una descomposición que separa los grupos independientes de productos, métodos de pago y temporadas de operación.

El proceso de transformación se llevó a cabo de la siguiente manera:

### Paso 1. Identificación de la entidad principal

Se identificó `MarketID` como la llave primaria de los mercados agrícolas, debido a que presenta 8,677 valores distintos y ningún valor nulo.

Por lo tanto, se creó la tabla `market` para almacenar la información general de cada establecimiento.

### Paso 2. Separación del catálogo de productos

Los 29 atributos booleanos de productos se transformaron en un catálogo independiente llamado `product`.

Posteriormente, se creó la tabla intermedia `market_product`, que almacena las relaciones entre los mercados y los productos que ofrecen.

Esta separación permite representar una relación muchos a muchos sin mantener 29 columnas independientes dentro de la tabla principal.

### Paso 3. Separación de los métodos de pago

Los cinco atributos de métodos de pago se transformaron en el catálogo `payment_method`.

La relación entre los mercados y los métodos aceptados se almacena en `market_payment`.

Así, los datos de productos y métodos de pago no necesitan almacenarse combinados en una misma tabla.

### Paso 4. Separación de las temporadas

Los ocho atributos originales de temporadas se encontraban distribuidos en cuatro pares de columnas de fecha y horario.

Se creó `market_season` para almacenar un registro por mercado y número de temporada.

Su llave primaria compuesta es:

\[
(MarketID, SeasonNumber)
\]

La expresión original de fecha se conserva en `date_expression`.

### Paso 5. Separación de los horarios

Los horarios múltiples de una misma temporada se separaron en registros individuales dentro de `market_season_schedule`.

Su llave primaria compuesta es:

\[
(MarketID, SeasonNumber, ScheduleNumber)
\]

De esta manera, cada horario queda relacionado con una única temporada de un mercado.

### Paso 6. Validación de la descomposición

Una vez creadas las tablas, se ejecutó el script de carga y posteriormente se verificaron las cantidades de registros.

Los resultados coincidieron con los valores calculados previamente en el análisis exploratorio.

La separación de productos, métodos de pago y horarios permite evitar almacenar sus múltiples valores independientes en una misma relación y facilita la consulta de cada conjunto de información.

### 3.6.1. Alcance de la normalización

El esquema implementado representa la descomposición de los grupos multivaluados de productos, métodos de pago y temporadas identificados durante el análisis.

Sin embargo, los atributos geográficos `City`, `CityEntity`, `County` y `State` todavía se conservan dentro de `market` en sus representaciones originales.

Las pruebas realizadas identificaron dependencias geográficas y discrepancias que requieren una revisión adicional antes de afirmar que todas las relaciones del esquema cumplen formalmente con la cuarta forma normal.

Por esta razón, la implementación actual se considera la descomposición relacional construida y validada para los grupos multivaluados principales. La justificación final de 4FN deberá considerar también la revisión de las dependencias geográficas restantes.

## 3.7. Justificación de la descomposición y cuarta forma normal (4FN)

### 3.7.1. Criterio de cuarta forma normal

Una relación se encuentra en cuarta forma normal (4FN) cuando, para toda dependencia multivaluada no trivial `X ↠ Y`, el conjunto de atributos `X` constituye una superllave de la relación.

El problema que se busca evitar es almacenar en una misma relación diferentes conjuntos de valores que dependen de una misma entidad, pero que son independientes entre sí. Esto puede generar combinaciones innecesarias y redundancia de información.

En el conjunto de datos original, los productos y métodos de pago se encuentran representados mediante columnas indicadoras. Aunque cada mercado aparece una sola vez mediante `MarketID`, estos atributos representan dos conjuntos de información asociados independientemente a cada establecimiento.

Para estudiar su estructura lógica se consideran las siguientes dependencias multivaluadas:

- `MarketID ↠ Product`: un mercado puede ofrecer diferentes productos.
- `MarketID ↠ PaymentMethod`: un mercado puede aceptar diferentes métodos de pago.
- `MarketID ↠ Season`: un mercado puede tener diferentes temporadas de operación.
- `(MarketID, SeasonNumber) ↠ Schedule`: una temporada de un mercado puede contener varios horarios individuales.

Las dos primeras dependencias representan conjuntos conceptualmente independientes: los productos describen qué ofrece un mercado, mientras que los métodos de pago describen las formas en que los consumidores pueden realizar sus transacciones.

La consulta `12_cross_analyze_products_payments.sql` permitió examinar la coexistencia de varios productos y métodos de pago en un mismo mercado. La independencia entre ambos grupos se fundamenta también en su significado dentro del dominio del problema; la coexistencia de varios valores, por sí sola, no demuestra matemáticamente dicha independencia.

Es importante señalar que estas dependencias multivaluadas se interpretan a partir de los conjuntos de valores representados por las columnas indicadoras del archivo original. La tabla de staging conserva una fila por mercado, por lo que las dependencias multivaluadas no aparecen directamente como múltiples filas con el mismo `MarketID`.

### 3.7.2. Problema de almacenar conjuntos independientes en una misma relación

Para ilustrar el problema, considérese una representación conceptual que almacene simultáneamente los productos y métodos de pago de cada mercado.

Si un mercado ofrece varios productos y acepta distintos métodos de pago, almacenar ambos conjuntos en una sola relación podría producir todas las combinaciones posibles entre productos y métodos de pago.

Esto generaría redundancia, ya que la disponibilidad de un producto no depende necesariamente de un método de pago específico.

En esta representación conceptual, `MarketID` no sería una superllave, debido a que un mercado podría generar múltiples tuplas correspondientes a sus diferentes productos y métodos de pago.

Por lo tanto, las dependencias multivaluadas identificadas no cumplirían el criterio de 4FN mientras ambos conjuntos permanecieran combinados en una misma relación.

### 3.7.3. Descomposición de las dependencias multivaluadas

Para eliminar el problema anterior, se separaron los conjuntos independientes en relaciones diferentes.

La descomposición implementada fue:

**Productos**

- `product`: almacena el catálogo de productos.
- `market_product`: relaciona cada mercado con los productos que ofrece.

La llave primaria de `market_product` es:

`(market_id, product_id)`

**Métodos de pago**

- `payment_method`: almacena el catálogo de métodos de pago.
- `market_payment`: relaciona cada mercado con los métodos que acepta.

La llave primaria de `market_payment` es:

`(market_id, payment_id)`

**Temporadas y horarios**

- `market_season`: almacena las temporadas de cada mercado.
- `market_season_schedule`: almacena individualmente los horarios correspondientes a cada temporada.

Las llaves primarias son:

`market_season: (market_id, season_number)`

`market_season_schedule: (market_id, season_number, schedule_number)`

De esta manera, los productos, métodos de pago y horarios ya no se almacenan como conjuntos independientes dentro de una misma relación.

### 3.7.4. Comprobación de las relaciones resultantes

El esquema final está compuesto por siete tablas:

| Tabla | Llave primaria | Función dentro del modelo |
|---|---|---|
| `market` | `market_id` | Información general de cada mercado. |
| `product` | `product_id` | Catálogo de productos. |
| `market_product` | `(market_id, product_id)` | Relación entre mercados y productos. |
| `payment_method` | `payment_id` | Catálogo de métodos de pago. |
| `market_payment` | `(market_id, payment_id)` | Relación entre mercados y métodos de pago. |
| `market_season` | `(market_id, season_number)` | Temporadas de operación. |
| `market_season_schedule` | `(market_id, season_number, schedule_number)` | Horarios individuales. |

En las tablas de catálogo, los identificadores determinan sus respectivos nombres.

En las tablas de relación, las llaves compuestas identifican cada asociación entre entidades y no contienen atributos descriptivos adicionales que dependan de una sola parte de la llave.

En `market_season`, la combinación de mercado y número de temporada determina la expresión de fechas correspondiente. En `market_season_schedule`, la llave compuesta completa determina la descripción de cada horario.

Por lo tanto, respecto a las dependencias multivaluadas identificadas para productos, métodos de pago, temporadas y horarios, la descomposición elimina la coexistencia de conjuntos independientes dentro de una misma relación.

### 3.7.5. Tratamiento de excepciones y alcance de la normalización

Durante el análisis exploratorio también se identificaron posibles redundancias en los atributos geográficos `City`, `CityEntity`, `County` y `State`.

Las pruebas mostraron que los nombres de ciudades y condados no identifican por sí solos un estado de manera unívoca. También se encontró una excepción en la combinación de ciudad y estado para los registros de Maui, así como tres discrepancias entre las entidades geográficas y el estado registrado.

Por esta razón, los atributos geográficos se conservaron en la tabla `market` utilizando sus representaciones originales. No se crearon tablas geográficas independientes debido a que las inconsistencias identificadas requieren una revisión adicional antes de establecer llaves y dependencias geográficas definitivas.

En consecuencia, la justificación de 4FN presentada se refiere a la descomposición de los grupos multivaluados identificados y documentados en este proyecto. La revisión de las dependencias geográficas constituye una limitación del modelo implementado y evita afirmar que todas las posibles dependencias del conjunto de datos han quedado eliminadas.

# 4. Análisis de resultados

Una vez implementado y validado el esquema relacional normalizado, se realizaron consultas SQL para analizar las características geográficas, comerciales y operativas de los mercados agrícolas.

Las consultas utilizan las siete tablas del modelo normalizado y combinan operaciones de filtrado, agrupamiento, agregación y funciones de ventana como `DENSE_RANK()` y `SUM() OVER()`.

El objetivo es identificar patrones en la distribución geográfica de los mercados, los productos que ofrecen, los métodos de pago que aceptan y sus temporadas de operación.

## 4.1. Distribución geográfica de los mercados

**Objetivo:** identificar las regiones que concentran la mayor cantidad de mercados agrícolas y calcular su participación porcentual respecto al total de registros.

**Procedimiento:**

Se utilizó la tabla `market` para agrupar los mercados de acuerdo con el estado o territorio registrado.

Mediante `COUNT()` se calculó el número de mercados por región, mientras que una función de ventana con `SUM() OVER()` permitió obtener el porcentaje correspondiente a cada una.

También se utilizó `DENSE_RANK()` para ordenar las regiones de acuerdo con la cantidad de mercados registrados.

**Resultados:**

Se identificaron 53 regiones, que incluyen los estados de Estados Unidos, el Distrito de Columbia, Puerto Rico y las Islas Vírgenes de los Estados Unidos.

Las diez regiones con mayor cantidad de mercados son:

| Región | Mercados | Porcentaje | Posición |
|---|---:|---:|---:|
| California | 764 | 8.80% | 1 |
| New York | 673 | 7.76% | 2 |
| Michigan | 342 | 3.94% | 3 |
| Ohio | 335 | 3.86% | 4 |
| Illinois | 328 | 3.78% | 5 |
| Massachusetts | 323 | 3.72% | 6 |
| Pennsylvania | 305 | 3.52% | 7 |
| Wisconsin | 305 | 3.52% | 7 |
| Missouri | 260 | 3.00% | 8 |
| North Carolina | 257 | 2.96% | 9 |

El total de mercados contabilizados entre las 53 regiones fue de 8,677.

**Interpretación:**

California y New York concentran la mayor cantidad de mercados agrícolas del conjunto de datos. Entre ambos reúnen 1,437 mercados, equivalentes aproximadamente al 16.56% del total.

California destaca con 764 registros, seguida por New York con 673. En contraste, las Islas Vírgenes de los Estados Unidos presentan solamente cuatro mercados registrados.

Estos resultados muestran que la distribución geográfica de los mercados no es uniforme y que determinadas regiones tienen una presencia considerablemente mayor dentro del directorio analizado.

## 4.2. Productos más ofrecidos por región

**Objetivo:** identificar los productos con mayor presencia en cada región y comparar las características de la oferta comercial de los mercados agrícolas.

**Procedimiento:**

Se utilizaron las tablas `market`, `market_product` y `product`.

Se consideraron únicamente los mercados cuyo atributo `product_info_available` tiene el valor `TRUE`, ya que solamente estos cuentan con información conocida para los 29 atributos de productos.

Se agruparon los mercados por región y producto, utilizando `COUNT(DISTINCT)` para contabilizar los mercados que ofrecen cada producto.

Posteriormente, se calculó el porcentaje de disponibilidad respecto al total de mercados con información conocida en cada región.

Finalmente, se utilizó `DENSE_RANK()` con una partición por región para identificar los cinco primeros niveles de productos más frecuentes. Cuando varios productos presentan la misma frecuencia, pueden compartir la misma posición.

**Resultados:**

La consulta devolvió 322 filas correspondientes a los productos con mayor frecuencia en 52 regiones.

Algunos resultados representativos fueron:

| Región | Producto | Mercados que lo ofrecen | Mercados con información conocida | Porcentaje |
|---|---|---:|---:|---:|
| California | Vegetables | 431 | 441 | 97.73% |
| California | BakedGoods | 385 | 441 | 87.30% |
| California | Honey | 378 | 441 | 85.71% |
| New York | Vegetables | 466 | 477 | 97.69% |
| New York | BakedGoods | 387 | 477 | 81.13% |
| Iowa | BakedGoods | 105 | 106 | 99.06% |
| Maine | Herbs | 59 | 65 | 90.77% |
| Puerto Rico | Vegetables | 42 | 42 | 100.00% |
| Puerto Rico | Fruits | 42 | 42 | 100.00% |
| Puerto Rico | Honey | 42 | 42 | 100.00% |

En términos de las posiciones obtenidas mediante `DENSE_RANK()`, los resultados muestran que:

- `Vegetables` aparece en la primera posición en 47 regiones.
- `BakedGoods` alcanza la primera posición en seis regiones.
- `Herbs` aparece en primera posición en dos regiones.
- En Puerto Rico, `Vegetables`, `Fruits` y `Honey` comparten la primera posición.

**Interpretación:**

Las verduras (`Vegetables`) constituyen uno de los productos con mayor presencia en el directorio y aparecen como el producto más frecuente en una gran cantidad de regiones.

También se observan particularidades regionales. Por ejemplo, en Iowa los productos horneados (`BakedGoods`) ocupan la primera posición, mientras que en Maine destacan las hierbas (`Herbs`).

Puerto Rico presenta un comportamiento particular: los 42 mercados con información conocida registran disponibilidad de verduras, frutas y miel.

Estos resultados muestran que, aunque existen productos predominantes en la mayoría de las regiones, también hay diferencias en la oferta comercial de los mercados agrícolas.

**Consideración sobre los datos:** el análisis excluye los mercados sin información positiva registrada en `market_product` y utiliza como denominador únicamente los mercados con información conocida sobre productos. Por lo tanto, los porcentajes no deben interpretarse como proporciones calculadas sobre todos los mercados de cada región.

## 4.3. Aceptación de métodos de pago por región

**Objetivo:** comparar la aceptación de diferentes métodos de pago y programas de asistencia entre las distintas regiones.

**Procedimiento:**

Se utilizaron las tablas `market`, `market_payment` y `payment_method`.

Los mercados se agruparon por región y método de pago. Mediante `COUNT(DISTINCT)` se contabilizó la cantidad de mercados que aceptan cada método.

Posteriormente, se calculó el porcentaje de aceptación respecto al total de mercados de cada región.

Se utilizó `DENSE_RANK()` para identificar los métodos de pago con mayor aceptación dentro de cada región.

**Resultados:**

Se obtuvieron 245 filas correspondientes a 52 regiones.

Al analizar los métodos que ocuparon la primera posición en cada región, se encontró que:

| Método de pago | Regiones donde ocupa la primera posición |
|---|---:|
| Credit | 46 |
| SFMNP | 5 |
| WIC | 2 |

En Wisconsin se registró un empate entre `Credit` y `WIC`, por lo que existen 53 resultados de primera posición distribuidos entre 52 regiones.

Algunos ejemplos de los porcentajes de aceptación más relevantes son:

| Región | Método de pago | Mercados que lo aceptan | Total de mercados | Porcentaje |
|---|---|---:|---:|---:|
| Puerto Rico | Credit | 42 | 42 | 100.00% |
| District of Columbia | Credit | 45 | 54 | 83.33% |
| Washington | Credit | 140 | 176 | 79.55% |
| New Mexico | SFMNP | 48 | 68 | 70.59% |
| Maryland | WIC | 111 | 163 | 68.10% |
| Georgia | Credit | 109 | 155 | 70.32% |
| Louisiana | SFMNP | 45 | 79 | 56.96% |

**Interpretación:**

El método de pago `Credit` ocupa la primera posición en la mayoría de las regiones analizadas, lo que indica una presencia importante de la aceptación de tarjetas de crédito dentro del directorio.

Sin embargo, también existen regiones donde los programas de asistencia tienen una presencia destacada. Por ejemplo, `SFMNP` ocupa la primera posición en Alabama, Louisiana, Nebraska, New Mexico y West Virginia.

En Maryland, `WIC` es el método con mayor cantidad de mercados participantes. En Wisconsin, comparte la primera posición con `Credit`.

Puerto Rico presenta un resultado particular, ya que los 42 mercados registrados aceptan pagos mediante tarjetas de crédito.

**Consideración sobre los datos:** la consulta devuelve únicamente los métodos de pago que presentan al menos una relación positiva en cada región. Por ello, los métodos con cero mercados que los aceptan no aparecen como filas con porcentaje igual a cero. Las Islas Vírgenes de los Estados Unidos tampoco aparecen en este resultado porque no se encontraron relaciones positivas registradas en `market_payment` para esa región.

## 4.4. Cobertura de temporadas de operación por región

**Objetivo:** analizar la distribución de las temporadas de operación de los mercados agrícolas y comparar su presencia entre las diferentes regiones.

**Procedimiento:**

Se utilizaron las tablas `market` y `market_season`.

Se creó una combinación de las regiones con los cuatro números de temporada para poder contabilizar la presencia de cada temporada.

Mediante `COUNT(DISTINCT)` se identificó la cantidad de mercados que cuentan con información para cada temporada. Posteriormente, se calculó su porcentaje respecto al total de mercados de cada región.

También se utilizó `DENSE_RANK()` para ordenar las temporadas de acuerdo con su cobertura dentro de cada región.

Para este análisis se considera que un mercado cuenta con una temporada registrada cuando existe una fila en `market_season`, es decir, cuando tiene información de fecha o de horario.

**Resultados:**

Al agregar los resultados de las 53 regiones, se obtuvo la siguiente distribución:

| Temporada | Mercados con temporada registrada | Total de mercados | Cobertura |
|---|---:|---:|---:|
| Temporada 1 | 5,621 | 8,677 | 64.78% |
| Temporada 2 | 433 | 8,677 | 4.99% |
| Temporada 3 | 78 | 8,677 | 0.90% |
| Temporada 4 | 6 | 8,677 | 0.07% |

También se identificaron diferencias regionales en la cobertura de las temporadas.

**Temporada 1:**

| Región | Mercados con temporada | Total de mercados | Cobertura |
|---|---:|---:|---:|
| Puerto Rico | 42 | 42 | 100.00% |
| Delaware | 31 | 36 | 86.11% |
| District of Columbia | 46 | 54 | 85.19% |
| Vermont | 80 | 97 | 82.47% |
| New Mexico | 54 | 68 | 79.41% |

**Temporada 2:**

| Región | Mercados con temporada | Total de mercados | Cobertura |
|---|---:|---:|---:|
| Arizona | 20 | 96 | 20.83% |
| Virginia | 35 | 255 | 13.73% |
| Louisiana | 10 | 79 | 12.66% |
| Vermont | 11 | 97 | 11.34% |

En la temporada 3, South Carolina presentó la mayor cobertura, con seis mercados de 133 (4.51%).

En la temporada 4, Oregon y Virginia presentaron dos mercados cada uno, equivalentes al 1.17% y 0.78% de sus respectivos totales.

**Interpretación:**

Los resultados muestran una concentración considerable de la información operativa en la primera temporada. El 64.78% de los mercados presenta información de fecha u horario para esta temporada, mientras que las temporadas posteriores aparecen con mucha menor frecuencia.

La temporada 2 cuenta con información para apenas el 4.99% de los mercados. En las temporadas 3 y 4, la cobertura disminuye todavía más.

Esto indica que la mayoría de los mercados del conjunto de datos tiene registrada principalmente una temporada de operación, aunque existen regiones donde se observa una mayor presencia de temporadas adicionales.

Debe considerarse que la existencia de una temporada registrada no garantiza que estén disponibles simultáneamente su fecha y su horario, ya que basta con que exista alguno de los dos para generar una fila en `market_season`.

## 4.5. Conclusiones del análisis de resultados

Las consultas realizadas sobre el esquema normalizado permitieron identificar diferentes patrones geográficos, comerciales y operativos dentro del directorio de mercados agrícolas.

Los principales hallazgos son:

1. **Concentración geográfica:** California y New York son las regiones con mayor cantidad de mercados registrados, concentrando conjuntamente aproximadamente el 16.56% del total.

2. **Oferta de productos:** `Vegetables` ocupa la primera posición en 47 regiones, lo que muestra su amplia presencia entre los mercados con información conocida sobre productos.

3. **Diferencias regionales:** aunque las verduras predominan en la mayoría de las regiones, existen particularidades, como los productos horneados en Iowa y las hierbas en Maine.

4. **Métodos de pago:** `Credit` es el método que ocupa la primera posición en la mayoría de las regiones. Sin embargo, programas como `SFMNP` y `WIC` también destacan en determinadas ubicaciones.

5. **Temporadas de operación:** la primera temporada concentra la mayor parte de la información temporal, mientras que las temporadas segunda, tercera y cuarta presentan una cobertura considerablemente menor.

En conjunto, estos resultados permiten conocer mejor la distribución y las características de los mercados agrícolas registrados, así como identificar diferencias entre regiones en cuanto a los productos ofrecidos, los métodos de pago aceptados y los periodos de operación.

Las consultas también demuestran la utilidad del esquema normalizado, ya que permiten combinar información de distintas entidades mediante relaciones y llaves foráneas sin recurrir a los atributos repetidos de la tabla original.

## 5. API REST con FastAPI

### 5.1. Descripción

Se desarrolló una API REST con **FastAPI** para consultar y administrar los datos del proyecto mediante operaciones CRUD (*Create, Read, Update, Delete*).

La API permite listar registros, consultar un registro específico, crear registros, actualizar registros y eliminarlos. También incluye un endpoint para revisar el estado de la conexión con la base de datos.

### 5.2. Requisitos

- Python
- PostgreSQL
- Las dependencias especificadas en `api/pyproject.toml`
- La base de datos `farmers_markets` con el esquema del proyecto

### 5.3. Configuración

1. Entrar a la carpeta `api`:

   ```bash
   cd api
   ```

2. Crear el archivo `.env` a partir de `.env.example`:

   ```bash
   cp .env.example .env
   ```

3. Editar `.env` y configurar los datos de conexión a PostgreSQL:

   ```text
   DB_HOST=localhost
   DB_PORT=5432
   DB_NAME=farmers_markets
   DB_USER=your_username
   DB_PASSWORD=your_password
   ```

   Se deben sustituir los valores de ejemplo por los datos correspondientes al entorno local.

4. Instalar las dependencias:

   ```bash
   uv sync
   ```

### 5.4. Ejecución

Desde la carpeta `api`, iniciar el servidor con:

```bash
uv run uvicorn main:app --reload
```

Una vez iniciado, la documentación interactiva de los endpoints está disponible en:

```text
http://127.0.0.1:8000/docs
```

### 5.5. Endpoints

La API utiliza rutas generales que reciben el nombre de la tabla como parámetro.

| Método | Ruta | Operación |
|---|---|---|
| GET | `/health/db` | Verificar el estado de la conexión con la base de datos |
| GET | `/api/{table}` | Listar registros; admite `limit` y `offset` |
| POST | `/api/{table}` | Crear un registro |
| GET | `/api/{table}/record` | Consultar un registro |
| PUT | `/api/{table}/record` | Actualizar un registro |
| DELETE | `/api/{table}/record` | Eliminar un registro |

Los parámetros y el cuerpo requerido para cada operación se pueden consultar en la documentación interactiva de FastAPI.

### 5.6. Pruebas

Se realizaron pruebas iniciales de funcionamiento utilizando la documentación interactiva de Swagger.

Primero, se verificó la conexión entre FastAPI y PostgreSQL mediante el endpoint `/health/db`. La respuesta HTTP 200 confirmó la conexión con la base de datos `farmers_markets` y permitió recuperar el total de 8,677 mercados.

Posteriormente, se probaron las operaciones de consulta:

| Endpoint | Resultado |
|---|---|
| `GET /health/db` | Conexión exitosa con PostgreSQL. |
| `GET /api/market?limit=5&offset=0` | Consulta exitosa de cinco mercados. |
| `GET /api/product?limit=29&offset=0` | Consulta exitosa de los 29 productos. |

Las operaciones de creación, actualización y eliminación se encuentran implementadas en la API mediante sus respectivos endpoints. No se realizó una validación exhaustiva de todas las operaciones para cada una de las siete tablas.
### 5.7. Archivos de la API

El código de la API se encuentra en la carpeta `api/` del repositorio:

- `main.py`: definición de la aplicación y sus endpoints.
- `database.py`: configuración de la conexión con PostgreSQL.
- `pyproject.toml` y `uv.lock`: dependencias del proyecto.
- `.env.example`: plantilla para configurar las variables de conexión.

El archivo `.env` contiene credenciales locales y no debe subirse al repositorio.
