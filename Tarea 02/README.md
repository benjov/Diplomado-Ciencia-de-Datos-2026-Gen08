# Tarea 02: medir con texto. Noticias sobre violencia contra las mujeres

**Entrega: domingo 7 de marzo de 2027** · En equipo · 50% de la calificación del módulo

## Objetivo

Construir una medición a partir de texto y demostrar qué tan confiable es. Vas a definir una variable,
etiquetar noticias a mano, entrenar un clasificador y compararlo con otro método.

## Datos

`ViolenceAgainstWomen.json.zip`, en esta carpeta. Fuente: <https://zenodo.org/records/6958808>.

- `Lector de datos.ipynb`: cómo leer el archivo.
- `Plantilla_Etiquetado.ipynb`: cómo elegir las noticias al azar, calcular el acuerdo y separar los datos.
  Usarla es opcional. Puedes trabajar en R, Python o ambos.

## Cuidado con los datos y con las personas

- Las noticias son públicas, pero nombran a víctimas y familiares. **No reproduzcas nombres** en el reporte.
- Si vas a enviar textos a un servicio externo, **quita antes los nombres**, o usa un modelo que corra en
  tu computadora.
- El tema puede ser difícil. Si alguien prefiere trabajar con otro corpus, puede pedirlo sin dar
  explicaciones, **a más tardar el viernes 19 de febrero**. Debe tener al menos 500 textos públicos en
  español, y se califica con la misma rúbrica.

## Uso de IA

Está permitido y es voluntario. **La tarea completa se puede hacer sin IA y con la calificación máxima.** Lee
las reglas en `Uso de IA en el curso.md`.

---

## Parte común

### 1. Explora y limpia el corpus

- Muestra ejemplos de títulos y cuerpos de noticia.
- Identifica textos vacíos, duplicados, problemas de codificación y campos incompletos.
- Reporta número de documentos, longitud de los textos y términos frecuentes.
- Explica cada paso de limpieza: qué hace y por qué ayuda a tu pregunta.

### 2. Escribe un libro de códigos (una página)

Elige una variable que se pueda leer en las noticias. Ejemplos: si la nota menciona una acción de las
autoridades, qué tipo de violencia describe o si incluye la voz de la víctima o su familia. Define
categorías, reglas para decidir y casos límite.

Antes de decidir, revisen unas 20 noticias: la categoría menos frecuente debería aparecer **al menos en una de
cada cinco**. Si es más rara, no habrá suficientes ejemplos para aprender ni para evaluar.

### 3. Etiqueten a mano 150 noticias

- Elíjanlas **al azar**, con una semilla fija.
- Al menos **50** las etiquetan dos personas por separado, sin consultarse.
- Reporten la κ de Cohen de esas 50 y discutan los desacuerdos: ¿faltaba una regla o la noticia era ambigua?
- Decidan una sola etiqueta final para cada noticia.

### 4. Separen los datos

100 noticias para entrenamiento y 50 para prueba, de forma **estratificada**. El conjunto de prueba no se toca
hasta el final: ni para ajustar el modelo, ni para corregir el libro de códigos, ni para mejorar una
instrucción.

### 5. Entrenen un clasificador del curso

Naive Bayes o regresión logística. Compárenlo con la regla más simple: decir siempre la categoría más frecuente.

## Comparación: elijan una ruta

Las dos valen lo mismo y se califican con los mismos criterios.

| Ruta A, sin LLM | Ruta B, con LLM |
|---|---|
| Comparar su clasificador con **otro método del curso**: el otro clasificador, un bosque aleatorio, reglas con expresiones regulares o una variante con n-gramas | Comparar su clasificador con un **modelo de lenguaje** que recibe el mismo libro de códigos como instrucción |
| Reportar qué cambió entre los métodos y por qué | Reportar modelo, versión, fecha, instrucción exacta y cuánto varían las respuestas al repetir |
| Los ajustes se hacen solo con entrenamiento | La instrucción se ajusta solo con entrenamiento |

Para la Ruta B hay un ejemplo completo en
`02 Temas selectos/04 Modelos de IA Generativa/13 Medir-con-un-LLM`, con otras noticias.

## Cierre común

- Matriz de confusión, precisión y recuperación por categoría, en el conjunto de **prueba**.
- Lectura de **al menos diez errores** (si hay menos, todos): ¿por qué se equivocó cada método?
- Una recomendación: ¿qué método usarían en todo el corpus y con qué reservas?

> **La calificación no depende de qué tan altas sean las métricas**, sino de cómo se obtuvieron y se
> interpretaron. Con 100 textos de entrenamiento es normal que los resultados sean modestos. Con 50 de prueba,
> además, son inciertos: una diferencia de dos o tres aciertos no demuestra que un método sea mejor. Concluir
> que el método simple basta es una respuesta tan buena como la contraria.

---

## Qué se entrega

1. **Reporte** en PDF o notebook: pregunta, datos, libro de códigos, métodos, resultados, errores y
   recomendación.
2. **Código** que corra de principio a fin.
3. **Archivo con las 150 etiquetas**: identificador de la noticia, etiqueta de cada persona y etiqueta final.
   Sin nombres de víctimas.
4. **Declaración de uso de IA y bitácora de verificación**, con las plantillas de `Uso de IA en el curso.md`. Las
   entregan todos los equipos, usen IA o no.

Las gráficas llevan título, ejes con etiquetas claras y el tipo adecuado para lo que muestran. Si comparan
métodos, háganlo en una sola gráfica o tabla.

## Rúbrica

| Criterio | Qué se revisa | Puntos |
|---|---|---:|
| Carga y exploración | Describe el corpus y detecta sus problemas | 10 |
| Limpieza y preprocesamiento | Pasos coherentes con la pregunta y justificados | 10 |
| Libro de códigos, etiquetado y acuerdo | Definiciones claras, muestra al azar, κ y discusión de desacuerdos | 20 |
| Clasificador y comparación (Ruta A o B) | Métodos bien aplicados, partición respetada, comparación justa | 25 |
| Evaluación e interpretación de errores | Métricas por categoría, lectura de errores y recomendación con reservas | 15 |
| Visualizaciones y tablas | Pertinentes y legibles | 5 |
| Código reproducible | Corre completo y se entiende | 5 |
| Bitácora de verificación | Comprobaciones concretas y qué cambió gracias a ellas | 10 |
| **Total** | | **100** |

Ningún criterio da ni quita puntos por usar IA.

## Envío

Un integrante envía todo a **benjov@ciencias.unam.mx** con el nombre de las personas del equipo.
