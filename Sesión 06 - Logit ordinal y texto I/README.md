# Sesión 06 — Logit ordinal y texto I

**Fecha:** sábado 6 de febrero de 2027  
**Antes conviene haber visto:** logit binario (sesión 05).  
**Notas de clase:** `00 Notas/Notas.pdf`, secciones del logit ordenado en "Modelos de respuesta discreta y evaluación de clasificadores" y la primera parte de "Análisis de texto".

## Objetivo

Modelar una respuesta con categorías ordenadas y dar el primer paso con texto: buscar patrones con expresiones regulares y
modelar secuencias de palabras con n-gramas.

## En clase

| Material | Qué hace | Ejercicios |
|---|---|---|
| `06_1_Logit_Ordinal/06_1_Logit_Ordinal.Rmd` | R. Logit ordinal con datos de videojuegos. | Sí |
| `06_2_Expresiones_Regulares` | Python. Expresiones regulares para procesar texto. Una celda produce un error **a propósito**, para mostrar que una búsqueda sin resultados regresa `None`; el notebook lo explica. | Sí (varios) |
| `06_4_N_Grams` | Python. Modelos de lenguaje con n-gramas, de la intuición a un modelo funcional. | Sí (varios) |

## Para casa

| Material | Qué hace | Ejercicios |
|---|---|---|
| `06_1_Logit_Ordinal/06_1_Logit_Binario.Rmd` | R. Logit binario con los mismos datos. Muestra cómo corregir las probabilidades de un modelo entrenado con una muestra balanceada. | Sí |
| `06_3_Leer_Datos_PDF` | Python. Extraer una tabla de un PDF oficial (precios máximos vigentes). | Sí |
| `06_5_App_Shiny_Predicciones` | R. App de Shiny (`SimulApp.rmd`) que simula predicciones con los modelos estimados en `06_1_Logit_Ordinal`. | Es una app |

## Notas técnicas

- **Primero se separa y después se balancea.** En los dos `.Rmd` solo se balancea entrenamiento; el conjunto de prueba conserva las
  proporciones reales.
- Al ejecutar los `.Rmd` se vuelven a guardar los modelos `.rds`. La app usa sus propias copias: si cambias un modelo, cópialo a
  `06_5_App_Shiny_Predicciones`.
