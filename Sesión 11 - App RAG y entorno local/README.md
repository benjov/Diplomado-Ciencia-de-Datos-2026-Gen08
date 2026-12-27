# Sesión 11 — App RAG y entorno local

**Fecha:** viernes 26 de febrero de 2027. Sesión adicional: no cuenta para la evaluación.  
**Antes conviene haber visto:** RAG (sesión 09).  
**Notas de clase:** `00 Notas/Notas.pdf`, capítulo "Embeddings y recuperación de información".

## Objetivo

Publicar un asistente que responda con base en documentos y pasar de Colab a tu propia computadora. También se reserva tiempo
para dudas de la Tarea 02.

## En clase

| Material | Qué hace | Ejercicios |
|---|---|---|
| `11_1_App_RAG_Streamlit` | La aplicación lista para publicar y su guía (60 minutos). Al terminar tienes un asistente RAG en una dirección pública. | Es una app |
| `11_2_Entorno_Local_VSCode` | Guía para instalar Python, VS Code y Git en Mac y Windows (75 minutos), y `verificar_entorno.py`, que revisa siete condiciones y dice qué falta. | Es una guía |

## Antes de la clase

- Crea una cuenta gratuita en [github.com](https://github.com). La instalación de Git está en `00 Notas/Manual_Git_Mac_Windows_2026.pdf`.
- Ten a la mano tu llave de Groq. La app **se la pide a cada visitante** y no la guarda, así que puedes compartir tu dirección sin
  que nadie gaste tu cuota.
- `11_2` se trabaja **en tu computadora**, no en Colab: ese es justamente el objetivo.

## Por qué la app no usa embeddings

Streamlit Community Cloud da **1 GB de RAM** en su plan gratuito. Estas son las mediciones: TF-IDF, unos 150 MB;
`all-MiniLM-L6-v2`, 597 MB; y el multilingüe `paraphrase-multilingual-MiniLM-L12-v2`, 1,372 MB. Este último **no cabe**, y es el
único que serviría con un corpus en español.

Además, con 18 preguntas de respuesta conocida, TF-IDF **no pierde** contra los embeddings en este corpus: 8 de 8 contra 7 de 8 en
preguntas normales y empate, 6 de 10, en las parafraseadas. La sección 7 del notebook 9.5 explica por qué ocurre con un corpus
pequeño y bien escrito, y cuándo sería al revés.

La lección: **el lugar donde se va a publicar es parte del diseño**, y la técnica más nueva no siempre es la mejor.
