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

- Dentro del texto, después de cada concepto o paso importante, va un ejercicio corto con este formato exacto (el PDF lo convierte en un recuadro verde azulado con un lápiz):
  `> **Ejercicio N.M · Título corto.** Consigna...` (N = número del cuadernillo, M = correlativo).
- Cada ejercicio intercalado dice qué hacer, con qué archivo o comando, y cuándo terminaste ("Terminaste cuando...").
- Al final del cuadernillo va la sección `## Soluciones` con una `### Ejercicio N.M` por cada ejercicio intercalado y también por cada ejercicio de la sección de ejercicios graduados. Cada solución muestra los comandos, la salida esperada y el porqué, y menciona los errores típicos.
- Antes de escribir una solución con comandos, probala en un directorio temporal (`/tmp/...`) con git y uv reales.

## Recuadros de la guía docente

`> **Énfasis:**`, `> **Situación:**`, `> **Inseguridad:**`, `> **Respuesta sugerida:**` (o `> **Decí:**`), `> **Tiempo:**`, `> **Checklist:**`.
