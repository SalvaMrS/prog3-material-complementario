---
title: "Módulo 2: Rompí algo que andaba y no sé volver"
subtitle: "Git local: historial, diferencias, ramas y cómo volver atrás sin entrar en pánico"
lang: es-AR
---

# Módulo 2: "Rompí algo que andaba y no sé volver"

Módulo 2 del material complementario de Programación 3, TUIA (FCEIA, UNR). Es autosuficiente: lo trabajás por tu cuenta, a tu ritmo, y traés tus dudas a la clase de consulta.

## 1. Problema de arranque

Son las 23:40 y el TP de Programación 3 se entrega a las 00:00. Tu programa andaba hace una hora: calculaba bien los aprobados. Ahora, después de "mejorar un poquito" tres funciones, imprime una lista que no tiene sentido. Apretás `Ctrl+Z` en el editor, pero ya cerraste el archivo. Probás de memoria recordar qué tocaste. Nada.

Peor todavía: tenés un commit de hace una hora que anda, y varios cambios nuevos que no sabés cuáles son buenos y cuáles rompieron todo.

> Chiste malo pero cierto: el 90 % de los problemas con Git se resuelven con tres preguntas. ¿Dónde estoy? ¿Qué cambió? ¿A dónde quiero volver? Este cuadernillo te enseña los comandos para contestarlas.

Si en el Módulo 1 aprendiste a **guardar** (`add` y `commit`), hoy aprendés lo que hace valioso a Git: **mirar el pasado, comparar y volver**. Y a hacerlo sin romper nada más.

## 2. Qué vas a lograr

Al terminar este cuadernillo vas a poder:

1. Explicar con tus palabras qué son el working directory, la staging area y el repositorio, y qué es `HEAD`.
2. Leer el historial (`git log`) y las diferencias (`git diff`, `git show`) para encontrar *cuándo* y *dónde* se rompió algo.
3. Deshacer cambios con `git restore`, `git revert` y `git reset`, sabiendo cuál conviene en cada caso y cuál es peligroso.
4. Crear ramas, moverte entre ellas y fusionarlas (`git branch`, `git switch`, `git merge`), con y sin merge commit.
5. Guardar trabajo a medias con `git stash` y escribir mensajes de commit que tu yo del futuro agradezca.

Si algo no te sale, buscá el mensaje de error en el *Banco de dudas* antes de la consulta.

### Mapa del módulo

La **problemática central** del módulo es esta: *rompiste algo que andaba y tenés que volver sin perder trabajo*. La dividimos en problemas más chicos. Cada uno se trabaja en una sección y tiene sus ejercicios.

| Problema | Dónde se ve | Ejercicios |
|---|---|---|
| 1. Elegir cómo volver atrás: ¿`restore`, `revert` o `reset`? | Secciones 4.6 y 5.6 | 2.1, graduado 7 |
| 2. Encontrar *cuándo* pasó: leer el historial | Sección 5.2 | 2.2, graduado 1 |
| 3. Ver *qué* cambió y *dónde* vive | Sección 5.3 | 2.3, graduado 2 |
| 4. Descartar o recuperar archivos sueltos | Sección 5.5 | 2.4, graduado 3 |
| 5. Mover la rama y recuperarse de un `reset` | Sección 5.7 | 2.5, graduado 9 |
| 6. Probar ideas sin arriesgar lo que anda: ramas y fusiones | Secciones 5.8 y 5.9 | 2.6, graduado 5 |
| 7. Guardar trabajo a medias | Sección 5.10 | 2.7, graduado 6 |
| 8. Dejar una historia que se entienda | Sección 5.11 | 2.8, graduado 4 |
| Integrar todo sobre un TP real | Secciones 7 y 8 | graduado 8 |

## 3. Antes de empezar

### Requisitos

- Git **2.40 o superior** (hoy se usan versiones 2.4x y 2.5x). Verificalo:

```bash
git --version
```

Salida esperada (el número exacto puede variar):

```text
git version 2.45.2
```

- Python 3.12 o superior (lo usamos para el programa del ejercicio):

```bash
python3 --version
```

En Windows el comando suele ser `python --version` o `py --version`.

- Un repositorio en el que hayas hecho al menos un commit (Módulo 1). Si no lo tenés, el ejercicio de la sección 8 arma uno desde cero.

### Instalación

| Sistema | Cómo instalar Git |
|---|---|
| Windows | Descargá "Git for Windows" desde <https://git-scm.com/download/win>. Instalá con las opciones por defecto: trae **Git Bash**, una terminal con los comandos de Linux. Todos los comandos de este cuadernillo se probaron pensando en Git Bash. |
| Linux (Debian/Ubuntu) | `sudo apt install git` |
| Linux (Fedora) | `sudo dnf install git` |
| Linux (Arch) | `sudo pacman -S git` |
| macOS | `brew install git`, o simplemente escribí `git` en la terminal y aceptá instalar las Command Line Tools. |

En las computadoras del laboratorio Git ya viene instalado. Abrí la terminal (en Windows, "Git Bash") y listo.

### Configuración mínima (una sola vez)

```bash
git config --global user.name "Tu Nombre"
git config --global user.email "tu_correo@ejemplo.com"
git config --global init.defaultBranch main
git config --global core.editor "vim"
```

> **Tip de terminal:** tres cosas para saber sobre la configuración.
>
> - `git config --global --list` muestra todo lo que configuraste. Si no te acordás qué editor dejaste, mirá ahí.
> - En Windows, si preferís no usar Vim, cambiá `vim` por `"code --wait"` (VS Code) o `nano`.
> - En este material aprendemos Vim al pasar, así que probalo.

## 4. Conceptos

### 4.1 Los tres lugares donde vive tu código

Git no tiene "guardar" a secas. Tiene **tres lugares** y comandos para mover cambios entre ellos. Pensalo como una mudanza:

- **Working directory** (directorio de trabajo): la casa donde vivís. Los archivos tal cual los ves y editás.
- **Staging area** (área de preparación, también "index"): la caja de mudanza. Ahí ponés *solo lo que querés llevar* en la próxima foto.
- **Repositorio** (carpeta oculta `.git`): el depósito. Guarda todas las fotos (commits) para siempre.

Cómo se pasa de un lugar al otro con `add` y `commit` ya lo viste en el Módulo 1, sección 4.5. Acá importa el camino de **vuelta**: los comandos que traen cosas del repositorio o de la staging area de regreso al working directory.

```mermaid
flowchart LR
    subgraph WD["Working directory"]
        W[Tus archivos]
    end
    subgraph ST["Staging area"]
        S[Lo preparado]
    end
    subgraph RE["Repositorio"]
        R[Commits]
    end
    S -->|"git restore #45;#45;staged"| W
    R -->|"git restore #45;#45;source=commit"| W
    R -->|"git reset"| S
```

> Chiste liviano: la staging area es ese momento en que decidís qué entra en la foto. Como armar la foto grupal: no sale quien está de espaldas atándose el cordón.

### 4.2 Los commits son fotos, no diferencias

Cada commit es una **foto completa** del proyecto en ese momento, con un identificador (hash) como `a1b2c3d`, un autor, una fecha y un mensaje. Cada foto apunta a la anterior (su "padre"). Así se forma la cadena de la historia.

```mermaid
gitGraph
    commit id: "a1b2c3d" tag: "primer commit"
    commit id: "e4f5a6b" tag: "agrega promedio"
    commit id: "9c8d7e6" tag: "agrega aprobados"
    commit id: "3f2e1d0" tag: "rompe todo"
```

Git muestra las diferencias comparando fotos. Por eso podés compararlas, volver a cualquiera y crear caminos paralelos.

### 4.3 HEAD: el "usted está aquí"

`HEAD` es un puntero que dice **en qué commit estás parado**. Normalmente apunta a una rama (por ejemplo `main`), y la rama apunta al último commit. Cada commit nuevo mueve la rama, y `HEAD` va con ella.

```mermaid
gitGraph
    commit id: "a1b2c3d"
    commit id: "e4f5a6b"
    commit id: "9c8d7e6" tag: "main <- HEAD"
```

Atajos para nombrar commits a partir de `HEAD`:

| Notación | Significa |
|---|---|
| `HEAD` | El commit actual |
| `HEAD~1` o `HEAD~` | El anterior (el padre) |
| `HEAD~3` | Tres commits para atrás |
| `a1b2c3d` | Un commit por su hash (alcanzan los primeros 7 caracteres) |

### 4.4 Ramas: líneas de tiempo paralelas

Una **rama** es una etiqueta móvil que apunta a un commit. Crear una rama es barato: es escribir un nombre en un archivito.

Sirve para probar algo sin arriesgar lo que ya anda. Si sale mal, tirás la rama; si sale bien, la **fusionás** (`merge`).

```mermaid
gitGraph
    commit id: "a"
    commit id: "b" tag: "main"
    branch mejora
    checkout mejora
    commit id: "c"
    commit id: "d" tag: "mejora"
```

### 4.5 Dos formas de fusionar

- **Fast-forward** (avance rápido): `main` no avanzó mientras trabajabas en tu rama. Git solo "corre" la etiqueta `main` hacia adelante. No hay commit de fusión; la historia queda en línea recta.
- **Merge commit**: ambas ramas avanzaron. Git crea un commit nuevo con **dos padres** que une las historias.

Fast-forward, antes: es la situación del gráfico de la sección 4.4. `main` se queda en `b` y `mejora` avanza.

Fast-forward, después: Git corre `main` hasta `d`. No hay commit nuevo y la historia queda en línea recta.

```mermaid
gitGraph
    commit id: "a"
    commit id: "b"
    commit id: "c"
    commit id: "d" tag: "main, mejora"
```

Merge commit: `main` avanzó a `e` mientras `mejora` tenía `c` y `d`. Git crea el commit `m` con dos padres.

```mermaid
gitGraph
    commit id: "a"
    commit id: "b"
    branch mejora
    checkout mejora
    commit id: "c"
    commit id: "d"
    checkout main
    commit id: "e"
    merge mejora id: "m"
```

### 4.6 Tres formas de "volver atrás" (la más importante del cuadernillo)

| Comando | Qué hace | Toca el historial | Seguro |
|---|---|---|---|
| `git restore <archivo>` | Descarta cambios **sin commitear** de un archivo | No | Cuidado: lo descartado no vuelve |
| `git revert <commit>` | Crea un **commit nuevo** que deshace a otro | No, agrega | Sí |
| `git reset` | **Mueve la rama** a otro commit (reescribe historia) | Sí | Depende de la opción |

Analogía: el historial es un cuaderno escrito con birome.

- `revert` es escribir abajo "lo de la página 3 estaba mal, queda anulado". El cuaderno conserva todo.
- `reset` es arrancar páginas. Prolijo, pero si ya le prestaste el cuaderno a alguien, tiene copias de páginas que vos ya no tenés.
- `restore` es borrar con goma lo que escribiste hoy y todavía no anotaste en el cuaderno.

Regla práctica para este material:

> **Si el commit ya se compartió (hizo `push`): usá `revert`. Si es solo tuyo y local: `reset` es válido, pero con cuidado.**

Y la advertencia, sin vueltas: **`git reset --hard` borra cambios sin commitear y no hay vuelta atrás para ellos.** Lo vemos en detalle más adelante.

> **Ejercicio 2.1 · Elegí cómo volver atrás**
>
> **Situación.** Son las 23:40 y el TP se rompió de tres maneras distintas. Es el problema 1 del mapa: cada rotura pide una herramienta distinta para volver atrás.
>
> **Necesitás.** La tabla y la regla práctica de esta sección. No hace falta abrir ningún repositorio.
>
> **Hacé esto:**
>
> - **a)** Caso 1: escribiste a medianoche una función `ordenar()` que no sirve y todavía no hiciste commit. Querés volver a como estaba en el último commit. Escribí el comando y una frase que explique por qué.
> - **b)** Caso 2: el commit `9c8d7e6` rompió `aprobados()`, ya lo subiste a GitHub y tu compañera lo tiene bajado. Escribí el comando y la justificación.
> - **c)** Caso 3: hiciste un commit hace un minuto con el mensaje `asdf`, no lo subiste, y querés rehacerlo con un mensaje decente. Escribí el comando y la justificación.
>
> **Terminaste cuando** tenés tres comandos y tres justificaciones, y ninguna dice "porque sí".
>
> **Si te trabás:** preguntate dos cosas. ¿Hay un commit de por medio? ¿Alguien más ya tiene ese commit?

## 5. Paso a paso guiado

Para practicar creá una carpeta de juego. Usamos un proyecto descartable:

```bash
mkdir practica_git
cd practica_git
git init
```

```text
Initialized empty Git repository in /home/vos/practica_git/.git/
```

Significa: se creó la carpeta oculta `.git` (el repositorio). Todavía no hay commits.

Creá un archivo y hacé dos commits para tener algo de historia:

```bash
echo "Apuntes del TP" > apuntes.txt
git add apuntes.txt
git commit -m "Agrega apuntes iniciales"
echo "Parcial el 12 de mayo" >> apuntes.txt
git commit -am "Anota fecha del parcial"
```

```text
[main (root-commit) 3a1f9c2] Agrega apuntes iniciales
 1 file changed, 1 insertion(+)
 create mode 100644 apuntes.txt
[main 7b2d4e8] Anota fecha del parcial
 1 file changed, 1 insertion(+)
```

Los hashes serán distintos en tu máquina, es normal. `-am` combina `-a` (agregar archivos ya rastreados) y `-m` (mensaje). Funciona solo con archivos que Git ya conoce.

> **Tip de terminal:** la diferencia entre `>>` y `>` importa mucho.
>
> - `echo "texto" >> archivo` **agrega** una línea al final.
> - Con un solo `>` **reemplaza todo el archivo**.
> - Un `>` de más es una forma clásica de perder datos, y para eso estamos acá.

### 5.1 `git status`: tu brújula

```bash
git status
```

```text
On branch main
nothing to commit, working tree clean
```

Con la configuración en español verás "En la rama main / nada para hacer commit, el árbol de trabajo está limpio".

Si algo cambió, `status` te lista los archivos modificados y te sugiere el comando para el siguiente paso. Leelo: suele decirte exactamente qué hacer.

Corré `git status` cada vez que dudes. Es gratis y no rompe nada.

### 5.2 `git log`: la historia

```bash
git log
```

```text
commit 7b2d4e8c1a9f... (HEAD -> main)
Author: Tu Nombre <tu_correo@ejemplo.com>
Date:   Mon Mar 3 18:42:10 2025 -0300

    Anota fecha del parcial

commit 3a1f9c2e5d0b...
Author: Tu Nombre <tu_correo@ejemplo.com>
Date:   Mon Mar 3 18:41:02 2025 -0300

    Agrega apuntes iniciales
```

Cada bloque es un commit: hash completo, autor, fecha y mensaje. `(HEAD -> main)` dice que `HEAD` está en `main`, en ese commit.

> **Tip de terminal (el pager `less`):** cuando la salida es larga, Git la muestra con un *pager* llamado `less` y la terminal parece "colgada" con un `:` o `(END)` abajo. No está colgada. Atajos:
>
> - <kbd>q</kbd>: salir (el que más vas a usar).
> - Flechas o <kbd>j</kbd> / <kbd>k</kbd>: bajar y subir de a una línea.
> - Barra espaciadora o <kbd>f</kbd>: página siguiente. <kbd>b</kbd>: página anterior.
> - `/palabra` y `Enter`: buscar hacia adelante. <kbd>n</kbd>: siguiente resultado. <kbd>N</kbd>: anterior.
> - <kbd>g</kbd> ir al principio, <kbd>G</kbd> ir al final.
> - Si querés que Git no use pager en un comando puntual: `git --no-pager log`.

Versión compacta y útil para el día a día:

```bash
git log --oneline
```

```text
7b2d4e8 Anota fecha del parcial
3a1f9c2 Agrega apuntes iniciales
```

Una línea por commit: hash corto y mensaje. Con ramas, sumá `--graph` y `--all`:

```bash
git log --oneline --graph --all
```

```text
* 5e6f7a8 (HEAD -> main) Une rama mejora
|\
| * 9d8c7b6 (mejora) Agrega validación
* | 2c3d4e5 Corrige README
|/
* 7b2d4e8 Anota fecha del parcial
* 3a1f9c2 Agrega apuntes iniciales
```

- `--oneline`: una línea por commit.
- `--graph`: dibuja las ramas con asteriscos y barras.
- `--all`: muestra *todas* las ramas, no solo la actual.

Los `*` son commits; `|`, `\` y `/` son las líneas de las ramas. Este comando es tan útil que mucha gente le arma un alias:

```bash
git config --global alias.lg "log --oneline --graph --all"
git lg
```

Otros filtros prácticos:

```bash
git log -3                       # solo los últimos 3
git log --oneline -- apuntes.txt # solo commits que tocaron ese archivo
git log --author="Tu Nombre"     # solo los de una persona
git log -p -1                    # el último commit con el diff completo
```

![Captura real: `git log --oneline --graph --all` con una rama (`redondeo`) que se integró a `main`.](../capturas/02_log_graph.png)

> **Ejercicio 2.2 · Predecí el log**
>
> **Situación.** Necesitás saber qué commits tocaron un archivo para encontrar *cuándo* se rompió algo. Es el problema 2 del mapa.
>
> **Necesitás.** Una terminal y una carpeta vacía donde crear `lab_log`.
>
> **Hacé esto:**
>
> - **a)** Armá el repo: `mkdir lab_log && cd lab_log && git init`.
> - **b)** Hacé tres commits: `echo 1 > a.py`, `git add a.py`, `git commit -m "Crea a.py"`; lo mismo con `b.py` (mensaje `"Crea b.py"`); y `echo 2 >> a.py` seguido de `git commit -am "Edita a.py"`.
> - **c)** **Antes de ejecutar**, anotá en papel cuántas líneas y cuáles imprimen `git log --oneline -- a.py` y `git log --oneline -- b.py`.
> - **d)** Corré los dos comandos y compará con tu predicción.
>
> **Terminaste cuando** tu predicción coincide con la pantalla, o cuando sabés explicar por qué no.
>
> **Si te trabás:** el filtro `-- archivo` muestra solo los commits donde ese archivo cambió.

### 5.3 `git diff`: qué cambió

Modificá el archivo sin commitear:

```bash
echo "Entrega del TP el 20 de mayo" >> apuntes.txt
git diff
```

```text
diff --git a/apuntes.txt b/apuntes.txt
index 4f2a1b0..8c9d3e1 100644
--- a/apuntes.txt
+++ b/apuntes.txt
@@ -1,2 +1,3 @@
 Apuntes del TP
 Parcial el 12 de mayo
+Entrega del TP el 20 de mayo
```

Cómo leerlo:

- `--- a/apuntes.txt` y `+++ b/apuntes.txt`: lo viejo (a) contra lo nuevo (b).
- `@@ -1,2 +1,3 @@`: en la versión vieja se miran 2 líneas desde la 1; en la nueva, 3 desde la 1.
- Líneas con `+` (verde) son agregadas, con `-` (rojo) son borradas. Las que empiezan con espacio son contexto.

`git diff` a secas compara **working directory contra staging area**. Ahora pasá el cambio a staging:

```bash
git add apuntes.txt
git diff
```

No muestra nada. ¿Se perdió el cambio? No: ya está en staging. Para verlo:

```bash
git diff --staged
```

(`--cached` es sinónimo.) Esto compara **staging contra el último commit**, es decir, "lo que va a entrar en el próximo commit".

| Comando | Compara |
|---|---|
| `git diff` | working directory vs staging |
| `git diff --staged` | staging vs último commit |
| `git diff HEAD` | working directory vs último commit (todo junto) |
| `git diff a1b2c3d e4f5a6b` | dos commits cualesquiera |
| `git diff main mejora` | dos ramas |

> **Ojo:** si hacés `git diff`, no sale nada y sabés que cambiaste el archivo, hay dos causas probables.
>
> - Casi seguro está en staging: probá `git diff --staged`.
> - También pasa con archivos nuevos que todavía no se agregaron: Git no los compara hasta que los conoce.

![Captura real: `git diff` muestra en rojo la línea que se fue y en verde la que llegó.](../capturas/02_git_diff.png)

> **Ejercicio 2.3 · Tres diffs, tres respuestas**
>
> **Situación.** Cambiaste un archivo y no sabés qué parte ya está preparada y cuál no. Es el problema 3 del mapa.
>
> **Necesitás.** Una carpeta nueva `lab_diff`.
>
> **Hacé esto:**
>
> - **a)** Hacé `git init`, creá `README.md` con una línea (`echo "Linea 0" > README.md`) y commitealo.
> - **b)** Ejecutá `echo "Linea 1" >> README.md`, `git add README.md` y `echo "Linea 2" >> README.md`.
> - **c)** **Predecí** qué líneas con `+` muestra cada uno de estos comandos: `git diff`, `git diff --staged` y `git diff HEAD`.
> - **d)** Probá los tres y ubicá cada línea: working directory, staging o repositorio.
>
> **Terminaste cuando** probaste los tres y podés decir en qué lugar vive cada línea.
>
> **Si te trabás:** mirá la tabla de esta sección. `git diff` a secas compara working directory contra staging.

### 5.4 `git show`: mirar un commit

```bash
git show
git show HEAD~1
git show 3a1f9c2
git show 3a1f9c2:apuntes.txt
```

Los tres primeros muestran el mensaje y los cambios de ese commit. El último muestra **cómo era el archivo** en ese commit (sintaxis `commit:ruta`). Es perfecto para ver una versión vieja sin moverte de donde estás.

### 5.5 `git restore`: descartar cambios

Dos usos, no los confundas.

**a) Sacar un archivo de staging (sin perder los cambios):**

```bash
git restore --staged apuntes.txt
git status
```

```text
Changes not staged for commit:
        modified:   apuntes.txt
```

El archivo volvió de "va a salir" a "modificado, no preparado". Tus cambios siguen en el archivo. Es el "me arrepentí de agregarlo al commit".

**b) Descartar los cambios del archivo (sí los perdés):**

```bash
git restore apuntes.txt
git status
```

```text
nothing to commit, working tree clean
```

El archivo volvió a como estaba en el último commit. **La línea que escribiste desapareció y no hay forma de recuperarla**, porque nunca llegó a un commit. Git solo puede devolverte lo que guardó alguna vez.

> **Ojo:** `git restore archivo` no pide confirmación.
>
> - Antes de usarlo, mirá `git diff archivo`.
> - Asegurate de que no te importa lo que vas a perder.

**c) Traer una versión vieja de un archivo:**

```bash
git restore --source=3a1f9c2 apuntes.txt
```

Deja el archivo del working directory como estaba en el commit `3a1f9c2` (queda como cambio sin commitear; si te gusta, lo commiteás). Con `--source=HEAD~2` también sirve.

> **Ojo:** en tutoriales viejos vas a ver `git checkout -- archivo` para esto.
>
> - Sigue funcionando.
> - `git restore` y `git switch` se crearon para separar las dos cosas que hacía `checkout`: moverse entre ramas y restaurar archivos.
> - Usá los nuevos.

> **Ejercicio 2.4 · Completá el comando**
>
> **Situación.** Tenés un archivo preparado por error y otro que "simplificaste" de más. Es el problema 4 del mapa.
>
> **Necesitás.** Una carpeta nueva `lab_restore`.
>
> **Hacé esto:**
>
> - **a)** Hacé `git init` y tres commits: `notas.py` con `aprobados()` usando `>=`, un segundo commit que lo cambia a `>`, y un tercero que agrega `README.md`.
> - **b)** Ejecutá `echo "Autor: Ana" >> README.md` y `git add README.md`.
> - **c)** Completá el hueco: `git restore ____ README.md` para sacarlo de staging sin perder la línea.
> - **d)** Completá el hueco: `git restore ____=HEAD~2 notas.py` para traer `aprobados()` como estaba antes de "simplificarla".
>
> **Terminaste cuando** `git status --short` muestra ` M README.md` y ` M notas.py`, y `git diff notas.py` muestra que vuelve el `>=`.
>
> **Si te trabás:** la sección 5.5 tiene los dos usos de `restore` con su salida.

### 5.6 `git revert`: deshacer un commit sin reescribir la historia

Supongamos que el commit `9c8d7e6` introdujo un problema. Para deshacerlo:

```bash
git revert 9c8d7e6
```

Git crea un **commit nuevo** que aplica lo inverso, y abre el editor para el mensaje (por defecto: `Revert "mensaje original"`). Guardá y salí.

> **Tip de Vim:** si se abre Vim (pantalla con el mensaje y líneas con `#`):
>
> - Para aceptar el mensaje sin tocar nada, escribí `:wq` y `Enter` (<kbd>w</kbd> guardar, <kbd>q</kbd> salir).
> - Para cancelar: `:q!`.
> - Si no podés escribir, estás en modo **Normal**: apretá <kbd>i</kbd> para entrar en modo **Insertar** y `Esc` para volver.
> - Para evitar el editor: `git revert --no-edit 9c8d7e6`.

```text
[main 4d5e6f7] Revert "Simplifica aprobados"
 1 file changed, 1 insertion(+), 1 deletion(-)
```

El historial ahora tiene el commit malo **y** el que lo anula. Nadie pierde nada y es seguro aunque ya lo hayas subido.

Variantes útiles:

```bash
git revert HEAD            # deshace el último commit
git revert --no-edit HEAD  # igual, sin abrir el editor
git revert -n HEAD         # prepara el cambio inverso sin commitear (--no-commit)
```

> **Ojo:** si dos commits se pisan, `revert` puede avisar `CONFLICT (content): Merge conflict in ...`.
>
> - Se resuelve como un conflicto de merge (sección 5.9).
> - Después: `git add` del archivo y `git revert --continue`.
> - Si querés abandonar: `git revert --abort`.

### 5.7 `git reset`: mover la rama (usar con respeto)

`reset` mueve la rama actual (y `HEAD`) a otro commit. Tiene tres modos principales según qué hace con staging y working directory:

| Modo | Mueve la rama | Staging | Working directory |
|---|---|---|---|
| `--soft` | Sí | Se conserva | Se conserva |
| `--mixed` (el default) | Sí | Se vacía | Se conserva |
| `--hard` | Sí | Se vacía | **Se pisa (pierde cambios)** |

Ejemplos, de menos a más peligroso:

```bash
git reset --soft HEAD~1   # deshago el commit, dejo todo listo en staging
git reset HEAD~1          # deshago el commit, cambios quedan en el working directory
git reset --hard HEAD~1   # deshago el commit Y borro los cambios
```

Usos legítimos:

- `--soft HEAD~1`: "el mensaje del commit estaba mal" o "faltó un archivo". Rehacés el commit.
- `--mixed HEAD~1`: "este commit juntó cosas que debían ser dos". Los separás con `add` selectivo.
- `--hard`: "quiero tirar todo lo que hice y volver exactamente a un commit". Solo si estás segura o seguro de que no te importa nada de lo descartado.

> **Ojo (peligro real):** `git reset --hard` **no tiene deshacer para los cambios sin commitear**.
>
> - Los archivos modificados y no commiteados desaparecen para siempre.
> - Antes de correrlo, corré `git status` y `git diff`.
> - Si tenés dudas, guardá primero con `git stash` (sección 5.10).
>
> Además, `reset` sobre commits que ya subiste a un remoto obliga a un `push --force`, que puede pisar el trabajo de otros. Con el trabajo compartido (Módulo 3), la regla es: **no reescribir historia publicada**.

Una red de seguridad: los commits "descartados" por un `reset` no se borran enseguida. Git recuerda dónde estuvo `HEAD`:

```bash
git reflog
```

```text
7b2d4e8 (HEAD -> main) HEAD@{0}: reset: moving to HEAD~1
9c8d7e6 HEAD@{1}: commit: Simplifica aprobados
7b2d4e8 HEAD@{2}: commit: Anota fecha del parcial
```

Para volver al estado de antes del reset: `git reset --hard 9c8d7e6` (o `HEAD@{1}`). **El reflog salva commits, no cambios sin commitear.** Y es local: no se comparte.

#### ¿Revert o reset?

```mermaid
flowchart TD
    A{"¿El commit ya se subió<br/>o lo tiene otra persona?"}
    A -->|Sí| REV["git revert"]
    A -->|No| B{"¿Querés conservar<br/>el historial tal cual?"}
    B -->|Sí| REV
    B -->|"No: commit propio, privado y reciente"| RES["git reset"]
    RES --> N["--soft o --mixed para rehacer;<br/>--hard solo si no hay nada que perder"]
```

Ante la duda, `revert`. Nunca te va a dejar peor que antes.

> **Ejercicio 2.5 · Los tres resets**
>
> **Situación.** Querés deshacer un commit local, pero no sabés qué pasa con tus archivos en cada modo. Es el problema 5 del mapa.
>
> **Necesitás.** Una carpeta nueva `lab_reset` y la tabla de modos de la sección 5.7.
>
> **Hacé esto:**
>
> - **a)** Hacé `git init` y dos commits sobre `nota.txt`: primero con el texto `v1` (mensaje `Version 1`) y luego con `v2` (mensaje `Version 2`).
> - **b)** **Predecí** qué muestran `git status --short`, `git log --oneline` y `cat nota.txt` después de `git reset --soft HEAD~1`.
> - **c)** Hacé lo mismo con `git reset --mixed HEAD~1` y con `git reset --hard HEAD~1`.
> - **d)** Ejecutá cada variante y compará. Entre una prueba y la siguiente, volvé al estado original con `git reset --hard ORIG_HEAD`.
>
> **Terminaste cuando** acertaste las tres, o cuando entendés cada diferencia mirando la tabla de modos.
>
> **Si te trabás:** `--soft` conserva staging y archivos, `--mixed` vacía staging, `--hard` pisa todo.

### 5.8 Ramas: `git branch` y `git switch`

```bash
git branch                  # lista las ramas locales (la actual lleva *)
git branch mejora           # crea la rama "mejora" (no te mueve)
git switch mejora           # te mueve a "mejora"
git switch -c validacion    # crea "validacion" Y te mueve (-c = create)
git switch main             # volvés a main
git switch -               # volvés a la rama anterior
git branch -d mejora        # borra la rama si ya está fusionada
git branch -D mejora        # borra la rama aunque no esté fusionada (peligro)
```

Salida de `git branch`:

```text
  main
* mejora
```

La estrella marca dónde estás parado. Probá:

```bash
git switch -c mejora
echo "Revisar ejercicio 3" >> apuntes.txt
git commit -am "Anota pendiente del ejercicio 3"
git switch main
cat apuntes.txt
```

Al volver a `main` el archivo **no tiene** la línea nueva: está en la otra línea de tiempo. Volvé a `mejora` y reaparece. Los archivos de tu carpeta cambian cuando cambiás de rama; es normal y es lo que hace útil a las ramas.

> **Ojo:** si cambiás de rama con cambios sin commitear que chocarían con la rama destino, Git se niega.
>
> - El error empieza con `error: Your local changes to the following files would be overwritten by checkout:` (o `by switch`).
> - Y termina con `Please commit your changes or stash them before you switch branches.`
> - Opciones: commitear, o usar `git stash` (sección 5.10).

> **Ojo:** `fatal: a branch named 'mejora' already exists` significa que ya existe. Usá `git switch mejora` (sin `-c`).

### 5.9 `git merge`: fusionar

Siempre te parás **en la rama que recibe** y fusionás la otra.

#### Caso 1: fast-forward

`main` no avanzó mientras trabajabas en `mejora`:

```bash
git switch main
git merge mejora
```

```text
Updating 7b2d4e8..c3d4e5f
Fast-forward
 apuntes.txt | 1 +
 1 file changed, 1 insertion(+)
```

La palabra clave es `Fast-forward`: no hay commit de fusión; `main` simplemente se corrió hacia adelante.

#### Caso 2: merge commit

Ahora ambas ramas avanzan por separado:

```bash
git switch -c ensayo
echo "Idea: agregar tests" >> ideas.txt
git add ideas.txt
git commit -m "Agrega archivo de ideas"
git switch main
echo "Revisar apuntes de la clase 5" >> apuntes.txt
git commit -am "Anota revisión de la clase 5"
git merge ensayo
```

Como `main` y `ensayo` divergieron, Git abre el editor para el mensaje del merge commit, con un texto como `Merge branch 'ensayo'`. Guardá y salí.

> **Tip de Vim (editor de merge):** funciona igual que antes.
>
> - `:wq` y `Enter` para aceptar el mensaje sugerido.
> - Para abortar la fusión antes de confirmar: `:q!` y después `git merge --abort`.
> - Para que no se abra el editor: `git merge --no-edit ensayo`.

```text
Merge made by the 'ort' strategy.
 ideas.txt | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 ideas.txt
```

Miralo con el grafo:

```bash
git log --oneline --graph --all
```

Vas a ver la forma de "rombo": dos líneas que se juntan en el merge commit.

#### Caso 3: conflicto

Si las dos ramas cambiaron **la misma línea del mismo archivo**, Git no sabe quién gana:

```text
Auto-merging apuntes.txt
CONFLICT (content): Merge conflict in apuntes.txt
Automatic merge failed; fix conflicts and then commit the result.
```

No es un error grave: Git te pide que decidas. Abrí el archivo y vas a ver:

```text
<<<<<<< HEAD
Parcial el 12 de mayo
=======
Parcial el 14 de mayo
>>>>>>> ensayo
```

- Entre `<<<<<<< HEAD` y `=======` está tu versión (rama actual).
- Entre `=======` y `>>>>>>> ensayo` está la versión de la otra rama.

Para resolver: editá el archivo, dejá el texto final correcto y **borrá las tres líneas marcadoras**. Después:

```bash
git add apuntes.txt
git commit
```

(El `commit` sin `-m` abre el editor con un mensaje de merge listo.) Si te arrepentís de todo: `git merge --abort` y volvés a antes del merge. En el Módulo 3 practicamos conflictos con más calma.

> **Ejercicio 2.6 · "Already up to date", ¿cómo que ya está?**
>
> **Situación.** Ana quiere que `main` tenga el `validar.py` que escribió en una rama. Fusiona y Git le dice que no hay nada para hacer. Es el problema 6 del mapa.
>
> **Necesitás.** Una carpeta nueva `lab_merge`.
>
> **Hacé esto:**
>
> - **a)** Hacé `git init`, un commit inicial en `main` (`app.py`) y una rama `mejora` con un commit que agrega `validar.py`.
> - **b)** Estando en `mejora`, corré `git merge main` y mirá la respuesta: `Already up to date.`
> - **c)** Explicá por qué Git no hizo nada.
> - **d)** Encontrá el error de Ana y arreglalo para que `main` tenga `validar.py`.
>
> **Terminaste cuando** `ls` en `main` lista `validar.py` y podés explicar en una frase en qué rama hay que pararse para fusionar.
>
> **Si te trabás:** corré `git branch` y fijate dónde está la estrella.

### 5.10 `git stash`: el cajón de las cosas a medias

Estás a mitad de un cambio y necesitás cambiar de rama o traer algo, pero no querés commitear a medias. `stash` guarda tus cambios en un cajón y deja el directorio limpio.

```bash
echo "borrador sin terminar" >> apuntes.txt
git stash
```

```text
Saved working directory and index state WIP on main: 7b2d4e8 Anota fecha del parcial
```

Ahora `git status` dice que el árbol está limpio. Hacé lo que tengas que hacer (cambiar de rama, etc.) y después:

```bash
git stash list            # ver qué hay en el cajón
git stash pop             # recupera lo último y lo saca del cajón
git stash apply           # recupera pero deja copia en el cajón
git stash drop            # tira lo último guardado
```

```text
stash@{0}: WIP on main: 7b2d4e8 Anota fecha del parcial
```

Detalles:

- `git stash` guarda solo archivos **rastreados** modificados. Para incluir archivos nuevos: `git stash -u`.
- Poné nombre con `git stash push -m "borrador de validacion"`, para no confundirte con varios.
- El cajón es una pila: `pop` saca el último que entró.

> **Ojo:** `git stash pop` puede dar conflicto si la rama cambió.
>
> - Resolvé el conflicto como un merge.
> - Git no borra el stash si hubo conflicto, así que no se pierde.

> Chiste liviano: el stash es el cajón de los cables de tu casa. Sirve, pero si guardás 14 cosas sin nombre, después no sabés cuál es cuál. Nombralas.

> **Ejercicio 2.7 · El stash que dejó cosas afuera**
>
> **Situación.** Tenés trabajo a medias y necesitás limpiar el árbol, pero el stash no se llevó todo. Es el problema 7 del mapa.
>
> **Necesitás.** Una carpeta nueva `lab_stash`.
>
> **Hacé esto:**
>
> - **a)** Hacé `git init` y un commit de `app.py`. Después agregale una línea a `app.py` y creá un archivo nuevo `borrador.py` (sin `git add`).
> - **b)** **Predecí** qué va a mostrar `git status --short` después de `git stash`.
> - **c)** Corré `git stash`, mirá `git status --short` y recuperá todo con `git stash pop`.
> - **d)** Guardá **ambos** archivos en el cajón con el nombre `"app y borrador"`.
>
> **Terminaste cuando** `git status --short` queda vacío con el stash hecho, y tras un `git stash pop` vuelven ` M app.py` y `?? borrador.py`.
>
> **Si te trabás:** mirá en `git stash --help` la opción que incluye archivos sin seguimiento.

### 5.11 Mensajes de commit claros

Dentro de seis meses (o seis horas, a las 2 de la mañana), el mensaje es la única pista de por qué se hizo un cambio. Una convención breve:

1. **Primera línea:** hasta unos 50 caracteres, en modo imperativo, sin punto final. "Corrige el cálculo de aprobados", no "arreglé cosas".
2. **Línea en blanco.**
3. **Cuerpo (opcional):** explica el *por qué*, no el *qué* (el qué ya está en el diff). Líneas de hasta 72 caracteres.
4. **Un commit, una idea.** Si el mensaje necesita una "y", probablemente son dos commits.

| Mal | Bien |
|---|---|
| `cambios` | `Corrige el cálculo del promedio con lista vacía` |
| `arreglé lo de ayer` | `Evita ZeroDivisionError en promedio()` |
| `ultimo commit final v2` | `Agrega tests para aprobados()` |
| `wip` | `Prepara estructura del módulo de notas` |

Mensaje con cuerpo:

```bash
git commit
```

(En el editor:)

```text
Corrige aprobados() para incluir la nota mínima

La condición usaba > en lugar de >=, así que un 6 (nota de
aprobación) quedaba afuera del listado.
```

> **Tip:** el tiempo verbal del mensaje lo define tu equipo.
>
> - **Elegí uno y mantenelo** en todo el proyecto.
> - En este material sugerimos el imperativo en español ("Agrega", "Corrige", "Elimina").

> **Tip de terminal:** podés escribir título y cuerpo sin abrir el editor.
>
> - `git commit -m "Línea 1" -m "Cuerpo del mensaje"`: el primer `-m` arma el título y el segundo el cuerpo.

> **Ejercicio 2.8 · Elegí el mensaje**
>
> **Situación.** Corregiste `aprobados()` cambiando `>` por `>=` para que el 6 apruebe y ahora hay que commitearlo. Es el problema 8 del mapa.
>
> **Necesitás.** Un repo con un cambio pendiente en `notas.py` (puede ser cualquiera) y la convención de esta sección.
>
> **Hacé esto:**
>
> - **a)** Elegí el mejor mensaje: (a) `fix`, (b) `Arreglé el bug de ayer que no dejaba pasar a los que sacaron 6`, (c) `Corrige aprobados() para incluir la nota 6`, (d) `cambios en notas.py`. Justificá con la convención.
> - **b)** Escribí el comando completo que lo commitea con título **y** cuerpo (dos `-m`), sin abrir el editor.
> - **c)** Verificá el resultado con `git log --oneline -1` y con `git log -1`.
>
> **Terminaste cuando** `git log --oneline -1` muestra solo el título y `git log -1` muestra también el cuerpo.
>
> **Si te trabás:** el título va en el primer `-m` y el cuerpo en el segundo.

## 6. Recuadro de rescate: "Oh no, Git"

Situaciones comunes y la salida más segura. Inspirado en ohshitgit.com/es, con comandos adaptados al estilo moderno.

> **Antes de cualquier rescate:** corré `git status` y `git log --oneline -5`. Casi siempre el problema es menos grave de lo que parece, y saber dónde estás es la mitad del arreglo.

**Oh no, hice commit y me olvidé de un archivo o hay un error de tipeo.**

```bash
git add archivo_olvidado.py
git commit --amend --no-edit
```

Reemplaza el último commit por uno corregido. Solo si **no lo subiste**.

**Oh no, escribí mal el mensaje del último commit.**

```bash
git commit --amend
```

Se abre el editor; corregí el mensaje, `:wq`.

**Oh no, commiteé en `main` y quería hacerlo en una rama nueva.**

```bash
git branch mi-rama      # crea la rama en el commit actual
git reset --hard HEAD~1 # main vuelve un commit atrás
git switch mi-rama      # tu commit está acá
```

Atención: si tenés cambios sin commitear en ese momento, el `--hard` los pisa. Hacé `git stash` antes.

**Oh no, commiteé en la rama equivocada (y ya existe la correcta).**

```bash
git switch rama-correcta
git cherry-pick <hash-del-commit>   # copia ese commit acá
git switch rama-equivocada
git reset --hard HEAD~1             # lo saca de la equivocada
```

**Oh no, `git diff` no muestra nada pero cambié el archivo.**
Está en staging. Usá `git diff --staged`.

**Oh no, hice `git add` de un archivo que no quería.**

```bash
git restore --staged archivo.py
```

**Oh no, rompí un archivo y quiero la versión del último commit.**

```bash
git restore archivo.py
```

Descarta lo hecho desde el último commit (irreversible).

**Oh no, necesito la versión de un archivo de hace tres commits.**

```bash
git log --oneline -- archivo.py
git restore --source=<hash> archivo.py
```

**Oh no, un commit viejo rompió todo y ya lo subí.**

```bash
git log --oneline
git revert <hash>
```

Seguro para historia compartida.

**Oh no, hice `git reset --hard` y perdí commits.**

```bash
git reflog
git reset --hard <hash-de-antes>
```

Funciona para **commits**. Los cambios nunca commiteados no están en el reflog.

**Oh no, cambié de rama y los archivos desaparecieron.**
No desaparecieron: cada rama tiene sus archivos. `git switch rama-anterior` y vuelven. Verificá con `git branch` y `git log --oneline --all`.

**Oh no, `git switch` dice que mis cambios serían sobrescritos.**

```bash
git stash
git switch otra-rama
git stash pop   # (si querés los cambios acá o en la rama original)
```

**Oh no, estoy en un merge con conflictos y quiero escapar.**

```bash
git merge --abort
```

**Oh no, no entiendo en qué estado quedó todo.**
Último recurso: copiá la carpeta del proyecto entera a otro lado como respaldo. Con eso a salvo, probá lo que haga falta. Una copia de seguridad hecha a tiempo gana a cualquier comando. (Y en el Módulo 3 vas a ver que clonar desde GitHub también sirve de respaldo.)

**Oh no, me apareció `detached HEAD`.**
Significa que `HEAD` apunta a un commit suelto, no a una rama (pasa al mirar un commit viejo con `git switch --detach` o `git switch <hash>`). Para volver: `git switch main`. Si hiciste commits ahí y querés conservarlos: `git switch -c rama-nueva`.

## 7. Para romper y arreglar: el ejercicio guiado

Este es el ejercicio central. Armamos un programa chico de un TP, un commit va a introducir un bug, y vas a encontrarlo y arreglarlo con Git.

### 7.1 Armá el escenario

Abrí Git Bash (Windows) o tu terminal. Pegá los comandos de a bloques.

```bash
mkdir tp_notas
cd tp_notas
git init
```

Creá el programa `notas.py`:

```bash
cat > notas.py << 'EOF'
def promedio(notas):
    return sum(notas) / len(notas)


def aprobados(notas, minimo=6):
    return [n for n in notas if n >= minimo]


if __name__ == "__main__":
    notas = [4, 7, 9, 6]
    print("Promedio:", promedio(notas))
    print("Aprobados:", aprobados(notas))
EOF
git add notas.py
git commit -m "Agrega promedio y aprobados"
```

Probalo (en Windows puede ser `python` o `py`):

```bash
python3 notas.py
```

```text
Promedio: 6.5
Aprobados: [7, 9, 6]
```

Sigue la "historia del TP". Agregá un README y un cambio inocente:

```bash
echo "# TP de notas" > README.md
git add README.md
git commit -m "Agrega README"
```

Ahora el commit **maldito**: alguien (vos, a las 23:40) "simplifica" la condición y cambia `>=` por `>`:

```bash
sed -i 's/n >= minimo/n > minimo/' notas.py
git commit -am "Simplifica aprobados"
```

> **Ojo (macOS):** el `sed` de macOS pide un argumento distinto.
>
> - Comando: `sed -i '' 's/n >= minimo/n > minimo/' notas.py`.
> - Si no te querés pelear, abrí `notas.py` con un editor y cambiá `>=` por `>` a mano.

Un par de commits más, como pasa en la vida real:

```bash
echo "Entrega: 20 de mayo" >> README.md
git commit -am "Agrega fecha de entrega al README"
echo "Autor: tu nombre" >> README.md
git commit -am "Agrega autor al README"
```

### 7.2 Notá el síntoma

```bash
python3 notas.py
```

```text
Promedio: 6.5
Aprobados: [7, 9]
```

El 6 desapareció de los aprobados. Hace un rato daba `[7, 9, 6]`. Algo se rompió, pero el último commit es del README. ¿Cuándo fue?

### 7.3 Investigá con `log` y `diff`

Paso 1: mirá el historial.

```bash
git log --oneline
```

```text
8e7d6c5 Agrega autor al README
b4a3921 Agrega fecha de entrega al README
5c4d3b2 Simplifica aprobados
f1e2d3c Agrega README
a9b8c7d Agrega promedio y aprobados
```

(Tus hashes serán otros.) El mensaje "Simplifica aprobados" es sospechoso. Probá:

```bash
git show 5c4d3b2
```

(Usá el hash de **tu** pantalla. Si el pager se abre, `q` para salir.)

```text
commit 5c4d3b2...
Author: Tu Nombre <...>

    Simplifica aprobados

diff --git a/notas.py b/notas.py
@@ -3,4 +3,4 @@
 def aprobados(notas, minimo=6):
-    return [n for n in notas if n >= minimo]
+    return [n for n in notas if n > minimo]
```

Ahí está: `>=` pasó a `>`. Confirmalo comparando con la versión que andaba:

```bash
git diff a9b8c7d HEAD -- notas.py
```

Mismo resultado, visto desde el primer commit hasta hoy. También podés buscar dentro del pager con `/minimo` y `Enter`.

> **Tip:** si no sabés cuál commit rompió, hay una herramienta automática.
>
> - `git bisect` hace búsqueda binaria sobre el historial.
> - Se ve en "Para seguir aprendiendo"; para hoy alcanza con `log` y `show`.

### 7.4 Arreglalo, primera forma: `revert`

Como el commit malo está en el medio del historial, y otros commits vinieron después, `revert` es la opción segura:

```bash
git revert 5c4d3b2
```

Se abre el editor con `Revert "Simplifica aprobados"`. `:wq` y `Enter`.

```bash
python3 notas.py
```

```text
Promedio: 6.5
Aprobados: [7, 9, 6]
```

Mirá el historial:

```bash
git log --oneline
```

```text
d2c1b0a Revert "Simplifica aprobados"
8e7d6c5 Agrega autor al README
b4a3921 Agrega fecha de entrega al README
5c4d3b2 Simplifica aprobados
f1e2d3c Agrega README
a9b8c7d Agrega promedio y aprobados
```

Los commits del README siguieron intactos, y quedó registrado qué se deshizo.

### 7.5 Arreglalo, segunda forma: `restore`

Imaginá que **no** commiteás el arreglo y querés solo traer la versión buena del archivo.

Primero dejá todo como estaba antes del revert. En un repo de práctica podés hacer `git reset --hard HEAD~1`; acá sí es seguro porque no hay cambios sin commitear y el commit es tuyo y local.

```bash
git status
git reset --hard HEAD~1
```

Ahora traé el archivo de cuando andaba:

```bash
git restore --source=a9b8c7d notas.py
git diff
```

`git diff` te muestra el cambio inverso listo. Si estás conforme:

```bash
git commit -am "Restaura la condicion >= en aprobados()"
```

Fijate qué difiere:

- Con `revert`, el mensaje lo arma Git y deshace *exactamente un commit*.
- Con `restore`, vos elegís qué archivo y de qué momento, y el commit lo escribís vos.

Para un archivo suelto, `restore` es más directo; para deshacer un cambio completo, `revert`.

### 7.6 Cerrá con una rama

Ahora hacé bien lo que quisieron hacer a las 23:40: probar una mejora **sin riesgo**.

```bash
git switch -c mejora-aprobados
```

Editá `notas.py` y agregá una función nueva:

```python
def porcentaje_aprobados(notas, minimo=6):
    return len(aprobados(notas, minimo)) / len(notas) * 100
```

```bash
git add notas.py
git commit -m "Agrega porcentaje_aprobados()"
git switch main
git merge mejora-aprobados
git log --oneline --graph --all
```

Debería ser un fast-forward (la historia queda en línea recta). Para ver también el merge commit, hacé un commit en `main` antes del merge (por ejemplo, tocando el README) y repetí.

### 7.7 Variante opcional: el peligro del `--hard` (sin riesgo)

Probalo en este repo de práctica para **sentir** por qué lo llamamos peligroso:

```bash
echo "# cambio importante sin commitear" >> README.md
git status
git reset --hard HEAD
cat README.md
```

La línea que agregaste desapareció. Ningún comando la trae de vuelta. Esa es la razón de la regla: antes del `--hard`, mirá `git status`.

## 8. Ejercicios graduados

Primero intentalos con las pistas. Cada uno dice cuándo ya podés considerarlo terminado, y las soluciones están en la sección 10.

Todos retoman el problema del módulo: volver atrás sin perder trabajo. Cada uno trabaja un problema del mapa.

### Básicos

**1. Leer la historia** (problema 2 del mapa).

**Necesitás:** el repositorio `tp_notas` de la sección 7.1.

**Hacé esto:**

- **a)** Mostrá los commits en una línea cada uno.
- **b)** Mostrá solo los commits que tocaron `README.md`.
- **c)** Mostrá el contenido de `notas.py` tal como estaba en el primer commit, **sin modificarlo**.
- **d)** Confirmá que no cambiaste nada.

**Pistas:** `git log --oneline`, `git log --oneline -- <archivo>`, `git show <hash>:<archivo>`.

**Terminaste cuando** mostraste las tres cosas y `git status` sigue diciendo "working tree clean".

**2. Las dos caras de `diff`** (problema 3 del mapa).

**Necesitás:** `tp_notas`, con el árbol limpio.

**Hacé esto:**

- **a)** Modificá una línea de `README.md`.
- **b)** Mostrá el cambio con `git diff`.
- **c)** Pasalo a staging y volvé a correr `git diff`.
- **d)** Encontrá el cambio con el comando que compara staging contra el último commit.

**Pistas:** `git add`, `git diff --staged`.

**Terminaste cuando** podés explicar por qué `git diff` quedó vacío después del `add` y dónde se ve el cambio.

**3. Un `restore` consciente** (problema 4 del mapa).

**Necesitás:** `tp_notas`, con el árbol limpio.

**Hacé esto:**

- **a)** Cambiá cualquier línea de `notas.py` y mirá el diff.
- **b)** Descartá el cambio.
- **c)** Repetí el cambio y pasalo a staging.
- **d)** Sacalo de staging *sin perderlo*.

**Pistas:** `git restore <archivo>` contra `git restore --staged <archivo>`.

**Terminaste cuando**, en la segunda parte, el archivo sigue modificado pero ya no está en staging.

### Intermedios

**4. Mensajes que se entienden** (problema 8 del mapa).

**Necesitás:** `tp_notas`, con el árbol limpio.

**Hacé esto:**

- **a)** Hacé un commit que maneje la lista vacía en `promedio()` devolviendo `0`. Tiene que llevar un cuerpo que explique el porqué.
- **b)** Hacé otro commit que agregue un archivo `test_notas.py` con dos `assert`.
- **c)** Hacé un tercero que actualice el README.
- **d)** Revisá que cada título sea imperativo y tenga hasta 50 caracteres.

**Pistas:** `git commit` sin `-m` (se abre Vim) o dos `-m`; verificá con `git log`.

**Terminaste cuando** `git log --oneline` se lee como una historia coherente y cada commit hace una sola cosa.

**5. Ramas y fusión con rombo** (problema 6 del mapa).

**Necesitás:** `tp_notas`, con el árbol limpio.

**Hacé esto:**

- **a)** Creá la rama `experimento` y hacé un commit ahí.
- **b)** Volvé a `main` y hacé **otro** commit distinto.
- **c)** Fusioná y verificá el grafo.
- **d)** Repetilo para lograr un **fast-forward** y compará los dos grafos.

**Pistas:** `git switch -c`, `git merge`, `git log --oneline --graph --all`.

**Terminaste cuando** el grafo muestra un merge commit con dos padres, y sabés decir por qué el segundo caso no lo tiene.

**6. Stash al rescate** (problema 7 del mapa).

**Necesitás:** `tp_notas`, con el árbol limpio.

**Hacé esto:**

- **a)** Dejá cambios sin commitear en `notas.py`.
- **b)** Guardalos en el stash con un nombre.
- **c)** Cambiá a otra rama, hacé lo que tengas que hacer y volvé.
- **d)** Recuperá tus cambios.

**Pistas:** `git stash push -m "..."`, `git switch`, `git stash list`, `git stash pop`.

**Terminaste cuando** `git stash list` quedó vacío y tus cambios están de vuelta en el archivo.

**7. Revertir en el medio** (problema 1 del mapa).

**Necesitás:** una carpeta nueva con `git init`.

**Hacé esto:**

- **a)** Hacé cuatro commits seguidos; el segundo introduce un error a propósito.
- **b)** Comprobá que el programa falla.
- **c)** Deshacé solo el segundo con `revert`, sin tocar el tercero ni el cuarto.
- **d)** Contá los commits del historial.

**Pistas:** `git log --oneline`, `git revert <hash-del-segundo>`.

**Terminaste cuando** el programa vuelve a andar y el historial conserva los cuatro commits más el revert.

### Desafío

**8. El detective** (integra los problemas 2, 3 y 6 del mapa).

**Necesitás:** un proyecto con al menos diez commits donde un test pasa al inicio y falla al final. Pedíselo a un compañero o armalo vos con otro repo.

**Hacé esto:**

- **a)** Corré el test y comprobá que falla.
- **b)** Encontrá cuál commit lo rompió **sin leer el código completo**.
- **c)** Mirá el diff de ese commit.
- **d)** Arreglalo en una rama separada y fusionalo en `main`.

**Pistas:** `git log --oneline`, `git show`, `git diff <a> <b>`, y si querés lucirte, `git bisect start`, `git bisect bad`, `git bisect good <hash>`, `git bisect run <comando-de-test>`, y al final `git bisect reset`.

**Terminaste cuando** (1) identificaste el commit culpable con evidencia (el diff), (2) el arreglo vive en una rama y está fusionado en `main`, y (3) `git log --oneline --graph --all` muestra la historia limpia.

**9. Volver del `--hard` (extra)** (problema 5 del mapa).

**Necesitás:** un repo de práctica nuevo.

**Hacé esto:**

- **a)** Hacé tres commits.
- **b)** Corré `git reset --hard HEAD~2`.
- **c)** Recuperá los dos commits perdidos.
- **d)** Repetí con un cambio **sin commitear** y comprobá la diferencia.

**Pistas:** `git reflog`, `git reset --hard <hash>`.

**Terminaste cuando** recuperaste los commits y podés explicar por qué lo sin commitear no vuelve.

## 9. Referencia rápida de comandos

| Quiero... | Comando |
|---|---|
| Ver el estado actual | `git status` |
| Ver el historial (una línea) | `git log --oneline` |
| Ver todas las ramas en grafo | `git log --oneline --graph --all` |
| Ver cambios sin preparar | `git diff` |
| Ver cambios preparados | `git diff --staged` |
| Comparar con el último commit | `git diff HEAD` |
| Comparar dos commits | `git diff <a> <b>` |
| Ver qué hizo un commit | `git show <hash>` |
| Ver un archivo en un commit | `git show <hash>:<archivo>` |
| Sacar un archivo de staging | `git restore --staged <archivo>` |
| Descartar cambios de un archivo | `git restore <archivo>` |
| Traer un archivo de un commit | `git restore --source=<hash> <archivo>` |
| Deshacer un commit (seguro) | `git revert <hash>` |
| Deshacer el último commit, conservando cambios | `git reset HEAD~1` (o `--soft`) |
| Tirar todo hasta un commit (peligroso) | `git reset --hard <hash>` |
| Ver dónde estuvo HEAD | `git reflog` |
| Corregir el último commit | `git commit --amend` |
| Listar ramas | `git branch` |
| Crear rama y moverme | `git switch -c <rama>` |
| Cambiar de rama | `git switch <rama>` |
| Borrar rama fusionada | `git branch -d <rama>` |
| Fusionar una rama en la actual | `git merge <rama>` |
| Abortar un merge | `git merge --abort` |
| Guardar cambios a medias | `git stash push -m "<nombre>"` |
| Ver el cajón / recuperar | `git stash list` / `git stash pop` |


**Pager `less`:** <kbd>q</kbd> salir, `/texto` buscar, <kbd>n</kbd> siguiente, `Espacio` página, <kbd>g</kbd>/<kbd>G</kbd> inicio/fin.
**Vim al pasar:** <kbd>i</kbd> insertar, `Esc` volver, `:wq` guardar y salir, `:q!` salir sin guardar.

## 10. Soluciones

Probalas vos primero. Todas las salidas de abajo se probaron con git real en un directorio temporal.

Los hashes y las fechas van a ser distintos en tu máquina. Los mensajes pueden salir en español si tu Git está configurado así.

Las soluciones de los ejercicios graduados parten del escenario `tp_notas` de la sección 7.1 (hasta el commit "Agrega autor al README"), salvo que se diga otra cosa.

### Ejercicio 2.1 · Elegí cómo volver atrás

**Idea.** La herramienta depende de dos preguntas: ¿hay un commit de por medio? ¿Alguien más ya lo tiene?

**Paso a) Caso 1: descartar `ordenar()` sin commit**

```bash
git restore ordenar.py
git status --short
```

*Qué hace este paso:* `restore` devuelve el archivo a como estaba en el último commit. `status --short` no imprime nada: ya no hay cambios. Va `restore` porque los cambios nunca llegaron a un commit y querés volver al último.

**Paso b) Caso 2: el commit ya está en GitHub**

```bash
git revert 9c8d7e6
```

```text
[main 4d5e6f7] Revert "Simplifica aprobados"
 1 file changed, 1 insertion(+), 1 deletion(-)
```

*Qué hace este paso:* agrega un commit nuevo que deshace al malo y no toca el historial. Va `revert` porque el commit ya está compartido y no se reescribe historia publicada.

**Paso c) Caso 3: rehacer el mensaje `asdf`**

```bash
git commit --amend -m "Agrega modulo de notas"
git log --oneline
```

```text
fad063f Agrega modulo de notas
402fa2c Base
```

*Qué hace este paso:* `--amend` reemplaza el último commit por uno corregido. Se puede porque el commit es tuyo y local. El mismo resultado sale con `git reset --soft HEAD~1` seguido de un `commit` nuevo.

**Error típico.** Usar `git reset --hard` en el caso 2 y después necesitar `push --force`, que le pisa el trabajo a tu compañera. Otro: aplicar `restore` en el caso 3 esperando "arreglar" un mensaje. `restore` toca archivos, no mensajes.

**Para pensar.** Si en el caso 3 ya hubieras hecho `push`, ¿seguirías usando `--amend`? ¿Qué pasaría con quien ya bajó el commit?

### Ejercicio 2.2 · Predecí el log

**Idea.** `git log -- <archivo>` filtra la historia: muestra solo los commits donde ese archivo cambió.

**Paso a) Armá el repo**

```bash
mkdir lab_log && cd lab_log
git init
```

*Qué hace este paso:* crea una carpeta de práctica con un repositorio vacío.

**Paso b) Hacé los tres commits**

```bash
echo 1 > a.py
git add a.py
git commit -m "Crea a.py"
echo 1 > b.py
git add b.py
git commit -m "Crea b.py"
echo 2 >> a.py
git commit -am "Edita a.py"
```

*Qué hace este paso:* `a.py` queda tocado por dos commits (el primero y el tercero) y `b.py` por uno solo (el segundo).

**Paso c) Predicción**

El primer `log` va a imprimir 2 líneas (`Edita a.py` y `Crea a.py`). El segundo, 1 línea (`Crea b.py`).

*Qué hace este paso:* aplicás la regla del filtro `-- archivo` antes de mirar la pantalla.

**Paso d) Ejecutá y compará**

```bash
git log --oneline -- a.py
git log --oneline -- b.py
```

```text
644fd6f Edita a.py
4c5c710 Crea a.py
3d9a1b2 Crea b.py
```

*Qué hace este paso:* las dos primeras líneas son del primer comando y la última, del segundo. Coincide con la predicción. Si no coincidió, revisá en qué commit se tocó cada archivo.

**Error típico.** Olvidarse del `--`. Con `git log --oneline a.py` suele funcionar, pero si el archivo ya no existe Git protesta con `ambiguous argument`. El `--` separa las opciones de las rutas.

**Para pensar.** ¿Qué mostraría `git log --oneline` sin ningún filtro? ¿Y si borraras `b.py` y repitieras el filtro?

### Ejercicio 2.3 · Tres diffs, tres respuestas

**Idea.** Una misma línea puede estar en uno de tres lugares, y cada `diff` compara un par distinto de lugares.

**Paso a) Armá el repo con un commit**

```bash
mkdir lab_diff && cd lab_diff
git init
echo "Linea 0" > README.md
git add README.md
git commit -m "Crea README"
```

*Qué hace este paso:* deja `Linea 0` en el repositorio.

**Paso b) Dejá una línea en staging y otra solo en el archivo**

```bash
echo "Linea 1" >> README.md
git add README.md
echo "Linea 2" >> README.md
```

*Qué hace este paso:* `Linea 1` queda en staging. `Linea 2` queda solo en el working directory.

**Paso c) Predicción**

- `git diff`: solo `+Linea 2`.
- `git diff --staged`: solo `+Linea 1`.
- `git diff HEAD`: `+Linea 1` y `+Linea 2`.

*Qué hace este paso:* ubicás cada línea en su lugar y deducís qué dos lugares compara cada comando.

**Paso d) Ejecutá los tres y compará**

```bash
git diff
git diff --staged
git diff HEAD
```

```text
+Linea 2
+Linea 1
+Linea 1
+Linea 2
```

*Qué hace este paso:* se muestran solo las líneas con `+` de cada diff, en orden. `git diff` compara working directory contra staging. `git diff --staged` compara staging contra el último commit. `git diff HEAD` compara working directory contra el último commit.

**Error típico.** Pensar que `git diff` "perdió" la `Linea 1` después del `add`. No se perdió: está en staging.

**Para pensar.** Si hicieras `git add README.md` otra vez, ¿qué mostraría ahora `git diff`?

### Ejercicio 2.4 · Completá el comando

**Idea.** Hay dos `restore` distintos: `--staged` mueve un archivo entre staging y working directory, y `--source` trae contenido de un commit.

**Paso a) Armá `lab_restore` con tres commits**

```bash
mkdir lab_restore && cd lab_restore
git init
printf 'def aprobados(notas, minimo=6):\n    return [n for n in notas if n >= minimo]\n' > notas.py
git add notas.py
git commit -m "Agrega aprobados()"
sed -i 's/n >= minimo/n > minimo/' notas.py
git commit -am "Simplifica aprobados"
echo "# TP" > README.md
git add README.md
git commit -m "Agrega README"
```

*Qué hace este paso:* arma la historia: `>=`, después `>`, después el README. En macOS usá `sed -i ''` o editá a mano.

**Paso b) Dejá `README.md` en staging**

```bash
echo "Autor: Ana" >> README.md
git add README.md
```

*Qué hace este paso:* el README queda modificado y preparado, listo para el primer hueco.

**Paso c) Primer hueco: sacarlo de staging sin perder la línea**

```bash
git restore --staged README.md
```

*Qué hace este paso:* `--staged` saca el archivo de staging sin tocar su contenido. La línea `Autor: Ana` sigue en el archivo.

**Paso d) Segundo hueco: traer la versión de hace dos commits**

```bash
git restore --source=HEAD~2 notas.py
git status --short
git diff notas.py
```

```text
 M README.md
 M notas.py
```

```text
-    return [n for n in notas if n > minimo]
+    return [n for n in notas if n >= minimo]
```

*Qué hace este paso:* `--source=<commit>` trae al working directory la versión de ese commit. `HEAD~2` es el commit "Agrega aprobados()", el de antes de simplificar. El segundo bloque es la parte relevante de `git diff notas.py`: vuelve el `>=`.

**Error típico.** Escribir `git restore README.md` a secas para "sacar de staging". Eso descarta los cambios del working directory y no saca nada de staging.

**Para pensar.** ¿Qué diferencia hay entre `git restore --source=HEAD~2 notas.py` y `git revert` del commit "Simplifica aprobados"?

### Ejercicio 2.5 · Los tres resets

**Idea.** Los tres modos mueven la rama igual. Se diferencian en qué hacen con staging y con el working directory.

**Paso a) Armá `lab_reset` con dos commits**

```bash
mkdir lab_reset && cd lab_reset
git init
echo v1 > nota.txt
git add nota.txt
git commit -m "Version 1"
echo v2 > nota.txt
git commit -am "Version 2"
```

*Qué hace este paso:* deja la historia `Version 1`, `Version 2`, con `nota.txt` en `v2`.

**Paso b) Predicción para `--soft`**

`git status --short` muestra `M  nota.txt` (en staging), `git log --oneline` queda con `Version 1` y `cat nota.txt` muestra `v2`.

*Qué hace este paso:* `--soft` mueve la rama y conserva staging y working directory.

**Paso c) Predicción para `--mixed` y `--hard`**

- `--mixed`: ` M nota.txt` (sin staging), log con `Version 1`, `v2`.
- `--hard`: status vacío, log con `Version 1`, `v1`.

*Qué hace este paso:* `--mixed` vacía staging y conserva el archivo. `--hard` además pisa el archivo.

**Paso d) Ejecutá cada uno y compará**

```bash
git reset --soft HEAD~1
git status --short
cat nota.txt
git reset --hard ORIG_HEAD
```

```text
M  nota.txt
v2
```

Repetí el bloque cambiando `--soft` por `--mixed` y por `--hard` (en el último, saltá el `reset --hard ORIG_HEAD`).

| Modo | `git status --short` | `cat nota.txt` |
|---|---|---|
| `--soft` | `M  nota.txt` (en staging) | `v2` |
| `--mixed` | ` M nota.txt` (sin staging) | `v2` |
| `--hard` | vacío | `v1` |

*Qué hace este paso:* en los tres, `git log --oneline` queda con solo `Version 1`. `ORIG_HEAD` es el lugar donde estaba `HEAD` antes del reset, y sirve para volver al estado original entre prueba y prueba.

**Error típico.** Confundir `M ` (letra en la primera columna: en staging) con ` M` (en la segunda: sin staging). Y correr `--hard` con cambios sin commitear.

**Para pensar.** ¿Cuál de los tres usarías para "juntar" dos commits en uno? ¿Por qué?

### Ejercicio 2.6 · "Already up to date", ¿cómo que ya está?

**Idea.** `git merge X` trae X hacia la rama donde estás parada o parado. Hay que estar en la rama que **recibe**.

**Paso a) Armá `lab_merge`**

```bash
mkdir lab_merge && cd lab_merge
git init
echo "print('app')" > app.py
git add app.py
git commit -m "Crea app.py"
git switch -c mejora
echo "print('validar')" > validar.py
git add validar.py
git commit -m "Agrega validar.py"
```

*Qué hace este paso:* `main` tiene `app.py` y `mejora` tiene además `validar.py`. Quedaste parada o parado en `mejora`.

**Paso b) Reproducí lo que hizo Ana**

```bash
git merge main
```

```text
Already up to date.
```

*Qué hace este paso:* Ana fusionó `main` **dentro** de `mejora`.

**Paso c) Explicá por qué no pasó nada**

`mejora` ya contenía todo lo de `main`, así que no había nada para traer. Git respondió con razón.

*Qué hace este paso:* separás el mensaje (correcto) de la expectativa de Ana (equivocada).

**Paso d) Arreglalo**

```bash
git switch main
git merge mejora
ls
```

```text
Updating a54726c..c34c28e
Fast-forward
 validar.py | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 validar.py
app.py
validar.py
```

*Qué hace este paso:* te parás en la rama que **recibe** (`main`) y fusionás la otra (`mejora`). `ls` ya lista `validar.py`.

**Error típico.** Pensar que `git merge X` "manda" la rama actual hacia X. Es al revés: trae X hacia donde estás parada o parado.

**Para pensar.** Si `main` también hubiera avanzado, ¿habría sido fast-forward? ¿Qué habría pasado en vez de eso?

### Ejercicio 2.7 · El stash que dejó cosas afuera

**Idea.** `git stash` guarda solo archivos rastreados. Los archivos nuevos necesitan `-u`.

**Paso a) Armá `lab_stash` con cambios a medias**

```bash
mkdir lab_stash && cd lab_stash
git init
echo "print('app')" > app.py
git add app.py
git commit -m "Crea app.py"
echo "# nueva linea" >> app.py
echo "print('borrador')" > borrador.py
```

*Qué hace este paso:* `app.py` queda modificado (rastreado) y `borrador.py` es un archivo nuevo, sin `git add`.

**Paso b) Predicción**

Después de `git stash`, `git status --short` va a mostrar `?? borrador.py`.

*Qué hace este paso:* anticipás que el archivo nuevo no está rastreado, así que el stash lo ignora.

**Paso c) Ejecutá, compará y recuperá**

```bash
git stash
git status --short
git stash pop
```

```text
?? borrador.py
```

*Qué hace este paso:* la predicción se cumple: `borrador.py` quedó afuera (`??`). El `pop` devuelve la modificación de `app.py`.

**Paso d) Guardá ambos con nombre**

```bash
git stash push -u -m "app y borrador"
git status --short
git stash list
git stash pop
git status --short
```

```text
stash@{0}: On main: app y borrador
 M app.py
?? borrador.py
```

*Qué hace este paso:* el flag `-u` (`--include-untracked`) mete también el archivo nuevo. El primer `status` no imprime nada, que es justo lo que querías. Después el `stash list` muestra el cajón con nombre y, tras el `pop`, el último `status` trae de vuelta ` M app.py` y `?? borrador.py`.

**Error típico.** Confiar en que `git stash` guarda todo, cambiar de rama y descubrir que el archivo nuevo te siguió.

**Para pensar.** ¿Qué diferencia hay entre `git stash pop` y `git stash apply`? ¿Cuándo preferirías `apply`?

### Ejercicio 2.8 · Elegí el mensaje

**Idea.** Un buen mensaje es imperativo, nombra qué cambia y entra en unos 50 caracteres. El porqué va en el cuerpo.

**Paso a) Elegí el mejor mensaje**

La mejor es la (c), `Corrige aprobados() para incluir la nota 6`: imperativo, nombra la función y dice qué cambia.

*Qué hace este paso:* (a) `fix` y (d) `cambios en notas.py` no dicen nada. (b) cuenta una historia ("el bug de ayer") en lugar de decir qué hace el commit.

**Paso b) Escribí el comando con título y cuerpo**

```bash
git commit -am "Corrige aprobados() para incluir la nota 6" -m "La condicion usaba > en lugar de >=, asi que un 6 quedaba afuera."
```

```text
[main e302366] Corrige aprobados() para incluir la nota 6
 1 file changed, 1 insertion(+)
```

*Qué hace este paso:* los dos `-m` arman título y cuerpo separados por una línea en blanco, sin abrir el editor.

**Paso c) Verificá**

```bash
git log --oneline -1
git log -1
```

```text
e302366 Corrige aprobados() para incluir la nota 6
```

*Qué hace este paso:* `--oneline` muestra solo el título. `git log -1` muestra además el cuerpo, debajo de la fecha.

**Error típico.** Poner todo en un solo `-m` larguísimo, con un título que pasa de los 50 caracteres.

**Para pensar.** Dentro de seis meses, ¿qué te sirve más: el título o el cuerpo? ¿Qué pondrías en cada uno?

### Ejercicios graduados: Leer la historia

**Idea.** Se puede mirar el pasado, incluso un archivo viejo, sin mover nada del presente.

**Paso a) Historial en una línea**

```bash
git log --oneline
```

```text
558a6b3 Agrega autor al README
076d0c5 Agrega fecha de entrega al README
1cde050 Simplifica aprobados
c7cbb2e Agrega README
af0814d Agrega promedio y aprobados
```

*Qué hace este paso:* una línea por commit, del más nuevo al más viejo.

**Paso b) Commits que tocaron `README.md`**

```bash
git log --oneline -- README.md
```

```text
558a6b3 Agrega autor al README
076d0c5 Agrega fecha de entrega al README
c7cbb2e Agrega README
```

*Qué hace este paso:* el filtro `-- archivo` deja solo los commits donde ese archivo cambió.

**Paso c) `notas.py` del primer commit**

```bash
git show $(git rev-list --max-parents=0 HEAD):notas.py
```

```text
def promedio(notas):
    return sum(notas) / len(notas)
...
```

*Qué hace este paso:* `git rev-list --max-parents=0 HEAD` imprime el hash del primer commit, el que no tiene padre. `commit:archivo` muestra el archivo como estaba ahí, con `>=`; `...` abrevia el resto. Si preferís, copiá el hash de la última línea del paso a) y usalo directo: `git show af0814d:notas.py`.

**Paso d) Confirmá que no cambiaste nada**

```bash
git status
```

```text
On branch main
nothing to commit, working tree clean
```

*Qué hace este paso:* `show` solo mira; el árbol sigue limpio.

**Error típico.** Escribir `git show af0814d notas.py` sin los dos puntos. No muestra el archivo viejo: muestra el commit entero.

**Para pensar.** ¿Cómo mirarías la versión de `README.md` de hace dos commits?

### Ejercicios graduados: Las dos caras de diff

**Idea.** Después del `add`, el cambio no desaparece: cambia de lugar.

**Paso a) Modificá una línea**

```bash
sed -i 's/Autor: tu nombre/Autor: Ana/' README.md
```

*Qué hace este paso:* reemplaza la línea del autor. En macOS usá `sed -i ''` o editá el archivo a mano.

**Paso b) Mostrá el cambio**

```bash
git diff
```

```text
-Autor: tu nombre
+Autor: Ana
```

*Qué hace este paso:* compara working directory contra staging y ve las dos líneas.

**Paso c) Pasalo a staging y repetí `git diff`**

```bash
git add README.md
git diff
```

*Qué hace este paso:* el segundo `git diff` sale **vacío**, porque working directory y staging ahora son iguales.

**Paso d) Encontrá el cambio**

```bash
git diff --staged
```

```text
-Autor: tu nombre
+Autor: Ana
```

*Qué hace este paso:* compara staging contra el último commit, y ahí está el cambio.

**Error típico.** Creer que el `add` borró el cambio. Está, solo que en otro lugar.

**Para pensar.** ¿Qué comando muestra los dos lugares a la vez, working directory contra el último commit?

### Ejercicios graduados: Un restore consciente

**Idea.** `restore` tiene dos caras: una descarta cambios y la otra solo los baja de staging.

**Paso a) Cambiá una línea de `notas.py` y mirá el diff**

```bash
echo "# prueba" >> notas.py
git diff
```

```text
+# prueba
```

*Qué hace este paso:* se muestra solo la línea agregada (el diff completo trae más contexto).

**Paso b) Descartá el cambio**

```bash
git restore notas.py
git status
```

```text
nothing to commit, working tree clean
```

*Qué hace este paso:* el archivo vuelve al último commit y la línea no vuelve nunca más.

**Paso c) Repetí el cambio y pasalo a staging**

```bash
echo "# prueba" >> notas.py
git add notas.py
```

*Qué hace este paso:* el cambio queda preparado para el próximo commit.

**Paso d) Sacalo de staging sin perderlo**

```bash
git restore --staged notas.py
git status --short
```

```text
 M notas.py
```

*Qué hace este paso:* ` M` significa "modificado, sin preparar": el cambio sigue en el archivo.

**Error típico.** Usar `git restore notas.py` en la segunda parte y perder el cambio sin querer. Mirá siempre `git diff` antes.

**Para pensar.** ¿Cómo te darías cuenta, solo con `git status`, de si un archivo está en staging o no?

### Ejercicios graduados: Mensajes que se entienden

**Idea.** Un commit, una idea: tres cambios distintos son tres commits con título imperativo.

**Paso a) Commit de la lista vacía, con cuerpo**

```bash
cat > notas.py << 'EOF'
def promedio(notas):
    if not notas:
        return 0
    return sum(notas) / len(notas)


def aprobados(notas, minimo=6):
    return [n for n in notas if n > minimo]


if __name__ == "__main__":
    notas = [4, 7, 9, 6]
    print("Promedio:", promedio(notas))
    print("Aprobados:", aprobados(notas))
EOF
git commit -am "Maneja la lista vacia en promedio()" -m "Una lista vacia provocaba ZeroDivisionError al dividir por len(notas) == 0. Ahora devuelve 0."
```

*Qué hace este paso:* el cuerpo explica el porqué (el qué ya lo dice el diff).

**Paso b) Commit de los tests**

```bash
cat > test_notas.py << 'EOF'
from notas import promedio

assert promedio([4, 6]) == 5
assert promedio([]) == 0
print("OK")
EOF
python3 test_notas.py
git add test_notas.py
git commit -m "Agrega tests para promedio()"
```

```text
OK
```

*Qué hace este paso:* corrés el test antes de commitear. `git commit -am` no incluye archivos nuevos, por eso el `git add test_notas.py`.

**Paso c) Commit del README**

```bash
echo "Tests: python3 test_notas.py" >> README.md
git commit -am "Documenta como correr los tests"
```

*Qué hace este paso:* el tercer cambio va en su propio commit.

**Paso d) Revisá el historial**

```bash
git log --oneline -3
```

```text
8b44faa Documenta como correr los tests
b617607 Agrega tests para promedio()
2dffb1e Maneja la lista vacia en promedio()
```

*Qué hace este paso:* cada commit hace una sola cosa, con título imperativo de menos de 50 caracteres. Si en vez de dos `-m` usás `git commit` a secas, escribís lo mismo en Vim.

**Error típico.** Meter los tres cambios en un único `git commit -am "arreglos"`. Después nadie sabe qué hizo cada uno.

**Para pensar.** Si tuvieras que revertir solo los tests, ¿qué tan fácil sería con un commit único?

### Ejercicios graduados: Ramas y fusión con rombo

**Idea.** El rombo aparece cuando las dos ramas avanzaron. Si solo avanzó una, es fast-forward.

**Paso a) Rama `experimento` con un commit**

```bash
git switch -c experimento
echo "Idea: agregar tests" > ideas.txt
git add ideas.txt
git commit -m "Agrega archivo de ideas"
```

*Qué hace este paso:* la rama sale de `main` y suma un commit propio.

**Paso b) Otro commit distinto en `main`**

```bash
git switch main
echo "Revisar" >> README.md
git commit -am "Anota revision en el README"
```

*Qué hace este paso:* ahora ambas ramas avanzaron por su lado.

**Paso c) Fusioná y verificá el grafo**

```bash
git merge --no-edit experimento
git log --oneline --graph --all
```

```text
Merge made by the 'ort' strategy.
 ideas.txt | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 ideas.txt
*   b00cd52 Merge branch 'experimento'
|\
| * 72b5609 Agrega archivo de ideas
* | 167398a Anota revision en el README
|/
* 460b08a Agrega autor al README
```

*Qué hace este paso:* el merge commit (`b00cd52`) tiene dos padres: es el rombo.

**Paso d) Repetí para un fast-forward**

```bash
git switch -c otra
echo "x" > otra.txt
git add otra.txt
git commit -m "Agrega otra.txt"
git switch main
git merge otra
```

```text
Updating b00cd52..2d5382f
Fast-forward
 otra.txt | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 otra.txt
```

*Qué hace este paso:* `main` no avanzó mientras tanto. En el grafo, `otra.txt` queda en línea recta sobre el merge anterior, sin commit de fusión nuevo.

**Error típico.** Hacer el commit en `main` antes de crear la rama y esperar un rombo. O fusionar estando parada o parado en la rama equivocada.

**Para pensar.** ¿Qué tendrías que hacer para que el segundo caso también formara un rombo?

### Ejercicios graduados: Stash al rescate

**Idea.** El stash te deja el árbol limpio para cambiar de rama y después te devuelve el trabajo a medias.

**Paso a) Dejá cambios sin commitear**

```bash
echo "# borrador" >> notas.py
```

*Qué hace este paso:* `notas.py` queda modificado.

**Paso b) Guardalos con nombre**

```bash
git stash push -m "borrador de notas"
git status --short
```

```text
Saved working directory and index state On main: borrador de notas
```

*Qué hace este paso:* el mensaje `Saved ...` confirma el stash. `git status --short` no imprime nada: el árbol quedó limpio.

**Paso c) Cambiá de rama y volvé**

```bash
git switch -c otra
git switch main
git stash list
```

```text
stash@{0}: On main: borrador de notas
```

*Qué hace este paso:* hacés lo que tengas que hacer en otra rama. El cajón sigue esperando.

**Paso d) Recuperá tus cambios**

```bash
git stash pop
git stash list
git status --short
```

```text
 M notas.py
```

*Qué hace este paso:* tras el `pop`, el segundo `git stash list` no imprime nada y `notas.py` vuelve a estar modificado (` M`). El cajón queda vacío.

**Error típico.** Hacer `git stash` sin nombre cuatro veces y después no saber cuál es cuál. Y olvidar que `pop` puede dar conflicto si la rama cambió; en ese caso el stash no se borra. Si ves `?? __pycache__/` en el status, es la caché de Python: no es tu cambio.

**Para pensar.** ¿Para qué te servirían `git stash apply` y `git stash drop` por separado?

### Ejercicios graduados: Revertir en el medio

**Idea.** `revert` deshace un commit puntual sin tocar los que vinieron después.

**Paso a) Cuatro commits, el segundo con el error**

```bash
mkdir tp_revert && cd tp_revert
git init
printf 'def suma(a, b):\n    return a + b\n' > calc.py
git add calc.py
git commit -m "Agrega suma()"
sed -i 's/a + b/a - b/' calc.py
git commit -am "Cambia suma() para simplificar"
printf 'def resta(a, b):\n    return a - b\n' > resta.py
git add resta.py
git commit -m "Agrega resta()"
printf 'def producto(a, b):\n    return a * b\n' > producto.py
git add producto.py
git commit -m "Agrega producto()"
```

*Qué hace este paso:* el segundo commit rompe `suma()` (resta en vez de sumar).

**Paso b) Comprobá que falla**

```bash
python3 -c "from calc import suma; print(suma(2, 3))"
```

```text
-1
```

*Qué hace este paso:* debería dar `5`; da `-1`.

**Paso c) Revertí solo el segundo**

```bash
git revert --no-edit HEAD~2
rm -rf __pycache__
python3 -c "from calc import suma; print(suma(2, 3))"
```

```text
[main 3383647] Revert "Cambia suma() para simplificar"
 1 file changed, 1 insertion(+), 1 deletion(-)
5
```

*Qué hace este paso:* `HEAD~2` es el segundo commit (el que rompió `suma()`). Borrar `__pycache__` evita que Python use una versión vieja. En un proyecto tuyo, buscá el hash con `git log --oneline` en lugar de contar commits.

**Paso d) Contá los commits**

```bash
git log --oneline
```

```text
3383647 Revert "Cambia suma() para simplificar"
b522ce2 Agrega producto()
a17074e Agrega resta()
e391785 Cambia suma() para simplificar
1bff6b6 Agrega suma()
```

*Qué hace este paso:* `revert` agregó un quinto commit que anula al segundo y dejó intactos el tercero y el cuarto.

**Error típico.** Usar `reset --hard` y perder el tercero y el cuarto. Otro: si Python sigue mostrando el valor viejo después del revert, borrá la carpeta `__pycache__`.

**Para pensar.** ¿Qué habría pasado si el tercer commit también hubiera tocado la línea de `suma()`?

### Ejercicios graduados: El detective

**Idea.** `git bisect` hace búsqueda binaria sobre el historial: con diez commits alcanzan tres o cuatro pruebas.

Escenario de prueba: diez commits sobre `calc.py` y `test.py`; el sexto cambia `doble()` a `x * 2 + 1` y el test (`assert doble(4) == 8`) empieza a fallar.

**Paso a) Comprobá que el test falla**

```bash
python3 test.py
```

```text
AssertionError
```

*Qué hace este paso:* se muestra solo la última línea del error.

**Paso b) Marcá el límite malo y el bueno**

```bash
git bisect start
git bisect bad
git bisect good $(git rev-list --max-parents=0 HEAD)
```

*Qué hace este paso:* `bad` marca el commit actual. `good` marca el primero, que seguro andaba.

**Paso c) Dejá que bisect busque solo**

```bash
git bisect run python3 test.py
```

```text
5789e47b719fdbd865c964c50a29bbfdab9f6313 is the first 'bad' commit
...
    Optimiza doble()

 calc.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
bisect found first 'bad' commit
```

*Qué hace este paso:* prueba commits a mitad de camino usando el código de salida de `python3 test.py` (0 es bien, distinto de 0 es mal) hasta cercar al culpable.

**Paso d) Volvé a tu rama y mirá el diff**

```bash
git bisect reset
git show 5789e47
```

*Qué hace este paso:* `reset` te devuelve a `main`. `show` muestra el diff del culpable, que es tu evidencia.

**Paso e) Arreglá en una rama y fusioná**

```bash
git switch -c arreglo
sed -i 's/x \* 2 + 1/x * 2/' calc.py
git commit -am "Corrige doble()"
python3 test.py
git switch main
git merge arreglo
git log --oneline --graph --all
```

```text
OK
Fast-forward
 calc.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
```

*Qué hace este paso:* como `main` no avanzó, el merge es un fast-forward y la historia queda recta.

**Error típico.** Olvidarse del `git bisect reset` y quedar parada o parado en un commit viejo (`HEAD` desacoplado). Otro: marcar mal un commit como `good` y que bisect acuse al culpable equivocado.

**Para pensar.** ¿Cuántas pruebas necesitaría bisect con mil commits?

### Ejercicios graduados: Volver del `--hard` (extra)

**Idea.** El reflog recuerda dónde estuvo `HEAD`, pero solo conoce commits.

**Paso a) Tres commits**

```bash
mkdir lab_hard && cd lab_hard
git init
for i in 1 2 3; do echo "linea $i" >> a.txt; git add a.txt; git commit -m "Commit $i"; done
```

*Qué hace este paso:* arma un repo de práctica con tres commits sobre `a.txt`.

**Paso b) Tirá dos commits con `--hard`**

```bash
git reset --hard HEAD~2
```

```text
HEAD is now at da3ad1c Commit 1
```

*Qué hace este paso:* la rama vuelve al primer commit y los otros dos dejan de verse en el log.

**Paso c) Recuperalos con el reflog**

```bash
git reflog
git reset --hard HEAD@{1}
git log --oneline
```

```text
da3ad1c HEAD@{0}: reset: moving to HEAD~2
894dcf4 HEAD@{1}: commit: Commit 3
be77721 HEAD@{2}: commit: Commit 2
da3ad1c HEAD@{3}: commit (initial): Commit 1
HEAD is now at 894dcf4 Commit 3
894dcf4 Commit 3
be77721 Commit 2
da3ad1c Commit 1
```

*Qué hace este paso:* `HEAD@{1}` es el commit 3 de antes del reset. Volver ahí trae de vuelta los tres commits.

**Paso d) Probá lo mismo con algo sin commitear**

```bash
echo "sin commitear" >> a.txt
git reset --hard HEAD~1
git reset --hard HEAD@{1}
cat a.txt
```

```text
linea 1
linea 2
linea 3
```

*Qué hace este paso:* los commits volvieron, pero la línea `sin commitear` no: nunca fue un commit, así que el reflog no sabe de ella.

**Error típico.** Creer que el reflog salva todo. Salva commits, no cambios sin commitear. Además es local y expira (por defecto, a los 90 días las entradas que ya no se alcanzan).

**Para pensar.** ¿Qué hábito te protege de perder cambios sin commitear antes de un `reset --hard`?

## 11. Para seguir aprendiendo

Todas estas referencias se consultaron para verificar los comandos de este cuadernillo; el texto es propio.

- Pro Git (en español), libro oficial, capítulos "Fundamentos de Git" y "Ramificaciones en Git": <https://git-scm.com/book/es/v2>
- Pro Git: Deshacer cosas (restore, amend): <https://git-scm.com/book/es/v2/Fundamentos-de-Git-Deshacer-Cosas>
- Pro Git: Ver el historial de confirmaciones (`git log`): <https://git-scm.com/book/es/v2/Fundamentos-de-Git-Ver-el-Historial-de-Confirmaciones>
- Pro Git: Procedimientos básicos para ramificar y fusionar: <https://git-scm.com/book/es/v2/Ramificaciones-en-Git-Procedimientos-B%C3%A1sicos-para-Ramificar-y-Fusionar>
- Pro Git: Guardado rápido y limpieza (`git stash`): <https://git-scm.com/book/es/v2/Herramientas-de-Git-Guardado-r%C3%A1pido-y-Limpieza>
- Documentación oficial de `git restore`: <https://git-scm.com/docs/git-restore>
- Documentación oficial de `git revert`: <https://git-scm.com/docs/git-revert>
- Documentación oficial de `git reset`: <https://git-scm.com/docs/git-reset>
- Documentación oficial de `git switch`: <https://git-scm.com/docs/git-switch>
- Documentación oficial de `git stash`: <https://git-scm.com/docs/git-stash>
- Software Carpentry, "Control de versiones con Git" (en español): <https://swcarpentry.github.io/git-novice-es/>
  - Seguimiento de cambios: <https://swcarpentry.github.io/git-novice-es/04-changes.html>
  - Explorando el historial: <https://swcarpentry.github.io/git-novice-es/05-history.html>
- Learn Git Branching, tutorial visual e interactivo (elegí español en el menú de idioma): <https://learngitbranching.js.org/?locale=es_ES>
- Oh Shit, Git!?! (en español), recetas para situaciones de rescate: <https://ohshitgit.com/es>
- Para el desafío, `git bisect`: <https://git-scm.com/docs/git-bisect>
