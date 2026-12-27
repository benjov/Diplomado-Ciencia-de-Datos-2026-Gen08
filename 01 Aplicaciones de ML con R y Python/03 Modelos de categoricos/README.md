# 03 Modelos de categóricos

**Temas:** logit y evaluación de clasificadores; logit ordinal. Las fechas están en el calendario del `README.md` principal.
**Prerrequisito:** regresión lineal.
**Notas relacionadas:** `00 Notas/Notas.pdf`, capítulo "Modelos de respuesta discreta y evaluación de clasificadores"
(incluye la derivación de la matriz de información esperada para logit/probit).

## Objetivo de la unidad

Modelar variables de respuesta categórica (binaria y ordinal) con Logit, interpretar
coeficientes vía efectos marginales, y ver una aplicación interactiva del modelo estimado.

## Contenido: logit binario

| Carpeta | Qué hace | Tiene ejercicios/reflexión |
|---|---|---|
| `09_Ejemplo_Logit_Delitos` | Logit binario sobre datos de víctimas en carpetas de investigación de la FGJ CDMX (robo a transeúnte con/sin violencia). Incluye la comparación de varios umbrales. | Sí (varios) |

## Contenido: logit ordinal y app

| Carpeta | Qué hace | Tiene ejercicios/reflexión |
|---|---|---|
| `10_Ejemplo_Logit_Ordenado/10_Estimacion_Logit_2024.01.31.Rmd` | Logit binario en R sobre datos SEL, como paso previo al ordinal. Muestra cómo corregir las probabilidades de un modelo entrenado con una muestra balanceada. | Sí |
| `10_Ejemplo_Logit_Ordenado/10_Estimacion_OrdinalLogit_2024.01.31.Rmd` | Logit ordinal en R sobre los mismos datos SEL. | Sí |
| `11_App/App_AB` | App Shiny (`SimulApp.rmd`) que simula predicciones usando los modelos `.rds` entrenados en `10_Ejemplo_Logit_Ordenado`. | N/A (es una app) |

**Si el tiempo es limitado**, en clase basta el `.Rmd` ordinal; el binario en R queda para casa, porque el tema ya se
vio con `09_Ejemplo_Logit_Delitos`.

## Notas técnicas

- **Primero se separa y después se balancea.** En los dos `.Rmd` solo se balancea entrenamiento, y el conjunto de
  prueba conserva las proporciones reales.
- Al ejecutar los `.Rmd` se vuelven a guardar los modelos `.rds`. La app usa sus propias copias: si cambias un
  modelo, cópialo a `11_App/App_AB`.
- `victimasFGJ_acumulado_2024_09.csv.zip` trae solo las 12 columnas que usa el notebook. El archivo completo está en
  <https://datos.cdmx.gob.mx/dataset/victimas-en-carpetas-de-investigacion-fgj>.
- Son datos de víctimas: trabaja con agregados y no intentes identificar a nadie.
