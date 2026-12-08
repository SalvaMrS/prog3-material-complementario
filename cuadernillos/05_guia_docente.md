---
title: "Guía docente"
subtitle: "Cómo dictar el material complementario y atender las dudas de cada alumno"
---

# Guía docente

Este es el apunte para dictar el **material complementario de Programación 3** en las **clases de consulta**. No es una materia aparte ni un curso paralelo: son cuatro módulos de herramientas (entornos, Git local, Git remoto y un proyecto reproducible) que se trabajan en el horario de consulta, pegados a los TP de la materia. Qué enseñar ya está en los módulos y en el banco de dudas; esta guía cuenta **cómo** hacerlo y sirve para dos cosas:

1. **Dictar cada módulo en una clase de consulta**: qué tipear, qué decir en voz alta, dónde conviene equivocarse a propósito y qué hacer cuando la compu del laboratorio se reinicia y se lleva todo.
2. **Resolver la duda de cada alumno**: cómo atender una consulta individual sin quitarle el teclado, cómo diagnosticar con preguntas, cómo manejar diez manos levantadas a la vez y qué contestarle a alguien que te dice bajito "yo no soy de sistemas".

Está escrita para quien atiende las consultas (docente, JTP o ayudante) y para quien lo herede. Si sos ayudante y es tu primera vez: tranqui, nadie nace sabiendo coordinar quince terminales a la vez.

## 1. Cómo usar esta guía y principios de trabajo

### 1.1. Cómo está organizada

La guía responde a las dos preguntas de arriba. Para **dictar cada módulo**:

- Secciones 2 y 3: checklists previas.
- Secciones 4 a 7: un capítulo por módulo (plan minuto a minuto de la clase de consulta con los ejercicios de cada momento, guion de live coding, énfasis, errores típicos, señales de alarma, cierre y ajustes de tiempo).

Para **resolver las dudas de cada alumno**:

- Sección 8: atención de consultas (el capítulo central: protocolo, preguntas diagnósticas, escalera de ayuda y registro).
- Sección 9: manual de situaciones, para buscar cuando algo se tuerce.
- Sección 10: inseguridades de los estudiantes.

El resto:

- Secciones 11 y 12: errores del docente y evaluación formativa.
- Sección 13: contrato de trabajo y evaluación.
- Secciones 14 y 15: IA y registro docente.
- Sección 16: fichas para tus propias situaciones.
- Sección 17: anexos.

Recuadros: **Énfasis** (lo que no puede faltar), **Tiempo** (reloj y dónde recortar), **Decí** (frases para el aula), **Checklist** (para tildar), **Situación** (algo que pasa y cómo resolverlo), **Inseguridad** (lo que dice o piensa un estudiante) y **Respuesta sugerida** (qué contestar).

Los ejercicios se citan como en los cuadernillos: **1.3** es el ejercicio intercalado 3 del cuadernillo 01 (tiene solución al final del cuadernillo); "graduado 5" es el ejercicio 5 de la sección de ejercicios graduados.

### 1.2. El contexto en dos líneas

Unos 15 estudiantes de 3.er cuatrimestre de la TUIA (FCEIA, UNR), en las clases de consulta de Programación 3. Programan en Python, vieron la terminal y Git en primer año y casi no los usan.

**No hay servidor**: cada uno trabaja en su compu (Windows, Linux o macOS) o en una del laboratorio. Cuatro módulos, cada uno dictado en una clase de consulta de 90 minutos en las semanas 2, 4, 6 y 8, ninguna en semana de parcial, con consultas aplicadas en el medio.

| Sem. | Módulo | Problema de arranque | Cuadernillo |
|---|---|---|---|
| 2 | 1 | "En mi máquina anda" | 01 + 00 |
| 4 | 2 | "Rompí algo que andaba y no sé volver" | 02 + 00 |
| 6 | 3 | "Los dos tocamos el mismo archivo" | 03 + 00 |
| 8 | 4 | "Me pasaron un proyecto y no corre" | 04 + 00 |

El cuadernillo 00 ("Terminal y Vim de supervivencia") no tiene clase de consulta propia: se abre cuando hace falta.

### 1.3. Principios de trabajo

Son cinco. Si en algún momento dudás qué hacer, volvé acá.

1. **Problema real primero.** Cada módulo arranca con una situación de la cursada ("en mi máquina anda"), no con una herramienta ("hoy vemos `git log`"). La herramienta aparece como respuesta a algo que ya duele. Si no podés contestar "¿para qué me sirve esto en el TP?", todavía no es momento de mostrarlo.
2. **El estudiante tipea.** Live coding *participativo*: vos programás en vivo, narrás lo que pensás y la clase dicta o propone el paso siguiente, y cada uno lo escribe en su propia máquina. Nada de copiar y pegar desde el PDF durante el live coding. El conocimiento que buscamos está en los dedos tanto como en la cabeza.
3. **El error es material.** Los errores (los tuyos y los de ellos) no se esconden: se leen en voz alta, se formula una hipótesis y se prueba. Te vas a equivocar a propósito en lugares planificados y sin querer en otros. Los dos sirven.
4. **Igualdad de inteligencias.** Tomamos de Rancière el supuesto de que quien no sabe Git no es incapaz: le faltó la ocasión de enfrentarse a un problema que lo necesitara. No hay "los que saben" y "los que no". Hay quien ya tuvo la ocasión y quien todavía no. Esto cambia cómo se responde una pregunta, cómo se arman las parejas y cómo se mira una bitácora. La tensión existe (el material complementario tiene calendario, consignas y rúbrica), pero se reconoce en lugar de ocultarse.
5. **Hacer visible el conocimiento tácito.** Moverse con soltura en la terminal es un saber de oficio: no se aprende en una exposición previa sino en prácticas guiadas. Por eso la terminal y Vim se enseñan *al pasar*, cuando aparecen, y por eso proyectamos **las teclas que apretás**: `Esc`, `:wq` o `Ctrl+R` dejan de ser gestos invisibles del experto.

> **Énfasis:** la estructura de cada clase de consulta en la que se dicta un módulo es siempre la misma: 30 minutos de problema y live coding, 40 de trabajo en parejas con un problema análogo y 20 de cierre reflexivo. Si un día tenés que recortar, recortá contenido del live coding, nunca el trabajo en parejas ni el cierre.

### 1.4. Las señales y los rituales

- **Tarjetas verde y roja** (o dos post-it de colores pegados en la tapa de la notebook): verde, "terminé / voy bien"; roja, "necesito ayuda". Se usan durante el live coding y la práctica. Te dejan ver de un vistazo cómo va el grupo sin preguntar "¿se entiende?" (pregunta que nadie contesta con sinceridad).
- **Ticket de salida**: al final, cada uno escribe una cosa aprendida y una cosa confusa (en papel, en un formulario o en la bitácora).
- **Bitácora**: archivo `bitacora.md` en el repositorio del estudiante, que se completa al cierre de cada clase de consulta y se entrega como commit. No se usa para vigilar ni para calificar.

## 2. Antes del cuatrimestre

Lo que sigue lleva unas cuatro a seis horas repartidas en dos o tres semanas. Hacelo con tiempo: lo que no se resuelve antes, se resuelve en clase con quince personas mirando.

> **Checklist:** cátedra y material
>
> - [ ] Calendario: clases de consulta de los módulos en semanas 2, 4, 6 y 8, **ninguna en semana de parcial**; la del Módulo 1 en horario de clase si se puede.
> - [ ] Acuerdo sobre el ejercicio de Git dentro de un TP (historial de commits como instrumento, con peso bajo).
> - [ ] Un TP real para el Módulo 4 (con permiso, anonimizado) o el repositorio de práctica `tp-biblioteca`.
> - [ ] Un ayudante por clase de consulta como mínimo; difusión por aula virtual, foro y grupo.
> - [ ] Decisión explícita sobre GitHub (servicio comercial) y qué datos de estudiantes quedan ahí.
> - [ ] PDF de los cuadernillos publicados; encuesta diagnóstica (Anexo C de la propuesta) en un formulario con QR; plantilla `bitacora.md`; rúbrica publicada desde la primera clase de consulta; tarjetas verdes y rojas.
> - [ ] Línea de base: desde la semana 1, registrar cuánto tiempo de consulta se va en problemas de entorno.

> **Checklist:** laboratorio y proyección
>
> - [ ] Laboratorio reservado con proyector. En cada máquina: `git --version` (2.40+), `python --version` o `py --version` (3.12+), `uv --version`.
> - [ ] Sin `uv` ni admin: probar el instalador de usuario (no pide admin).
> - [ ] ¿Las máquinas se restauran al reiniciar? Si es así, avisarlo desde el día 1.
> - [ ] ¿Hay proxy o firewall para `github.com`, `pypi.org` o `astral.sh`? Probar `uv add rich` y un `git clone`.
> - [ ] `git commit` sin `-m` en el laboratorio: ¿abre Vim, nano o Notepad?
> - [ ] Wi-Fi de invitado y alargues: quince notebooks con 40 % de batería es un clásico.
> - [ ] Herramienta de teclas instalada y sabés pausarla (anexo 17.2); probado todo **con el proyector real**, desde la última fila.

> **Checklist:** estudiantes y repositorios (tarea de la semana 1)
>
> - [ ] Cuenta de GitHub con un mail que lean y **verificación en dos pasos activada con tiempo**, con los códigos de recuperación guardados. Si se activa el día de la consulta del Módulo 3, se pierde media clase.
> - [ ] Usuario enviado por formulario (para armar parejas e invitar colaboradores). Opcional: `gh` instalado.
> - [ ] `tp-biblioteca` (o el TP real) publicado con sus problemas intactos y probado desde cero en Windows y Linux.
> - [ ] Scripts de escenarios del anexo 17.3 probados en tu máquina.

## 3. Antes de cada clase: checklist de 10 minutos

Llegá diez minutos antes. Parece mucho; es lo que separa una clase que arranca a horario de una que arranca con "esperen que no anda el proyector".

> **Checklist:** los 10 minutos previos
>
> 1. [ ] Proyector encendido, resolución probada, terminal a 20 pt o más, tema claro.
> 2. [ ] Herramienta de teclas abierta y visible abajo a un costado. Pausada si vas a escribir una contraseña.
> 3. [ ] Notificaciones silenciadas (mail, chat, actualizaciones del sistema). Nadie necesita ver tu WhatsApp proyectado.
> 4. [ ] Una carpeta limpia para la demo (`~/demo-moduloN`), sin restos de la vez anterior.
> 5. [ ] Escenarios preparados si el módulo los usa (conflicto, bug escondido, remoto local): ver anexo 17.3.
> 6. [ ] Conexión a internet probada: `git ls-remote https://github.com/git/git HEAD` y `uv pip install --dry-run rich` (o simplemente abrir pypi.org).
> 7. [ ] Pizarrón con el problema de arranque y la hora de cada momento; tarjetas repartidas; este apunte abierto en otra pantalla.

> **Tiempo:** si la clase empieza a las 14:00, a las 14:00 se empieza, aunque falte gente. Quien llega tarde se suma con el cuadernillo y con su pareja. Esperar "a que lleguen todos" castiga a los puntuales y corre el cierre, que es lo primero que se pierde.

## 4. Módulo 1: "En mi máquina anda"

Clase de consulta de la semana 2. Cuadernillo 01 (y el 00 cuando aparezca Vim). Si se acordó con la cátedra, en horario de clase. Las dudas que queden abiertas se atienden con el protocolo de la sección 8.

### 4.1. Objetivo

Que cada estudiante salga con un proyecto pequeño que tiene **entorno reproducible** (con `uv`, o con `venv` y `requirements.txt`), un `.gitignore` que deja afuera el entorno y **al menos tres commits** con mensajes que dicen qué cambió. Y que pueda borrar el entorno y reconstruirlo con un solo comando.

Producto de la consigna: encuesta diagnóstica completa y el proyecto, armado en pareja (uno dicta, otro escribe, y se invierten los roles).

### 4.2. Plan minuto a minuto

| Min. | Momento | Qué pasa | Ejercicios |
|---|---|---|---|
| 0-5 | Apertura | Acuerdos, tarjetas verde y roja, ventana de teclas | -- |
| 5-12 | Problema | Escena "en mi máquina anda": "¿qué no viajó?" | -- |
| 12-20 | Diagnóstico | Encuesta diagnóstica por QR, individual | -- |
| 20-30 | Live coding 1 | `ModuleNotFoundError` a propósito; `venv` en 3 minutos | 1.3 en voz alta, antes y después de activar |
| 30-42 | Live coding 2 | `uv init`, `uv add rich`, `uv run`; `.gitignore`; `init`, `add`, `commit` | 1.2 a mano alzada antes de abrir el `.gitignore`; 1.6 como predicción antes del `git status` |
| 42-47 | Vim al pasar | `git commit` sin `-m`: <kbd>i</kbd>, `Esc`, `:wq`, `:q!` | 1.7 todos a la vez, en su máquina |
| 47-75 | Parejas | Uno dicta, otro escribe; rotan cada 10 minutos | 1.5, después graduados 3 y 5, después el desafío |
| 75-82 | Prueba de fuego | Borrar `.venv` y reconstruir frente a otra pareja | 1.8 |
| 82-90 | Cierre | Ronda, bitácora (primer commit), ticket | -- |

Para casa: 1.1 y 1.4, graduados 1, 2, 4 y 6, y 0.4 y 0.5 del cuadernillo 00 para quien salió de Vim "de casualidad".

> **Tiempo:** este módulo tiene la encuesta, que el resto no tiene. Por eso el live coding se comprime a unos 25 minutos. Si la instalación de `uv` fue tarea de la semana 1, ganás 10 minutos. Si no lo fue, asumí que vas a perder esos 10 minutos instalando.

### 4.3. Guion de live coding

Lo que sigue es un guion, no un libreto: adaptalo a tu forma de hablar. Las líneas **Decí** son sugerencias; los bloques de código son lo que tipeás.

**Paso 1. El síntoma (min 20).** Abrí una carpeta vacía con un `main.py` que importa `requests`.

```bash
mkdir ~/demo-modulo1 && cd ~/demo-modulo1
printf 'import requests\nprint(requests.__version__)\n' > main.py
python main.py
```

> **Decí:** "Esto es lo que le pasó a la compañera del mensaje. Leamos el error juntos, de abajo para arriba. ¿Qué dice la última línea? ¿Qué módulo falta? ¿Por qué en mi compu sí estaba?"

Aquí está la **primera equivocación a propósito**: el error aparece y lo leés en voz alta, sin apuro. Preguntá a la clase qué haría. Alguien va a decir `pip install requests`. No lo hagas todavía.

> **Decí:** "Podríamos hacer `pip install requests` y listo. Funciona. ¿Pero dónde queda instalado? ¿Y cómo se entera la compañera de que hacía falta? Ese es el problema de verdad."

**Paso 2. El camino clásico, rápido (min 23).** Mostrá el `venv` en tres minutos, no más: es el camino que van a encontrar en internet y en proyectos viejos.

```bash
python -m venv .venv
source .venv/bin/activate      # Windows PowerShell: .venv\Scripts\Activate.ps1
pip install requests
python main.py
pip freeze > requirements.txt
```

Si alguien tiene Windows y PowerShell le bloquea el script, **no lo resuelvas para todos en ese momento**: anotalo en el pizarrón y decí que en dos minutos aparece una forma que no necesita activar nada. (La solución está en la sección 8.)

**Paso 3. El camino con `uv` (min 30).** Cambiá de carpeta y que la clase dicte.

```bash
cd ~ && uv init --no-package saludador && cd saludador
ls -a
uv add rich
cat pyproject.toml
uv run main.py
```

> **Decí:** "No activé nada. `uv run` se encarga. Y miren `pyproject.toml`: `rich` quedó anotado solo. Con `pip` me tenía que acordar yo; con `uv`, el que se acuerda es la herramienta."

Pedí a la clase que, antes de ejecutar `cat pyproject.toml`, **predigan** qué van a ver. La predicción es el anticipo de la bitácora.

**Paso 4. Qué se versiona (min 35).** Hacé `git status` *antes* de mirar el `.gitignore`.

```bash
git status
cat .gitignore
```

> **Decí:** "¿Por qué no aparece `.venv` en la lista? Porque `uv init` ya escribió un `.gitignore`. Hagamos el experimento contrario: ¿qué pasaría si no estuviera?"

**Segunda equivocación a propósito** (opcional, muy efectiva): en la carpeta del `venv` del paso 2, que no tiene `.gitignore`, hacé `git init` y `git status`. Aparece `.venv/` y, si hacés `git add .`, miles de archivos. Mostralo con `git status | wc -l`, reíte un poco y deshacelo con `git rm -r --cached .venv` o borrando el `.git` de esa carpeta de prueba.

**Paso 5. Primer commit (min 38).**

```bash
git add .
git status
git commit -m "Crea proyecto saludador con rich"
git log --oneline
```

**Paso 6. Vim al pasar (min 42).** Hacé un cambio en `main.py` y commiteá **sin** `-m`.

```bash
git commit -am
```

Ups, eso da error (`-m` pide argumento). **Tercera equivocación, esta vez real o planificada**: leé el error en voz alta y corregí.

```bash
git commit -a
```

Se abre Vim. Dejá que la clase vea la pantalla un segundo, en silencio.

> **Decí:** "Esto le pasa a todo el mundo la primera vez. No está colgado: es un editor que tiene modos. Ahora estoy en modo **Normal**: las teclas son órdenes, no letras. Miren la ventana de teclas: aprieto <kbd>i</kbd> y paso al modo **Insertar**. Escribo el mensaje. `Esc` para volver al modo **Normal**. `:wq` es *write* y *quit*."

Después mostrá la salida de emergencia: otro cambio, `git commit -a`, `Esc`, `:q!`, y leé el mensaje `Aborting commit due to empty commit message.`

> **Decí:** "`:q!` es la puerta de emergencia: salgo sin guardar. Si en algún momento no saben dónde están, `Esc` varias veces y `:q!`. No se rompe nada."

Mencioná que se puede cambiar el editor (`git config --global core.editor "nano"`) y que está en el cuadernillo 01, sección 5.5. No lo cambies vos: que sea una decisión de cada uno.

**Paso 7. La prueba de fuego (min 45).**

```bash
rm -rf .venv          # PowerShell: Remove-Item -Recurse -Force .venv
uv sync
uv run main.py
```

### 4.4. Qué enfatizar

> **Énfasis:** lo que no puede faltar en este módulo.
>
> - El entorno **no** se versiona; lo que se versiona es la **receta** para reconstruirlo (`pyproject.toml` y `uv.lock`, o `requirements.txt`). Si se van con una sola idea, que sea esta.
> - `git status` es la brújula. Antes y después de cada `add` y cada `commit`, `git status`. Pedí que lo digan en voz alta como un tic: "status".
> - En Vim, `Esc` y `:q!` sacan de cualquier lado. Que lo hayan hecho **con sus dedos** una vez, aunque sea.
> - Un commit es una foto del proyecto con una nota al pie. Desde hoy, el TP tiene historia.

### 4.5. Preguntas para la clase

- "¿Qué cosas tiene instaladas tu compu que la de tu compañera no tiene?" (abre el problema)
- "Si borro `.venv`, ¿qué pierdo y qué no?" (antes del paso 7)
- "¿Qué diferencia hay entre `git add` y `git commit`?" (después del paso 5; aparece en la encuesta)

### 4.6. Errores típicos que vas a ver en los ejercicios

Salen de las soluciones del cuadernillo 01. Anticiparlos te deja preguntar en lugar de corregir.

| Ej. | Error típico | Qué preguntar |
|---|---|---|
| 1.2 | Ignorar `uv.lock` "porque es generado" | "¿Qué fija `uv.lock` que `pyproject.toml` no fija?" |
| 1.3 | Crear el entorno y olvidarse de activarlo; luego `ModuleNotFoundError` | "¿Qué Python estás usando? ¿Ves el `(.venv)`?" |
| 1.5 | Agregar `.env` al `.gitignore` después del commit y creer que alcanza | "¿Qué muestra `git log -- .env`?" |
| 1.6 | Confundir ` M` (sin preparar) con `M ` (en staging) en `--short` | "¿Qué significa cada columna?" |
| 1.7 | `:wq` escrito en modo **Insertar** (queda en el texto); `:q` sin `!` da `E37` | "¿En qué modo estás? Mirá la última línea" |
| 1.8 | Correr `rm -rf .venv` desde otra carpeta | "`pwd` primero: ¿dónde estás parado?" |
| Grad. 3 | `git add .` sin mirar `status` y meter algo de más | "¿Qué va a entrar en el commit?" |
| Desafío | Copiar el `.venv` a la otra máquina, o commitear `pyproject.toml` sin `uv.lock` | "¿Qué viajó y qué no?" |

### 4.7. Señales de que no entendieron y cómo reaccionar

| Señal | Qué está pasando | Qué hacer |
|---|---|---|
| Varias tarjetas rojas en el paso 3 | `uv` no está instalado o no está en el `PATH` | Pausa de 3 minutos; el ayudante recorre; quien no puede, trabaja en la máquina de la pareja |
| `git status` muestra cientos de archivos | Commitearon o van a commitear `.venv` | Volver al pizarrón 2 minutos: qué se versiona y qué no |
| "Me dice que no encuentra `rich`" con `python main.py` | Corren el Python del sistema y no el del entorno | Preguntar: "¿qué Python estás usando?"; mostrar `uv run` o activar |
| Silencio total después de Vim | Susto, no comprensión | Pedir que todos hagan un commit con Vim *ahora*, en sus máquinas, antes de seguir |

### 4.8. Cierre y ticket de salida

1. **Ronda de 3 minutos**: dos o tres parejas cuentan qué les falló y cómo se dieron cuenta. Priorizá a quien tuvo un error, no a quien le salió todo.
2. **Bitácora (5 minutos)**: cada uno crea `bitacora.md` con la plantilla, completa la primera entrada y la commitea. Es el primer commit "de verdad" del módulo.
3. **Ticket de salida**: en un papelito o formulario, "una cosa que aprendí hoy" y "una cosa que todavía me confunde".
4. **Tarea**: versionar el TP en curso con tres commits antes de la próxima consulta (30 a 45 minutos, no más). No es condición para venir.

### 4.9. Si sobra o falta tiempo

**Si sobran 10 minutos:** la pregunta para pensar del cuadernillo (borrar `uv.lock` y ver qué cambia). O mostrar `uv python pin 3.12` y qué hace `.python-version`.

**Si faltan 15 minutos:** saltear el camino clásico del paso 2 (queda en el cuadernillo y en el graduado 1). Nunca saltear el `.gitignore` ni la prueba de fuego.

**Si falta media clase** (se cortó la luz, hubo un acto): live coding solo con `uv` y un commit; el desafío pasa a la consulta aplicada de la semana 3.

## 5. Módulo 2: "Rompí algo que andaba y no sé volver"

Clase de consulta de la semana 4. Cuadernillo 02.

### 5.1. Objetivo

Que cada estudiante pueda **mirar la historia** de su proyecto (`log`, `diff`, `show`), **recuperar** una versión que andaba (`restore` o `revert`) y **experimentar en una rama** que solo se integra (`merge`) si funciona. De paso, que empiece a escribir mensajes de commit pensados para otro lector.

Producto: un repositorio con al menos cuatro commits de mensaje claro, una versión recuperada y una rama integrada. Antes de volver atrás, anotar en la bitácora qué versión se quiere recuperar y por qué.

### 5.2. Plan minuto a minuto

| Min. | Momento | Qué pasa | Ejercicios |
|---|---|---|---|
| 0-3 | Apertura | La confusión más repetida en los tickets del Módulo 1 | -- |
| 3-8 | Problema | "Ayer andaba, hoy no, y toqué tres archivos" | -- |
| 8-12 | Modelo mental | Tres lugares (trabajo, staging, repositorio) y HEAD | -- |
| 12-20 | Live coding 1 | `status`, `log --oneline`, `diff`, `diff --staged`, `show` | 2.2 y 2.3 como predicciones en voz alta |
| 20-27 | Live coding 2 | Commit que rompe; `revert`; `restore` | 2.4 completado entre todos en el pizarrón |
| 27-32 | Live coding 3 | Rama `experimento`, `switch`, `merge` | 2.6 como pregunta: "¿qué rama trae a cuál?" |
| 32-70 | Parejas | Sección 7, "Para romper y arreglar" (7.1 a 7.6) | 2.8 antes del graduado 4; después graduados 4, 5 y 7 |
| 70-75 | Puesta en común | Una pareja proyecta su `log --graph --all` | -- |
| 75-90 | Cierre | Tabla de las tres formas de volver atrás; bitácora; ticket | 2.1 resuelto entre todos |

Para casa: 2.5 (los tres resets) y 2.7 (stash), graduados 1 a 3 y 6. Para adelantados: graduados 8 (`bisect`) y 9 (`reflog`).

> **Tiempo:** la sección 7 del cuadernillo lleva unos 25 minutos en parejas. Si a los 20 minutos más de la mitad no pasó del 7.3, interrumpí 3 minutos y hacé el 7.3 en vivo.

### 5.3. Guion de live coding

**Paso 1. Historia de juguete (min 12).** Usá el escenario de la sección 5 del cuadernillo (`practica_git` con `apuntes.txt`). Que dicten.

```bash
mkdir ~/demo-modulo2 && cd ~/demo-modulo2 && git init
echo "Apuntes del TP" > apuntes.txt
git add apuntes.txt && git commit -m "Agrega apuntes iniciales"
echo "Parcial el 12 de mayo" >> apuntes.txt
git commit -am "Anota fecha del parcial"
git log --oneline
```

**Primera equivocación a propósito**: el clásico `>` en lugar de `>>`.

```bash
echo "Repasar recursión" > apuntes.txt
cat apuntes.txt
```

> **Decí:** "Esperen. ¿Dónde está la fecha del parcial? Usé un solo `>` y pisé el archivo entero. Si esto fuera mi TP, sin Git estaría en problemas. ¿Qué me dice Git?"

```bash
git status
git diff
git restore apuntes.txt
cat apuntes.txt
```

> **Decí:** "`git diff` me muestra qué cambió respecto del último commit. Las líneas con `-` se fueron, las con `+` llegaron. Y `restore` me devuelve el archivo como estaba en el último commit. **Ojo**: lo que descarto con `restore` no vuelve. Es la única goma de borrar de Git que no tiene papelera."

**Paso 2. Staging y las dos caras de `diff` (min 16).**

```bash
echo "Repasar recursión" >> apuntes.txt
git diff
git add apuntes.txt
git diff
git diff --staged
```

Hacé que **predigan** qué muestra el segundo `git diff` (vacío). La sorpresa enseña más que la explicación.

**Paso 3. El commit que rompe (min 20).** Pasá al escenario `tp_notas` de la sección 7 del cuadernillo, o tené preparado uno con el script del anexo 17.3. Lo importante: un commit con mensaje inocente que rompe `promedio`.

```bash
git log --oneline
python notas.py            # falla
git log --oneline -- notas.py
git show <hash-sospechoso>
git revert <hash-sospechoso>
python notas.py            # anda
git log --oneline
```

> **Decí:** "No leo todo el código: leo la historia. ¿Qué commits tocaron `notas.py`? ¿Cuál cambió la línea que falla? `git show` me muestra ese commit. Y `revert` no borra nada: agrega un commit nuevo que hace lo contrario. La historia queda honesta."

Pedí la hipótesis antes de cada `show`: "¿cuál creen que fue?". Alguien va a acertar y alguien no. Las dos cosas están bien.

**Paso 4. Ramas (min 27).**

```bash
git switch -c experimento
# cambio en notas.py
git commit -am "Prueba promedio ponderado"
git switch main
cat notas.py               # el cambio no está
git switch experimento
cat notas.py               # está
git switch main
git merge experimento
git log --oneline --graph --all
```

> **Decí:** "Una rama es una línea de tiempo paralela. En `experimento` puedo romper lo que quiera; `main` sigue andando. Si el experimento sale bien, lo integro con `merge`. Si sale mal, borro la rama y acá no pasó nada."

**Segunda equivocación**: intentá `git switch main` con cambios sin commitear que chocan. Leé el error (`Your local changes to the following files would be overwritten by checkout`) y mostrá que hay dos salidas: commitear o `git stash`. Mencioná `stash` sin profundizar (está en la sección 5.10 del cuadernillo y en el graduado 6 y el 2.7).

### 5.4. Qué enfatizar

> **Énfasis:** lo que no puede faltar en este módulo.
>
> - Tres formas de volver atrás, de menos a más peligrosa: `restore` (descarta cambios **sin commitear**), `revert` (deshace un commit **agregando** otro, seguro en repos compartidos), `reset` (mueve la rama, **reescribe** la historia; con respeto y nunca en algo ya subido). Dibujá la tabla en el pizarrón y dejala hasta el final.
> - Antes de deshacer, **mirar**: `log` y `diff` primero, decisión después. La consigna pide anotar en la bitácora qué versión se quiere recuperar y por qué. Ese es el hábito que buscamos.
> - Lo que no está commiteado, Git no lo puede salvar. "Commiteá seguido" no es una manía: es un seguro.
> - El mensaje de commit es escritura técnica para otro lector. Título en imperativo, corto, que diga qué cambia ("Corrige promedio con lista vacía", no "arreglos").

### 5.5. Preguntas para la clase

- "Si `git diff` no muestra nada, ¿significa que no cambié nada?"
- "¿Qué commit creen que rompió el programa? ¿Qué evidencia tienen?"
- "¿Por qué `revert` y no borrar el commit?"

### 5.6. Errores típicos que vas a ver en los ejercicios

| Ej. | Error típico | Qué preguntar |
|---|---|---|
| 2.1 | Elegir `reset --hard` para algo ya subido (después hace falta `push --force`); usar `restore` para "arreglar" un mensaje | "¿Esto ya lo tiene tu compañera?" |
| 2.2 | Olvidar el `--` en `git log -- archivo` (`ambiguous argument`) | "¿Qué separa el `--`?" |
| 2.3 | Creer que el `add` "borró" el cambio porque `git diff` quedó vacío | "¿Dónde está ahora ese cambio?" |
| 2.4 | `git restore README.md` a secas para sacar de staging: descarta el cambio | "Antes de `restore`, ¿qué muestra `git diff`?" |
| 2.5 | Confundir `M ` con ` M`; usar `--hard` con cambios sin commitear | "¿Qué de esto no está en ningún commit?" |
| 2.6 | Pensar que `git merge X` "manda" la rama actual hacia X | "¿Dónde estás parada? ¿Qué traés?" |
| 2.7 | Confiar en que `stash` guarda también el archivo nuevo sin seguimiento | "¿`borrador.py` estaba en Git?" |
| 2.8 | Un solo `-m` larguísimo, título de más de 50 caracteres | "¿Se lee en una línea de `log --oneline`?" |
| Grad. 4 | Tres cambios en un único `commit -am "arreglos"`; `-am` no suma archivos nuevos | "¿Qué hace cada commit?" |
| Grad. 7 | `reset --hard` en vez de `revert`; valor viejo por `__pycache__` | "¿Se conservaron el tercero y el cuarto?" |

### 5.7. Señales de que no entendieron y cómo reaccionar

| Señal | Qué está pasando | Qué hacer |
|---|---|---|
| "Hice `restore` y perdí todo" | Confusión entre `restore` y `restore --staged` | Mostrar las dos en vivo; con `--staged` el archivo sigue modificado |
| Grafo sin rombo después del merge | Fue fast-forward: no hubo commits nuevos en `main` | Celebrarlo y explicar; repetir con un commit en `main` (graduado 5) |
| Alguien en *detached HEAD* | Hizo `git switch` o `checkout` a un hash | `git switch main`; explicar HEAD como "usted está aquí" |
| Usan `reset --hard` para todo | Lo encontraron en internet o se lo dio la IA | Volver a la tabla de las tres formas; mostrar `git reflog` como red |

### 5.8. Cierre y ticket de salida

1. Una pareja proyecta su `git log --oneline --graph --all` y lo narra: "acá rompimos, acá revertimos, acá probamos en una rama". Agradecé públicamente, sobre todo si hubo errores.
2. Completen juntos la tabla de las tres formas de volver atrás (en el pizarrón, ellos dictan).
3. Bitácora: entrada del Módulo 2, con foco en "qué versión quise recuperar y por qué".
4. Ticket: una cosa aprendida y una confusa.
5. Tarea: recuperar una versión anterior del TP (o de algún archivo del TP) con `restore` o `revert`, y commitear la bitácora.

### 5.9. Si sobra o falta tiempo

**Si sobra:** `git bisect` en vivo con el escenario del anexo 17.3 (diez commits, uno rompe el test). Es un momento "magia" que engancha a los adelantados. O `git reflog` para rescatar un `reset --hard`.

**Si falta:** recortá `stash` y el segundo merge. El orden de prioridad es: `log` y `diff`, después `revert` y `restore`, después ramas. Si se perdió la clase de consulta entera por paro o feriado, el Módulo 2 se reduce al cuadernillo y a la consulta aplicada de la semana 5.

## 6. Módulo 3: "Los dos tocamos el mismo archivo"

Clase de consulta de la semana 6. Cuadernillo 03. Es el módulo que más depende de la red y de las cuentas: prepararlo bien es la mitad del trabajo.

### 6.1. Objetivo

Que cada estudiante **publique** un repositorio en GitHub, **traiga y lleve** cambios (`clone`, `push`, `pull`), trabaje en una **rama propia** con un **pull request** que otra persona revisa y **resuelva un conflicto** conversando con quien escribió la otra versión.

Producto: repositorio compartido, un PR propio revisado y uno ajeno revisado, con al menos un conflicto resuelto. La revisión incluye al menos un comentario que explica el motivo de un cambio.

### 6.2. Plan minuto a minuto

| Min. | Momento | Qué pasa | Ejercicios |
|---|---|---|---|
| 0-3 | Apertura | ¿Todos entran a GitHub? Tarjeta roja quien no | -- |
| 3-7 | Problema | "Te mando el TP por mail, versión final final 2" | -- |
| 7-10 | Modelo mental | Local y remoto (el Drive compartido); `origin`, `push`, `pull` | -- |
| 10-15 | Autenticación | `gh auth login` o token (pausar la herramienta de teclas) | -- |
| 15-22 | Live coding 1 | Repo vacío, `remote add`, `push -u`, mirar la web | 3.1 dictado por la clase; 3.2 como pregunta tras el `-u` |
| 22-30 | Live coding 2 | Push rechazado, `pull`; rama, PR, comentario, merge | 3.4 como predicción antes del `pull`; 3.5 y 3.6 a mano alzada antes de abrir el PR |
| 30-70 | Parejas | Ejercicio central, sección 7: Ana y Beto | Quien teme a los conflictos hace antes 3.7 (5 min); quien termina, graduados 4 y 5 |
| 70-78 | Puesta en común | Una pareja muestra su PR y la conversación | -- |
| 78-90 | Cierre | Secretos (5 minutos), bitácora, ticket | 3.8 en vivo, en la pantalla del docente |

Para casa: 3.3 y 3.8 (si no se hizo), graduados 1 a 3 y 8. Para adelantados: graduados 6 y 7.

> **Tiempo:** la autenticación puede comerse 20 minutos si no se preparó. Por eso la cuenta y la verificación en dos pasos son tarea de la semana 1 y recordatorio en la semana 5. Si aun así hay problemas, no frenes la clase: quien no puede autenticarse trabaja en la máquina de su pareja y se autentica con el ayudante durante la práctica.

### 6.3. Guion de live coding

**Paso 1. Conectar lo local con lo remoto (min 15).** Creá en la web un repositorio vacío `practica-git-remoto` (sin README, para no generar historias divergentes) y usá el `notas.py` de la sección 5.3 del cuadernillo.

```bash
mkdir ~/demo-modulo3 && cd ~/demo-modulo3 && git init
# crear notas.py como en la sección 5.3 del cuadernillo
git add notas.py && git commit -m "Agrega cálculo de promedio"
git remote add origin https://github.com/<tu-usuario>/practica-git-remoto.git
git remote -v
git push -u origin main
```

Recargá la página del repositorio y dejá que se vea el archivo.

> **Decí:** "`origin` es solo un apodo para esa URL. `push` lleva mis commits al remoto. El `-u` le dice a Git que de ahora en más mi `main` se sigue con el `main` de allá, así la próxima vez alcanza con `git push`."

**Paso 2. La equivocación del push rechazado (min 19).** Editá el README **desde la web** (o pedile a un ayudante que pushee algo). Después, sin hacer `pull`, hacé un commit local y `git push`.

```text
 ! [rejected]        main -> main (fetch first)
error: failed to push some refs to 'https://github.com/...'
hint: Updates were rejected because the remote contains work that you do
hint: not have locally.
```

> **Decí:** "Git no me deja pisar el trabajo de otro. Leamos el *hint*: el remoto tiene algo que yo no tengo. Primero lo traigo, después llevo lo mío."

```bash
git pull
git push
```

Si el `pull` abre Vim para el mensaje del merge, **mejor todavía**: es Vim al pasar otra vez. `:wq` y listo.

**Paso 3. Rama y pull request (min 22).**

```bash
git switch -c maximo
# agregar la función maximo(notas) a notas.py
git commit -am "Agrega función maximo"
git push -u origin maximo
```

En la web: abrí el PR, escribí la descripción con las secciones del cuadernillo (qué cambia, por qué, cómo probarlo), y pedile a un estudiante que lo revise **desde su compu** y deje un comentario en una línea. Respondé el comentario con un commit nuevo en la rama, push, y mirá cómo el PR se actualiza solo. Mergeá.

```bash
git switch main
git pull
git log --oneline --graph
```

> **Decí:** "El PR no es un trámite: es una conversación sobre el código. La descripción es para alguien que no estuvo en mi cabeza cuando lo escribí."

**Paso 4. Un conflicto, mostrado rápido (min 27).** No hace falta resolverlo entero en el live coding: la práctica lo hace en parejas. Mostrá solo los marcadores con el escenario del anexo 17.3 (`conflicto.sh`), que queda listo en un segundo.

```bash
bash conflicto.sh ~/demo-conflicto
cd ~/demo-conflicto
git status
cat notas.py
```

> **Decí:** "Entre `<<<<<<<` y `=======` está lo mío, entre `=======` y `>>>>>>>` lo del otro. Git no sabe cuál está bien porque no es una pregunta técnica: es una pregunta de qué queremos que haga el programa. Por eso se resuelve hablando."

Resolvé dejando las dos ideas (`round(suma / max(len(notas), 1), 1)`), borrá los marcadores, `git add notas.py`, `git commit`. Si querés, mostrá también `git merge --abort` como puerta de emergencia.

### 6.4. Qué enfatizar

> **Énfasis:** lo que no puede faltar en este módulo.
>
> - `pull` antes de empezar, `push` al terminar. Y si el push es rechazado, **no** se fuerza: se trae lo del otro primero. `git push --force` no se usa en este material.
> - Un conflicto no es un error ni una falla de Git: es Git preguntando algo que solo las personas pueden decidir. Se resuelve conversando con quien escribió la otra versión.
> - Cada uno trabaja en **su rama**; `main` se toca solo vía PR. Esta regla sola evita la mitad de los dramas de los TP en grupo.
> - Los secretos (claves, tokens, `.env`) **nunca** van al repositorio. Si se suben, lo primero es **revocar la clave**, no borrar el archivo.

### 6.5. Preguntas para la clase

- "¿Qué diferencia hay entre `fetch` y `pull`?"
- "Si los dos cambiamos líneas distintas del mismo archivo, ¿hay conflicto?" (predicción: no)
- "¿Quién decide cómo se resuelve un conflicto: Git, el que mergea, o los dos autores?"

### 6.6. Errores típicos que vas a ver en los ejercicios

| Ej. | Error típico | Qué preguntar |
|---|---|---|
| 3.1 | `git remote add` sin apodo; repetirlo y recibir `remote origin already exists` | "¿Qué nombre le diste a esa URL?" |
| 3.2 | Repetir `git push origin main` para siempre, sin seguimiento | "¿Qué dice `git status` sobre `origin/main`?" |
| 3.3 | Olvidar el `cd` y correr Git afuera (`not a git repository`) | "`pwd`: ¿dónde estás?" |
| 3.4 | Esperar que `git status` avise de novedades sin `fetch` | "¿Cómo se enteraría tu Git sin preguntar al remoto?" |
| 3.5 | Mezclar arreglo y renombrado en un solo PR | "Si el arreglo falla, ¿podés revertirlo solo?" |
| 3.7 | `merge --abort` sin merge en curso; borrar solo un marcador y commitear | "¿Queda algún `=======`? `grep` lo dice" |
| 3.8 | Agregar `.env` al `.gitignore` cuando ya estaba commiteado | "¿Qué muestra `git ls-files`?" |
| Central | Crear el repo con README y recibir `rejected (fetch first)`; salir de Vim con `:q!` y creer que resolvió | "¿Se guardó la resolución?" |

### 6.7. Señales de que no entendieron y cómo reaccionar

| Señal | Qué está pasando | Qué hacer |
|---|---|---|
| `Authentication failed` al hacer push | Pusieron la contraseña de la cuenta; GitHub pide token | `gh auth login` o token personal; sección 5.2 del cuadernillo |
| Beto no puede pushear | No aceptó la invitación de colaborador | Revisar notificaciones o el mail; Ana reenvía la invitación |
| Los marcadores `<<<<<<<` quedaron commiteados | Resolvieron sin leer, con `git add` directo | Abrir el archivo, buscar `<<<<<<<`, corregir y nuevo commit; repasar el paso |
| Nadie tiene conflicto | Editaron líneas distintas | Celebrar (Git fusionó solo) y pedir que repitan tocando **la misma línea** |

### 6.8. Cierre y ticket de salida

1. **Secretos, 5 minutos**: el recuadro de la sección 5.10 del cuadernillo. Mostrá un `.gitignore` con `.env` y un `.env.example`. Contá que hay bots que buscan claves en repos públicos en minutos. Sin dramatizar, pero sin minimizar.
2. Una pareja muestra su PR: la conversación, el conflicto y cómo lo resolvieron.
3. Bitácora: entrada del Módulo 3.
4. Ticket de salida.
5. Tarea: revisar un PR de otro equipo con al menos un comentario que proponga algo concreto.

### 6.9. Si sobra o falta tiempo

**Si sobra:** `git fetch` y `git log main..origin/main` para "mirar antes de traer" (graduado 3). O proteger `main` en la configuración del repositorio para que solo se pueda modificar vía PR.

**Si falta:** recortá el paso 4 del live coding (la práctica en parejas lo cubre) y el `fetch`. No recortes el conflicto en parejas ni los cinco minutos de secretos. Este módulo no se resigna: si se pierde la consulta por paro o feriado, se reprograma.

## 7. Módulo 4: "Me pasaron un proyecto y no corre"

Clase de consulta de la semana 8. Cuadernillo 04. Integra los tres anteriores sobre un TP real de la materia (acordado con la cátedra) o, si no hay, sobre `tp-biblioteca`.

### 7.1. Objetivo

Que cada pareja **reproduzca** un proyecto ajeno en su máquina de forma metódica (leer, crear entorno, error, hipótesis, prueba), **lo deje reproducible** para otros y **proponga una mejora** por pull request con una descripción que permita entenderla y probarla.

Producto: el proyecto corriendo en la propia máquina y un PR con la mejora justificada. Cada error se anota textual con su hipótesis antes de arreglarlo.

### 7.2. Plan minuto a minuto

| Min. | Momento | Qué pasa | Ejercicios |
|---|---|---|---|
| 0-3 | Apertura | "Hoy no hay nada nuevo: hoy usamos todo junto" | -- |
| 3-7 | Problema | "Está en GitHub, fijate vos" | -- |
| 7-10 | Método | Leer, entorno, ejecutar, error, hipótesis, prueba, anotar | 4.1 y 4.2 en voz alta con el árbol de decisión |
| 10-15 | Live coding 1 | `clone` y leer antes de tocar | Graduado 1 entre todos; 4.3 en vivo |
| 15-25 | Live coding 2 | Primer error y el `pip` en el Python equivocado | 4.4 como pregunta a la clase |
| 25-30 | Live coding 3 | De `requirements.txt` a `pyproject.toml`; `uv sync` | -- |
| 30-68 | Parejas | Reproducir, diario de errores, rama, mejora, README, PR | Graduados 2 y 3; 4.5 antes del graduado 4; graduado 6; 4.7 antes del commit; 4.8 antes del README; graduado 7 |
| 68-78 | Prueba cruzada | Otra pareja clona la rama y sigue solo el README | -- |
| 78-90 | Cierre | "Mi proyecto es reproducible si...", bitácora, ticket | -- |

Para casa: 4.6 y graduado 5. Optativo: sección 7 (contenedores).

### 7.3. Guion de live coding

**Paso 1. Leer antes de tocar (min 10).**

```bash
cd ~ && git clone <url-del-repo-de-practica> tp-biblioteca && cd tp-biblioteca
ls -a
cat README.md
ls *.txt *.toml 2>/dev/null
grep -rn "import" --include="*.py" .
```

> **Decí:** "Antes de ejecutar nada, leo. ¿Qué archivos declaran dependencias? ¿Hay `uv.lock`? ¿Qué versión de Python pide? Es como leer la receta antes de prender el horno."

Que la clase complete en voz alta la tabla del graduado 1 (detective de archivos).

**Paso 2. El primer error (min 15).**

```bash
python main.py
```

Aparece un `ModuleNotFoundError`. Escribí en el pizarrón, en tres columnas: **error textual**, **hipótesis**, **cómo la pruebo**.

**La equivocación a propósito**: instalá con `pip` **fuera** del entorno y corré con `uv run`, o al revés.

```bash
pip install pandas       # en el Python del sistema (o falla por "externally-managed-environment")
uv run python main.py    # sigue fallando
```

> **Decí:** "Instalé pandas y sigue sin encontrarlo. ¿Mi hipótesis estaba mal? No del todo: falta pandas, sí, pero lo instalé en *otro* Python. ¿Cómo lo compruebo? Preguntándole a cada Python dónde está."

```bash
python -c "import sys; print(sys.executable)"
uv run python -c "import sys; print(sys.executable)"
```

Si en Linux aparece `error: externally-managed-environment`, es un regalo: leelo en voz alta y explicá que el sistema se protege de que le instalen cosas encima.

**Paso 3. Dejarlo reproducible (min 25).**

```bash
uv init --bare
uv add -r requirements.txt
uv python pin 3.12
uv run python main.py
```

El siguiente error (ruta absoluta o CSV faltante) **no lo resuelvas**: anotalo en el pizarrón con su hipótesis y dejalo para las parejas.

### 7.4. Qué enfatizar

> **Énfasis:** lo que no puede faltar en este módulo.
>
> - El método vale más que el arreglo. Error textual, hipótesis, prueba, anotar. Quien adivina y prueba cosas al azar ("le puse `pip install` a todo hasta que anduvo") llegó, pero no aprendió nada que le sirva para el próximo proyecto.
> - `ModuleNotFoundError` casi nunca significa "no está instalado en ningún lado": significa "no está en **el Python que estás usando**". Preguntar siempre qué Python.
> - El README es parte del código. Si la otra pareja se traba siguiendo tu README, ese paso falta o está mal en el README, no en la otra pareja.
> - Este módulo usa todo: entornos (M1), ramas e historia (M2), PR y revisión (M3). Nombralo explícitamente cuando aparezca: "esto es lo del Módulo 2".

### 7.5. Preguntas para la clase

- "¿Qué archivo leerían primero en un proyecto que no conocen?"
- "¿Qué hipótesis tienen para este error? ¿Cómo la descartarían en menos de un minuto?"
- "¿Por qué este proyecto anda en la máquina del autor?"

### 7.6. Errores típicos que vas a ver en los ejercicios

| Ej. | Error típico | Qué preguntar |
|---|---|---|
| 4.1 | Creer que `pandas>=2.0` fija la versión | "¿Es un piso o un techo?" |
| 4.2 | `uv sync` en un repo sin `pyproject.toml` | "¿Qué archivo lee `uv sync`?" |
| 4.3 | Leer `git ls-files` vacío como "la carpeta no existe" | "¿No existe o no está versionada?" |
| 4.4 | `pip install yaml` y variantes al azar: el paquete es `pyyaml` | "¿El nombre del `import` es el del paquete?" |
| 4.5 | Ruta relativa suelta (`"data/libros.csv"`) que depende del `cd` | "¿Desde dónde lo ejecutás?" |
| 4.6 | `uv add` fuera de un proyecto (`No pyproject.toml found`) | "¿Dónde está el `pyproject.toml`?" |
| 4.7 | Sacar `data/` del `.gitignore` y subir también el CSV de 900 MB | "¿Qué más entra con esa regla?" |
| 4.8 | Arreglar el README con comandos que solo andan en su máquina | "¿Lo probaste desde una carpeta nueva?" |
| Grad. 2 | `python main.py` en vez de `uv run python main.py` | "¿Qué Python corre eso?" |
| Grad. 3 | "No andaba, lo arreglé", sin mensaje textual ni prueba | "¿Cuál fue el error exacto?" |
| Grad. 6 | `print` sin salir: vuelve el traceback | "¿Qué pasa después del `print`?" |

### 7.7. Señales de que no entendieron y cómo reaccionar

| Señal | Qué está pasando | Qué hacer |
|---|---|---|
| "Ya instalé todo y sigue sin andar" | Python equivocado | `sys.executable` en voz alta; `uv run` |
| Parejas instalando sin anotar | Modo prueba y error | Pedir el diario de errores antes de ayudar: "mostrame tu hipótesis" |
| `FileNotFoundError` y cambian la ruta a la suya | Arreglan para su máquina, no para todos | Preguntar: "¿y en la mía?"; `pathlib` y `Path(__file__).resolve().parent` |
| El PR dice "arreglos" | No se escribió para otro lector | Plantilla del cuadernillo: qué cambia, por qué, cómo probarlo |

### 7.8. Cierre integrador y ticket de salida

1. **Cierre integrador**: en el pizarrón, entre todos, completar "mi proyecto es reproducible si..." (sección 9 del cuadernillo). Que dicten ellos.
2. **Ronda de 5 minutos**: "¿qué de lo que vimos en los cuatro módulos ya usaron en un TP real?". Anotá las respuestas para el registro docente: es dato del indicador de la propuesta.
3. **Bitácora**: entrada del Módulo 4 y una reflexión breve de todo el material complementario.
4. **Ticket** y anuncio de la encuesta final (semana 16, puede ser virtual).

### 7.9. Si sobra o falta tiempo

**Si sobra:** contenedores en 10 minutos (sección 7 del cuadernillo), solo como vidriera. O revisar en vivo un PR de una pareja con toda la clase, comentando con criterio y con cariño.

**Si falta:** el PR completo pasa a tarea y a la consulta aplicada. Lo que no se negocia es el método (diario de errores) y la prueba cruzada del README, aunque sea de 5 minutos. Si se pierde la clase de consulta entera, se traslada a las consultas de las semanas 10 a 14, sobre un TP real.

## 8. Atención de consultas: cómo resolver la duda de cada alumno

Este es el capítulo central de la guía. Los módulos se dictan una vez; las dudas aparecen todas las semanas, en la clase de consulta, en el foro, por mail y en el pasillo. Y cada duda bien atendida enseña más que un live coding entero, porque llega cuando al alumno le duele.

La meta no es que el error desaparezca: es que el alumno **salga sabiendo cómo encontrarlo solo la próxima vez**. Si la consulta termina con el problema resuelto y el alumno sin saber qué pasó, resolviste un ticket, no una duda.

> **Énfasis:** las manos del alumno en el teclado. Vos ponés las preguntas; el alumno pone los dedos. Si en algún momento estás tipeando en su máquina, algo salió mal (salvo la excepción de la sección 11: riesgo real de perder trabajo o de exponer un secreto).

### 8.1. El protocolo en ocho pasos

Sirve para una consulta de dos minutos y para una de veinte. Con la práctica, los pasos 1 a 4 se hacen en un minuto.

1. **Escuchar y pedir que muestre la pantalla.** "Contame qué querías hacer y mostrame dónde estás." No aceptes el relato de memoria ("me tiró un error rarísimo"): el error real casi nunca es el que se recuerda.
2. **Reproducir el error.** Que vuelva a ejecutar el último comando, tal cual. Si no se reproduce, ya aprendiste algo: el problema estaba en un paso anterior o en otra terminal.
3. **Leer el mensaje juntos, empezando por la última línea.** En Python, la última línea del *traceback* dice qué pasó; las anteriores, dónde. En Git, el mensaje suele traer la sugerencia (`hint:`) adentro. Que lo lea **él** en voz alta.
4. **Pedirle una hipótesis.** "¿Qué creés que está pasando?" Cualquier hipótesis sirve, incluso una equivocada: es la que se va a poner a prueba.
5. **Guiar con preguntas en lugar de tomar el teclado.** "¿Qué te dice `git status`?", "¿qué Python estás usando?", "¿en qué carpeta estás?". Si hay que mostrar algo, se muestra en **tu** pantalla o en el pizarrón, nunca en la suya.
6. **Verificar.** Que ejecute de nuevo lo que fallaba y vea que ahora anda. "Creo que ya está" no cuenta: cuenta la salida en pantalla.
7. **Que explique qué pasó.** En una o dos frases: "el error era que..., lo vi en..., lo arreglé con...". Si no puede explicarlo, la duda no está cerrada aunque el programa ande.
8. **Registrar la duda.** Una línea en la planilla de la sección 8.7. Treinta segundos. Es la materia prima del banco de dudas y del registro docente.

> **Decí:** "No te lo arreglo yo porque mañana, a las once de la noche, antes de la entrega, no voy a estar. Vamos a hacerlo de forma que lo puedas repetir solo."

> **Tiempo:** si una consulta individual pasa de 10 minutos en clase, anotala, dejale una pista y pasá a la siguiente. Volvés en cinco. Diez minutos con uno son diez minutos sin los otros catorce.

### 8.2. Preguntas diagnósticas por tipo de duda

Antes de proponer nada, ubicá de qué familia es la duda. Estas preguntas no son para que vos averigües la respuesta: son para que **el alumno** la encuentre al contestarlas.

**Entorno (Python, venv, uv)**

| Pregunta | Qué destapa |
|---|---|
| "¿Qué Python estás usando? Mostrame `which python` (o `where python` en Windows)." | Python del sistema en lugar del entorno |
| "¿El entorno está activado? ¿Qué dice el *prompt*?" | `ModuleNotFoundError` con el paquete instalado |
| "¿Instalaste con `uv add` o con `pip install` suelto?" | Dependencias que no quedaron en `pyproject.toml` |
| "¿En qué carpeta estás? Mostrame `pwd`." | Comandos corridos fuera del proyecto |
| "¿Qué pasa si corrés con `uv run`?" | Separar el problema del entorno del problema del código |

**Git local**

| Pregunta | Qué destapa |
|---|---|
| "¿Qué te dice `git status`?" | Casi todo: rama, cambios sin agregar, conflictos a medias |
| "¿Qué muestra `git log --oneline -5`?" | Commits que no están donde creía, HEAD desprendido |
| "¿Qué cambió desde el último commit que andaba? `git diff`." | El cambio que rompió |
| "¿En qué rama estás y en cuál querías estar?" | Trabajo hecho en la rama equivocada |
| "¿Hay algo en `.gitignore` que no debería estar, o al revés?" | `.venv` versionado o archivos que "desaparecen" |

**Remoto (GitHub, push, pull)**

| Pregunta | Qué destapa |
|---|---|
| "¿Qué dice `git remote -v`?" | Remoto mal configurado o repositorio ajeno |
| "¿Hiciste `pull` antes de empezar?" | Push rechazado por historias que divergen |
| "¿Cómo te autenticás: `gh`, token o SSH?" | `Authentication failed` por contraseña de la cuenta |
| "¿Qué dice exactamente el rechazo del push?" | `non-fast-forward` frente a permisos |
| "¿Lo que ves en la web es la misma rama que tenés local?" | Cambios subidos a otra rama |

**Conflicto**

| Pregunta | Qué destapa |
|---|---|
| "¿Qué archivos aparecen en `git status` como *both modified*?" | Dónde está el conflicto |
| "Entre `<<<<<<<` y `=======`, ¿de quién es ese código? ¿Y después?" | Si entiende qué es "lo mío" y "lo del otro" |
| "¿Cuál de las dos versiones tiene que quedar, o es una mezcla?" | La decisión, que es de contenido y no de Git |
| "¿Corriste el programa después de resolver?" | Conflictos "resueltos" que no compilan |

**Reproducibilidad (el proyecto de otro no corre)**

| Pregunta | Qué destapa |
|---|---|
| "¿Qué dice el README que hay que hacer? ¿Lo seguiste al pie de la letra?" | README incompleto o pasos salteados |
| "¿Hay `pyproject.toml` y `uv.lock`? ¿Corriste `uv sync`?" | Dependencias sin instalar o sin fijar |
| "¿Qué versión de Python pide el proyecto y cuál tenés?" | `.python-version` ignorado |
| "¿El error aparece en tu máquina y en la del autor?" | Rutas absolutas, archivos sin versionar, `.env` faltante |

**IA (la respuesta del asistente no anduvo o empeoró las cosas)**

| Pregunta | Qué destapa |
|---|---|
| "¿Qué le preguntaste exactamente? Mostrame el *prompt*." | Preguntas sin contexto ni mensaje de error |
| "¿Qué esperabas que hiciera ese comando antes de correrlo?" | Comandos ejecutados sin entenderlos |
| "¿Ese comando borra o reescribe algo? ¿Cómo lo sabés?" | `reset --hard`, `push --force`, `rm -rf` |
| "¿Podés probarlo primero en una carpeta de prueba?" | El hábito de experimentar sin riesgo |

> **Situación:** el alumno contesta "no sé" a todas las preguntas.
>
> Bajá una: en lugar de "¿qué Python estás usando?", "escribí `which python` y leeme lo que sale". Una pregunta que se contesta leyendo la pantalla siempre tiene respuesta.

### 8.3. La escalera de ayuda

No todas las dudas necesitan la misma ayuda. Empezá siempre por el escalón más bajo y subí de a uno.

| Escalón | Qué hacés | Ejemplo |
|---|---|---|
| 1. Pista mínima | Una pregunta o una palabra que apunta a dónde mirar | "Leé de nuevo la última línea del error." |
| 2. Pista fuerte | Nombrás el concepto o el comando, sin decir cómo aplicarlo | "Esto tiene que ver con qué Python está corriendo. Fijate en el cuadernillo 01, sección del entorno." |
| 3. Ejemplo paralelo | Mostrás en **tu** pantalla un caso análogo, no el suyo | Armás en `/tmp` un conflicto de juguete y lo resolvés en voz alta; después vuelve a su archivo |
| 4. Resolver juntos | Él tipea, vos dictás paso a paso y explicás cada uno | "Escribí `git restore --staged notas.py`. ¿Qué creés que hizo?" |

**Cuándo subir de escalón:**

- **Por tiempo**: si después de 3 o 4 minutos en un escalón no hay avance, subí uno. En la última media hora de la consulta, o con una entrega al día siguiente, se puede arrancar en el escalón 2.
- **Por frustración**: si aparece el "no sirvo para esto", el suspiro largo o la mirada al celular, subí un escalón ya. La frustración que se acumula no enseña: tapa.
- **Por riesgo**: si hay trabajo que se puede perder o un secreto expuesto, se salta directo al escalón 4.
- **Nunca más allá del 4**: no existe el escalón "lo hago yo". Aun en el 4, los dedos son del alumno.

> **Énfasis:** después de resolver en el escalón 3 o 4, bajá de nuevo: "ahora probá vos solo con este otro caso". Es lo que convierte la ayuda en aprendizaje.

### 8.4. Muchas consultas a la vez

En una clase de consulta con quince personas, lo normal es que haya cinco manos levantadas y dos ayudantes. Algunas reglas que ordenan el caos:

- **Cola visible.** Una columna en el pizarrón con los nombres en orden de llegada, o la tarjeta roja levantada. Se atiende en orden y todos ven cuándo les toca. Elimina la ansiedad de "¿se habrá olvidado de mí?" y la ventaja de quien insiste más fuerte.
- **Tarjetas.** La roja (necesito ayuda) se queda arriba mientras espera; mientras tanto, el alumno sigue con el banco de dudas o con otro ejercicio. La verde avisa que ya salió solo: se tacha de la cola.
- **Agrupar dudas iguales.** Si tres personas tienen el mismo error, frená dos minutos y resolvelo en el pizarrón **para todos**, con el protocolo en voz alta: leer el mensaje, hipótesis, prueba. Es más rápido que tres consultas y le sirve también a los que no preguntaron.
- **Parejas que se ayudan.** Antes de llamarte, se consulta a la pareja o a la mesa de al lado. Regla: quien ayuda lo hace con las manos en los bolsillos, igual que vos.
- **Ayudantes repartidos por zonas**, no por demanda: cada uno recorre su mitad del aula y también se acerca a quien no levantó la mano.

> **Situación:** hay ocho personas en la cola y faltan 20 minutos.
>
> Mirá la cola y agrupá: casi seguro hay dos o tres familias de error. Resolvé la más repetida en el pizarrón, mandá las que están en el banco de dudas a su entrada ("la 14, leela y en cinco minutos me contás") y atendé individualmente lo que queda.

> **Decí:** "Si alguien tiene el mismo error que acabamos de ver, levante la verde cuando le ande. Si sigue sin andar, la roja."

### 8.5. Consultas asincrónicas: foro y mail

Muchas dudas llegan fuera del horario, casi siempre la noche anterior a una entrega. Se atienden con los mismos principios, adaptados.

1. **Pedir la plantilla de "buena consulta"** del banco de dudas (06): qué quería hacer, qué comando corrió, el mensaje de error **completo y en texto** (no foto del monitor), qué probó y qué sistema usa. Muchas veces, al completarla, el alumno encuentra la respuesta solo. Eso no es una evasiva: es el objetivo.
2. **Responder con pasos, no con el archivo corregido.** "Corré `git status` y fijate si aparece *both modified*; si aparece, abrí ese archivo y buscá `<<<<<<<`." Nunca mandes el `.py` arreglado ni el comando mágico sin explicación.
3. **Pedir que confirme** qué pasó y cómo lo resolvió (los pasos 6 y 7 del protocolo, a distancia).
4. **Publicar la respuesta para todos**, en el foro, **sin datos personales**: ni nombres, ni usuarios de GitHub, ni rutas con el nombre de la persona (`C:\Users\juan.perez\...` pasa a `C:\Users\<usuario>\...`), ni fragmentos del TP que permitan identificar al grupo.

> **Situación:** un alumno manda por mail el proyecto comprimido con "no anda, ¿me lo arreglás?".
>
> No lo abras para arreglarlo. Respondé con la plantilla de buena consulta y una pregunta diagnóstica de la sección 8.2. Si a la segunda vuelta sigue trabado, invitalo a la próxima clase de consulta con la pantalla abierta.

> **Ojo:** si en una consulta aparece una clave, un token o una contraseña (en un `.env` pegado, una captura o un repositorio público):
>
> - Avisá de inmediato y en privado.
> - Pedí que la revoque.
> - No la reproduzcas en la respuesta pública.

### 8.6. Remitir al banco de dudas

El **Banco de dudas (06)** es el material del alumno para resolver problemas solo antes de consultar. La consulta tiene que empujar hacia él, no reemplazarlo.

- **Que aprenda a buscar su error ahí.** Antes de dar la respuesta, preguntá: "¿lo buscaste en el banco de dudas?". Si no, buscalo **con** él: copiar la última línea del error y buscarla en el PDF (`Ctrl+F`). La segunda vez lo va a hacer solo.
- **Si la duda está**, la respuesta es el número de entrada: "es la 14". Después, protocolo normal para verificar que la entrada alcanzó.
- **Si la duda no está**, es una buena noticia: el material tiene un hueco. Se redacta una entrada nueva (síntoma con el mensaje textual, causa, pasos para resolverla, cómo evitarla), se agrega al banco en una rama y queda registrada en el `CHANGELOG.md` del repositorio, como cualquier otro cambio (sección 15.2).
- **Si la entrada existía pero no sirvió**, también se corrige: el mensaje estaba distinto, faltaba el caso de Windows, el paso era ambiguo.

Así cada consulta alimenta el material, y el material le ahorra consultas a la cohorte siguiente. Es el ciclo de mejora de la investigación-acción: diagnosticar (la planilla), intervenir (la entrada nueva), reflexionar (¿bajaron las consultas sobre ese tema?) y reformular.

> **Decí:** "Tu error no estaba en el banco. Felicitaciones: el año que viene alguien lo va a resolver solo gracias a vos."

### 8.7. Plantilla de registro de consultas

Una fila por consulta. Una planilla compartida entre docentes y ayudantes, en un lugar privado (aunque no lleve nombres, el contexto puede identificar a alguien).

| Fecha | Módulo | Síntoma (mensaje o descripción breve) | Causa | Minutos | Escalón | ¿Estaba en el banco? |
|---|---|---|---|---|---|---|
| 2026-04-08 | 1 | `ModuleNotFoundError: No module named 'rich'` | Python del sistema, entorno sin activar | 4 | 1 | Sí (entrada 3) |
| 2026-04-22 | 3 | Push rechazado, `non-fast-forward` | No hizo `pull` antes de empezar | 7 | 2 | Sí, pero no lo buscó |
| 2026-04-22 | 3 | Conflicto en `notas.py` tras `pull` | Los dos editaron la misma función | 12 | 3 | No: entrada nueva |

Lo que se mira al final de cada mes, y lo que pasa al registro docente (sección 15):

- Las tres causas más frecuentes y si están en el banco.
- Los minutos totales en problemas de entorno (es el indicador de línea de base del checklist de la sección 2).
- Cuántas consultas llegaron al escalón 4: si son muchas sobre un mismo tema, el problema está en cómo se dictó el módulo, no en los alumnos.
- Cuántas dudas estaban en el banco y no se buscaron: si son muchas, hay que enseñar a usarlo, no escribir más entradas.

### 8.8. Errores al atender dudas

| Error | Cómo se ve | Antídoto |
|---|---|---|
| Resolver por el alumno | Le pedís el teclado "un segundito" y en diez segundos anda; él no sabe qué pasó | Las manos del alumno en el teclado; si hay que mostrar, en tu pantalla y en un ejemplo paralelo |
| Decir "es fácil" | Para quien no le sale, "es fácil" significa "y vos no podés" | "Es un error muy común", "a todos nos pasó", "este mensaje confunde a cualquiera" |
| Ignorar al que no pregunta | La cola se llena con los mismos tres y hay alguien trabado en silencio | Recorrer el aula sin esperar la tarjeta; preguntar "¿qué te dice `git status`?" a quien no levantó la mano |
| Responder solo al más rápido | Contestás al primero que grita la respuesta y la clase aprende que pensar en voz alta no vale | Esperar diez segundos; pedir la respuesta a otra persona; "anotalo y lo comparamos" |
| Dar la respuesta antes de la pregunta | Reconocés el error de lejos y lo decís antes de que lo lea | Aunque lo sepas, el protocolo: leer, hipótesis, prueba |
| Cerrar sin verificar | "Con eso debería andar" y te vas | Paso 6: que lo ejecute y lo veas andar |

> **Inseguridad:** "Me da vergüenza preguntar algo tan básico delante de todos."
>
> **Respuesta sugerida:** "Las dudas básicas son las que más se repiten: si la tenés vos, la tienen otros tres. Y si preferís, la cola también se atiende en tu lugar, sin público."

## 9. Manual de situaciones

No se lee de corrido: se busca. Regla general: **primero el estudiante lee el mensaje en voz alta**, después la hipótesis, después la solución, aunque sepas la respuesta al primer vistazo.

### 9.1. Situaciones técnicas

> **Situación:** en la máquina del laboratorio no se puede instalar `uv` porque "no hay permisos de administrador".

1. El instalador oficial de `uv` instala en la carpeta del usuario y **no** pide admin: probá el comando del cuadernillo 01 (sección 3.3) sin `sudo`.
2. Si un proxy bloquea `astral.sh`: `python -m pip install --user uv` y después `python -m uv --version`.
3. Si nada anda, `python -m venv .venv` tampoco pide admin: ese día trabaja con `venv` y `requirements.txt`. Anotalo y pedí que instalen `uv` en la imagen del laboratorio.

> **Situación:** PowerShell no deja activar el entorno: "running scripts is disabled on this system".

1. Es una política de Windows, no un error del estudiante.
2. Lo más simple: no activar. `uv run main.py` no lo necesita.
3. Si hace falta: `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser` (sin admin). Si el dominio lo bloquea, `cmd` con `.venv\Scripts\activate.bat` o Git Bash con `source .venv/Scripts/activate`.

> **Situación:** la computadora del laboratorio se reinicia (o está "congelada") y se pierde todo lo hecho.

1. Avisalo al principio de cada clase si sabés que las máquinas se restauran.
2. En M1 y M2, antes del cierre, copiar la carpeta (sin `.venv`, con `.git`) a un pendrive o mandarla comprimida por mail. Desde M3, `git push` después de cada paso.
3. Si ya se perdió: el proyecto de práctica se rehace en 10 minutos con el cuadernillo; mientras, sigue con su pareja. La configuración de Git también se pierde: repetirla al empezar.

> **Situación:** el estudiante commiteó `.venv` (o `__pycache__`) y `git status` muestra miles de archivos.

1. Sin drama: le pasa a casi todos la primera vez.
2. `echo ".venv/" >> .gitignore`, `git rm -r --cached .venv` y `git commit -m "Deja de versionar el entorno virtual"`.
3. Si ya se subió, `git push`. No reescribas la historia por esto en un TP.

> **Situación:** alguien subió una clave real (de OpenAI, de una base de datos, un token) a un repositorio público.

1. Calma y velocidad, en privado. **Primero, revocar o rotar la clave** en el sitio que la emitió: es lo único que protege de verdad.
2. Clave nueva en un `.env` local; `git rm --cached .env`, `.env` al `.gitignore`, `.env.example` sin valores, commit y push. Limpiar el historial es opcional y no reemplaza el paso 1.
3. Después: "Esto le pasa a gente con años de experiencia. Lo hiciste bien: lo detectaste y lo revocaste."

> **Situación:** el estudiante tiene un conflicto, ve los marcadores `<<<<<<<` y se paraliza: "rompí todo".

1. Sentate al lado sin tomar el teclado. "No rompiste nada: Git te está haciendo una pregunta. Y `git merge --abort` deja todo como antes."
2. `git status` (`both modified`), abrir el archivo, señalar lo mío, el separador y lo del otro.
3. "¿Qué querés que haga el programa?" Si la otra versión es de su pareja, que la llame. Editar, borrar marcas, `git add`, `git commit`, correr el programa.

> **Situación:** Vim lo atrapó y está apretando teclas al azar.

1. "Soltá el teclado un segundo." Después `Esc` dos o tres veces, `:q!` y `Enter`.
2. Si estaba en un commit, se aborta: repetir con <kbd>i</kbd>, mensaje, `Esc`, `:wq`. Si dice `recording @q`, <kbd>q</kbd> lo corta.
3. Si no quiere Vim nunca más: `git config --global core.editor "nano"` (o `"code --wait"`, `"notepad"`). Es legítimo.

> **Situación:** no puede entrar a GitHub porque perdió el segundo factor.

1. Si guardó los códigos de recuperación, entra con uno.
2. Si no: ese día trabaja como colaborador en el repo y la compu de su pareja, y figura con `Co-authored-by: Nombre <mail>` al final del mensaje de commit.
3. La recuperación de cuenta se hace fuera de clase y puede tardar días; si no hay forma, cuenta nueva.

> **Situación:** un estudiante no tiene computadora (o no la pudo traer).

1. La encuesta diagnóstica pregunta por equipo: reservá máquinas del laboratorio.
2. Si no hay, pareja con rotación de teclado cada 10 minutos y `Co-authored-by:` en los commits. La bitácora puede ir en papel.
3. No lo trates como un caso especial frente a la clase.

> **Situación:** se cae internet en el aula (o no hay Wi-Fi para todos).

1. M1 y M2 funcionan casi enteros sin red: Git es local; si `uv` ya bajó un paquete, `uv add --offline rich` usa la caché.
2. M3: remoto local con `git init --bare` en una carpeta compartida o pendrive (anexo 17.3). Los PR quedan para la consulta siguiente.
3. M4: el repo de práctica viaja por pendrive (es una carpeta con su `.git`).

> **Situación:** en el aula hay Windows, macOS y Linux mezclados y cada uno ve algo distinto.

1. En Windows, recomendá **Git Bash**: los comandos de los cuadernillos funcionan casi iguales.
2. Tené presentes las tres diferencias que más aparecen: activar el entorno, borrar carpetas (`rm -rf` frente a `Remove-Item -Recurse -Force`) y `python3` frente a `py`. Decí "en Windows esto cambia" cada vez.
3. Armá parejas mixtas: comparar salidas es aprendizaje.

> **Situación:** en Windows, `python` abre la Microsoft Store o dice que no existe.

1. Es el alias de la tienda. Probá `py --version`.
2. Con `uv` no hace falta el Python del sistema: `uv python install 3.12` y `uv run`.
3. Para apagar el alias: Configuración, Aplicaciones, Alias de ejecución de aplicaciones.

> **Situación:** al hacer push aparece `Authentication failed` con una contraseña que "es la correcta".

1. GitHub no acepta la contraseña de la cuenta por HTTPS: necesita token o `gh`.
2. `gh auth login` (sección 5.2 del cuadernillo 03), con la herramienta de teclas pausada; o un token personal pegado como contraseña.
3. En Windows, si quedó una credencial vieja: Administrador de credenciales, borrar `git:https://github.com`.

> **Situación:** un estudiante quedó en *detached HEAD* y "desaparecieron" sus commits.

1. `git status` lo dice: `HEAD detached at ...`. Sin commits nuevos: `git switch main`.
2. Con commits nuevos: `git switch -c rescate` antes de salir, y después `merge`.
3. Si ya salió: `git reflog` muestra el hash; `git switch -c rescate <hash>`.

> **Situación:** hizo `git init` en la carpeta personal y ahora todo su disco aparece en `git status`.

1. `git rev-parse --show-toplevel` dice dónde está la raíz del repo.
2. Borrar **solo** ese `.git` (`rm -rf ~/.git`), con el estudiante al lado, leyendo el comando en voz alta y verificando la ruta dos veces.
3. `git init` dentro de la carpeta del proyecto.

### 9.2. Situaciones de aula

> **Situación:** un estudiante va muy adelantado, termina en 15 minutos y se aburre (o hace el trabajo de los demás).

1. Reconocelo y dale los desafíos (graduados 8 y 9 del 02, 6 y 7 del 03, contenedores).
2. Co-instructor con reglas: ayuda a otra pareja con las manos en los bolsillos, con preguntas.
3. Que cuente en el cierre el atajo que encontró. No lo uses como ayudante permanente: también vino a aprender.

> **Situación:** un estudiante va muy atrás, todavía está instalando cuando los demás ya commitean.

1. El ayudante se sienta 5 minutos con él. Si no sale, trabaja en la máquina de su pareja y la instalación se resuelve en la consulta.
2. Recortá el objetivo, no la dignidad: "hoy, si sale un commit entendido, es un éxito".
3. Recordale que el cuadernillo y la consulta siguiente existen para eso.

> **Situación:** alguien no habla nunca ni levanta la tarjeta roja, aunque se nota que está trabado.

1. No lo expongas con una pregunta frente a todos.
2. Pasá por su lugar y preguntá algo concreto: "¿qué te dice `git status`?" (mejor que "¿entendés?").
3. Dale el rol de dictar a su pareja y leé su ticket de salida con atención.

> **Situación:** alguien copia la solución de la IA sin entenderla (por ejemplo, `git reset --hard origin/main`).

1. Sin sospecha ni sermón: "¿qué esperás que haga? ¿qué pasa con tus cambios?".
2. Si no sabe, que lo pruebe primero en una carpeta de prueba.
3. Que lo anote en la bitácora según la guía de IA (sección 14): la decisión tiene que ser suya.

> **Situación:** una pareja no funciona: uno hace todo y el otro mira el celular, o discuten, o uno corrige con mala onda.

1. Intervení con la regla, no con la persona: "cambien de rol cada 10 minutos".
2. Si persiste, rearmá parejas sin escena. Si hay falta de respeto, hablalo en privado y en el momento.
3. Anotalo en el registro para armar mejor las parejas.

> **Situación:** vinieron cinco personas en lugar de quince.

1. Se da la clase igual, con más participación: cada uno dicta un comando del live coding.
2. Cada módulo vale por sí solo: publicá el resumen en el aula virtual.
3. Preguntá sin culpar qué pasó (horario, difusión, parcial de otra materia) y registralo.

> **Situación:** es semana de parcial de otra materia y llegan cansados pidiendo "¿podemos ver el TP?".

1. Si traen un problema real del TP, **ese es el problema de arranque de hoy**: resolvelo con las herramientas del módulo.
2. Núcleo del módulo en 60 minutos y 30 de consulta aplicada.
3. La tarea entre clases, opcional esa semana.

> **Situación:** te trabás en vivo: un comando no hace lo que esperabas y no sabés por qué.

1. No lo escondas: es un error real, el mejor material de la clase. "Esperaba X, salió Y. Mi hipótesis es... ¿alguien tiene otra?"
2. Si en 3 minutos no sale: "lo anoto y lo resuelvo para la próxima", y seguí con la carpeta de respaldo.
3. En la clase siguiente, contá qué era.

> **Situación:** un estudiante que sabe mucho corrige al docente frente a todos, con tono sobrador.

1. Si tiene razón, "gracias". Si no, probalo en vivo: decide la terminal, no la jerarquía.
2. "¿Te animás a mostrar cómo lo hacés vos en 2 minutos?" Muchas veces es ganas de ser reconocido.
3. Si el tono afecta al resto, hablalo en privado.

> **Situación:** surge un comentario burlón ("eso lo sabe hasta mi abuela") o sexista ("las chicas no se llevan con la terminal").

1. Cortalo en el momento, sin escándalo ni ironía: "Acá nadie se ríe de lo que otro no sabe".
2. Volvé a la tarea enseguida para no poner a la persona afectada en el centro.
3. Después, en privado con quien lo dijo y, si quiere, con quien lo recibió. Si se repite, a la cátedra.

## 10. Inseguridades de los estudiantes

Muchas de estas frases no se dicen en voz alta: aparecen en el ticket de salida, en la bitácora o en la cara. Las respuestas son sugerencias para decir con tus palabras. Tres reglas: **no minimizar** ("eso es fácil"), **no exagerar la empatía** (suena a lástima) y **siempre una acción práctica**: la inseguridad baja haciendo algo pequeño que sale bien.

> **Inseguridad:** "La terminal me da miedo. Es una pantalla negra que no me dice nada."

> **Respuesta sugerida:** "Tiene sentido: no tiene botones que te muestren qué se puede hacer. Pero hace exactamente lo que le pedís. Probemos tres comandos que no pueden romper nada: `pwd`, `ls` y `cd`."
>
> *Acción:* que los escriba y diga en voz alta qué contestó la máquina, con la referencia rápida del cuadernillo 00 abierta.

> **Inseguridad:** "Voy a romper algo. Si toco un comando mal se me borra todo."

> **Respuesta sugerida:** "Casi nada de lo que hacemos borra cosas. Los dos comandos que sí pueden (`rm` y `git reset --hard`) te los señalo cuando aparezcan. Y Git existe justamente para romper y volver."
>
> *Acción:* que rompa algo a propósito en un proyecto de prueba y lo recupere con `restore` o `revert`.

> **Inseguridad:** "Todos saben menos yo."

> **Respuesta sugerida:** "Lo que ves es que otros tipean rápido, no lo que saben. La mayoría vio esto en primero y no lo volvió a usar. Cuando miremos la encuesta, fijate cuántos marcaron lo mismo que vos."
>
> *Acción:* mostrá, anonimizado, un resultado de la encuesta que muestre la duda compartida, y armá pareja con alguien de ritmo parecido.

> **Inseguridad:** "Me da vergüenza preguntar."

> **Respuesta sugerida:** "Para eso está la tarjeta roja: la levantás y voy, sin que digas nada en voz alta. Y si preguntás, ayudás a otros tres que no se animaron."
>
> *Acción:* en la primera clase de consulta, preguntá vos algo "básico" en voz alta para habilitar, y usá el ticket de salida como canal anónimo.

> **Inseguridad:** "No soy de sistemas. Yo vine por la inteligencia artificial, no por esto."

> **Respuesta sugerida:** "Todo proyecto de IA que vas a tocar vive en un repo, tiene un entorno con dependencias y lo hace un equipo. Estas herramientas son la cocina donde se hace la IA."
>
> *Acción:* mostrá el `pyproject.toml` y el historial de un proyecto de IA conocido, y señalá lo mismo que acaban de usar.

> **Inseguridad:** "La IA lo hace mejor que yo. ¿Para qué aprendo esto?"

> **Respuesta sugerida:** "La IA te da el comando. No te dice si es el correcto para tu caso ni qué hacer cuando falla. Es muy buena ayudante para quien sabe qué pedirle y qué revisar."
>
> *Acción:* que le pregunte a la IA por un problema del módulo y, antes de ejecutar, te explique qué va a hacer la respuesta.

> **Inseguridad:** "Git es demasiado para un TP de tres semanas."

> **Respuesta sugerida:** "Para un TP alcanzan cuatro comandos: `status`, `add`, `commit` y `log`. Y la primera vez que recuperes una versión que andaba la noche antes de la entrega, me vas a escribir para agradecer."
>
> *Acción:* versionar el TP actual con tres commits esta semana. Solo eso.

> **Inseguridad:** "Si me equivoco en el repo público, todos lo van a ver."

> **Respuesta sugerida:** "Sí, y está bien: todos los repos públicos están llenos de errores y arreglos. Lo que se ve bien es corregir con un buen mensaje. Y para practicar sin público, el repo puede ser privado."
>
> *Acción:* mostrá un historial real con commits "Fix typo" o reverts, mejor si es el tuyo.

> **Inseguridad:** "No entiendo inglés técnico. Los mensajes de error no los entiendo."

> **Respuesta sugerida:** "Git y Python usan siempre las mismas veinte palabras: *not found*, *rejected*, *conflict*, *permission denied*. En dos clases las reconocés."
>
> *Acción:* armá con la clase un glosario de mensajes en el pizarrón a medida que aparecen.

> **Inseguridad:** "Soy mujer en un aula de varones y no me animo a preguntar ni a tipear frente a ellos."

> **Respuesta sugerida (en privado):** "Gracias por decírmelo. Tu lugar acá es el mismo que el de cualquiera y, si en algún momento sentís que no, quiero saberlo. Armamos tu pareja con alguien con quien estés cómoda, y con la tarjeta roja voy sin que tengas que hablar delante de todos."
>
> *Acción:* cuidá quién tiene la palabra y el rol de dictar, cortá en el momento cualquier comentario descalificador y nombrá sus aportes con su nombre. No la pongas de ejemplo "de mujer en tecnología" si no lo pidió.

> **Inseguridad:** "Ya lo vi en primero y no me acuerdo de nada. Debería saberlo."

> **Respuesta sugerida:** "Es lo esperable: lo que no se usa se olvida, y en primero no tenías un problema que lo necesitara. No hay que acordarse: hay que saber dónde buscarlo."
>
> *Acción:* que tenga la referencia rápida del cuadernillo abierta y busque ahí antes de preguntar.

> **Inseguridad:** "Linux no es para mí. Yo uso Windows y no pienso cambiar."

> **Respuesta sugerida:** "No hace falta que cambies: todo el material funciona en Windows. Lo que sí vas a encontrar es Linux en los servidores donde corre la IA."
>
> *Acción:* decí en voz alta la variante de Windows cada vez que cambie, y armá pareja con alguien de Windows la primera vez.

> **Inseguridad:** "Mis mensajes de commit son horribles, me da vergüenza mi historial."

> **Respuesta sugerida:** "Todo el mundo empezó con commits que decían 'asd'. No se corrige el pasado: se escribe mejor el próximo."
>
> *Acción:* que escriba el próximo commit con título en imperativo (ejercicio 2.8) y elogiá ese commit concreto.

> **Inseguridad:** "Tengo miedo de romper el trabajo de mi compañero si hago push."

> **Respuesta sugerida:** "Es un miedo sano, y Git está de tu lado: si el remoto tiene algo que no tenés, el push se rechaza. Lo único que pisa es `--force`, y no lo usamos."
>
> *Acción:* que provoque un push rechazado a propósito en el ejercicio de parejas.

> **Inseguridad:** "Los conflictos me paralizan. Veo esas flechitas y no sé qué hacer."

> **Respuesta sugerida:** "Un conflicto es Git preguntándote '¿cuál de las dos querés?'. No es un error tuyo. Y `git merge --abort` vuelve todo como estaba."
>
> *Acción:* el ejercicio 3.7, o el script `conflicto.sh` del anexo 17.3, resuelto tres veces seguidas: a la tercera es rutina.

> **Inseguridad:** "Vim es para genios. Nunca lo voy a usar."

> **Respuesta sugerida:** "No necesitás usarlo: necesitás saber salir, `Esc` y `:q!`. Si después te gusta, genial; si no, cambiás el editor de Git."
>
> *Acción:* un commit con Vim, una vez (ejercicio 1.7), y después que decida.

> **Inseguridad:** "Si pregunto algo básico van a pensar que no merezco estar en tercer año."

> **Respuesta sugerida:** "Las preguntas básicas son las más difíciles de hacer y las que más sirven. Yo todavía busco cosas que uso todas las semanas."
>
> *Acción:* respondé al inicio de la consulta siguiente las preguntas de los tickets, sin decir de quién eran.

> **Inseguridad:** "No tengo tiempo. Trabajo y curso, no puedo sumar otra cosa."

> **Respuesta sugerida:** "No te sumamos exigencias: las tareas son de 30 a 45 minutos y no son condición para venir. La idea es recuperar el tiempo que hoy perdés peleando con el entorno."
>
> *Acción:* priorizá con esa persona los módulos 1 y 3, y señalale los cuadernillos para lo demás.

> **Inseguridad:** "Copio los comandos pero no entiendo qué hacen. Me siento un fraude."

> **Respuesta sugerida:** "Que te des cuenta quiere decir que estás mirando. Antes de dar `Enter`, decime qué esperás que pase. Si acertás, lo entendiste; si no, aprendiste algo."
>
> *Acción:* que complete el campo "qué predije" de la bitácora para dos comandos de la clase.

> **Inseguridad:** "Yo programo bien, pero esto de las herramientas no me sale. Es perder tiempo."

> **Respuesta sugerida:** "Son dos saberes distintos, y el segundo se aprende usándolo. Lo que hoy te cuesta 20 minutos, en tres semanas te cuesta 20 segundos."
>
> *Acción:* dale el graduado 8 del cuadernillo 02 (encontrar el commit que rompió un test).

> **Inseguridad:** "Mi pareja sabe más y no me deja tipear. Yo solo miro."

> **Respuesta sugerida (a la pareja):** "Acá el teclado rota cada 10 minutos, y el que sabe más dicta. Dictar es más difícil: tenés que poder explicar."
>
> *Acción:* anunciá en voz alta para todo el grupo "¡cambio de teclado!" cada 10 minutos.

## 11. Errores del docente a evitar

Todos los cometemos. La tabla sirve para reconocerlos a tiempo, no para culparse.

| Error | Cómo se ve | Antídoto |
|---|---|---|
| Maldición del conocimiento | "Hacé un commit" te parece una acción; para quien empieza son cinco decisiones | Ensayá el guion en una cuenta de usuario limpia; desactivá alias y prompt "tuneado"; preguntá "¿qué esperan que pase?" antes de ejecutar |
| Ir rápido | La clase mira o tipea, pero no las dos cosas | Un comando por vez; esperá tarjetas verdes de la **mayoría**; contá hasta cinco después de cada salida |
| Tipear sin narrar | Live coding como video sin audio | Decí qué vas a hacer y por qué *antes* de tipear; nombrá las teclas ("Escape, dos puntos, w, q"); narrá la hipótesis cuando algo falla |
| Resolver por el alumno | Agarrás el teclado y lo arreglás en diez segundos | Manos en los bolsillos; preguntas en lugar de respuestas; si hay que mostrar, en **tu** pantalla. Excepción: riesgo real de perder trabajo (`rm -rf` mal apuntado, un secreto público) |
| Jerga sin explicar | *Staging*, *HEAD*, *upstream*, *fast-forward* sin definir | Definición en una frase y analogía la primera vez ("HEAD es el 'usted está aquí' del mapa"); glosario en el pizarrón; no traducir forzado |
| Preguntar "¿se entiende?" | Nadie dice que no | Pedí que muestren: "¿qué les dice `git log`?" |
| Elogiar la velocidad | El resto entiende que lo importante es ser rápido | Elogiá el método: "qué bueno que leíste el error antes de buscar" |
| Comerse el cierre o llenar el silencio | El cierre desaparece; nadie piensa | Cortá el live coding, no el cierre; después de una pregunta, esperá diez segundos |

## 12. Evaluación formativa

Las clases de consulta y los ejercicios no tienen nota: la evaluación ahí es formativa y sirve para dar devoluciones y para que cada uno se ubique. La instancia donde se evalúa es la **defensa del TP**, con la guía de defensas (`Defensa_TP_guia_docente`) y la misma rúbrica de tres niveles; cómo pesa dentro de la nota del TP lo decide la cátedra. Si la cátedra incorporó el ejercicio de Git en un TP, el **historial de commits del TP** es el instrumento principal, con peso bajo en la nota del TP.

### 12.1. Qué mirar en el historial de commits

Un historial se lee en dos minutos con estos comandos (sobre un clon del repo del equipo):

```bash
git log --oneline --graph --all | head -40
git shortlog -sn --all
git log --pretty=format:'%ad %an %s' --date=short | head -30
git log --stat -5
```

| Qué mirar | Qué preguntarse | Señal de alarma |
|---|---|---|
| Frecuencia | ¿Hay commits a lo largo de las semanas o todo el último día? | Un solo commit gigante "TP terminado" |
| Autoría | ¿Aportan todos los integrantes? | Un integrante con cero commits (puede ser legítimo: preguntar) |
| Mensajes | ¿Se entiende la historia leyendo solo los títulos? | "asd", "cambios", "final", "final2" |
| Tamaño | ¿Cada commit hace una cosa? | Commits que tocan 30 archivos sin relación |
| Qué se versiona | ¿Hay `.venv`, `__pycache__`, `.env`, datos pesados? | Entorno o secretos en el repo |
| Ramas y PR | ¿Se trabajó en ramas? ¿Hay PR con revisión? | Todo directo a `main` en un equipo de tres |
| Recuperaciones | ¿Hay `revert` o arreglos explícitos? | Ninguno no es alarma; muchos sin explicación, sí |

> **Énfasis:** el historial muestra el proceso, no el talento. Un equipo con commits torpes pero frecuentes y honestos está mucho mejor que uno con un único commit perfecto. Mirá la tendencia, no la foto.

> **Ojo:** cero commits de alguien no prueba que no trabajó.
>
> - Pudo dictar, programar en pareja o commitear desde la cuenta del otro.
> - Antes de concluir, preguntá.
> - Para eso está `Co-authored-by:`.

### 12.2. Rúbrica breve de tres niveles

Se comparte con los estudiantes desde la primera clase de consulta. Versión resumida de la rúbrica de la propuesta, con los criterios que el material trabaja en forma directa:

| Criterio | En proceso | Logrado | Autónomo |
|---|---|---|---|
| Entornos y dependencias | Instala siguiendo una receta | Reproduce un proyecto ajeno con su entorno | Diagnostica fallas y deja el proyecto reproducible para otros |
| Git individual | Hace commits sueltos | Historial legible; recupera versiones | Usa ramas para organizarse y explica sus decisiones |
| Git colaborativo | Publica y trae cambios con ayuda | Abre y revisa PR, resuelve conflictos | Coordina al equipo y revisa con comentarios que enseñan |
| Terminal | Ejecuta comandos con la guía a mano | Se mueve y ejecuta sus programas sin ayuda | Resuelve problemas de permisos o rutas y ayuda a otros |
| Documentación | Anota qué hizo | Anota qué probó, qué falló y por qué eligió | Justifica sus decisiones ante otros |
| Uso de la IA | Pide la solución directamente | Explica el problema, usa la IA para entender y adapta | Verifica, descarta lo que no sirve y registra por qué |

### 12.3. Cómo dar devoluciones

- **Pronto y concreto**: en la consulta aplicada siguiente, sobre un commit, un mensaje o un PR ("este commit mezcla dos cosas; ¿cómo lo partirías?").
- **Con la rúbrica a la vista y una cosa a la vez**: un punto fuerte y un paso siguiente.
- **Por el canal del oficio**: un comentario en el PR o en el commit, para que practiquen recibir revisiones.
- **Nunca sobre la bitácora como juicio**: se lee para ajustar la enseñanza, no para corregir a la persona.

Fórmula que funciona:

> **Decí:** "Vi que [algo concreto que hizo bien]. Eso sirve porque [por qué importa]. Para el próximo, probá [un paso concreto]. ¿Te parece?"

## 13. Contrato de trabajo y evaluación

Este capítulo es la versión para el equipo docente de **Contrato de trabajo y evaluación (07)**, que es el documento que reciben los estudiantes. Acá figura lo mismo con el "cómo" agregado: qué mirar, cómo devolver y qué hacer cuando algo se tuerce.

Leé primero el 07: lo que prometés en esta guía tiene que coincidir con lo que el estudiante leyó. La rúbrica transversal por criterio ya está en la sección 12.2; acá se la baja a cada módulo.

### 13.1. Qué se pretende que el estudiante sepa y pueda hacer

No se busca que memorice comandos. Se busca que pueda resolver, con sus manos, la situación que abrió cada módulo. Cada resultado esperado tiene un verbo que se puede observar y una evidencia que lo muestra.

| Módulo | Resultado esperado (al terminar, el estudiante...) | Evidencia |
|---|---|---|
| **Referencia rápida (00)** | Se mueve por carpetas con la terminal y sale de Vim sin ayuda. | Observación en la consulta: abre, edita y cierra un archivo con Vim. |
| **Módulo 1** | Crea un entorno virtual, reconstruye uno borrado y justifica qué se versiona y qué no. | Repositorio con al menos tres commits legibles y el entorno reconstruido en la consulta. |
| **Módulo 2** | Lee un historial, compara versiones, recupera una que andaba y prueba una idea en una rama antes de integrarla. | Repositorio con commits claros, una versión recuperada y una rama integrada. |
| **Módulo 3** | Publica cambios en GitHub, revisa un pull request y resuelve un conflicto conversando con su pareja. | Un PR propio revisado, uno ajeno revisado y un conflicto resuelto. |
| **Módulo 4** | Reproduce un proyecto ajeno, diagnostica el primer error con una hipótesis y propone una mejora con un PR. | Proyecto corriendo en su máquina, diario de errores y un PR con descripción y pasos para probarlo. |

### 13.2. Qué se evalúa y qué no

En las consultas la evaluación es formativa: sirve para dar devoluciones y para que cada uno se ubique. Las consultas y los ejercicios no tienen nota; la evaluación es la defensa del TP, con la misma rúbrica.

- **Se evalúa el razonamiento y el proceso**: qué probó, qué esperaba y qué aprendió cuando no salió.
- **Se evalúa la evolución**: la referencia es el estudiante unas semanas antes, no su compañero.
- **No se penaliza el error**: un error leído, explicado y corregido vale más que un comando acertado de casualidad.
- **No se evalúa la velocidad ni la memoria**: la referencia rápida y el banco de dudas están para usarse.
- **No se usa para vigilar**: la bitácora se lee para ajustar la enseñanza, no para juzgar a la persona.

Si la cátedra incorporó el ejercicio de Git en un TP, el historial de commits de ese TP sigue la regla de la sección 12.1: peso bajo, y se mira la tendencia.

### 13.3. Instrumentos y evidencias

Las cinco evidencias valen aunque no estén perfectas. Ninguna alcanza sola: se cruzan.

| Instrumento | Qué muestra | Cuándo se mira |
|---|---|---|
| Historial de commits | Frecuencia, autoría, mensajes y decisiones de ramas | Entre consultas, sobre un clon del repo |
| Ejercicios | Qué subproblemas resolvió y con qué estrategia | Durante la práctica en parejas |
| Bitácora | Hipótesis, pruebas, lo que descartó y por qué | Al cierre de cada módulo |
| Ticket de salida | Una cosa aprendida y una confusa | Al final de cada consulta |
| Observación en la consulta | Cómo lee un error y qué pregunta antes de actuar | Mientras recorrés las parejas |

Anotá lo observado en la planilla de la sección 8.7 o en el registro de la sección 15.1. Una frase concreta vale más que una impresión general.

### 13.4. Rúbrica de tres niveles, por módulo

Los niveles son **en proceso**, **logrado** y **autónomo**. Estar en proceso es el punto de partida normal de casi todos: describe un recorrido, no una etiqueta.

| Módulo | En proceso | Logrado | Autónomo |
|---|---|---|---|
| Módulo 1 | Instala y activa el entorno siguiendo la receta del cuadernillo. | Borra y reconstruye el entorno con un comando; su `.gitignore` deja afuera `.venv`. | Diagnostica por qué un entorno ajeno no arma y explica qué conviene versionar. |
| Módulo 2 | Hace commits sueltos y usa `restore` o `revert` con ayuda. | Lee `log` y `diff` antes de volver atrás y elige la forma de deshacer según el caso. | Usa ramas para probar ideas, escribe mensajes que otro entiende y explica por qué no usó `reset`. |
| Módulo 3 | Publica y trae cambios con ayuda. | Abre un PR con descripción, revisa el de otro y resuelve un conflicto hablando con su pareja. | Coordina al equipo, deja comentarios que enseñan y evita secretos en el repositorio sin que se lo recuerden. |
| Módulo 4 | Sigue el método con ayuda y anota los errores. | Anota error textual, hipótesis y prueba antes de arreglar; deja el proyecto reproducible. | Mejora el README hasta que otra pareja lo sigue sin ayuda y propone un PR justificado. |

Para la referencia rápida (00) alcanza con la observación: en proceso si necesita la guía para salir de Vim, logrado si sale solo, autónomo si ayuda a otro sin tomarle el teclado.

### 13.5. Cómo dar devoluciones

La regla general está en la sección 12.3. Para que sea ágil, usá una plantilla de tres líneas:

1. **Lo que vi:** un hecho concreto, sin adjetivos ("hiciste cuatro commits en tres días").
2. **Por qué sirve:** qué ganó el proyecto o él con eso ("podés volver a cualquiera de esos puntos").
3. **Próximo paso:** una sola cosa para probar ("el próximo mensaje, en imperativo y de menos de 50 caracteres").

Dos reglas más:

- **Un punto fuerte y un paso siguiente**, nunca una lista de defectos.
- **Por escrito si es sobre un commit o un PR**, en el mismo lugar donde está el trabajo.

### 13.6. Contrato de comportamiento de la clase de consulta

Estos acuerdos valen para la clase de consulta, el foro y los repositorios compartidos. Son ocho, y cada uno viene con su porqué:

| Acuerdo | Porqué |
|---|---|
| **Respeto, siempre** | Nadie se ríe de lo que otro no sabe: todos llegamos sabiendo cosas distintas. |
| **Pedir ayuda sin vergüenza** | La consulta existe para eso, y preguntar temprano ahorra horas. |
| **Manos en el teclado** | Cada uno escribe lo suyo: se aprende haciendo, no mirando cómo otro tipea. |
| **El error es material de trabajo** | Leemos el mensaje en voz alta y probamos una hipótesis. |
| **Honestidad sobre autoría y uso de IA** | Si usás un asistente, anotás qué te propuso, qué aceptaste y cómo lo verificaste. |
| **Cuidado de los equipos y de los datos** | No se borran archivos ajenos ni se prueban comandos destructivos fuera de la carpeta de prueba. |
| **Privacidad** | Se tapan claves, tokens, mails y datos personales antes de proyectar o sacar una captura. |
| **Ritmo propio** | Cada módulo vale por sí solo y no todos llegan con el mismo recorrido ni con la misma compu. |

#### Guion de 5 minutos para el primer día

Leelo con tus palabras, de pie y sin apuro. Los tiempos son orientativos.

1. **Apertura (30 segundos).** "Acá no hay nota y nadie va a quedar expuesto: es para practicar. Lo que se evalúa es la defensa del TP, con la misma rúbrica que les muestro hoy. Les cuento cómo trabajamos para que ninguno tenga que adivinar las reglas."
2. **Respeto y pedir ayuda (1 minuto).** "Nadie se ríe de lo que otro no sabe. Si se traban, levantan la tarjeta roja o preguntan: preguntar rápido ahorra horas."
3. **Manos en el teclado y error como material (1 minuto).** "Cada uno escribe en su compu. Cuando algo falla, leemos el mensaje en voz alta y proponemos una hipótesis: ahí está lo que enseña."
4. **Honestidad sobre autoría y uso de IA (1 minuto).** "Pueden usar un asistente. Lo que pido es que anoten qué les propuso, qué aceptaron y cómo lo comprobaron. La decisión tiene que ser de ustedes."
5. **Cuidado de los equipos y de los datos (30 segundos).** "El laboratorio es de todos: no borren cosas ajenas ni prueben comandos destructivos fuera de su carpeta de prueba."
6. **Privacidad (30 segundos).** "Antes de proyectar o sacar una captura, tapen claves, tokens, mails y datos personales. Una captura queda dando vueltas."
7. **Cierre (30 segundos).** "¿Falta algún acuerdo? ¿Hay alguno que no puedan cumplir? Lo hablamos ahora." Después, repartí el 07 y pedí que lo lean en casa.

Si alguien objeta un acuerdo, anotalo y respondé en la próxima consulta: un contrato que se puede discutir se cumple mejor.

### 13.7. Qué se hace con tal situación

Las situaciones del manual (sección 9) cuentan **cómo resolver**. Esta tabla fija **qué postura tomar** cuando afecta la evaluación o la convivencia.

| Situación | Qué se hace | Qué se evita |
|---|---|---|
| **Faltó** | Decirle por dónde retomar: cada módulo es autosuficiente y el cuadernillo lo espera. | Pedirle que justifique la falta o hacerle repetir lo que se vio. |
| **Se atrasó** | Recortar el objetivo ("hoy, si sale un commit entendido, es un éxito") y fijar un paso chico. | Comparar con el resto del grupo o sumarle tarea. |
| **No tiene compu** | Reservar una máquina del laboratorio o armar pareja con rotación de teclado y `Co-authored-by:`. | Tratarlo como caso especial frente a la clase. |
| **Usó IA sin entender** | Preguntar qué esperaba que hiciera el comando y probarlo juntos en una carpeta de prueba. | El sermón, la sospecha o pedirle que borre lo hecho. |
| **Copió** | Hablarlo en privado, buscar juntos la solución y dejar registro de la autoría real. | Exponerlo ante el grupo o tratarlo como una falta moral. |
| **Conflicto de pareja** | Intervenir con la regla ("cambien de rol cada 10 minutos") y, si persiste, rearmar parejas sin escena. | Tomar partido o discutir quién tiene razón. |
| **Semana de parcial** | Si trae un problema real del TP, usarlo de problema de arranque; hacer el núcleo en 60 minutos. | Cargar tarea obligatoria esa semana. |
| **Quiere ir más rápido** | Darle desafíos y ejercicios graduados; que ayude a otra pareja con las manos en los bolsillos. | Usarlo de ayudante permanente o dejarlo sin tarea. |
| **Perdió su trabajo en el laboratorio** | Rehacer el proyecto de práctica en diez minutos con el cuadernillo y recordar `git push` después de cada paso desde el Módulo 3. | Culparlo o dar la clase por perdida para esa persona. |

> **Nota:** si una situación no está en la tabla ni en el manual, no improvises en silencio.
>
> - Resolvela con las preguntas de la sección 16.7.
> - Anotala en una ficha de la sección 16.
> - Llevala al repositorio si puede servirle a otro docente.

## 14. Uso de IA en el aula

Los estudiantes de una tecnicatura en IA usan asistentes. Prohibirlos sería ingenuo y, además, contradictorio. La propuesta adopta una **guía de uso responsable** con tres reglas, que se presentan en el Módulo 1 y se recuerdan en cada uno.

### 14.1. Las tres reglas

1. **Primero la hipótesis propia.** Antes de consultar, anotar en la bitácora qué se cree que pasó y qué se probó. Es el antídoto contra la ilusión de competencia.
2. **Pedir pistas, no soluciones,** mientras se aprende la herramienta: que el asistente explique el error y sugiera qué verificar, pero que el comando lo decida y lo ejecute el estudiante. Cuando el procedimiento ya se domina, pedir la solución es legítimo.
3. **Registrar qué se aceptó y por qué**: qué propuso el asistente, qué se adaptó, qué se descartó y cómo se verificó.

> **Énfasis:** la guía parte de la confianza, no de la sospecha. No buscamos "cazar" a quien usa IA: buscamos que quien la usa siga pensando. La evidencia (Bastani et al., 2025; Prather et al., 2024) sugiere que el chat sin restricciones puede perjudicar el aprendizaje de quien se traba, y que las pistas evitan ese daño. Ninguno de los estudios trata de Git: presentalo como exploratorio.

### 14.2. Qué permitir y qué no

| Situación | ¿IA? | Cómo |
|---|---|---|
| Entender un mensaje de error | Sí | Pegar el error y pedir que lo explique, no que lo arregle |
| Recordar la sintaxis de un comando ya visto | Sí | Es como buscar en la referencia rápida |
| Resolver el conflicto del ejercicio de parejas | No durante la práctica | El objetivo es la conversación con la pareja |
| Escribir la descripción del PR | Con cuidado | Puede ayudar a ordenar, pero la tiene que poder defender |
| Ejecutar un comando que no se entiende | No | Primero entenderlo; si es destructivo, probarlo en una carpeta de prueba |
| Escribir la bitácora | No | Es el registro del propio razonamiento |

### 14.3. Prompts buenos y malos

Mostralos en el Módulo 1 y dejalos publicados.

| Malo | Por qué | Mejor |
|---|---|---|
| "arreglame esto" (y pegar el error) | Pide la solución sin contexto ni hipótesis | "Estoy aprendiendo Git. Me aparece este error: [error]. Creo que pasa porque [hipótesis]. ¿Es correcta? No me des el comando, decime qué debería verificar." |
| "cómo hago un commit" | Demasiado general; respuesta genérica | "Hice `git add notas.py` y `git status` sigue mostrando el archivo en rojo. ¿Qué puede estar pasando?" |
| "dame el código del TP" | Delegar el aprendizaje entero | "Te paso mi función. ¿Ves algún caso en que falle? Dame una pista, no la corrección." |
| "resolveme el conflicto" | Saltea la decisión, que es lo que hay que aprender | "Tengo este conflicto: [marcadores]. Explicame qué significa cada parte. La decisión la tomo yo con mi compañero." |
| "¿cómo vuelvo atrás en Git?" | Va a proponer `reset --hard` sin saber tu situación | "Tengo cambios sin commitear que quiero descartar en un archivo, pero quiero conservar el resto. ¿Qué opciones hay y qué riesgo tiene cada una?" |

> **Decí:** "Una buena pregunta a la IA tiene tres partes: qué intentaba hacer, qué pasó (el error textual) y qué creo que pasa. Y termina con qué tipo de ayuda quiero: pista o explicación."

### 14.4. Cuando la IA se equivoca

Es material excelente. Si alguien trae una respuesta incorrecta o peligrosa (`git push --force`, `sudo pip install`, `chmod 777`), proyectala con permiso y analizala con la clase: ¿qué hubiera pasado?, ¿cómo nos damos cuenta antes de ejecutarla?

## 15. Registro docente e investigación-acción

El material complementario es también una investigación-acción: diagnóstico, intervención, reflexión, reformulación. El registro docente es lo que convierte la experiencia en algo que se puede pensar y mejorar. Diez minutos después de cada clase, en caliente. Si lo dejás para mañana, mañana ya te olvidaste lo importante.

### 15.1. Plantilla de registro post-clase

Copiala en un archivo por clase de consulta (por ejemplo, `registro/2026-modulo1.md`, en un lugar privado, porque puede tener datos de estudiantes).

```text
# Registro: Módulo N, fecha
Datos: asistentes __/__, ayudantes __, sistemas (Win/Linux/Mac/lab),
       hora real de cada momento (live coding / parejas / cierre)
Qué pasó: qué salió y qué no según el plan, y por qué creo que pasó;
          errores técnicos (mensaje textual y cuántos); situaciones de aula
Qué funcionó: un momento en que vi que entendían; una equivocación
              a propósito o una pregunta que funcionó
Qué no funcionó: dónde perdí al grupo; qué me trabó a mí
Tickets: las 3 cosas aprendidas y las 3 confusas más repetidas
Indicadores: minutos de consulta en problemas de entorno; equipos con
             TP en repositorio y aportes de todos
Qué cambio para la próxima: un cambio en el material (archivo, sección)
                            y uno en cómo doy la clase
```

> **Énfasis:** la sección más importante es "qué cambio para la próxima". Si no tiene un cambio concreto (un archivo, una sección, un minuto del plan), el registro es un diario, no una herramienta.

### 15.2. Del registro al CHANGELOG del repositorio

Los cuadernillos viven en un repositorio público que registra cada cambio. El circuito es:

1. **Registro privado**: lo que pasó, con detalle.
2. **Decisión**: qué cambio del material se desprende (por ejemplo, "el 60 % se trabó en la activación en PowerShell: subir la nota de `Set-ExecutionPolicy` al paso 5.1 del cuadernillo 01").
3. **Cambio en una rama** del repositorio del material, con un commit claro.
4. **Entrada en `CHANGELOG.md`**, con el formato del archivo: fecha, qué cambió y **por qué**. El porqué viene del registro, anonimizado.
5. **Pull request**, idealmente revisado por un ayudante o un colega de la cátedra. Se compila y se publican los PDF nuevos.

Ejemplo de entrada:

```text
## 2026-04-15: ajustes tras el Módulo 1

- Cuadernillo 01, sección 5.1: el bloqueo de scripts de PowerShell
  pasa al paso principal (6 de 14 estudiantes con Windows se trabaron).
```

> **Ojo:** el CHANGELOG es público.
>
> - Nada de nombres, notas ni situaciones personales.
> - "Un estudiante subió una clave" sí; quién, nunca.

Así se practica con el material lo mismo que se enseña: historial legible, cambios justificados y revisión por pares. Es la mejor demostración de que el oficio se usa, no solo se predica.

## 16. Tus propias situaciones: fichas para completar

Ningún manual prevé todo lo que pasa en una clase de consulta. Este capítulo es para lo que no está escrito: te da un método para registrar una situación nueva y una vía para que, si sirve, llegue al material.

Se completa a mano o en el archivo, durante el cuatrimestre. Un docente que anota lo que hace se vuelve mejor docente.

### 16.1. Cuándo agregar una situación nueva

Agregá una situación cuando se cumplan las tres condiciones:

- **No está en el manual** de la sección 9 ni en la de inseguridades de la sección 10.
- **No está en el banco de dudas (06)**, o está pero no alcanzó para resolverla.
- **Es probable que se repita**, o te costó resolverla y no querés volver a improvisar.

Si es un error técnico que se resuelve con un comando, es una duda para el banco. Si trata de personas, de aula o de evaluación, es una situación docente.

### 16.2. Cómo registrarla

Registrala el mismo día, en caliente, con una ficha de la sección 16.5. Son diez minutos y alcanzan tres reglas:

- **Hechos antes que juicios**: qué pasó y qué dijo cada uno, no qué intención tenía.
- **Sin datos personales**: ni nombres, ni usuarios de GitHub, ni rutas con el nombre de nadie.
- **Con lo que no funcionó**: lo que probaste y falló es tan valioso como lo que anduvo.

Cada consulta también va como una fila en la tabla de la sección 16.6 (o en la planilla de la sección 8.7).

### 16.3. Cómo llevarla al repositorio

El circuito sigue el de la sección 15.2 y el archivo `CONTRIBUTING.md`:

1. **Abrí un issue** con la plantilla "Situación docente nueva": describí la situación, el contexto, qué probaste y qué funcionó. Sin nombres.
2. **Si sirve a los estudiantes**, redactá una entrada nueva `D-NN` en el banco de dudas (06): síntoma textual, causa, pasos y cómo evitarla.
3. **Si sirve a otros docentes**, proponé un cambio en esta guía (la sección 9 o la 10) en una rama y un pull request.
4. **Registrá el cambio** en el `CHANGELOG.md`, con fecha, qué cambió y por qué.

Todo pasa por una rama y un pull request, igual que cualquier otro cambio del material.

### 16.4. Ficha modelo

Es la situación del ejemplo de la planilla de la sección 8.7, completada como modelo. Los detalles son ilustrativos: reemplazalos por lo que te pase a vos.

**Fecha y módulo:** 2026-04-22, Módulo 3.

**Situación:** conflicto en `notas.py` después de un `pull`.

**Qué pasaba:** una pareja hizo `git pull` y vio los marcadores `<<<<<<<` en `notas.py`. Los dos habían editado la misma función. Uno de ellos dijo "rompimos todo" y quiso borrar el repositorio y clonar de nuevo.

**Qué probé:** le pedí que leyera `git status` en voz alta (apareció `both modified`). Le pregunté de quién era el código entre `<<<<<<<` y `=======`. Mostré en mi pantalla un conflicto de juguete (escalón 3 de la escalera de ayuda).

**Qué funcionó:** el ejemplo paralelo con `conflicto.sh` en mi pantalla. Después, que le preguntaran a su pareja qué quería que hiciera la función.

**Qué no funcionó:** decirle "no rompiste nada": no lo registró hasta que vio `git merge --abort`.

**Cuándo escalo o derivo:** si el conflicto toca archivos del TP de la materia y hay una entrega al día siguiente, escalo al escalón 4 y aviso a la cátedra.

**A quién consulto:** al ayudante de la consulta y, si es de convivencia, a la cátedra.

**Para el banco de dudas:** sí (entrada nueva `D-NN`, a numerar al agregarla).

**Idea para mejorar el material:** mostrar `git merge --abort` antes de los marcadores, no después.

### 16.5. Fichas en blanco

Seis fichas para completar a mano. Si se te acaban, copiá una en tu registro (sección 15.1).

#### Ficha 1

**Fecha y módulo:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Situación:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué pasaba:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué probé:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué funcionó:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué no funcionó:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Cuándo escalo o derivo:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**A quién consulto:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Para el banco de dudas:** sí / no

**Idea para mejorar el material:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

#### Ficha 2

**Fecha y módulo:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Situación:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué pasaba:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué probé:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué funcionó:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué no funcionó:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Cuándo escalo o derivo:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**A quién consulto:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Para el banco de dudas:** sí / no

**Idea para mejorar el material:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

#### Ficha 3

**Fecha y módulo:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Situación:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué pasaba:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué probé:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué funcionó:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué no funcionó:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Cuándo escalo o derivo:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**A quién consulto:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Para el banco de dudas:** sí / no

**Idea para mejorar el material:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

#### Ficha 4

**Fecha y módulo:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Situación:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué pasaba:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué probé:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué funcionó:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué no funcionó:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Cuándo escalo o derivo:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**A quién consulto:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Para el banco de dudas:** sí / no

**Idea para mejorar el material:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

#### Ficha 5

**Fecha y módulo:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Situación:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué pasaba:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué probé:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué funcionó:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué no funcionó:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Cuándo escalo o derivo:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**A quién consulto:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Para el banco de dudas:** sí / no

**Idea para mejorar el material:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

#### Ficha 6

**Fecha y módulo:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Situación:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué pasaba:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué probé:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué funcionó:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Qué no funcionó:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Cuándo escalo o derivo:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**A quién consulto:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Para el banco de dudas:** sí / no

**Idea para mejorar el material:**

\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

### 16.6. Mi registro de consultas

Una fila por consulta. Si querés una versión compartida, usá la planilla de la sección 8.7.

| Fecha | Módulo | Síntoma | Causa | Escalón de ayuda | ¿Estaba en el banco? |
|---|---|---|---|---|---|
|  |  |  |  |  |  |
|  |  |  |  |  |  |
|  |  |  |  |  |  |
|  |  |  |  |  |  |
|  |  |  |  |  |  |
|  |  |  |  |  |  |
|  |  |  |  |  |  |
|  |  |  |  |  |  |
|  |  |  |  |  |  |
|  |  |  |  |  |  |

### 16.7. Preguntas para mi propio criterio

Cuando aparece algo que nadie previó, no busques la respuesta correcta: ordená la situación con estas preguntas, en este orden.

1. **¿Qué quiere lograr el estudiante?** Qué intentaba hacer, no qué comando corrió.
2. **¿Es del entorno, del concepto o emocional?** Una máquina que no anda, una idea que no cierra y un "no sirvo para esto" se atienden distinto.
3. **¿Qué es lo mínimo que lo destraba?** La pista más chica posible (el escalón 1 de la sección 8.3), no la explicación completa.
4. **¿Hay riesgo?** Trabajo que se pierde, un secreto expuesto o una persona incómoda: si hay riesgo, subí de escalón ya.
5. **¿Cómo verifico?** Que lo vea andar él, en su pantalla, y que pueda decir qué pasó con sus palabras.
6. **¿Qué evito?** Tomar el teclado, exponerlo frente al grupo o dar la respuesta antes de la hipótesis.
7. **¿Quién más debería saberlo?** El ayudante, la cátedra o el banco de dudas.
8. **¿Qué cambio en el material?** Si no sale ningún cambio concreto, la situación todavía no está entendida.

## 17. Anexos

### 17.1. Frases útiles para el aula

| Para | Frases |
|---|---|
| Abrir el error | "Leamos el mensaje en voz alta, de abajo para arriba." "¿Qué esperabas que pasara? ¿Qué pasó?" "¿Qué te dice `git status`?" "Tirame una hipótesis, aunque sea loca." |
| Devolver la pregunta sin dejar solo | "¿Dónde lo buscarías? Abramos la referencia rápida juntos." "¿Qué cambió desde la última vez que anduvo?" "Decíselo a tu pareja como si no supiera nada." |
| Normalizar el error | "Esto le pasa a todo el mundo la primera vez." "No rompiste nada que no se pueda arreglar." "Buenísimo este error: ¿te molesta si lo mostramos a todos?" |
| Marcar el ritmo | "Tarjeta verde cuando lo tengan en su pantalla." "¡Cambio de teclado!" "Dos minutos más y cerramos esta parte." |
| Cerrar | "¿Qué hicimos hoy, por qué y de qué otra forma lo podríamos haber hecho?" "Una cosa que aprendieron, una que les quedó confusa." "Lo que hoy les costó, la semana que viene lo usamos en el TP." |
| Cuando falla la tecnología | "Hoy la tecnología nos falló, que es justo lo que pasa en el oficio. Veamos qué podemos hacer con lo que hay." |

### 17.2. Mostrar las teclas pulsadas y proyectar bien

Cuando proyectás la terminal o Vim, la clase no ve **qué tecla** apretás, y con Vim eso lo cambia todo (`Esc`, `:wq`, <kbd>d</kbd><kbd>d</kbd>). Una herramienta que muestre las teclas en pantalla evita el clásico "¿qué apretaste?" y hace visible el conocimiento tácito.

| Sistema | Herramienta | Instalación | Notas |
|---|---|---|---|
| Linux con X11 | `screenkey` | Debian/Ubuntu: `sudo apt-get install screenkey`; Arch: `sudo pacman -S screenkey`; Fedora: `sudo dnf install screenkey` | Solo captura aplicaciones X11. No ve las teclas de apps nativas de Wayland. |
| Linux con Wayland | `showmethekey` | Arch: `sudo pacman -S showmethekey`; Fedora: habilitar el COPR `pesader/showmethekey` y `sudo dnf install showmethekey`; otras: ver el repositorio | Lee los eventos con libinput, no depende del servidor gráfico. Se abre con `showmethekey-gtk`. Pide contraseña (polkit) para leer los dispositivos de entrada. |
| macOS | `KeyCastr` | `brew install --cask keycastr` | En macOS 10.15 o más nuevo, habilitarlo en Ajustes > Privacidad y seguridad > Monitorización de entrada. |
| Windows | `Carnac` | Chocolatey: `cinst carnac`, o bajar el instalador zip desde la página de releases y ejecutar `Setup.exe` | Requiere .NET 4.5.2. Se actualiza solo. |

Cómo saber si estás en X11 o Wayland: `echo $XDG_SESSION_TYPE` imprime `x11` o `wayland`.

Prueba rápida de `screenkey` con ajustes: `screenkey --show-settings` abre el diálogo para elegir posición y tamaño (útil si no hay ícono en la bandeja).

En `showmethekey`, la ventana de teclas se activa con el interruptor de la app; en Wayland puede que haya que fijarla "siempre visible" con las reglas de ventana del compositor (el repositorio de la herramienta tiene los pasos para GNOME, KDE, Sway y Hyprland).

> **Ojo:** estas herramientas muestran **todo** lo que tecleás, incluidas contraseñas.
>
> - Pausalas (o cerralas) antes de entrar a una cuenta, pegar un token o usar `sudo`.
> - En `showmethekey`, apretar `Alt` dos veces pausa.
> - En `screenkey` se puede desactivar desde el ícono.

Consejos de proyección:

- **Fuente grande:** 20 a 24 pt como mínimo en la terminal; desde la última fila tiene que leerse. `Ctrl++` y `Ctrl+-` (o `Ctrl+Shift++`) amplían y reducen en la mayoría de las terminales.
- **Tema claro y alto contraste:** el proyector deslava los colores. Fondo claro, texto oscuro, sin grises tenues ni verde sobre negro.
- **Prompt corto:** `PS1='$ '` en bash; en PowerShell, `function prompt { "PS> " }`. Se pierde al cerrar la terminal, que es lo que querés.
- **Ventana de teclas visible:** abajo y a un costado, sin tapar el código.
- **Un solo comando por vez:** escribí despacio, dejá que se vea el resultado y recién ahí seguí.
- **Pantalla limpia:** `clear` o `Ctrl+L` antes de cada ejemplo nuevo.
- **Vim:** `:set number` muestra números de línea; sirve para señalar "mirá la línea 12".
- **Probar antes:** ensayo con el proyector real, porque la resolución cambia lo que se ve.

**Autenticación en GitHub (Módulo 3).** Los comandos de `gh auth login` y de generación de claves SSH ed25519 del cuadernillo 03 se contrastaron con la documentación oficial vigente al prepararlo.

Antes de la consulta, revisá que las URL sigan vivas; si alguna cambió, buscá el título en el sitio oficial correspondiente. Avisá a la clase que los textos de salida de ejemplo (hashes, códigos, tiempos) son ilustrativos y en su pantalla van a variar.

En la clase de consulta la opción principal es HTTPS con `gh` o token; SSH queda para el material asincrónico.

### 17.3. Referencia rápida de comandos para el docente

**Diagnóstico rápido de una máquina** (copiar en el pizarrón el primer día):

```bash
git --version && python --version && uv --version
git config --global --list
echo $XDG_SESSION_TYPE          # x11 o wayland (para la herramienta de teclas)
```

**Preparar la proyección:**

```bash
PS1='$ '                         # prompt corto en bash
clear                            # o Ctrl+L
screenkey &                      # Linux X11
showmethekey-gtk &               # Linux Wayland
```

**Escenario de conflicto en un segundo** (`conflicto.sh`). Deja un repo en pleno merge con conflicto en `notas.py`. Probado con Git 2.40+ en Linux; en macOS cambiá `sed -i` por `sed -i ''`.

```bash
#!/usr/bin/env bash
# Uso: bash conflicto.sh [carpeta]
set -euo pipefail
dir="${1:-/tmp/demo-conflicto}"
rm -rf "$dir" && mkdir -p "$dir" && cd "$dir"
git init -q -b main
cat > notas.py <<'PY'
def promedio(notas):
    suma = sum(notas)
    return suma / len(notas)


print("Promedio:", promedio([6, 7, 8, 9]))
PY
git add notas.py && git commit -qm "Agrega promedio"
git switch -qc evita-cero
sed -i 's|return suma / len(notas)|return suma / max(len(notas), 1)|' notas.py
git commit -qam "Evita dividir por cero"
git switch -q main
sed -i 's|return suma / len(notas)|return round(suma / len(notas), 1)|' notas.py
git commit -qam "Redondea a un decimal"
git merge evita-cero || true
```

Resultado: `git status` muestra `both modified: notas.py` y el archivo tiene los marcadores con las dos versiones de la línea del `return`. Para repetirlo, volvé a correr el script: borra la carpeta y la arma de nuevo.

**Remoto local, sin GitHub ni internet** (para practicar push, pull y conflictos entre dos "personas" en la misma máquina, o entre dos máquinas con una carpeta compartida):

```bash
mkdir -p /tmp/escenarios && cd /tmp/escenarios
git init --bare -b main remoto.git
git clone remoto.git ana
git clone remoto.git beto
cd ana && echo "hola" > a.txt && git add a.txt
git commit -m "Primer commit" && git push -u origin main
cd ../beto && git pull
```

Ahora `ana` y `beto` son dos clones del mismo remoto: lo que uno pushea, el otro lo trae. Para un conflicto remoto, que los dos cambien la misma línea de `a.txt`, pushee uno y después el otro.

**Escenario "el detective"** (diez commits, el sexto rompe el test; para `git bisect`):

```bash
mkdir -p /tmp/detective && cd /tmp/detective && git init -q -b main
printf 'def doble(x):\n    return x * 2\n' > calc.py
printf 'from calc import doble\nassert doble(3) == 6\n' > test_calc.py
git add . && git commit -qm "Agrega doble y su test"
for i in $(seq 1 9); do
  echo "# cambio $i" >> calc.py
  [ "$i" -eq 6 ] && sed -i 's/x \* 2/x * 2 + (x > 2)/' calc.py
  git commit -qam "Cambio menor $i"
done
python3 test_calc.py            # falla con AssertionError
git bisect start HEAD HEAD~9
git bisect run python3 test_calc.py
git bisect reset
```

`git bisect run` termina diciendo cuál es el primer commit malo ("Cambio menor 6"). Los mensajes de commit son inocentes a propósito: obliga a mirar los diffs.

### 17.4. Plan B si falla la tecnología

| Falla | Plan B inmediato | Plan C |
|---|---|---|
| No anda el proyector | Grupo alrededor de una notebook grande o compartir pantalla por videollamada a las notebooks de la clase | Pizarrón: escribir comandos y salidas a mano, y que ellos los ejecuten |
| No anda la herramienta de teclas | Narrar cada tecla en voz alta y escribir las combinaciones en el pizarrón | Referencia rápida del cuadernillo 00 proyectada al lado |
| No hay internet | M1 y M2 offline (Git es local; `uv` con caché); M3 con remoto local (`git init --bare`) | Reprogramar la parte de GitHub para la consulta aplicada |
| GitHub caído o bloqueado | Remoto local en una carpeta compartida o pendrive | Practicar PR en la consulta siguiente |
| PyPI bloqueado (no baja paquetes) | Usar solo la biblioteca estándar en la demo (`json`, `csv`, `pathlib`) | Traer las dependencias en un pendrive (`uv` cachea en la carpeta del usuario) |
| Laboratorio sin `uv` ni permisos | Camino clásico con `venv`, que no pide admin | `python -m pip install --user uv` |
| Mitad del grupo sin máquina | Parejas o tríos con rotación de teclado cada 10 minutos | Live coding más largo con dictado de la clase |
| Se corta la luz | Discusión en pizarrón: diagramas de las tres áreas, ramas y conflictos; ejercicios en papel ("¿qué muestra `git log` después de esto?") | Clase de consulta reprogramada según el orden de prioridad (los módulos 1 y 3 no se resignan) |
| Tu notebook muere en vivo | Carpeta de demo en un pendrive o en GitHub, y la máquina de un ayudante o del laboratorio | Que un estudiante voluntario proyecte su máquina y vos dictás |

> **Énfasis:** el plan B más importante no es técnico: es **tener el guion en papel**. Si sabés qué querés que aprendan y en qué orden, cualquier pizarrón alcanza para dar la clase.

