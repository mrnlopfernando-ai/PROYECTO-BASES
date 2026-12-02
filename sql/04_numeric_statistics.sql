### 2.3. Estadísticas numéricas

**Objetivo:** Calcular los valores mínimos, máximos y promedios de los atributos numéricos del conjunto de datos, con la finalidad de conocer sus rangos y características generales.

**Procedimiento:** Se utilizaron funciones de agregación de PostgreSQL, como `MIN()`, `MAX()`, `AVG()` y `COUNT()`. Debido a que las coordenadas se encontraban almacenadas como expresiones de texto (`GeoPosition`), fue necesario extraer sus componentes mediante expresiones regulares y convertirlos a valores numéricos.

**Resultados:**

| Atributo | Registros | Mínimo | Máximo | Promedio |
|---|---:|---:|---:|---:|
| Latitud | 8,648 | 17.7099 | 64.86275 | 39.168435 |
| Longitud | 8,648 | -166.54 | -64.7043 | -90.963754 |
| MarketID | 8,677 | 1,000,001 | 2,000,036 | 1,009,412.242134 |

**Interpretación:** Se identificaron 8,648 registros con coordenadas geográficas que pudieron convertirse correctamente a valores numéricos. Los rangos obtenidos permiten observar la extensión geográfica de los mercados agrícolas registrados.

Por otra parte, `MarketID` presenta valores numéricos entre 1,000,001 y 2,000,036. Sin embargo, al tratarse de un identificador, sus estadísticas descriptivas no tienen una interpretación cuantitativa significativa.
