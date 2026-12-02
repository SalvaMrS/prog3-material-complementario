---
title: "Encuentro 2: Rompí algo que andaba y no sé volver"
subtitle: "Git local: historial, diferencias, ramas y cómo volver atrás sin entrar en pánico"
lang: es-AR
---

# Encuentro 2: "Rompí algo que andaba y no sé volver"

## 1. Problema de arranque

Son las 23:40 y el TP de Programación 3 se entrega a las 00:00. Tu programa andaba hace una hora: calculaba bien los aprobados. Ahora, después de "mejorar un poquito" tres funciones, imprime una lista que no tiene sentido. Apretás Ctrl+Z en el editor, pero ya cerraste el archivo. Probás de memoria recordar qué tocaste. Nada.

Peor todavía: tenés un commit de hace una hora que anda, y varios cambios nuevos que no sabés cuáles son buenos y cuáles rompieron todo.

> Chiste malo pero cierto: el 90 % de los problemas con Git se resuelven con tres preguntas. ¿Dónde estoy? ¿Qué cambió? ¿A dónde quiero volver? Este cuadernillo te enseña los comandos para contestarlas.

Si en el Encuentro 1 aprendiste a **guardar** (`add` y `commit`), hoy aprendés lo que hace valioso a Git: **mirar el pasado, comparar y volver**. Y a hacerlo sin romper nada más.

## 2. Qué vas a lograr

Al terminar este cuadernillo vas a poder:

1. Explicar con tus palabras qué son el working directory, la staging area y el repositorio, y qué es `HEAD`.
2. Leer el historial (`git log`) y las diferencias (`git diff`, `git show`) para encontrar *cuándo* y *dónde* se rompió algo.
3. Deshacer cambios con `git restore`, `git revert` y `git reset`, sabiendo cuál conviene en cada caso y cuál es peligroso.
4. Crear ramas, moverte entre ellas y fusionarlas (`git branch`, `git switch`, `git merge`), con y sin merge commit.
5. Guardar trabajo a medias con `git stash` y escribir mensajes de commit que tu yo del futuro agradezca.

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

- Un repositorio en el que hayas hecho al menos un commit (Encuentro 1). Si no lo tenés, el ejercicio de la sección 8 arma uno desde cero.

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

> **Tip de terminal:** `git config --global --list` muestra todo lo que configuraste. Si no te acordás qué editor dejaste, mirá ahí. En Windows, si preferís no usar Vim, cambiá `vim` por `"code --wait"` (VS Code) o `nano`. Pero en este taller aprendemos Vim al pasar, así que probalo.

## 4. Conceptos

### 4.1 Los tres lugares donde vive tu código

Git no tiene "guardar" a secas. Tiene **tres lugares** y comandos para mover cambios entre ellos. Pensalo como una mudanza:

- **Working directory** (directorio de trabajo): la casa donde vivís. Los archivos tal cual los ves y editás.
- **Staging area** (área de preparación, también "index"): la caja de mudanza. Ahí ponés *solo lo que querés llevar* en la próxima foto.
- **Repositorio** (carpeta oculta `.git`): el depósito. Guarda todas las fotos (commits) para siempre.

```text
 Working directory        Staging area            Repositorio (.git)
 (lo que editás)          (lo que va a salir)     (el historial)

   notas.py  ---- git add ---->  notas.py  --- git commit --->  commit a1b2c3
       ^                              |                              |
       |<------ git restore --staged -+                              |
       |<------------------ git restore <archivo> (desde staging) ---+
```

Diagrama:

```mermaid
flowchart LR
    W[Working directory] -->|"git add"| S[Staging area]
    S -->|"git commit"| R[Repositorio]
    S -->|"git restore #45;#45;staged"| W
    R -->|"git restore #45;#45;source"| W
```

> Chiste liviano: la staging area es ese momento en que decidís qué entra en la foto. Como armar la foto grupal: no sale quien está de espaldas atándose el cordón.

### 4.2 Los commits son fotos, no diferencias

Cada commit es una **foto completa** del proyecto en ese momento, con un identificador (hash) como `a1b2c3d`, un autor, una fecha y un mensaje. Cada foto apunta a la anterior (su "padre"). Así se forma la cadena de la historia.

```text
a1b2c3d  <--  e4f5a6b  <--  9c8d7e6  <--  3f2e1d0
(primer      (agrega      (agrega       (rompe
 commit)      promedio)    aprobados)    todo)
```

Git muestra las diferencias comparando fotos. Por eso podés compararlas, volver a cualquiera y crear caminos paralelos.

### 4.3 HEAD: el "usted está aquí"

`HEAD` es un puntero que dice **en qué commit estás parado**. Normalmente apunta a una rama (por ejemplo `main`), y la rama apunta al último commit. Cada commit nuevo mueve la rama, y `HEAD` va con ella.

```text
a1b2c3d <-- e4f5a6b <-- 9c8d7e6
                          ^
                          main  <-- HEAD
```

Atajos para nombrar commits a partir de `HEAD`:

| Notación | Significa |
|---|---|
| `HEAD` | El commit actual |
| `HEAD~1` o `HEAD~` | El anterior (el padre) |
| `HEAD~3` | Tres commits para atrás |
| `a1b2c3d` | Un commit por su hash (alcanzan los primeros 7 caracteres) |

### 4.4 Ramas: líneas de tiempo paralelas

Una **rama** es una etiqueta móvil que apunta a un commit. Crear una rama es barato (es escribir un nombre en un archivito). Sirve para probar algo sin arriesgar lo que ya anda: si sale mal, tirás la rama; si sale bien, la **fusionás** (`merge`).

```text
          rama "mejora"
              v
a --- b --- c --- d
      ^
      main
```

### 4.5 Dos formas de fusionar

- **Fast-forward** (avance rápido): `main` no avanzó mientras trabajabas en tu rama. Git solo "corre" la etiqueta `main` hacia adelante. No hay commit de fusión; la historia queda en línea recta.
- **Merge commit**: ambas ramas avanzaron. Git crea un commit nuevo con **dos padres** que une las historias.

```text
Fast-forward:                       Merge commit:

 a - b          (main)               a - b - e ------ m   (main)
      \                                   \          /
       c - d    (mejora)                   c - d ----       (mejora)

 después: a - b - c - d (main, mejora)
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

Regla práctica para este taller:

> **Si el commit ya se compartió (hizo `push`): usá `revert`. Si es solo tuyo y local: `reset` es válido, pero con cuidado.**

Y la advertencia, sin vueltas: **`git reset --hard` borra cambios sin commitear y no hay vuelta atrás para ellos.** Lo vemos en detalle más adelante.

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

> **Tip de terminal:** `echo "texto" >> archivo` **agrega** una línea al final. Con un solo `>` **reemplaza todo el archivo**. Un `>` de más es una forma clásica de perder datos, y para eso estamos acá.

### 5.1 `git status`: tu brújula

```bash
git status
```

```text
On branch main
nothing to commit, working tree clean
```

Con la configuración en español verás "En la rama main / nada para hacer commit, el árbol de trabajo está limpio". Si algo cambió, `status` te lista los archivos modificados y te sugiere el comando para el siguiente paso. Leelo: suele decirte exactamente qué hacer.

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
> - `q`: salir (el que más vas a usar).
> - Flechas o `j` / `k`: bajar y subir de a una línea.
> - Barra espaciadora o `f`: página siguiente. `b`: página anterior.
> - `/palabra` y Enter: buscar hacia adelante. `n`: siguiente resultado. `N`: anterior.
> - `g` ir al principio, `G` ir al final.
>
> Si querés que Git no use pager en un comando puntual: `git --no-pager log`.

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

> **Ojo:** "hice `git diff` y no sale nada, pero sé que cambié el archivo". Casi seguro está en staging: probá `git diff --staged`. También pasa con archivos nuevos que todavía no se agregaron (Git no los compara hasta que los conoce).

![Captura real: `git diff` muestra en rojo la línea que se fue y en verde la que llegó.](../capturas/02_git_diff.png)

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

> **Ojo:** `git restore archivo` no pide confirmación. Antes de usarlo, mirá `git diff archivo` y asegurate de que no te importa lo que vas a perder.

**c) Traer una versión vieja de un archivo:**

```bash
git restore --source=3a1f9c2 apuntes.txt
```

Deja el archivo del working directory como estaba en el commit `3a1f9c2` (queda como cambio sin commitear; si te gusta, lo commiteás). Con `--source=HEAD~2` también sirve.

> **Ojo:** en tutoriales viejos vas a ver `git checkout -- archivo` para esto. Sigue funcionando, pero `git restore` y `git switch` se crearon para separar las dos cosas que hacía `checkout` (moverse entre ramas y restaurar archivos). Usá los nuevos.

### 5.6 `git revert`: deshacer un commit sin reescribir la historia

Supongamos que el commit `9c8d7e6` introdujo un problema. Para deshacerlo:

```bash
git revert 9c8d7e6
```

Git crea un **commit nuevo** que aplica lo inverso, y abre el editor para el mensaje (por defecto: `Revert "mensaje original"`). Guardá y salí.

> **Tip de Vim:** si se abre Vim (pantalla con el mensaje y líneas con `#`), para aceptar el mensaje sin tocar nada escribí `:wq` y Enter (`w` guardar, `q` salir). Para cancelar: `:q!`. Si no podés escribir, estás en modo Normal: apretá `i` para entrar en modo Insertar y `Esc` para volver. Para evitar el editor: `git revert --no-edit 9c8d7e6`.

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

> **Ojo:** si dos commits se pisan, `revert` puede avisar `CONFLICT (content): Merge conflict in ...`. Se resuelve como un conflicto de merge (sección 5.9). Después: `git add` del archivo y `git revert --continue`. Si querés abandonar: `git revert --abort`.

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

> **Ojo (peligro real):** `git reset --hard` **no tiene deshacer para los cambios sin commitear**. Los archivos modificados y no commiteados desaparecen para siempre. Antes de correrlo, corré `git status` y `git diff`. Si tenés dudas, guardá primero con `git stash` (sección 5.10).
>
> Además, `reset` sobre commits que ya subiste a un remoto obliga a un `push --force`, que puede pisar el trabajo de otros. Con el trabajo compartido (Encuentro 3), la regla es: **no reescribir historia publicada**.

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

```text
¿El commit ya se subió o lo tiene otra persona?
 ├─ Sí  -> git revert
 └─ No  -> ¿Querés conservar el historial tal cual?
            ├─ Sí -> git revert
            └─ No (commit propio, privado y reciente) -> git reset
                       (--soft / --mixed para rehacer, --hard solo si no hay nada que perder)
```

Ante la duda, `revert`. Nunca te va a dejar peor que antes.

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

> **Ojo:** si cambiás de rama con cambios sin commitear que chocarían con la rama destino, Git se niega con: `error: Your local changes to the following files would be overwritten by checkout:` (o `by switch`) y termina con `Please commit your changes or stash them before you switch branches.` Opciones: commitear, o usar `git stash` (sección 5.10).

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

> **Tip de Vim (editor de merge):** igual que antes. `:wq` y Enter para aceptar el mensaje sugerido. Si querés abortar la fusión antes de confirmar: `:q!` y después `git merge --abort`. Si no querés que se abra el editor: `git merge --no-edit ensayo`.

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

(El `commit` sin `-m` abre el editor con un mensaje de merge listo.) Si te arrepentís de todo: `git merge --abort` y volvés a antes del merge. En el Encuentro 3 practicamos conflictos con más calma.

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

> **Ojo:** `git stash pop` puede dar conflicto si la rama cambió. Resolvé como un merge. Git no borra el stash si hubo conflicto, así que no se pierde.

> Chiste liviano: el stash es el cajón de los cables de tu casa. Sirve, pero si guardás 14 cosas sin nombre, después no sabés cuál es cuál. Nombralas.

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

> **Tip:** escribí en el tiempo verbal que prefiera tu equipo, pero **elegí uno y mantenelo** en todo el proyecto. Para el taller sugerimos el imperativo en español ("Agrega", "Corrige", "Elimina").

> **Tip de terminal:** con `git commit -m "Línea 1" -m "Cuerpo del mensaje"` los dos `-m` arman título y cuerpo sin abrir el editor.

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
Último recurso: copiá la carpeta del proyecto entera a otro lado como respaldo. Con eso a salvo, probá lo que haga falta. Una copia de seguridad hecha a tiempo gana a cualquier comando. (Y en el Encuentro 3 vas a ver que clonar desde GitHub también sirve de respaldo.)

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

> **Ojo (macOS):** el `sed` de macOS pide un argumento distinto: `sed -i '' 's/n >= minimo/n > minimo/' notas.py`. Si no te querés pelear, abrí `notas.py` con un editor y cambiá `>=` por `>` a mano.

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

Mismo resultado, visto desde el primer commit hasta hoy. También podés buscar dentro del pager con `/minimo` y Enter.

> **Tip:** si no sabés cuál commit rompió, `git bisect` hace búsqueda binaria automática sobre el historial. Se ve en "Para seguir aprendiendo"; para hoy alcanza con `log` y `show`.

### 7.4 Arreglalo, primera forma: `revert`

Como el commit malo está en el medio del historial, y otros commits vinieron después, `revert` es la opción segura:

```bash
git revert 5c4d3b2
```

Se abre el editor con `Revert "Simplifica aprobados"`. `:wq` y Enter.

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

Imaginá que **no** commiteás el arreglo y querés solo traer la versión buena del archivo. Primero dejá todo como estaba antes del revert (en un repo de práctica podés hacer `git reset --hard HEAD~1`; acá sí es seguro porque no hay cambios sin commitear y el commit es tuyo y local).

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

Fijate qué difiere: con `revert` el mensaje lo arma Git y deshace *exactamente un commit*; con `restore` vos elegís qué archivo y de qué momento, y el commit lo escribís vos. Para un archivo suelto, `restore` es más directo; para deshacer un cambio completo, `revert`.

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

Sin soluciones completas: te dejamos pistas. Cada uno dice cuándo ya podés considerarlo terminado.

### Básicos

**1. Leer la historia.** En `tp_notas`, mostrá los commits en una línea cada uno, luego los que tocaron solo `README.md`, y por último el contenido de `notas.py` tal como estaba en el primer commit **sin modificarlo**.

- Pistas: `git log --oneline`, `git log --oneline -- <archivo>`, `git show <hash>:<archivo>`.
- Terminaste cuando: mostraste las tres cosas y `git status` sigue diciendo "working tree clean".

**2. Las dos caras de `diff`.** Modificá una línea de `README.md`. Mostrá el cambio con `git diff`, pasalo a staging, y volvé a mostrarlo.

- Pistas: `git add`, `git diff --staged`.
- Terminaste cuando podés explicar por qué `git diff` quedó vacío después del `add` y dónde se ve el cambio.

**3. Un `restore` consciente.** Cambiá cualquier línea de `notas.py`, mirá el diff y descartá el cambio. Después repetí el cambio, pasalo a staging y sacalo *sin perderlo*.

- Pistas: `git restore <archivo>` vs `git restore --staged <archivo>`.
- Terminaste cuando, en la segunda parte, el archivo sigue modificado pero ya no está en staging.

### Intermedios

**4. Mensajes que se entienden.** Hacé tres commits en `tp_notas`: (a) manejar la lista vacía en `promedio()` devolviendo `0`, (b) agregar un archivo `test_notas.py` con dos `assert`, (c) actualizar el README. Cada uno con título imperativo de hasta 50 caracteres y, para (a), un cuerpo que explique el porqué.

- Pistas: `git commit` sin `-m` (se abre Vim) o dos `-m`; verificá con `git log`.
- Terminaste cuando `git log --oneline` se lee como una historia coherente y cada commit hace una sola cosa.

**5. Ramas y fusión con rombo.** Creá la rama `experimento`, hacé un commit ahí, volvé a `main`, hacé **otro** commit distinto en `main` y fusioná. Verificá el grafo.

- Pistas: `git switch -c`, `git merge`, `git log --oneline --graph --all`.
- Terminaste cuando el grafo muestra un merge commit con dos padres. Después repetilo para lograr un **fast-forward** y comparar los grafos.

**6. Stash al rescate.** Con cambios sin commitear en `notas.py`, cambiá a otra rama sin commitear, hacé lo que tengas que hacer y volvé a recuperar tus cambios.

- Pistas: `git stash push -m "..."`, `git switch`, `git stash list`, `git stash pop`.
- Terminaste cuando `git stash list` quedó vacío y tus cambios están de vuelta en el archivo.

**7. Revertir en el medio.** Hacé cuatro commits seguidos; el segundo introduce un error a propósito. Deshacelo con `revert` sin tocar el tercero ni el cuarto.

- Pistas: `git log --oneline`, `git revert <hash-del-segundo>`.
- Terminaste cuando el programa vuelve a andar y el historial conserva los cuatro commits más el revert.

### Desafío

**8. El detective.** Pedile a un compañero (o armalo vos con otro repo) un proyecto con al menos diez commits donde un test pasa al inicio y falla al final. Encontrá cuál commit lo rompió **sin leer el código completo** y arreglalo en una rama separada.

- Pistas: `git log --oneline`, `git show`, `git diff <a> <b>`, y si querés lucirte, `git bisect start`, `git bisect bad`, `git bisect good <hash>`, `git bisect run <comando-de-test>`, y al final `git bisect reset`.
- Terminaste cuando: (1) identificaste el commit culpable con evidencia (el diff), (2) el arreglo vive en una rama y está fusionado en `main`, y (3) `git log --oneline --graph --all` muestra la historia limpia.

**9. Volver del `--hard` (extra).** En un repo de práctica, hacé tres commits, corré `git reset --hard HEAD~2` y recuperá los dos commits perdidos. Después probá lo mismo con un cambio **sin commitear** y comprobá la diferencia.

- Pistas: `git reflog`, `git reset --hard <hash>`.
- Terminaste cuando recuperaste los commits y podés explicar por qué lo sin commitear no vuelve.

## 9. Chuleta final de comandos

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

**Pager `less`:** `q` salir, `/texto` buscar, `n` siguiente, `espacio` página, `g`/`G` inicio/fin.
**Vim al pasar:** `i` insertar, `Esc` volver, `:wq` guardar y salir, `:q!` salir sin guardar.

## 10. Para seguir aprendiendo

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
