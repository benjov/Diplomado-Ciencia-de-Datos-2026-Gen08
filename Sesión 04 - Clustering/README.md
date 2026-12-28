# Sesión 04 — Clustering

**Fecha:** sábado 30 de enero de 2027. **Se encarga la Tarea 01.**  
**Antes conviene haber visto:** PCA (sesión 03).  
**Notas de clase:** `00 Notas/Notas.pdf`, capítulo "Aprendizaje no supervisado".

## Objetivo

Encontrar grupos en los datos con K-means y con el método jerárquico, decidir cuántos grupos usar y extender la idea a series
de tiempo.

## En clase

| Material | Qué hace | Ejercicios |
|---|---|---|
| `04_1_Clustering_Clientes` | Python. K-means para segmentar clientes. | Sí (varios) |
| `04_2_Clustering_Paises` | Python. Clustering jerárquico y PCA con datos de países. | Sí (varios) |
| `04_4_Series_de_Tiempo_PML` | Python. Clustering de precios de electricidad con K-means euclidiano, DTW y soft-DTW. Corre en unos dos minutos. | Sí |

## Para casa

| Material | Qué hace | Ejercicios |
|---|---|---|
| `04_3_Clustering_Defunciones` | Python. K-means con defunciones por COVID-19: por qué estandarizar y qué hacer con las claves de entidad. También puede sustituir en clase a `04_1`. **Empieza en "Leer tabla de datos de defunciones"**; lo anterior descarga seis bases nacionales. | Sí (varios) |
| `04_5_Series_de_Tiempo_Acciones` | Python. Cuatro caminos para agrupar series, con acciones bursátiles. | Sí |
| `04_6_Servicio_Web_CENACE` | R. Cómo consultar el servicio web del CENACE para descargar Precios Marginales Locales (PML). No es modelado: muestra de dónde salen los datos. | No |
| `04_7_Generando_Datos_PML` | R. Con esa consulta genera `Datos_PML.csv` y `Datos_PML_Wide.csv`, los datos de `04_4`. | No |
| `04_8_App_Shiny_Clustering` | R. Cómo se construye una app de Shiny, en dos versiones: `App-Base` (la estructura mínima) y `App-Final` (compara precios de cuatro acciones entre dos fechas y descarga los datos). No hace clustering y necesita internet. | Es una app |

## Notas técnicas

- `04_4_Series_de_Tiempo_PML` necesita `tslearn`. DTW y soft-DTW se calculan sobre el promedio diario de cada nodo (62 datos en
  vez de 1,488), porque su costo crece con el cuadrado de la longitud de la serie.
- **Las siluetas de métodos que usan distancias distintas no se comparan entre sí.** Los dos notebooks de series de tiempo
  comparan los métodos con el índice de Rand ajustado.
- Para publicar la app, `App-Final/Para_Subir.R` lee tus credenciales de `.Renviron`. Nunca las escribas en el código.
