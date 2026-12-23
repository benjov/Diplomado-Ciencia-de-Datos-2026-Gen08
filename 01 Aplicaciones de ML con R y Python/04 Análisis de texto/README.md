# 04 Análisis de texto

**Temas:** expresiones regulares, PDF y n-gramas; Naive Bayes y regresión logística con texto. Las fechas están en el calendario del `README.md` principal.
**Prerrequisito:** logit. No requiere clustering ni PCA.
**Notas relacionadas:** `main.tex`, capítulo 2, sección "Aplicación de modelos de análisis de
texto" (expresiones regulares, N-gramas, Naive Bayes, regresión logística aplicada a texto).

## Objetivo de la unidad

Extraer y limpiar texto con expresiones regulares, modelarlo con n-gramas, y clasificarlo con
dos algoritmos de línea base (Naive Bayes y regresión logística).

## Contenido: expresiones regulares, PDF y n-gramas

| Carpeta | Qué hace | Tiene ejercicios/reflexión |
|---|---|---|
| `11_Expresiones_Regulares` | Introducción a expresiones regulares en Python para procesamiento de texto. Una celda produce un error **a propósito**, para mostrar que una búsqueda sin resultados regresa `None`; el notebook lo explica. | Sí (varios) |
| `12_Leer_Datos_PDF` | Extracción de datos tabulares desde PDF (precios máximos vigentes, publicaciones oficiales). Es más script que notebook narrativo (3 celdas markdown vs. 16 de código). | No |
| `13_N_Grams` | Modelos de lenguaje con n-gramas, desde la intuición hasta un modelo funcional. | Sí (varios) |

## Contenido: Naive Bayes y regresión logística

| Carpeta | Qué hace | Tiene ejercicios/reflexión |
|---|---|---|
| `14_Naive_Bayes/14_Naive_Bayes_Classifier.ipynb` | Naive Bayes aplicado a datos tabulares (`adult.csv`), como introducción al algoritmo antes de aplicarlo a texto. | No |
| `14_Naive_Bayes/14_Naive_Bayes_Classifier_Text.ipynb` | Naive Bayes multinomial aplicado a clasificación de noticias, evaluado con un conjunto de prueba. | Sí |
| `15_Logistic_Regression/15_Logistic_Regression_TwitterSentimentAnalysis.ipynb` | Regresión logística multiclase para sentimiento en tuits y un caso real de **fuga de datos**: la exactitud baja mucho al repartir por tuit y no por renglón. | Sí |

## Nota de navegación

Ambos notebooks de `14_Naive_Bayes` comparten el prefijo `14_`; el sufijo (`Classifier` vs.
`Classifier_Text`) es lo que distingue el ejemplo tabular del de texto — revisarlos en ese orden.
`main.tex`, subsección "Clasificación de texto con Naive Bayes", cita la carpeta
`14_Naive_Bayes` en general, no un archivo específico.
