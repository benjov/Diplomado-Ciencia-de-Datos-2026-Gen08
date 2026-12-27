# 04 Modelos de IA Generativa

**Temas:** qué pasa dentro de un modelo de lenguaje, RAG, uso por API y agentes. Las fechas están en el calendario del `README.md` principal.
**Prerrequisito:** `03 Aplicaciones NLP (word embeddings)`, en particular
`06_Using_Embeddings_in_RAG_Inference.ipynb`, que deja el sistema RAG armado hasta el paso de recuperación.
**Notas relacionadas:** `00 Notas/Notas.pdf`, capítulo "Modelos de lenguaje grandes (LLM) y agentes".

## Cómo está organizada la carpeta

El material va de adentro hacia afuera: primero **cómo funciona** un modelo de lenguaje, luego **cómo se
usa** por una API y, por último, **cómo se despliega** algo que otras personas puedan abrir.

```
07 De-Texto-a-Respuesta   ¿qué pasa dentro del modelo?                 en clase
08 Building-a-Chat        el modelo por API + memoria + herramientas   en clase
09 RAG-Completo           el ciclo de RAG cerrado: recuperar y generar en clase
10 App-RAG-Streamlit      lo mismo, desplegado en una URL pública      opcional
11 Entorno-Local-VSCode   salir de Colab: Python, VS Code, Git, llaves opcional
12 Pagina-Personal        tu página en GitHub Pages                    opcional
13 Medir-con-un-LLM       clasificar textos con un libro de códigos    en clase
```

## Objetivo de la unidad

Pasar de *usar* un modelo de lenguaje a *entenderlo*: ver qué ocurre entre el texto que entra y el que sale,
cerrar el ciclo de RAG con generación, controlar el comportamiento del modelo con el prompt de sistema y
reconocer qué cambia, y qué se arriesga, cuando un modelo puede usar herramientas.

## Si no quieres usar servicios de IA ni abrir una cuenta

- El notebook 07 corre en tu computadora: no necesita cuenta ni llave.
- El 08 y el 09 usan una llave gratuita de Groq. Si prefieres no crearla, sigue la demostración en clase. La sección
  7 del notebook 09, que compara recuperadores, no llama al modelo de lenguaje.
- El 13 trae respuestas guardadas: se hace completo sin cuenta ni llave.
- Ninguna tarea exige usar esta carpeta.

## Material opcional: publicar algo tuyo

| Carpeta | Tiempo aproximado | Al terminar tienes |
|---|---|---|
| `10 App-RAG-Streamlit` | 60 min | Un asistente RAG en una URL pública |
| `11 Entorno-Local-VSCode` | 75 min | Python, VS Code y Git instalados y verificados |
| `12 Pagina-Personal-GitHub-Pages` | 70 min | Una página personal, hecha desde el navegador |

La 12 no depende de la 11: se hace por completo en el navegador.

---

## Contenido de la carpeta

| Carpeta | Qué es | Uso |
|---|---|---|
| `07 De-Texto-a-Respuesta/07_De_Texto_a_Respuesta.ipynb` | Abre la caja negra: tokenización, la tabla de embeddings dentro del modelo, las capas de atención causal, los logits, la temperatura y el bucle autorregresivo escrito a mano. Todo local, sin llave de API. | En clase |
| `08 Building-a-Chat/Agente_Basico.ipynb` | Agente conversacional con LangChain + `openai/gpt-oss-120b` (Groq): modelo, roles y memoria como lista de mensajes. Incluye cómo ver la **cadena de pensamiento** del modelo, que viaja aparte de la respuesta. | En clase |
| `08 Building-a-Chat/Agente_Intermedio.ipynb` | El mismo agente con dos herramientas (búsqueda web y calculadora segura sin `eval()`). El modelo decide cuándo usarlas, y la traza completa **pensar → actuar → observar** (patrón ReAct) se imprime paso a paso. | En clase |
| `09 RAG-Completo/09_RAG_Completo.ipynb` | Cierra el ciclo de RAG: generación con Groq, el prompt de sistema medido con un experimento, la cadena de pensamiento del modelo (y su costo en tokens), y la elección del recuperador con datos. | En clase |
| `10 App-RAG-Streamlit/` | La aplicación desplegable: `streamlit_app.py`, `rag_core.py`, `corpus_diplomado.py` y la guía de despliegue. | Opcional |
| `11 Entorno-Local-VSCode/` | Guía de instalación (Mac y Windows) y `verificar_entorno.py`, que revisa siete condiciones y dice qué falta. | Opcional |
| `12 Pagina-Personal-GitHub-Pages/` | Guía de publicación **desde el navegador** (sin VS Code ni Git) y una plantilla HTML de una sola página, responsiva, sin dependencias y con marcadores `CAMBIA ESTO` en cada punto editable. | Opcional |
| `13 Medir-con-un-LLM/13_Medir_con_un_LLM.ipynb` | El LLM como instrumento de medición: un libro de códigos como instrucción, salida con formato fijo, comparación con etiquetas existentes y con Naive Bayes, y variación al repetir. Sirve de modelo para la Ruta B de la Tarea 02. | En clase |

> **Sobre la numeración.** Los números continúan la secuencia de todo `02 Temas selectos`
> (01 árboles, 02–03 redes neuronales, 04–06 *embeddings*), de modo que el número de la carpeta y
> el del notebook que contiene siempre coinciden.

---

## Preparación previa (importante)

### Llaves de Groq: cada quien la suya

Cada estudiante crea su **cuenta gratuita** en [console.groq.com](https://console.groq.com/keys).
No conviene compartir una sola llave del grupo: el límite gratuito por minuto se satura con veinte
personas trabajando a la vez, y además la app desplegada necesita que cada quien use la suya.

La aplicación **pide la llave al visitante en la barra lateral** y no la guarda en ningún lado. Por
eso el estudiante puede compartir la URL de su app sin que nadie consuma su cuota.

**Pídeles que creen la cuenta y generen la llave antes de la clase.** Es el trámite que más
tiempo consume si se hace en clase.

> **Los nombres de modelo caducan.** Groq retiró `llama-3.3-70b-versatile` de la capa gratuita el
> **16 de agosto de 2026**; el material está actualizado a `openai/gpt-oss-120b` (y
> `openai/gpt-oss-20b` como opción rápida). Cuando vuelva a pasar, el síntoma es un
> `404 ... model_not_found`: el notebook 09 trae una celda que le pregunta a la llave qué modelos
> puede usar hoy, y `rag_core.modelos_disponibles()` hace lo mismo desde la app. Conviene
> **verificarlo el día anterior a la clase**.

El notebook 07 es la excepción: **no necesita llave ni cuenta**, porque el modelo corre localmente.

### Descarga del modelo del notebook 07

Son ~500 MB desde Hugging Face (`datificate/gpt2-small-spanish`), una sola vez. Conviene arrancar
la sección 0 del notebook apenas empiece el bloque, para que baje mientras se explica el mapa.
Si ese repositorio no responde, el notebook cae automáticamente a `gpt2` y avisa que los números
del texto ya no van a coincidir. En Colab la descarga se repite en cada sesión, porque la caché no
se conserva.

### Cuenta de GitHub

Solo para el material opcional (para desplegar en Streamlit y para publicar la página).
Si alguien no la tiene, conviene crearla antes. La instalación de Git está documentada en
`00 Notas/Manual_Git_Mac_Windows_2026.pdf`.

### Dónde corre cada cosa

| Material | Dónde |
|---|---|
| Notebook `07_De_Texto_a_Respuesta.ipynb` | Google Colab o local (instala solo lo que falte; sin GPU) |
| Notebook `09_RAG_Completo.ipynb` | Google Colab (instala solo lo que falte) |
| Notebook `13_Medir_con_un_LLM.ipynb` | Local, o Colab si subes también `muestra_200.csv` y `respuestas_guardadas.csv` |
| App de Streamlit | Se despliega en Streamlit Community Cloud desde el repositorio del estudiante |
| `11 Entorno-Local-VSCode` | **En su computadora**, no en Colab: ése es justamente el objetivo |

---

## Nota de arquitectura: por qué la app no usa embeddings

Streamlit Community Cloud da **1 GB de RAM** en su plan gratuito. Medimos el consumo de las
opciones: TF-IDF ~150 MB, `all-MiniLM-L6-v2` 597 MB, y el modelo multilingüe
`paraphrase-multilingual-MiniLM-L12-v2` 1,372 MB — que **no cabe**, y es el único que funcionaría
con un corpus en español.

Al medir la calidad de recuperación con 18 preguntas de respuesta conocida resultó, además, que
TF-IDF **no pierde** contra los embeddings en este corpus (8/8 contra 7/8 en preguntas normales,
empate 6/10 en parafraseadas). La sección 7 del notebook 09 desarrolla ese hallazgo y explica por
qué ocurre con un corpus chico y bien escrito, y en qué condiciones se invertiría.

Es una de las lecciones que más se aprovechan de este material: **el lugar donde se va a
desplegar es parte del diseño**, y la técnica más nueva no es automáticamente la mejor para el
problema que se tiene enfrente.
