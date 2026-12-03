# Registro de cambios

Todos los cambios del material quedan registrados acá y en el historial de commits.
Formato: fecha, qué cambió y por qué.

## 2026-12-03: coherencia entre contrato y defensa del TP

- El contrato y la guía docente ya no dicen que "no hay nota" en general: las consultas y los ejercicios no tienen nota, y la evaluación es la defensa del TP, con la misma rúbrica; la cátedra decide cómo pesa.

## 2026-12-03: el repositorio pasa a llamarse prog3-material-complementario

- Nuevo nombre del repositorio: `prog3-material-complementario`. Se actualizaron los enlaces de los PDF, el README y los documentos.
- Las capturas de GitHub se volvieron a tomar con el nombre nuevo.

## 2026-12-03: repositorio recreado y capturas de GitHub nuevas

- Se recreó el repositorio con el historial limpio: el único colaborador es Salvador Sanchez.
- Las capturas de GitHub de los módulos 3 y 4 se volvieron a tomar sobre el repositorio nuevo, con un pull request de rama neutra.

## 2026-12-03: abierto a aportes de cualquiera

- README, CONTRIBUTING, portada de los PDF y documento de contrato dicen que cualquiera puede proponer cambios para adecuar el apunte a más casos, con issues o con pull requests desde un fork.
- CONTRIBUTING lista qué tipo de cambios sirven.

## 2026-12-02: pulido visual, contrato de evaluación y fichas docentes

- Ejercicios: se quitó la línea "Para qué"; cada ejercicio muestra una etiqueta mini con su número y debajo el título.
- Teclas: cada tecla de un atajo se dibuja en su propio recuadro (`Ctrl` + `C`). Los comandos de Vim con dos puntos tienen un estilo violeta propio, distinto de una tecla.
- Vim: etiquetas de color para los modos (Normal azul, Insertar verde, Comando naranja, Visual violeta) y ventanas de Vim con barra de modo.
- Recuadros de tips, advertencias y pistas con ítems (una idea por viñeta).
- Índices al comienzo de cada PDF: ejercicios, advertencias, tips, tips de terminal, tips de Vim, pistas, analogías y notas.
- Diagramas: gráficos según la necesidad (`gitGraph` para historiales, `sequenceDiagram` para push y pull, `stateDiagram` para modos, `flowchart` para decisiones); se eliminaron los diagramas repetidos.
- Texto con sangría de primera línea.
- Módulo 4: nuevo problema de arranque (un proyecto heredado sin README, con una ruta absoluta que falla primero) para que no se parezca al del Módulo 1.
- Nuevo documento para alumnos: Contrato de trabajo y evaluación (qué se espera, qué se evalúa, rúbrica, qué hacemos si pasa algo).
- Guía docente: capítulo de contrato y evaluación, y fichas para registrar situaciones nuevas; plantilla de issue "Situación docente nueva".
- Banco de dudas: sección para sumar entradas propias.

## 2026-12-02: documentos para el aval y para contribuir

- `CONTRIBUTING.md` y plantillas de issue (duda nueva, error en el material) y de pull request, para que la cátedra y los ayudantes propongan cambios.
- `docs/`: mail de pedido de reunión, guion de presentación de 5 diapositivas y modelo de acta, con marcadores [COMPLETAR] para nombres y fechas.

## 2026-12-02: ejercicios más claros y saltos de página

- Cada módulo empieza con un **mapa del módulo**: la problemática central dividida en problemas, con la sección y los ejercicios de cada uno.
- Los ejercicios se dividen en **subproblemas** a), b), c) con una sola idea cada uno, siguiendo lo que plantea la Diplomatura sobre carga cognitiva (segmentación, andamiaje y ejemplos progresivos) y las cinco dimensiones de una consigna.
- Cada ejercicio tiene situación, para qué, qué necesitás, qué hacer, cuándo terminaste y una pista mínima.
- Las soluciones van **paso a paso**, con idea, un paso por subproblema, qué hace cada paso, error típico y una pregunta para pensar. Se probaron con git y uv reales.
- Párrafos más cortos y listas en lugar de enumeraciones.
- Saltos de página: ningún título ni presentación queda suelto al pie. `scripts/revisar_saltos.py` lo comprueba en cada PDF.
- Nuevo recuadro de ejercicio con barra de título.

## 2026-12-02: enfoque de material complementario

- El material deja de presentarse como un taller aparte: es material complementario de Programación 3 para las clases de consulta.
- Cada cuadernillo pasa a ser un "Módulo N" (antes "Encuentro N").
- Nuevo **Banco de dudas** para el alumno: errores frecuentes por mensaje textual, por qué pasan, cómo se resuelven y qué traer a la consulta.
- Guía docente: nuevo capítulo de atención de consultas (protocolo, escalera de ayuda, preguntas diagnósticas, consultas simultáneas y asincrónicas, registro de dudas).

## 2026-12-02: ejercicios, soluciones y guía docente

- Ejercicios intercalados en todos los cuadernillos (formato "Ejercicio N.M"), con la sección Soluciones al final. Las soluciones con comandos se probaron con git y uv reales.
- Soluciones también para los ejercicios graduados que ya existían.
- Nueva guía docente (05): plan minuto a minuto de cada encuentro, guion de live coding, manual de situaciones, inseguridades de los estudiantes con respuestas sugeridas, evaluación formativa, uso de IA y registro docente.
- El contenido dirigido al docente (herramientas para mostrar teclas y notas de enseñanza) se movió de los apuntes de alumnos a la guía docente.
- "Chuleta" pasa a llamarse "Referencia rápida de comandos".
- Cada sección empieza en una página nueva.

## 2026-12-02: capturas reales

- Capturas reales de terminal (git, uv, Vim con un commit y con un conflicto) generadas con `scripts/capturas_terminal.py`: corre los comandos de verdad dentro de tmux y guarda la pantalla.
- Capturas reales de GitHub (portada del repo, commits y un pull request) con `scripts/capturas_github.py`.
- Cada captura lleva un epígrafe que explica qué mirar.

## 2026-12-02: primera versión pública

- Cinco cuadernillos: terminal y Vim de supervivencia (transversal) y encuentros 1 a 4.
- Secuencia nueva del taller: el encuentro 1 trabaja entornos virtuales (`venv` y `uv`) y Git juntos desde el primer día.
- La terminal y Vim se enseñan cuando aparecen en la práctica, sin encuentro propio.
- No se usa servidor: cada estudiante trabaja en su computadora o en una del laboratorio.
- PDF generados con LaTeX (pandoc y tectonic), con diagramas Mermaid y ventanas tipo terminal.
