---
title: "Contrato de trabajo y evaluación"
subtitle: "Qué se espera de vos, qué podés esperar de nosotros y cómo se evalúa"
lang: es-AR
---

# Contrato de trabajo y evaluación

Este documento no es un reglamento. Es un acuerdo de trabajo entre vos y el equipo docente del **material complementario de Programación 3**. Dice qué traés vos, qué ponemos nosotros y cómo miramos lo que hacés en las clases de consulta.

Leelo una vez entero y volvé a él cuando tengas una duda sobre qué se espera. Si algo no está claro, esa es una buena razón para preguntar.

## 1. Para qué sirve este acuerdo

Sirve para que nadie tenga que adivinar las reglas del juego. En concreto:

- **Saber qué se espera de vos:** qué vas a poder hacer al terminar cada módulo y qué evidencia lo muestra.
- **Saber qué podés esperar de nosotros:** cómo preparamos la consulta, cómo damos devoluciones y qué hacemos cuando algo se complica.
- **Saber cómo se evalúa:** qué se mira, qué no se mira y dónde se evalúa: en la defensa de tu TP.
- **Saber qué hacer si algo falla:** faltar, atrasarte, quedarte sin compu o no entender.

## 2. Qué se pretende que sepas y puedas hacer

No se trata de memorizar comandos. Se trata de poder resolver situaciones reales de la cursada, con tus palabras y tus manos en el teclado. Esto es lo que se busca en cada módulo:

| Módulo | Al terminar podés... | Cómo lo mostrás |
|---|---|---|
| **Módulo 1: En mi máquina anda** | Crear un entorno virtual, versionar un proyecto desde el primer día y justificar qué se versiona y qué no. | Un repositorio con al menos tres commits legibles y el entorno reconstruido desde cero en la consulta. |
| **Módulo 2: Rompí algo que andaba** | Leer un historial, comparar versiones, recuperar una que andaba y probar una idea en una rama antes de integrarla. | Un repositorio con commits claros, una versión recuperada y una rama fusionada. |
| **Módulo 3: Los dos tocamos el mismo archivo** | Publicar cambios en GitHub, abrir y revisar un pull request y resolver un conflicto conversando con tu pareja. | Un PR propio revisado, uno ajeno revisado y un conflicto resuelto. |
| **Módulo 4: Me pasaron un proyecto y no corre** | Reproducir un proyecto ajeno, diagnosticar el primer error con una hipótesis y proponer una mejora con un PR. | El proyecto del TP corriendo en tu máquina y un PR con descripción y pasos para probarlo. |

La referencia rápida de terminal y Vim acompaña a los cuatro módulos. No tiene consulta propia: se abre cuando aparece un comando que no conocés o cuando Git te deja dentro del editor.

## 3. Cómo trabajamos: acuerdos de convivencia

Estos acuerdos valen para las clases de consulta, para el foro y para los repositorios compartidos. Cada uno tiene un porqué:

- **Respeto, siempre.** Nadie se ríe de lo que otro no sabe, porque todos llegamos sabiendo cosas distintas.
- **Pedir ayuda sin vergüenza.** Levantá la mano o escribí en el foro, porque la consulta existe para eso y preguntar temprano ahorra horas.
- **Las manos en el teclado.** Cada uno escribe lo suyo, porque se aprende haciendo y no mirando cómo otro tipea.
- **El error es material de trabajo.** Leemos el mensaje en voz alta y probamos una hipótesis, porque ahí está la parte que enseña.
- **Ritmo propio.** Cada módulo vale por sí solo, porque no todos llegan con el mismo recorrido ni con la misma compu.
- **Cuidado de los equipos y de los datos.** No borres archivos ajenos ni pruebes comandos destructivos fuera de tu carpeta de prueba, porque el laboratorio es de todos.
- **Privacidad al compartir pantallas y capturas.** Tapá claves, tokens, mails y datos personales antes de proyectar, porque una captura queda dando vueltas.
- **Honestidad: autoría y uso de IA.** Si usás un asistente, anotá qué te propuso, qué aceptaste y cómo lo verificaste, porque la decisión tiene que ser tuya.

## 4. Qué se evalúa y qué no

Las clases de consulta y los ejercicios de los módulos **no tienen nota**: son para practicar y equivocarse sin riesgo.

La evaluación ocurre en un solo lugar: la **defensa del TP** de Programación 3. Ahí mostrás tu repositorio y explicás con tus palabras cómo usaste lo que se trabajó en los módulos (entorno reproducible, historial, ramas, pull requests, conflictos y reproducción en otra máquina). Cómo pesa esa defensa dentro de la nota del TP lo decide la cátedra.

Se usan la misma rúbrica y los mismos criterios que ves en este documento, así que llegás sabiendo qué se mira. Si no pudiste asistir a las consultas, se te evalúa igual con el mismo criterio, apoyándote en los apuntes de cada módulo.

Tampoco se penaliza equivocarse. Un error leído, explicado y corregido vale más que un comando acertado de casualidad. Lo que se mira es el proceso y el razonamiento: qué probaste, qué esperabas y qué aprendiste cuando no salió.

No se evalúa la velocidad ni la memoria. Tampoco se compara tu trabajo con el de tu compañero: la referencia sos vos mismo unas semanas antes.

> **Tip:** estas cuatro cosas cuentan como evidencia, aunque no estén perfectas:
>
> - **El historial de commits:** muestra el proceso a lo largo de las semanas, no una foto del último día.
> - **Los ejercicios:** muestran qué intentaste y cómo lo resolviste, con o sin ayuda.
> - **La bitácora:** muestra tu razonamiento, las hipótesis y lo que descartaste.
> - **El ticket de salida:** muestra qué te quedó claro y qué quedó pendiente para la próxima.

| Evidencia | Qué muestra |
|---|---|
| Historial de commits | Frecuencia, autoría, mensajes que se entienden y decisiones de ramas. |
| Ejercicios | Qué subproblemas resolviste y qué estrategia usaste. |
| Bitácora | Qué probaste, qué falló y por qué elegiste una solución. |
| Ticket de salida | Una cosa aprendida y una cosa confusa, para ajustar la próxima consulta. |

El recorrido de una evidencia hasta la devolución es siempre el mismo:

```mermaid
flowchart LR
  A[Historial, ejercicios, bitácora] --> B[Lectura del proceso]
  C[Ticket de salida] --> B
  B --> D[Devolución concreta]
  D --> E[Un paso siguiente]
  E --> A
```

## 5. Cómo se evalúa

La rúbrica tiene tres niveles y se conoce desde la primera consulta. En las consultas no genera nota: sirve para que te ubiques y para que la devolución sea concreta. En la defensa del TP, la cátedra la usa para evaluar.

| Criterio | En proceso | Logrado | Autónomo |
|---|---|---|---|
| Entornos y dependencias | Instalás siguiendo una receta. | Reproducís un proyecto ajeno con su entorno. | Diagnosticás fallas y dejás el proyecto reproducible para otros. |
| Git individual | Hacés commits sueltos. | Mantenés un historial legible y recuperás versiones. | Usás ramas para organizarte y explicás tus decisiones. |
| Git colaborativo | Publicás y traés cambios con ayuda. | Abrís y revisás PR y resolvés conflictos. | Coordinás al equipo y revisás con comentarios que enseñan. |
| Terminal | Ejecutás comandos con la guía a mano. | Te movés y ejecutás tus programas sin ayuda. | Resolvés problemas de permisos o rutas y ayudás a otros. |
| Documentación | Anotás qué hiciste. | Anotás qué probaste, qué falló y por qué elegiste. | Justificás tus decisiones ante otros con criterios técnicos. |
| Uso de la IA | Pedís la solución directamente. | Explicás el problema, usás la IA para entender y adaptás. | Verificás, descartás lo que no sirve y registrás por qué. |

Estar "en proceso" no es un déficit: es el punto de partida normal de casi todos. La rúbrica describe un recorrido, no una etiqueta.

La devolución llega así:

- **En la consulta siguiente**, sobre algo concreto: un commit, un mensaje o un PR.
- **En el PR o en el commit**, como comentario, para que practiques recibir revisiones como en el oficio.
- **Un punto fuerte y un paso siguiente**, no una lista de defectos.
- **La bitácora se lee para ajustar la enseñanza**, nunca como un juicio sobre la persona.

## 6. Qué pasa si...

Ninguna de estas situaciones se resuelve sola ni se castiga. Si te pasa algo de la tabla, avisá temprano y buscamos la salida.

| Si te pasa esto | Qué hacemos |
|---|---|
| **Faltaste** | No pasa nada: cada módulo es autosuficiente y el cuadernillo te espera. Escribinos para saber por dónde retomar. |
| **Te atrasaste** | Recortamos el objetivo, no la dignidad: "hoy, si sale un commit entendido, es un éxito". |
| **No tenés compu** | Reservamos una máquina del laboratorio o armamos pareja con rotación de teclado y `Co-authored-by:`. |
| **Usaste IA sin entender** | Sin sermón: preguntamos qué esperabas que hiciera y lo probamos juntos en una carpeta de prueba. |
| **Copiaste de un compañero** | Lo hablamos en privado, buscamos juntos la solución y dejamos registro de la autoría real. |
| **No entendés** | Volvemos al paso anterior, con una pregunta concreta y sin exponerte frente a todos. |
| **Conflicto con tu pareja de trabajo** | Intervenimos con la regla, no con la persona: cambiamos roles o rearmamos la pareja sin escena. |
| **Semana de parcial** | Ningún módulo cae en semana de parcial. Si igual estás cargado, hacemos el núcleo en 60 minutos y el resto queda para después. |
| **Querés ir más rápido** | Te damos los desafíos y los ejercicios graduados; también podés ayudar a otra pareja con las manos en los bolsillos. |
| **El laboratorio borró tu trabajo** | Lo rehacemos en diez minutos con el cuadernillo. Desde el Módulo 3, `git push` después de cada paso evita el problema. |
| **No tenés internet** | Los módulos 1 y 2 funcionan casi enteros sin red. Para el 3 usamos un remoto local y para el 4 el repo viaja por pendrive. |

## 7. Qué podés esperar del equipo docente

- **Llegar antes** y tener la clase preparada, con la compu y el proyector probados.
- **No tomar tu teclado**: te acompañamos con preguntas y dejamos que vos escribas.
- **Responder en el foro o por mail** dentro de lo razonable, y avisar si la respuesta va a tardar.
- **Dar devoluciones concretas** sobre tu trabajo, con la rúbrica a la vista.
- **No exponerte** con una pregunta frente a todos si notamos que estás trabado.
- **Cuidar tus datos**: no pedimos claves ni las mostramos, y avisamos antes de compartir una captura.
- **Reconocer cuando no sabemos** algo: lo anotamos, lo investigamos y lo contamos en la consulta siguiente.
- **Mantener el material actualizado y público**, con el historial de cambios a la vista.

## 8. Cómo mejorar este material

Este material es abierto: **cualquiera puede proponer cambios** para adecuarlo a más casos (otro sistema operativo, otro editor, otro grupo), sin pedir permiso. Se corrige con lo que pasa en las consultas. Hay tres formas de aportar, y las tres se agradecen:

- **Issues:** si un comando no funciona, un paso no se entiende o falta una situación, abrí un issue en [el repositorio](https://github.com/SalvaMrS/prog3-material-complementario/issues) con el módulo, lo que esperabas y lo que pasó.
- **Pull requests:** si querés corregir una frase, un ejemplo o una salida, mandá un PR chico y contá qué probaste. Se revisa como cualquier otro cambio.
- **Banco de dudas:** si tu duda no estaba, avisanos. La registramos con fecha, mensaje textual, causa y resolución, y queda disponible para la próxima persona.

Cada cambio del material queda en el historial del repositorio. Si una duda se repite en varias consultas, es una señal de que hay que mejorar el cuadernillo, no de que vos preguntaste mal.

## 9. Mi acuerdo

Leí este documento y lo tomo como punto de partida. Sé qué se espera de mí, qué puedo esperar del equipo docente y cómo se mira mi trabajo.

**Nombre y apellido:** \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Fecha:** \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

☐ Lo leí y lo entendí.

☐ Tengo dudas para hablar en la consulta.

Si marcaste la segunda casilla, no hace falta esperar: escribí la duda en la bitácora o traela a la próxima clase de consulta.
