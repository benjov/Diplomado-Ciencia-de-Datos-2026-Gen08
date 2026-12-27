# Sesión 10 — LLM como instrumento y agentes

**Fecha:** sábado 20 de febrero de 2027. Incluye avances de la Tarea 02.  
**Antes conviene haber visto:** qué pasa dentro de un modelo de lenguaje (sesión 09) y Naive Bayes con texto (sesión 07).  
**Notas de clase:** `00 Notas/Notas.pdf`, capítulo "Modelos de lenguaje grandes (LLM) y agentes".

## Objetivo

Validar a un modelo de lenguaje como instrumento de medición, y entender qué cambia, y qué se arriesga, cuando un modelo puede
usar herramientas.

## En clase

| Material | Qué hace | Ejercicios |
|---|---|---|
| `10_1_Medir_con_un_LLM` | Python. Un libro de códigos como instrucción, salida con formato fijo, comparación con etiquetas existentes y con Naive Bayes, y variación al repetir. **Trae respuestas guardadas: no pide llave.** Es el ejemplo para la Ruta B de la Tarea 02. | Sí (varios) |
| `10_2_Agentes/10_2_Agente_Basico.ipynb` | Python. Agente conversacional con LangChain y `openai/gpt-oss-120b` (Groq): modelo, roles y memoria como lista de mensajes. Muestra la cadena de pensamiento del modelo, que viaja aparte de la respuesta. | — |
| `10_2_Agentes/10_3_Agente_Intermedio.ipynb` | Python. El mismo agente con dos herramientas: búsqueda web y una calculadora segura, sin `eval()`. El modelo decide cuándo usarlas, y se imprime cada paso: **pensar, actuar, observar** (patrón ReAct). | Sí |

## Si no quieres usar servicios de IA ni abrir una cuenta

`10_1` se hace completo sin cuenta ni llave. En los dos agentes puedes seguir la demostración en clase. Ninguna tarea exige
usarlos.

## Preparación

### Llave de Groq: cada quien la suya

Crea una **cuenta gratuita** y genera tu llave en [console.groq.com](https://console.groq.com/keys) **antes de la clase**: es el
trámite que más tiempo consume. No compartan una sola llave, porque el límite por minuto se satura.

> **Los nombres de modelo caducan.** El material usa `openai/gpt-oss-120b`. Si aparece `404 ... model_not_found`, el notebook 9.5
> trae una celda que le pregunta a tu llave qué modelos puede usar hoy.

### En Google Colab

Para `10_1` sube también `muestra_200.csv` y `respuestas_guardadas.csv`, que están en su carpeta.
