# Diplomado en Ciencia de Datos — Módulo V (Generación 08, 2027)

**Introducción a la Ciencia de Datos: herramientas para el aprendizaje automatizado en las ciencias sociales y humanidades**

FES Acatlán, UNAM · Profesor: Benjamín Oliva Vázquez · Contacto: benjov@ciencias.unam.mx

---

## Qué es este repositorio

Este repositorio contiene el material de código del Módulo V del Diplomado en Ciencia de Datos
de la FES Acatlán (UNAM): notebooks de Python (`.ipynb`) y R Markdown (`.Rmd`) que se ejecutan en
clase y en las tareas del módulo. El Módulo V cubre dos bloques:

1. **Aprendizaje automatizado con R y Python** (sesiones 01 a 08): causalidad, regresión lineal, agrupamiento,
   modelos categóricos, análisis de texto, árboles y redes neuronales.
2. **Embeddings y modelos de lenguaje** (sesiones 09 a 12): representación de texto, RAG, modelos de lenguaje
   como instrumento de medición, agentes y publicación de proyectos.

El desarrollo teórico correspondiente (definiciones, derivaciones, citas) vive en las notas de
clase, disponibles en `00 Notas/Notas.pdf`; aquí está la parte ejecutable.

## Estructura del repositorio

Hay **una carpeta por sesión**. Los materiales llevan un número doble: `04_2` es el segundo material de la sesión 04.

```
00 Notas/                 — Notas de clase y manuales de Git
Sesión 01 … Sesión 12     — Notebooks, código de R y datos de cada sesión
Tarea 01/                 — Regresión o Agrupamiento
Tarea 02/                 — Análisis de texto
Reporte Final/            — Ensayo individual de cierre (Módulo VI)
Uso de IA en el curso.md  — Reglas, declaración y bitácora de verificación
requirements.txt          — Bibliotecas de Python
instalar_paquetes.R       — Paquetes de R
```

El `README.md` de cada sesión dice qué se ve **en clase**, qué queda **para casa** y qué preparar antes.

## Calendario de sesiones

Diez sesiones de 4 horas, viernes y sábado, del 22 de enero al 20 de febrero de 2027, y dos sesiones adicionales
que no cuentan para la evaluación.

| Sesión | Fecha | Tema | Materiales principales |
|---|---|---|---|
| [01](Sesi%C3%B3n%2001%20-%20Causalidad%20y%20DAG/) | vie 22 ene | Presentación y uso de IA en el curso. Esperanza condicional, causalidad y DAG | `01_1` |
| [02](Sesi%C3%B3n%2002%20-%20Regresi%C3%B3n%20lineal/) | sáb 23 ene | Regresión lineal: MCO, supuestos, inferencia, logaritmos | `02_1` |
| [03](Sesi%C3%B3n%2003%20-%20Regularizaci%C3%B3n%20y%20PCA/) | vie 29 ene | Sesgo y varianza, validación cruzada, Ridge y Lasso. PCA | `03_1` y `03_2` |
| [04](Sesi%C3%B3n%2004%20-%20Clustering/) | sáb 30 ene | Clustering: K-means, jerárquico y series de tiempo. **Se encarga la Tarea 01** | `04_1`, `04_2` y `04_4` |
| [05](Sesi%C3%B3n%2005%20-%20Logit%20y%20evaluaci%C3%B3n%20de%20clasificadores/) | vie 5 feb | Logit y evaluación de clasificadores | `05_1` |
| [06](Sesi%C3%B3n%2006%20-%20Logit%20ordinal%20y%20texto%20I/) | sáb 6 feb | Logit ordinal. Texto I: expresiones regulares, PDF, n-gramas | `06_1`, `06_2` y `06_4` |
| [07](Sesi%C3%B3n%2007%20-%20Texto%20II/) | vie 12 feb | Texto II: Naive Bayes, regresión logística, libro de códigos y acuerdo entre personas. **Entrega de la Tarea 01; se encarga la Tarea 02** | `07_2`, `07_3` y `Tarea 02/Plantilla_Etiquetado` |
| [08](Sesi%C3%B3n%2008%20-%20%C3%81rboles%20y%20redes%20neuronales/) | sáb 13 feb | Árboles, bosques aleatorios y redes neuronales | `08_1`, `08_2` y `08_3` |
| [09](Sesi%C3%B3n%2009%20-%20Embeddings%2C%20RAG%20y%20LLM/) | vie 19 feb | Embeddings, RAG y qué pasa dentro de un modelo de lenguaje | `09_1` a `09_5` |
| [10](Sesi%C3%B3n%2010%20-%20LLM%20como%20instrumento%20y%20agentes/) | sáb 20 feb | Modelos de lenguaje como instrumento de medición, agentes y ética. Avances de la Tarea 02 | `10_1`, `10_2` y `10_3` |
| [11](Sesi%C3%B3n%2011%20-%20App%20RAG%20y%20entorno%20local/) (adicional) | vie 26 feb | Publicar un asistente RAG y preparar tu entorno local. Dudas de la Tarea 02 | `11_1` y `11_2` |
| [12](Sesi%C3%B3n%2012%20-%20P%C3%A1gina%20personal/) (adicional) | sáb 27 feb | Tu página personal. Dudas de la Tarea 02 | `12_1` |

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
| Tarea 01 — Regresión o Agrupamiento | 50% | `Tarea 01/README.md` |
| Tarea 02 — Análisis de texto | 50% | `Tarea 02/README.md` |

El **Reporte Final** (ensayo individual de cierre) corresponde a la evaluación del Módulo VI, no
es un tercer componente de este 50/50. Su encargo se mencionará al final del Módulo V — ver
`Reporte Final/README.md`.

## Sobre el bloque de IA generativa

Las sesiones 09 y 10 van de adentro hacia afuera. `09_4_De_Texto_a_Respuesta` abre la caja negra: descarga un modelo de
lenguaje pequeño en español y lo desarma pieza por pieza, sin llave. `09_5_RAG_Completo` cierra el ciclo de RAG.
`10_1_Medir_con_un_LLM` usa un modelo de lenguaje para clasificar noticias con un libro de códigos y lo compara con
etiquetas existentes; trae respuestas guardadas, así que tampoco pide llave.

Cierran dos agentes: uno conversacional (`10_2_Agente_Basico`) y otro con herramientas, búsqueda web y calculadora
segura, que decide cuándo usarlas (`10_3_Agente_Intermedio`). Usan LangChain con `openai/gpt-oss-120b` vía Groq, un
modelo de pesos abiertos y sin costo para ti. El objetivo no es dominar esa biblioteca, sino entender cómo se diseña un
sistema que combina un modelo de lenguaje con herramientas externas y qué implica: dependencia de servicios externos,
tiempos de respuesta, variabilidad y ética.

## Generaciones anteriores

Este módulo se ha impartido en generaciones previas del Diplomado (Gen 01–07, 2023–2026); esos
repositorios están disponibles en [github.com/benjov](https://github.com/benjov).

## Contacto

- benjov@ciencias.unam.mx
- [github.com/benjov](https://github.com/benjov)
- [Grabaciones de clase](https://www.youtube.com/@benjamin_oliva_educ)
