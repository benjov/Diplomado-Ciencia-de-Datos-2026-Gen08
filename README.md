# Diplomado en Ciencia de Datos — Módulo V (Generación 08, 2027)

**Introducción a la Ciencia de Datos: herramientas para el aprendizaje automatizado en las ciencias sociales y humanidades**

FES Acatlán, UNAM · Profesor: Benjamín Oliva Vázquez · Contacto: benjov@ciencias.unam.mx

---

## Qué es este repositorio

Este repositorio contiene el material de código del Módulo V del Diplomado en Ciencia de Datos
de la FES Acatlán (UNAM): notebooks de Python (`.ipynb`) y R Markdown (`.Rmd`) que se ejecutan en
clase y en las tareas del módulo. El Módulo V cubre dos bloques:

1. **Aplicaciones de ML con R y Python** — regresión lineal, agrupamiento (clustering), modelos
   categóricos (logit/probit) y análisis de texto.
2. **Temas selectos** — árboles de decisión y bosques aleatorios, redes neuronales, embeddings y
   modelos de lenguaje (LLMs), incluyendo agentes con herramientas.

El desarrollo teórico correspondiente (definiciones, derivaciones, citas) vive en las notas de
clase, disponibles en `00 Notas/Notas.pdf`; aquí está la parte ejecutable.

## Estructura del repositorio

```
00 Notas/                          — Notas de clase y manuales de Git
01 Aplicaciones de ML con R y Python/
    01 Modelos de regresión lineal/          (incluye 00_Causalidad_DAGs)
    02 Modelos de agrupamiento/
    03 Modelos de categoricos/
    04 Análisis de texto/
02 Temas selectos/
    01 Modelos de árboles y bosques aleatorios/
    02 Modelos de redes neuronales/
    03 Aplicaciones NLP (word embeddings)/
    04 Modelos de IA Generativa/
Tarea 01/                          — Regresión o Agrupamiento
Tarea 02/                          — Análisis de texto
Reporte Final/                     — Ensayo individual de cierre (Módulo VI)
Uso de IA en el curso.md           — Reglas, declaración y bitácora de verificación
```

Cada una de las 8 subcarpetas temáticas tiene su propio `README.md` con el objetivo de
aprendizaje, prerrequisitos y una tabla del contenido (qué hace cada notebook/Rmd y si incluye
ejercicios de reflexión).

## Calendario de sesiones

Diez sesiones de 4 horas, viernes y sábado, del 22 de enero al 20 de febrero de 2027.

| # | Fecha | Tema | Material de este repo |
|---|---|---|---|
| 1 | vie 22 ene | Presentación y uso de IA en el curso. Esperanza condicional, causalidad y DAG | `01/01 Modelos de regresión lineal/00_Causalidad_DAGs` |
| 2 | sáb 23 ene | Regresión lineal: MCO, supuestos, inferencia, logaritmos | `01/01 …/01_Ejemplo_Datos_Publicidad` |
| 3 | vie 29 ene | Sesgo y varianza, validación cruzada, Ridge y Lasso. PCA | `01/01 …/02_Ejemplo_Datos_Inmuebles24`; `01/02 …/06_PCA` |
| 4 | sáb 30 ene | Clustering: K-means, jerárquico y series de tiempo. **Se encarga la Tarea 01** | `01/02 …/07_UnsupervisedClustering` y `08_Unsupervised_Clustering_Time_Series` |
| 5 | vie 5 feb | Logit y evaluación de clasificadores | `01/03 …/09_Ejemplo_Logit_Delitos` |
| 6 | sáb 6 feb | Logit ordinal. Texto I: expresiones regulares, PDF, n-gramas | `01/03 …/10_Ejemplo_Logit_Ordenado`; `01/04 …/11_` a `13_` |
| 7 | vie 12 feb | Texto II: Naive Bayes, regresión logística, libro de códigos y acuerdo entre personas. **Entrega de la Tarea 01; se encarga la Tarea 02** | `01/04 …/14_Naive_Bayes` y `15_Logistic_Regression`; `Tarea 02/Plantilla_Etiquetado` |
| 8 | sáb 13 feb | Árboles, bosques aleatorios y redes neuronales | `02/01 …` y `02/02 …` |
| 9 | vie 19 feb | Embeddings, RAG y qué pasa dentro de un modelo de lenguaje | `02/03 …`; `02/04 …/07` y `09` |
| 10 | sáb 20 feb | Modelos de lenguaje como instrumento de medición, agentes y ética. Avances de la Tarea 02 | `02/04 …/13 Medir-con-un-LLM` y `08 Building-a-Chat` |

En la tabla, `01/…` es `01 Aplicaciones de ML con R y Python` y `02/…` es `02 Temas selectos`.

**Dos sesiones adicionales**, con material opcional. No cuentan para la evaluación. En las dos se reserva tiempo para
dudas de la Tarea 02.

| # | Fecha | Tema | Material de este repo |
|---|---|---|---|
| 11 | vie 26 feb | Publicar un asistente RAG y preparar tu entorno local | `02/04 …/10 App-RAG-Streamlit` y `11 Entorno-Local-VSCode` |
| 12 | sáb 27 feb | Tu página personal | `02/04 …/12 Pagina-Personal-GitHub-Pages` |

**Material opcional**, para esas sesiones o para trabajar por tu cuenta: las apps de Shiny (`05 Shiny App`, `11_App`), la app
de RAG en Streamlit (`10 App-RAG-Streamlit`), el entorno local (`11 Entorno-Local-VSCode`) y la página
personal (`12 Pagina-Personal-GitHub-Pages`).

## Entregables

| Entregable | Contenido | Se encarga | Entrega |
|---|---|---|---|
| Tarea 01 | Regresión lineal o agrupamiento | sábado 30 de enero | **viernes 12 de febrero de 2027** |
| Tarea 02 | Análisis de texto | viernes 12 de febrero | **domingo 7 de marzo de 2027** |
| Reporte Final | Ensayo individual (evalúa el Módulo VI) | — | Por anunciar |

Instrucciones y rúbricas completas en el `README` de cada carpeta de tarea.

## Uso de inteligencia artificial

Usar herramientas de IA en las tareas es **voluntario**. Si las usas, lo declaras y respondes por lo que
entregas. Si no las usas, **no pierdes nada**: todas las actividades se pueden completar sin IA y con la
calificación máxima. Las reglas, la declaración y la bitácora de verificación están en
[`Uso de IA en el curso.md`](Uso%20de%20IA%20en%20el%20curso.md).

## Cómo empezar

1. Descarga el repositorio (botón *Code > Download ZIP*) o clónalo. Descárgalo **completo**: los notebooks
   leen datos que están en su misma carpeta.
2. **Python:** en Google Colab, sube la carpeta a tu Drive. En tu computadora, usa Python 3.10 o posterior e
   instala las bibliotecas con `pip install -r requirements.txt`.
3. **R:** abre `instalar_paquetes.R` en RStudio y ejecútalo una vez.

## Sobre los datos

Algunos conjuntos describen a personas reales: víctimas en carpetas de investigación, defunciones por
COVID-19 y noticias sobre violencia contra las mujeres. Son públicos, pero piden cuidado: trabaja con
agregados, no intentes identificar a nadie y no reproduzcas nombres en tus entregas.

## Evaluación del módulo

La calificación numérica del módulo se compone de las dos tareas, cada una con el mismo peso:

```mermaid
pie showData
    title Evaluación del Módulo V
    "Tarea 01 — Regresión o Agrupamiento (50%)" : 50
    "Tarea 02 — Análisis de texto (50%)" : 50
```

| Componente | Peso | Rúbrica |
|---|---:|---|
| Tarea 01 — Regresión o Agrupamiento | 50% | `Tarea 01/README Tarea.md` |
| Tarea 02 — Análisis de texto | 50% | `Tarea 02/README.md` |

El **Reporte Final** (ensayo individual de cierre) corresponde a la evaluación del Módulo VI, no
es un tercer componente de este 50/50. Su encargo se mencionará al final del Módulo V — ver
`Reporte Final/README.md`.

## Sobre el bloque de IA Generativa

`02 Temas selectos/04 Modelos de IA Generativa` va de adentro hacia afuera. Empieza por abrir la
caja negra: `07_De_Texto_a_Respuesta.ipynb` descarga un modelo de lenguaje pequeño en español y lo
desarma pieza por pieza —tokens, la tabla de *embeddings* que vive dentro del modelo, las capas de
atención, los *logits*, la temperatura y el bucle que escribe palabra por palabra— sin necesidad
de llave de API.

Sigue con el ciclo completo de RAG (`09_RAG_Completo.ipynb`) y dos notebooks progresivos de uso: un agente conversacional simple
(`Agente_Basico.ipynb`) y un agente con herramientas —búsqueda web y calculadora segura, sin
`eval()`— que decide cuándo usarlas (`Agente_Intermedio.ipynb`). Ambos usan LangChain con
`openai/gpt-oss-120b` vía Groq (un modelo de pesos abiertos, sin costo para el estudiante). El objetivo no es que domines la ingeniería del
framework, sino que entiendas cómo se diseña un sistema que combina un modelo de lenguaje con
herramientas externas, y qué implicaciones prácticas y éticas tiene esa decisión (dependencia de
servicios externos, latencia, variabilidad de resultados).

## Generaciones anteriores

Este módulo se ha impartido en generaciones previas del Diplomado (Gen 01–07, 2023–2026); esos
repositorios están disponibles en [github.com/benjov](https://github.com/benjov).

## Contacto

- benjov@ciencias.unam.mx
- [github.com/benjov](https://github.com/benjov)
- [Grabaciones de clase](https://www.youtube.com/@benjamin_oliva_educ)
