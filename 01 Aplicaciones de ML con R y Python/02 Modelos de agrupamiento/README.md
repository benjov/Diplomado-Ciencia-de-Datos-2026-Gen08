# 02 Modelos de agrupamiento

**Temas:** PCA; clustering (K-means, jerárquico, series de tiempo). Las fechas están en el calendario del `README.md` principal.
**Prerrequisito:** regresión lineal.
**Notas relacionadas:** `00 Notas/Notas.pdf`, capítulo "Aprendizaje no supervisado" (PCA, análisis
factorial, jerárquico, K-means, distancias de Minkowski, series de tiempo).

## Objetivo de la unidad

Reducir dimensionalidad con PCA y encontrar grupos homogéneos en los datos con distintos
algoritmos de clustering (K-means, jerárquico), incluyendo el caso especial de series de tiempo.

## Contenido: PCA y K-means

| Carpeta | Qué hace | Tiene ejercicios/reflexión |
|---|---|---|
| `06_PCA/01_PCA.ipynb` | Introducción práctica a Análisis de Componentes Principales. | Sí |
| `06_PCA/02_PCA_Texto.ipynb` | Aplica PCA sobre embeddings de texto precalculados. Usa el concepto de "embedding" antes de que se formalice (eso es hasta `03 Aplicaciones NLP`) — ya tiene una nota de contexto al inicio del notebook aclarándolo. | Sí |
| `07_UnsupervisedClustering/01 Clustering Customer` | K-means aplicado a segmentación de clientes. | Sí (varios) |
| `07_UnsupervisedClustering/02 Clustering Countries` | Clustering jerárquico + PCA aplicado a datos de países. | Sí (varios) |
| `07_UnsupervisedClustering/03 Defunciones` | K-means aplicado a datos de defunciones por COVID-19: por qué estandarizar y qué hacer con las claves de entidad. **En clase se empieza en "Leer tabla de datos de defunciones"**; la parte anterior descarga seis bases nacionales. | Sí (varios) |

## Contenido: series de tiempo y apps

| Carpeta | Qué hace | Tiene ejercicios/reflexión |
|---|---|---|
| `08_Unsupervised_Clustering_Time_Series/01_Stocks` | Introducción a clustering de series de tiempo (acciones bursátiles). | Sí |
| `08_Unsupervised_Clustering_Time_Series/02 Nodos PML` | Clustering de series de tiempo de precios eléctricos (K-means euclidiano, DTW y soft-DTW; verificado de punta a punta, corre en ~2 minutos). Usa los datos generados en `01 Modelos de regresión lineal/04_Generando_Datos_PML`. | Sí |
| `05 Shiny App/App-Base`, `05 Shiny App/App-Final` | Apps interactivas en R Shiny para explorar visualmente los resultados de clustering. | N/A (son apps, no notebooks) |

## Si el tiempo es limitado

En una sesión de 4 horas no caben los cinco notebooks de clustering. Orden sugerido para la clase:

1. `01 Clustering Customer` o `03 Defunciones` (K-means).
2. `02 Clustering Countries` (jerárquico).
3. `02 Nodos PML` (series de tiempo).

Los demás quedan para casa.

## Notas técnicas

- `Clustering_Time_Series_PML.ipynb` necesita `tslearn` y tarda unos dos minutos. DTW y soft-DTW se calculan
  sobre el promedio diario de cada nodo (62 datos en vez de 1,488) porque su costo crece con el cuadrado de
  la longitud de la serie.
- **Las siluetas de métodos que usan distancias distintas no se comparan entre sí.** Los dos notebooks de series
  de tiempo comparan los métodos con el índice de Rand ajustado.
- Para publicar la app de `05 Shiny App/App-Final`, `Para_Subir.R` lee tus credenciales de `.Renviron`. Nunca
  las escribas en el código.
