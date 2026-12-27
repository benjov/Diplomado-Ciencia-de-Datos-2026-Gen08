# Sesión 09 — Embeddings, RAG y LLM

**Fecha:** viernes 19 de febrero de 2027  
**Antes conviene haber visto:** PCA, K-means y silueta (sesiones 03 y 04); clasificación de texto (sesión 07); redes neuronales (sesión 08).  
**Notas de clase:** `00 Notas/Notas.pdf`, capítulo "Embeddings y recuperación de información" y el inicio de "Modelos de lenguaje grandes (LLM) y agentes".

## Objetivo

Representar texto como vectores, medir qué tan parecidos son, construir un sistema que recupere información y ver qué ocurre
dentro de un modelo de lenguaje entre el texto que entra y el que sale.

## En clase

Los notebooks son secuenciales: cada uno usa ideas del anterior.

| Material | Qué hace | Ejercicios |
|---|---|---|
| `09_1_Intro_to_Embeddings` | 70 min. Qué es un *embedding* (visto primero dentro de una red neuronal), bolsa de palabras contra vectores densos, cuatro métricas de distancia, PCA y K-means sobre texto, y la limitación del idioma. | Sí ("Para pensar") y "Tu turno" |
| `09_2_Token_vs_Sentence_Embeddings` | 60 min. Tokenización en subpalabras, *embeddings* contextuales de BERT, *mean pooling* y comparación de BERT y SBERT contra juicios humanos (STS-Benchmark). | Sí ("Para pensar") |
| `09_3_Embeddings_en_RAG` | 50 min. Índice vectorial y búsqueda sobre un corpus del propio curso, recuperación asimétrica (DPR), qué falla cuando la respuesta no está en el corpus, y armado de la instrucción de RAG. | Sí ("Para pensar") |
| `09_4_De_Texto_a_Respuesta` | Abre la caja negra de un modelo de lenguaje pequeño: tokens, tabla de *embeddings*, capas de atención, *logits*, temperatura y el ciclo que escribe palabra por palabra. Corre en tu computadora, sin llave. | Sí ("Para pensar") |
| `09_5_RAG_Completo` | Cierra el ciclo de RAG con generación (Groq): la instrucción de sistema medida con un experimento, la cadena de pensamiento y su costo, y la elección del recuperador con datos. | Sí ("Para pensar") |

En clase no caben completos: el plan de abajo dice qué secciones ver y cuáles dejar para casa.

## Plan sugerido para una sesión de 4 horas

El objetivo es llegar a RAG y a lo que pasa dentro de un modelo de lenguaje; lo demás se puede dejar como trabajo en casa.

| Tiempo | Bloque | Contenido |
|---|---|---|
| 0:00 – 0:15 | Encuadre | De la bolsa de palabras al significado como vector. |
| 0:15 – 1:05 | Notebook 9.1 | Secciones 1 a 5. "Tu turno" queda para casa. |
| 1:05 – 1:40 | Notebook 9.2 | La comparación de BERT y SBERT contra el juicio humano. El experimento con `[CLS]` queda para casa. |
| 1:40 – 1:55 | **Receso** | Buen momento para que termine la descarga de los modelos. |
| 1:55 – 2:35 | Notebook 9.3 | Con `EJECUTAR_DPR = False`. |
| 2:35 – 3:20 | Notebook 9.4 | De texto a respuesta: qué le pasa a ese *prompt* dentro del modelo. |
| 3:20 – 3:50 | Notebook 9.5 | Demostración del ciclo completo de RAG. |
| 3:50 – 4:00 | Cierre | Preguntas y qué instalar o crear para la siguiente sesión. |

**Si hay que recortar:** el notebook 9.3 es el que menos se puede sacrificar, porque es el puente hacia los
modelos de lenguaje.

## Uso en Google Colab

**Los notebooks funcionan en Colab sin modificarlos.** La primera celda de código de cada uno
detecta lo que falta y lo instala sola (en Colab, típicamente `sentence-transformers`, que no viene
preinstalado; `transformers`, `torch`, `scikit-learn`, `seaborn`, `scipy` y `pandas` sí vienen).

Consideraciones prácticas:

| Punto | Qué esperar en Colab |
|---|---|
| Instalación | La celda de dependencias tarda ~1 minuto la primera vez. No hace falta reiniciar el entorno de ejecución. |
| Descarga de modelos | Se bajan de Hugging Face en cada sesión nueva de Colab, porque la caché **no** se conserva al cerrar. Son ~510 MB (o ~1.4 GB si se corre DPR). En la red de Colab tarda poco, pero hay que contarlo cada vez. |
| GPU | No hace falta. Todo corre en CPU en tiempos razonables; el notebook 9.2 es el más pesado (~10 s de cómputo con BERT). |
| Datos del notebook 9.2 | Si abres el notebook **suelto**, sin el resto de la carpeta, no encontrará `stsbenchmark_muestra.csv` y bajará automáticamente el conjunto completo con `datasets` (probado). No se rompe nada. |
| Notebook 9.3, sección DPR | Los ~846 MB se bajan rápido en Colab, pero siguen tardando unos minutos. `EJECUTAR_DPR = False` la salta. |
| `USE_TF` | En Colab TensorFlow funciona bien, así que la línea no cambia nada ahí (solo acelera un poco el import). Se deja porque es indispensable en máquinas locales; ver abajo. |

**La forma recomendada de llevarlo a clase** es subir la carpeta completa a Google Drive y montarla,
para tener los datos al lado del notebook:

```python
from google.colab import drive
drive.mount('/content/drive')
%cd "/content/drive/MyDrive/<ruta a la carpeta>/09_2_Token_vs_Sentence_Embeddings"
```

## Preparación previa (importante)

### Llave de Groq, solo para el notebook 9.5

Crea una **cuenta gratuita** y genera tu llave en [console.groq.com](https://console.groq.com/keys) **antes de la clase**: es el
trámite que más tiempo consume. No compartan una sola llave, porque el límite por minuto se satura.

> **Los nombres de modelo caducan.** El material usa `openai/gpt-oss-120b`. Si aparece `404 ... model_not_found`, el notebook 9.5
> trae una celda que le pregunta a tu llave qué modelos puede usar hoy.

Si prefieres no crear una cuenta, sigue la demostración en clase. La sección 7 de ese notebook, que compara recuperadores, no
llama al modelo de lenguaje, y el notebook 9.4 tampoco pide llave.

### Paquetes (solo para uso local; en Colab lo hace el notebook solo)

```bash
pip install sentence-transformers transformers torch scikit-learn pandas seaborn matplotlib scipy
pip install datasets     # opcional: el notebook 9.2 trae una copia local de los datos
```

### Descarga previa de los modelos

Los modelos se bajan de Hugging Face la primera vez que se usan y quedan en caché. **Conviene
correr esto antes de la sesión, no durante**: veinte personas descargando al mismo tiempo en la red
del aula es la forma más común de perder media hora de clase.

```python
import os
os.environ["USE_TF"] = "0"
from sentence_transformers import SentenceTransformer
from transformers import (BertModel, BertTokenizer, AutoTokenizer,
                          DPRContextEncoder, DPRQuestionEncoder)

SentenceTransformer("sentence-transformers/all-MiniLM-L6-v2")          #  ~87 MB  (notebooks 9.1, 9.2, 9.3)
BertTokenizer.from_pretrained("bert-base-uncased")                      # ~420 MB  (notebook 9.2)
BertModel.from_pretrained("bert-base-uncased")
AutoTokenizer.from_pretrained("facebook/dpr-ctx_encoder-multiset-base") # ~846 MB los dos (notebook 9.3, opcional)
DPRContextEncoder.from_pretrained("facebook/dpr-ctx_encoder-multiset-base")
AutoTokenizer.from_pretrained("facebook/dpr-question_encoder-multiset-base")
DPRQuestionEncoder.from_pretrained("facebook/dpr-question_encoder-multiset-base")
```

Total aproximado: **1.4 GB**. Sin los modelos DPR (sección 3.1 del notebook 9.3, que puede saltarse
con `EJECUTAR_DPR = False`), son ~510 MB.

### Descarga del modelo del notebook 9.4

Son unos 500 MB desde Hugging Face (`datificate/gpt2-small-spanish`), una sola vez. Si ese repositorio no responde, el notebook usa
`gpt2` y avisa que los números del texto ya no van a coincidir. En Colab la descarga se repite en cada sesión.

### Advertencia técnica: `USE_TF`

Los tres primeros notebooks empiezan con:

```python
import os
os.environ["USE_TF"] = "0"
```

**antes** de importar `transformers` o `sentence_transformers`. Estas librerías buscan TensorFlow
al importarse, y en equipos con procesadores sin instrucciones AVX o con instalaciones incompletas
de TensorFlow, esa búsqueda **tumba el kernel de Jupyter sin mensaje de error legible**. Se
verificó que ocurre en el entorno de este repositorio. La línea es inofensiva donde el problema no
existe, así que se dejó en los tres notebooks. Si un estudiante reporta que "el kernel se muere en
la primera celda", ésta es la causa más probable.

### Datos incluidos

`09_2_Token_vs_Sentence_Embeddings/stsbenchmark_muestra.csv` (16 KB) — 200 pares del conjunto de prueba de
STS-Benchmark con su calificación humana de similitud (0 a 5). El notebook 9.2 intenta primero
descargar el conjunto completo con `datasets` y **usa esta copia local automáticamente** si la
descarga falla o si el paquete no está instalado.

## Nota sobre el idioma de los modelos

Los ejemplos están en inglés a propósito: `all-MiniLM-L6-v2` y `bert-base-uncased` fueron
entrenados solo con texto en inglés. Esto no es un descuido sino **material de la clase**: el
notebook 9.1 (sección 5) mide el fracaso del modelo en español, y el notebook 9.2 (sección 1) muestra
la causa en el tokenizador. Para un proyecto real con datos en español hay que cambiar a un modelo
multilingüe (`paraphrase-multilingual-MiniLM-L12-v2` y compañía, ~470 MB); el resto del código no
cambia. Los notebooks señalan en qué línea exacta se hace ese cambio.
