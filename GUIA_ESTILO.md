# Guía de estilo del material

## Enfoque (decisión del autor, 2026-12-02)

Esto **no es un taller aparte**: es **material complementario de Programación 3** que se trabaja en las **clases de consulta**. Tiene tres partes:
1. **Material para el alumno**: módulos autosuficientes con ejercicios y soluciones, más un **banco de dudas** para resolver problemas solo antes de consultar.
2. **Cómo dictarlo**: la guía docente, que explica cómo dar cada módulo en una clase de consulta.
3. **Cómo resolver las dudas de cada alumno**: el banco de dudas (alumno) y el capítulo de atención de consultas de la guía docente (docente).

Terminología obligatoria:
- Cada cuadernillo es un **Módulo N** ("Módulo 1: En mi máquina anda"), no "Encuentro N".
- La instancia presencial es la **clase de consulta** (o "la consulta"), no "encuentro" ni "taller".
- El conjunto se llama **material complementario** de Programación 3. No usar "taller".
- Nada dirigido al docente en el material del alumno. No usar "chuleta": "referencia rápida de comandos".


Contexto: material complementario para las clases de consulta de Programación 3, TUIA (FCEIA, UNR). Unos 15 estudiantes de 3.er cuatrimestre que programan en Python. Ya usaron la terminal y vieron Git en el 1.er cuatrimestre, pero no lo usan. No hay servidor: cada estudiante trabaja en su propia computadora (Windows, Linux o macOS) o en una del laboratorio de la facultad.

Secuencia de módulos:
1. Módulo 1: entornos virtuales (venv y uv) y Git desde el día uno (init, add, commit, .gitignore).
2. Módulo 2: Git local (log, diff, restore, ramas, merge, volver atrás).
3. Módulo 3: Git remoto y colaborativo (GitHub, clone, push, pull, pull requests, conflictos).
4. Módulo 4: integración sobre un TP real (reproducir un proyecto ajeno con uv, PR con mejora).
Transversal: la terminal y Vim se enseñan al pasar, cuando aparecen (por ejemplo, git commit sin -m abre Vim).

Reglas de redacción:
- Español rioplatense, tuteo con voseo ("abrí", "probá"). Tono cercano y claro, como un ayudante que explica bien.
- Súper didáctico: cada concepto con una analogía, un ejemplo concreto y qué se ve en pantalla.
- Humor liviano: 1 o 2 chistes o comentarios graciosos por sección, nunca a costa del estudiante.
- Estructura de cada cuadernillo:
  1. Problema de arranque (una situación real de la cursada, ej. "en mi máquina anda").
  2. Qué vas a lograr (3 a 5 objetivos concretos).
  3. Antes de empezar (requisitos e instalación en Windows, Linux y macOS).
  4. Conceptos con diagramas en texto o mermaid.
  5. Paso a paso guiado: cada comando en bloque de código, con la salida esperada y qué significa.
  6. Recuadros "Ojo" (errores frecuentes con el mensaje de error textual y cómo se arregla) y "Tip de terminal" / "Tip de Vim" cuando corresponda.
  7. Ejercicios graduados: básicos, intermedios y un desafío, con criterio de "terminaste cuando...". Sin soluciones completas; poné pistas.
  8. Referencia rápida de comandos (tabla de una página).
  9. Para seguir aprendiendo: referencias externas reales y verificadas (título y URL).
- Comandos exactos y probados mentalmente; versiones actuales (Python 3.12+, uv actual, git 2.40+, rama main).
- Markdown estándar compatible con pandoc. Recuadros con blockquote: "> **Ojo:** ...".
- Extensión orientativa: 8 a 15 páginas por cuadernillo.
- Usar material de internet como referencia y citarlo al final, pero escribir texto propio (no copiar párrafos).

## Ejercicios intercalados y soluciones

### Fundamento (material de la Diplomatura)

- **Carga cognitiva (Rodríguez, D1, diap. 24):** "segmentación, andamiaje, ejemplos progresivos, pausas reflexivas y actividades que permitan consolidar lo aprendido antes de avanzar". Por eso cada ejercicio se divide en **subproblemas** cortos, uno por idea nueva, y no se presentan muchos elementos nuevos juntos.
- **Espiralidad (D1, diap. 23):** volver sobre el mismo concepto con más profundidad. Los ejercicios de un módulo retoman la **problemática del módulo** y cada uno resuelve una parte de ella.
- **Formulación de consignas (Dezorzi, Gascón, Nardoni y Ponisio, 2021, Módulo 3 de la Diplomatura):** toda consigna explicita cinco dimensiones: **producto**, **contenido o materiales**, **pautas de resolución**, **sentido** y **operación** (el verbo con su significado en la disciplina).
- **Ejemplos progresivos:** primero un ejemplo resuelto (en el paso a paso del módulo), después un ejercicio para completar y al final uno autónomo. El andamiaje se retira de a poco.

### Mapa del módulo

Al principio de cada módulo, después de "Qué vas a lograr", va `### Mapa del módulo`: una tabla que muestra la **problemática central** dividida en **problemas** (uno por sección importante) y qué ejercicio trabaja cada problema.

| Problema | Dónde se ve | Ejercicios |
|---|---|---|
| ... | Sección 5.2 | 1.3, 1.4 |

### Formato de un ejercicio intercalado

Usá exactamente esta estructura, con líneas en blanco entre los bloques, para que respire:

```
> **Ejercicio N.M · Título corto con verbo**
>
> **Situación.** Dos o tres líneas que lo conectan con la problemática del módulo (un TP real).
>
> **Necesitás.** Archivos, carpeta o comandos de partida.
>
> **Hacé esto:**
>
> - **a)** Primer subproblema: una sola acción o decisión.
> - **b)** Segundo subproblema.
> - **c)** Tercer subproblema (como máximo 4 o 5).
>
> **Terminaste cuando** el producto observable: qué tenés que ver en la pantalla o qué archivo tiene que existir.
>
> **Si te trabás:** una pista mínima (no la solución).
```

Reglas:
- Los subproblemas van como lista con viñetas y la letra en negrita (`- **a)** ...`); el formato del Markdown (gfm) no admite listas con letras.
- Cada subproblema tiene **un verbo** (predecí, ejecutá, compará, explicá, corregí) y una sola idea nueva.
- Si hay que predecir, el subproblema de predicción va **antes** del de ejecución, y el que sigue pide comparar.
- Nada de párrafos de más de 3 líneas dentro del ejercicio.
- Se mantiene la numeración `Ejercicio N.M` existente (la guía docente la usa). No se agregan ni se quitan números.

### Formato de una solución

```
### Ejercicio N.M · Título

**Idea.** En una o dos líneas, qué hay que entender.

**Paso a) <lo que pide el subproblema a>**

(bloque ```bash con los comandos)

(bloque ``` con la salida esperada)

*Qué hace este paso:* explicación breve de cada comando o decisión.

**Paso b) ...** (igual)

**Error típico.** Qué suele salir mal y cómo se ve.

**Para pensar.** Una pregunta de transferencia (pausa reflexiva).
```

- Un paso de la solución por cada subproblema del ejercicio, con la misma letra.
- Las salidas son reales: probalas en un directorio temporal bajo /tmp.
- Para los ejercicios graduados del final de cada módulo, el mismo formato, con `### Ejercicios graduados: <nombre>`.

### Aire en el texto

- Párrafos de 2 a 4 líneas. Si un párrafo explica dos cosas, dividilo.
- Antes de un bloque de código, una línea que presente qué se va a ver ("Salida esperada:").
- Listas en lugar de enumeraciones dentro de un párrafo.

## Recuadros de la guía docente

`> **Énfasis:**`, `> **Situación:**`, `> **Inseguridad:**`, `> **Respuesta sugerida:**` (o `> **Decí:**`), `> **Tiempo:**`, `> **Checklist:**`.


## Convenciones de marcado (v2, 2026-12-02)

### Teclas y atajos
- Cada atajo se escribe como código en línea con `+` entre teclas: `Ctrl+C`, `Ctrl+Shift+V`, `Alt+F4`. El PDF dibuja **una tecla por cada parte** del atajo (cada tecla en su propio recuadro).
- Teclas sueltas (`Esc`, `Enter`, `Tab`, `Backspace`, `Supr`, `Espacio`, flechas `↑ ↓ ← →`, `F1` a `F12`) también salen como tecla.
- Para una tecla de letra suelta (por ejemplo `i` en Vim) usá `<kbd>i</kbd>`; para una secuencia, una `<kbd>` por tecla: `<kbd>d</kbd><kbd>d</kbd>`.
- Los comandos de Vim que empiezan con dos puntos (`:wq`, `:q!`, `:w`) se escriben como código en línea normal; el PDF los dibuja como **comando de Vim** (recuadro violeta con monoespaciado), distinto de una tecla.

### Modos de Vim
- Nombres de modo en negrita exacta: **Normal**, **Insertar**, **Comando**, **Visual**. El PDF los dibuja como etiquetas de color (Normal = azul, Insertar = verde, Comando = naranja, Visual = violeta).
- Pantallas de Vim: bloque ```` ```vim normal ````, ```` ```vim insertar ````, ```` ```vim comando ```` o ```` ```vim visual ```` (la palabra después de `vim` define la barra de modo de color al pie de la ventana).

### Recuadros con ítems
- Todo recuadro `> **Tip...**`, `> **Ojo...**`, `> **Pista...**`: si tiene más de una idea, va como **lista con viñetas**, una idea por ítem, con una frase de apertura de una línea. Nada de párrafos largos dentro de un recuadro.

### Diagramas
- Todo diagrama va como ```` ```mermaid ````. **Nunca** se duplica el mismo diagrama en ASCII ni en una segunda versión. Tampoco se repite el mismo diagrama en dos lugares del mismo documento (si hay que volver a mencionarlo, se remite a la sección).
- Elegí el tipo de diagrama según lo que se muestra:
  - Historial de commits y ramas: `gitGraph`.
  - Flujos y árboles de decisión: `flowchart` (TD o LR).
  - Estados (modos de Vim, estados de un archivo en Git): `stateDiagram-v2`.
  - Quién hace qué entre local, remoto y personas (push, pull, PR): `sequenceDiagram`.
  - Zonas o áreas (working directory, staging, repositorio): `flowchart LR` con `subgraph`.

### Ejercicios
- Formato: `> **Ejercicio N.M · Título corto con verbo**`. El PDF muestra arriba una etiqueta mini "EJERCICIO N.M" y debajo el título. No hay línea "Para qué".

### Problemas de arranque
- Cada módulo abre con un problema **distinto**: M1 no corre en otra máquina (falta una librería); M2 rompí algo y quiero volver (23:40, TP); M3 dos personas tocaron el mismo archivo; M4 heredé un proyecto que no trae instrucciones y hay que investigarlo (README ausente, rutas absolutas, versión de Python, datos faltantes). El primer error de M4 **no** es `ModuleNotFoundError`.
