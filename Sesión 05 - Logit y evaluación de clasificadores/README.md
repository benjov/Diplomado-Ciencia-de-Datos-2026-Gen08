# Sesión 05 — Logit y evaluación de clasificadores

**Fecha:** viernes 5 de febrero de 2027  
**Antes conviene haber visto:** regresión lineal (sesión 02).  
**Notas de clase:** `00 Notas/Notas.pdf`, capítulo "Modelos de respuesta discreta y evaluación de clasificadores".

## Objetivo

Modelar una respuesta de dos categorías con logit, interpretar sus coeficientes y evaluar un clasificador: matriz de
confusión, precisión, recuperación, curva ROC y elección del umbral.

## En clase

| Material | Qué hace | Ejercicios |
|---|---|---|
| `05_1_Ejemplo_Logit_Delitos` | Python. Logit binario con datos de víctimas en carpetas de investigación de la FGJ de la CDMX (robo a transeúnte con y sin violencia). Incluye la comparación de varios umbrales. | Sí (varios) |

## Sobre los datos

- `victimasFGJ_acumulado_2024_09.csv.zip` trae solo las 12 columnas que usa el notebook. El archivo completo está en
  <https://datos.cdmx.gob.mx/dataset/victimas-en-carpetas-de-investigacion-fgj>.
- Son datos de víctimas: trabaja con agregados y no intentes identificar a nadie.
