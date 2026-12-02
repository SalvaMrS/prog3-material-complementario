---
title: "Encuentro 3: Los dos tocamos el mismo archivo"
subtitle: "Git remoto y colaborativo con GitHub"
---

# Encuentro 3: "Los dos tocamos el mismo archivo"

**Git remoto y colaborativo con GitHub**

Taller de consulta de Programación 3, TUIA (FCEIA, UNR).

## 1. Problema de arranque

Lunes a la noche. Vos y tu compañera de TP tienen que entregar el miércoles. Ella arregló el cálculo del promedio y te pasó el `notas.py` por WhatsApp. Vos, mientras tanto, también arreglaste el promedio, pero de otra manera. Ahora hay dos archivos `notas.py`, `notas_final.py`, `notas_final_ahora_si.py` y `notas_final_ahora_si_v2_NO_TOCAR.py`.

Nadie sabe cuál es el bueno. Alguien pisa el trabajo del otro, y el que pisó dice "pero en mi máquina andaba".

Git local (Encuentro 2) te salva a vos de vos mismo. Para salvarte **del equipo** (en el buen sentido) hace falta un lugar común donde vivan los cambios de todos y reglas claras para combinarlos. Ese lugar es un **repositorio remoto**, y hoy usamos GitHub.

> Spoiler: los conflictos de merge no son un error ni un castigo. Son Git diciéndote "acá dos personas opinaron distinto y necesito que decidas vos". Hoy los vamos a provocar a propósito, para que cuando aparezcan de verdad no te agarren de sorpresa.

## 2. Qué vas a lograr

Al terminar este encuentro vas a poder:

1. Crear una cuenta y un repositorio en GitHub, y autenticarte desde la terminal sin ponerle la contraseña cada cinco minutos.
2. Conectar un repo local con uno remoto (`git remote`, `git push -u`) y traerte cambios ajenos (`git clone`, `git fetch`, `git pull`).
3. Trabajar con ramas y **pull requests**: abrir uno, revisarlo con comentarios, aprobarlo y mergearlo.
4. Reconocer un conflicto de merge, leer los marcadores `<<<<<<<`, resolverlo y terminar el merge (o abortarlo).
5. Escribir una descripción de PR que otra persona pueda leer sin tener que preguntarte nada, y no subir nunca un secreto por accidente.

## 3. Antes de empezar

### 3.1 Requisitos

- Git 2.40 o más nuevo. Verificá con `git --version`.
- Python 3.12 o más nuevo (`python --version` o `python3 --version`).
- Un editor: VS Code recomendado (Vim al pasar).
- Una cuenta de GitHub (la creamos en el paso 5.1).
- Una **pareja**: el ejercicio central es de a dos. Si el número es impar, hacemos un trío (ver ejercicio central).

### 3.2 Instalar Git y GitHub CLI (`gh`)

`gh` es la herramienta oficial de GitHub para usar desde la terminal. La usamos para autenticarnos y para abrir PRs sin salir de ahí.

**Windows** (PowerShell):

```powershell
winget install --id Git.Git -e
winget install --id GitHub.cli -e
```

Git para Windows ya trae **Git Credential Manager** (GCM), que guarda tus credenciales de forma segura. Cerrá y abrí la terminal después de instalar.

**macOS** (con Homebrew):

```bash
brew install git gh
```

**Linux** (Debian/Ubuntu; en otras distros buscá `gh` en su gestor de paquetes):

```bash
sudo apt update
sudo apt install git gh
```

En Arch/Omarchy: `sudo pacman -S git github-cli`.

Verificá:

```bash
git --version
gh --version
```

Salida esperada (los números pueden variar):

```text
git version 2.4x.x
gh version 2.x.x (2026-xx-xx)
```

### 3.3 Presentarte ante Git (una sola vez)

Si lo hiciste en el Encuentro 1, saltealo. Si no:

```bash
git config --global user.name "Tu Nombre"
git config --global user.email "tu_mail@ejemplo.com"
git config --global init.defaultBranch main
git config --global pull.rebase false
```

La última línea le dice a `git pull` que combine con **merge** (lo que vamos a explicar hoy). Sin ella, Git versiones recientes se queja cuando las historias divergen y te obliga a elegir.

> **Tip:** usá en `user.email` el mismo mail con el que te registres en GitHub, o el que GitHub te da como "no-reply" (Settings, Emails). Así tus commits quedan atribuidos a tu perfil.

## 4. Conceptos

### 4.1 Local y remoto: la analogía del Drive compartido

Pensá en un documento de la facultad. Tu copia en la compu es tu **repo local**. La copia que está "en la nube" y que todos pueden ver es el **repo remoto**. Git no sincroniza solo: cuando vos querés, **empujás** (`push`) tus cambios hacia la nube o **traés** (`fetch`/`pull`) los de los demás. Es más como mandar un mail con adjunto que como Google Docs en tiempo real. Y eso es una ventaja: nadie te cambia el archivo mientras lo estás leyendo.

GitHub es **una** empresa que hospeda repos remotos de Git (hay otras: GitLab, Bitbucket). Git y GitHub no son lo mismo: Git es la herramienta, GitHub es el servicio. Es como "el mail" y "Gmail".

```mermaid
flowchart LR
    A["Tu repo local<br/>(tu compu)"] -- "git push" --> R[("GitHub<br/>origin")]
    R -- "git fetch / git pull" --> A
    R -- "git fetch / git pull" --> B["Repo local<br/>de tu pareja"]
    B -- "git push" --> R
```

Diagrama en texto, por si no renderiza mermaid:

```text
 tu compu  --push-->  GitHub (origin)  <--push--  compu de tu pareja
 tu compu  <--pull--  GitHub (origin)  --pull-->  compu de tu pareja
```

### 4.2 Vocabulario mínimo

| Término | Qué es | Analogía |
|---|---|---|
| `remote` | Un apodo para la URL de un repo remoto | El contacto "Mamá" en vez del número |
| `origin` | El nombre por convención del remoto principal | Tu contacto favorito |
| `origin/main` | Tu **copia local recordada** de la rama `main` remota | La última foto que sacaste del remoto |
| `clone` | Copiar un repo remoto entero a tu compu | Descargar la carpeta compartida |
| `push` | Subir tus commits al remoto | Mandar el mail |
| `fetch` | Bajar novedades **sin** tocar tu trabajo | Mirar la bandeja de entrada sin abrir nada |
| `pull` | `fetch` + `merge` | Mirar y además integrar |
| Pull request (PR) | Pedido para que tu rama se integre en otra, con revisión | "Che, ¿le echás un ojo a esto antes de sumarlo?" |

### 4.3 `fetch` vs `pull`

`git fetch` baja los commits nuevos y actualiza `origin/main`, pero **tu rama no se mueve**. `git pull` hace un `fetch` y enseguida un `git merge origin/main` en tu rama actual.

```text
git pull  =  git fetch  +  git merge origin/<tu-rama>
```

Cuando dudes, hacé `fetch` primero y mirá qué llegó (`git log main..origin/main`). Después decidís.

### 4.4 Autenticación: demostrar que sos vos

GitHub dejó de aceptar la contraseña de la cuenta para operaciones de Git por HTTPS hace años. Hay dos caminos:

- **HTTPS + helper de credenciales** (opción principal): la URL empieza con `https://`. Una herramienta guarda un token por vos. Las dos formas más cómodas son `gh auth login` y Git Credential Manager.
- **SSH** (alternativa): la URL empieza con `git@github.com:`. Usás un par de claves (una pública y una privada).

Analogía de SSH: la clave **pública** es un candado que le dejás a GitHub. La clave **privada** es la llave que solo vos tenés. GitHub prueba tu llave en el candado; si abre, sos vos. Nunca se manda la llave por la red.

### 4.5 El flujo con ramas y pull requests

En equipo no se trabaja directo sobre `main`. Cada cambio vive en una rama corta, se sube, se abre un PR, alguien lo revisa y recién ahí entra a `main`.

```mermaid
gitGraph
    commit id: "inicio"
    branch feature/promedio
    checkout feature/promedio
    commit id: "cambio A"
    commit id: "cambio B"
    checkout main
    merge feature/promedio id: "PR aprobado"
```

```text
main:     o---o-----------------M   (M = merge del PR aprobado)
               \               /
feature:        o----o--------o
                  (commits + revisión)
```

Un PR es una **conversación** alrededor de un cambio: ahí se comenta, se pide ajustes, se aprueba. El merge es el último paso.

### 4.6 Qué es un conflicto

Git combina automáticamente cambios que tocan **líneas distintas**. Si dos personas modifican **las mismas líneas** de forma diferente, Git no puede adivinar cuál va y se frena a preguntar. Eso es un conflicto.

```text
Original:   return suma / len(notas)
Ana:        return round(suma / len(notas), 2)
Beto:       return suma / max(len(notas), 1)
Git:        "¿Y ahora? No sé." -> conflicto
```

## 5. Paso a paso guiado

En esta parte lo hacés solo/a. El ejercicio central de a dos viene después (sección 7).

### 5.1 Crear la cuenta y el repo en GitHub

1. Entrá a <https://github.com> y elegí **Sign up**. Usá un mail que vayas a conservar y un usuario razonable (lo van a ver compañeros y, algún día, empleadores).
2. Confirmá el mail (te llega un código).
3. Activá la verificación en dos pasos (Settings, "Password and authentication"). Es el momento de hacerlo, no después de que te hackeen.
4. Arriba a la derecha, botón **+**, **New repository**.
   - Repository name: `taller-git-remoto`
   - Visibilidad: **Public** (más simple para el ejercicio en parejas) o Private.
   - **No** marques "Add a README" ni `.gitignore`: vamos a subir un repo que ya existe en tu compu y GitHub debe estar vacío.
5. **Create repository.**

GitHub te muestra una página con instrucciones y una URL del estilo `https://github.com/tu-usuario/taller-git-remoto.git`. Dejala abierta.

> **Ojo:** si marcaste "Add a README" por costumbre, el repo remoto ya tiene un commit y tu primer `push` va a fallar. Más abajo vemos ese error y cómo se arregla.

![Captura real: la portada de un repositorio público en GitHub (el de este taller). Arriba, las pestañas Code, Issues y Pull requests; a la derecha, la descripción y las versiones publicadas.](../capturas/03_github_repo.png)

### 5.2 Autenticarte (opción principal: HTTPS)

Elegí **una** de las dos formas.

#### Opción A: GitHub CLI

```bash
gh auth login
```

Es un asistente interactivo. Te pregunta, en este orden o muy parecido:

```text
? Where do you use GitHub? GitHub.com
? What is your preferred protocol for Git operations on this host? HTTPS
? Authenticate Git with your GitHub credentials? Yes
? How would you like to authenticate GitHub CLI? Login with a web browser

! First copy your one-time code: XXXX-XXXX
Press Enter to open github.com in your browser...
```

Copiás el código de 8 caracteres, apretás Enter, se abre el navegador, pegás el código y autorizás. Al volver a la terminal:

```text
✓ Authentication complete.
✓ Logged in as tu-usuario
```

Qué pasó: `gh` guardó un token en el almacén de credenciales del sistema (si tu sistema no tiene uno, lo deja en un archivo de texto) y, por haber respondido "Yes" a "Authenticate Git", se configuró como *credential helper* de Git. Desde ahora `git push` por HTTPS funciona sin pedirte nada.

Comprobá:

```bash
gh auth status
```

```text
github.com
  ✓ Logged in to github.com account tu-usuario (keyring)
  - Active account: true
  - Git operations protocol: https
```

> **Tip de terminal:** si estás en una compu del laboratorio compartida, al terminar corré `gh auth logout` para no dejar tu sesión abierta para el siguiente.

#### Opción B: Git Credential Manager (GCM)

Viene incluido con Git para Windows. En macOS y Linux se instala aparte (ver el repositorio oficial, en las referencias). No necesitás comandos especiales: la **primera vez** que hacés `git push` o `git clone` de un repo privado por HTTPS, se abre una ventana o el navegador, iniciás sesión en GitHub y GCM guarda el token. Las siguientes veces no pregunta nada.

#### Alternativa: clave SSH ed25519, explicada en simple

Usala si preferís SSH o si HTTPS te da problemas. Son cuatro pasos.

**1. Generar el par de claves** (la "llave" y el "candado"):

```bash
ssh-keygen -t ed25519 -C "tu_mail@ejemplo.com"
```

Te pregunta dónde guardarla (apretá Enter para aceptar `~/.ssh/id_ed25519`) y una **passphrase** (una contraseña para proteger la llave; recomendable, pero podés dejarla vacía en una compu personal). Salida:

```text
Your identification has been saved in /home/vos/.ssh/id_ed25519
Your public key has been saved in /home/vos/.ssh/id_ed25519.pub
```

Se crearon dos archivos: `id_ed25519` (**privada**, jamás la compartas) e `id_ed25519.pub` (**pública**, esta sí se sube).

**2. Cargar la llave en el agente** (para no tipear la passphrase todo el tiempo).

Linux y macOS:

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

En macOS, para recordarla en el llavero: `ssh-add --apple-use-keychain ~/.ssh/id_ed25519`. En Windows, Git Bash admite los mismos comandos; también podés iniciar el servicio `ssh-agent` desde PowerShell como administrador.

**3. Subir el candado (clave pública) a GitHub.** Mostrala y copiala:

```bash
cat ~/.ssh/id_ed25519.pub
```

```text
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAA... tu_mail@ejemplo.com
```

En GitHub: foto de perfil, **Settings**, **SSH and GPG keys**, **New SSH key**. Poné un título ("Notebook de casa"), pegá la línea completa y guardá. Alternativa por terminal, si ya tenés `gh`: `gh ssh-key add ~/.ssh/id_ed25519.pub`.

**4. Probar:**

```bash
ssh -T git@github.com
```

La primera vez pregunta si confiás en el host (`Are you sure you want to continue connecting?`): respondé `yes`. Si todo está bien:

```text
Hi tu-usuario! You've successfully authenticated, but GitHub does not provide shell access.
```

Con SSH, las URL de los repos son `git@github.com:usuario/repo.git` en vez de `https://github.com/usuario/repo.git`.

> **Ojo:** `Permission denied (publickey).` significa que GitHub no reconoce tu llave. Revisá que subiste la `.pub` (no la privada), que el agente la tiene cargada (`ssh-add -l`) y que usás la URL `git@github.com:...`.

### 5.3 Crear el proyecto local y conectarlo con `git remote`

Armamos un programa Python chiquito.

```bash
mkdir taller-git-remoto
cd taller-git-remoto
git init
```

```text
Initialized empty Git repository in /.../taller-git-remoto/.git/
```

Creá `notas.py` con este contenido:

```python
def promedio(notas):
    suma = 0
    for nota in notas:
        suma += nota
    return suma / len(notas)


def main():
    notas = [7, 8, 9, 6]
    print(f"Promedio: {promedio(notas)}")


if __name__ == "__main__":
    main()
```

Probalo:

```bash
python notas.py
```

```text
Promedio: 7.5
```

(En Windows usá `python`; en Linux/macOS puede ser `python3`.)

Antes del primer commit, el `.gitignore`. Creá un archivo `.gitignore` con:

```text
.venv/
__pycache__/
*.pyc
.env
```

Primer commit:

```bash
git add .
git commit -m "Programa inicial: promedio de notas"
git branch -M main
```

`git branch -M main` renombra la rama a `main` por si tu Git creó `master`.

Ahora el vínculo con GitHub. Copiá la URL de tu repo vacío:

```bash
git remote add origin https://github.com/tu-usuario/taller-git-remoto.git
git remote -v
```

```text
origin  https://github.com/tu-usuario/taller-git-remoto.git (fetch)
origin  https://github.com/tu-usuario/taller-git-remoto.git (push)
```

Significa: "existe un remoto apodado `origin`, y lo uso para bajar (fetch) y para subir (push)". `git remote add` no sube nada todavía; solo guarda el apodo.

### 5.4 `git push -u`

```bash
git push -u origin main
```

```text
Enumerating objects: 4, done.
Counting objects: 100% (4/4), done.
Writing objects: 100% (4/4), 412 bytes | 412.00 KiB/s, done.
To https://github.com/tu-usuario/taller-git-remoto.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
```

- `origin`: a qué remoto.
- `main`: qué rama.
- `-u` (o `--set-upstream`): "recordá que mi `main` local sigue a `origin/main`". Gracias a eso, de ahí en más alcanza con `git push` y `git pull` a secas.

Refrescá la página de tu repo en GitHub: aparece tu código.

> **Ojo:** `! [rejected] main -> main (fetch first)` o `Updates were rejected because the remote contains work that you do not have locally`. Significa que el remoto tiene commits que vos no (típico si creaste el repo con README). Solución: `git pull origin main --allow-unrelated-histories`, resolvé si hay conflicto y volvé a hacer `git push`.

> **Ojo:** `fatal: Authentication failed` o `remote: Support for password authentication was removed`. Usaste la contraseña de la cuenta. Volvé a la sección 5.2 y autenticate con `gh auth login`, GCM o SSH.

> **Ojo:** `fatal: remote origin already exists.` Ya habías agregado `origin`. Cambiá la URL con `git remote set-url origin <url-nueva>`.

![Captura real: después del `push`, los commits aparecen en GitHub, con autor, fecha y hash.](../capturas/03_github_commits.png)

### 5.5 `git clone`: traerte un repo ajeno (o el tuyo en otra compu)

```bash
cd ..
git clone https://github.com/tu-usuario/taller-git-remoto.git copia-de-prueba
```

```text
Cloning into 'copia-de-prueba'...
remote: Enumerating objects: 4, done.
...
Receiving objects: 100% (4/4), done.
```

`clone` hace tres cosas: descarga todo el historial, crea la carpeta con los archivos y configura `origin` solo (y el seguimiento de `main`). Entrá con `cd copia-de-prueba` y mirá `git remote -v`: ya está todo.

Esto es lo que vas a hacer siempre que te sumes a un proyecto existente. Podés borrar la copia de prueba cuando quieras; no afecta al original.

### 5.6 `git fetch` y `git pull`

Situación: alguien (o vos, desde la web de GitHub) agregó un commit al remoto. Para simularlo, en GitHub abrí `notas.py`, tocá el lápiz (editar), agregá una línea en blanco al final y hacé **Commit changes**.

En tu compu, **sin tocar nada local**:

```bash
git fetch
git status
```

```text
On branch main
Your branch is behind 'origin/main' by 1 commit, and can be fast-forwarded.
  (use "git pull" to update your local branch)
```

Significa que `fetch` bajó la novedad pero tu `main` quedó atrás. Podés espiar qué llegó:

```bash
git log main..origin/main --oneline
```

```text
a1b2c3d Update notas.py
```

Y recién entonces integrarlo:

```bash
git pull
```

```text
Updating 3f4e5d6..a1b2c3d
Fast-forward
 notas.py | 1 +
 1 file changed, 1 insertion(+)
```

`Fast-forward` quiere decir "tu rama no tenía nada propio, así que simplemente avancé el puntero". Sin merge ni conflictos.

Estados que vas a ver en `git status`:

| Mensaje | Qué hacer |
|---|---|
| `Your branch is up to date with 'origin/main'.` | Nada |
| `Your branch is ahead of 'origin/main' by 2 commits.` | `git push` |
| `Your branch is behind 'origin/main' by 1 commit` | `git pull` |
| `Your branch and 'origin/main' have diverged` | `git pull` (hará merge, puede haber conflicto) |

### 5.7 Flujo con rama y pull request

Regla de oro del equipo: **`main` siempre anda**. Los cambios entran por PR.

**1. Actualizá `main` y creá una rama** (nombre corto y descriptivo):

```bash
git switch main
git pull
git switch -c mejora/redondear-promedio
```

```text
Switched to a new branch 'mejora/redondear-promedio'
```

**2. Hacé el cambio.** En `notas.py`, cambiá la última línea de `promedio` para redondear:

```python
    return round(suma / len(notas), 2)
```

```bash
git add notas.py
git commit -m "Redondea el promedio a 2 decimales"
```

> **Tip de Vim:** si corrés `git commit` sin `-m`, se abre un editor (a menudo Vim). Apretá `i` para escribir, escribí el mensaje, apretá `Esc`, escribí `:wq` y Enter para guardar y salir. Si querés abandonar: `Esc`, `:q!`, Enter (el commit se cancela). También podés cambiar el editor por defecto: `git config --global core.editor "code --wait"` para usar VS Code.

**3. Subí la rama:**

```bash
git push -u origin mejora/redondear-promedio
```

```text
remote: Create a pull request for 'mejora/redondear-promedio' on GitHub by visiting:
remote:      https://github.com/tu-usuario/taller-git-remoto/pull/new/mejora/redondear-promedio
 * [new branch]      mejora/redondear-promedio -> mejora/redondear-promedio
```

**4. Abrí el pull request.** Dos formas equivalentes:

- En la web: GitHub muestra un cartel amarillo **Compare & pull request**. Clic, completá título y descripción, **Create pull request**.
- Por terminal:

```bash
gh pr create --title "Redondea el promedio a 2 decimales" --body "Ver descripción abajo"
```

```text
Creating pull request for mejora/redondear-promedio into main in tu-usuario/taller-git-remoto

https://github.com/tu-usuario/taller-git-remoto/pull/1
```

Con `gh pr create` sin flags, te hace las preguntas de forma interactiva. Otros comandos útiles: `gh pr list`, `gh pr view 1`, `gh pr checkout 1` (para probar el PR de otra persona en tu compu).

**5. Revisión.** Quien revisa entra al PR, pestaña **Files changed**:

- Pasa el mouse por el número de una línea, clic en el **+** azul y deja un **comentario** en esa línea.
- Cuando termina, botón **Review changes** y elige una de tres opciones:
  - **Comment**: solo comentarios.
  - **Approve**: aprobado.
  - **Request changes**: hay que cambiar algo antes de mergear.

Quien abrió el PR responde, hace los ajustes con **nuevos commits en la misma rama** y los sube con `git push`. El PR se actualiza solo. No hace falta abrir otro.

> **Nota:** en un repo propio no podés aprobar tu propio PR. Por eso en el ejercicio central cada persona revisa el PR de la otra.

**6. Merge.** Con el PR aprobado, botón verde **Merge pull request**, **Confirm merge**. Después, **Delete branch** (la rama ya cumplió su función). O por terminal: `gh pr merge 1 --merge --delete-branch`.

**7. Actualizá tu compu:**

```bash
git switch main
git pull
git branch -d mejora/redondear-promedio
```

```text
Deleted branch mejora/redondear-promedio (was 9c8d7e6).
```

![Captura real: un pull request abierto en GitHub (el que agregó estas capturas al material). Arriba, el título y de qué rama a qué rama se quiere integrar; en el centro, la descripción escrita para quien revisa.](../capturas/03_github_pr.png)

![Captura real: la pestaña *Files changed* del mismo PR. En verde lo que se agrega, en rojo lo que se quita; a la izquierda, la lista de archivos tocados.](../capturas/03_github_pr_archivos.png)

### 5.8 Buenas prácticas de PR: escribir para otra persona

Una descripción de PR es **escritura técnica**: la lee alguien que no estaba en tu cabeza cuando programaste. Dentro de seis meses, esa persona puede ser vos. Si el revisor tiene que adivinar qué hiciste y por qué, el PR se queda días sin revisar (o se aprueba sin mirar, que es peor).

Estructura recomendada:

```markdown
## Qué cambia
Redondea el promedio a 2 decimales en `promedio()`.

## Por qué
Con las notas [7, 8, 8] se imprimía 7.666666666666667, que no se lee bien en el reporte.

## Cómo probarlo
1. `python notas.py`
2. Debe imprimir `Promedio: 7.5` para las notas de ejemplo.
3. Cambiá las notas a [7, 8, 8]: debe imprimir `Promedio: 7.67`.

## Notas para quien revisa
- No toqué `main()`.
- Duda: ¿conviene redondear acá o solo al imprimir?
```

Reglas prácticas:

- **Título** en imperativo y específico: "Redondea el promedio a 2 decimales", no "cambios" ni "fix".
- **Un PR, una idea.** Si arreglaste un bug y de paso renombraste variables, son dos PR.
- **Chico es lindo.** Un PR de 30 líneas se revisa en minutos; uno de 900, nunca.
- **El porqué importa más que el qué.** El qué se ve en el diff; el porqué solo lo sabés vos.
- **Decí cómo probarlo.** Comandos exactos y qué resultado esperar.
- **Cerrá incidencias** con "Closes #12" si existe un issue.
- **Revisá tu propio diff** antes de pedir revisión. Se te escapan solos los `print` de depuración.
- **Al revisar, sé amable y específico.** Mejor "¿Y si la lista viene vacía? `len(notas)` sería 0" que "esto está mal". Se critica el código, no a la persona. Marcá también lo que está bien.

### 5.9 Conflictos de merge

Mini-experimento solo/a, para ver los marcadores. (En el ejercicio central lo hacés de verdad entre dos personas.)

Situación: `main` y una rama cambiaron **la misma línea** de forma distinta.

```bash
git switch -c prueba-conflicto
```

Editá la última línea de `promedio` para que quede `return suma / max(len(notas), 1)` y commiteá:

```bash
git commit -am "Evita dividir por cero"
git switch main
```

Ahora en `main` cambiá esa misma línea a otra cosa, por ejemplo `return round(suma / len(notas), 1)`, y commiteá:

```bash
git commit -am "Redondea a un decimal"
git merge prueba-conflicto
```

Git responde:

```text
Auto-merging notas.py
CONFLICT (content): Merge conflict in notas.py
Automatic merge failed; fix conflicts and then commit the result.
```

Significa: no pude combinar solo. Estás en medio de un merge a medias.

**`git status` durante un conflicto:**

```bash
git status
```

```text
On branch main
You have unmerged paths.
  (fix conflicts and run "git commit")
  (use "git merge --abort" to abort the merge)

Unmerged paths:
  (use "git add <file>..." to mark resolution)
	both modified:   notas.py

no changes added to commit (use "git add" and/or "git commit -a")
```

Leelo con calma, que es un mapa: `Unmerged paths` es la lista de archivos con conflicto, `both modified` indica que los dos lados cambiaron el archivo, y entre paréntesis Git te dice qué hacer (resolver y commitear, o abortar).

**Cómo se ve el archivo.** Abrí `notas.py`. Git escribió los dos candidatos con marcadores:

```text
def promedio(notas):
    suma = 0
    for nota in notas:
        suma += nota
<<<<<<< HEAD
    return round(suma / len(notas), 1)
=======
    return suma / max(len(notas), 1)
>>>>>>> prueba-conflicto
```

| Marcador | Significado |
|---|---|
| `<<<<<<< HEAD` | Empieza **tu** versión (la rama donde estás parada/o) |
| `=======` | Separador |
| `>>>>>>> prueba-conflicto` | Termina la versión **de la otra rama** |

Analogía: dos personas corrigieron la misma frase de un trabajo práctico con lapiceras de distinto color; Git subraya las dos versiones y te dice "elegí, o escribí una tercera".

**Resolver.** Tenés tres opciones: quedarte con la tuya, quedarte con la otra o **combinar** ambas. Lo importante: el resultado final tiene que ser código válido y **sin ningún marcador**. Acá combinamos:

```python
    return round(suma / max(len(notas), 1), 1)
```

Borrá las tres líneas de marcadores (`<<<<<<<`, `=======`, `>>>>>>>`) y las versiones que no quedan.

> **Ojo:** el error más común es dejar un marcador en el archivo y commitear. Después Python te dice `SyntaxError: invalid syntax` apuntando a `<<<<<<< HEAD`. Antes de commitear, buscalos: `grep -n "<<<<<<<\|>>>>>>>" notas.py` (en PowerShell: `Select-String -Pattern "<<<<<<<|>>>>>>>" notas.py`). No debe devolver nada.

**Resolver en VS Code.** Al abrir el archivo conflictivo, VS Code resalta las dos versiones y arriba de cada bloque muestra botones (CodeLens):

- **Accept Current Change**: se queda con tu versión.
- **Accept Incoming Change**: se queda con la de la otra rama.
- **Accept Both Changes**: deja las dos, una abajo de la otra.
- **Compare Changes**: las muestra lado a lado.

Para combinar, como en nuestro caso, elegí cualquiera y **editá a mano** el resultado. En el panel de Source Control, los archivos en conflicto aparecen en "Merge Changes". VS Code también ofrece un editor de 3 vías ("Resolve in Merge Editor"). Es práctico, pero lo que importa es entender el archivo con marcadores: ese es el que vas a ver en cualquier servidor sin interfaz gráfica.

**Resolver en Vim (al pasar).** Si estás en una terminal sin VS Code:

```bash
vim notas.py
```

- `/<<<<<<<` y Enter: busca el primer marcador. `n` salta al siguiente resultado.
- Con el cursor sobre una línea que sobra, `dd` la borra (`3dd` borra tres).
- Editá la línea resultante: `i` para insertar, `Esc` para salir del modo insertar.
- `:wq` guarda y sale. `:q!` sale sin guardar.

> **Tip de Vim:** si abrís Vim y no podés escribir, es porque estás en modo normal. Apretá `i`. Si te quedaste atrapado/a, `Esc` y `:q!`. Es un chiste viejo: la gente ha tenido que reiniciar la compu para salir de Vim. No hace falta.

**Terminar el merge:**

```bash
git add notas.py
git status
```

```text
All conflicts fixed but you are still merging.
  (use "git commit" to conclude merge)

Changes to be committed:
	modified:   notas.py
```

`git add` acá significa "marco este archivo como resuelto". Y cerramos:

```bash
git commit
```

Se abre el editor con un mensaje preescrito (`Merge branch 'prueba-conflicto'`). Guardalo y salí (en Vim: `:wq`). Listo:

```text
[main 7d8e9f0] Merge branch 'prueba-conflicto'
```

**Plan B: `git merge --abort`.** Si te asustaste, te equivocaste feo o querés entender mejor antes de decidir:

```bash
git merge --abort
```

Devuelve todo al estado previo al `git merge`, como si no hubieras intentado nada. Es seguro mientras el merge siga sin commitear. Después volvés a `git status` y verificás que quedó limpio.

> **Tip:** para ver quién cambió qué antes de decidir, `git log --merge --oneline` y `git diff` ayudan. Y hablar con la otra persona ayuda más que los dos.

![Captura real: `git merge` avisa que hay un conflicto en `notas.py`.](../capturas/03_conflicto_merge.png)

![Captura real: `git status` durante el conflicto: `both modified` marca el archivo a resolver.](../capturas/03_conflicto_status.png)

![Captura real: el archivo en conflicto abierto en Vim. Entre `<<<<<<< HEAD` y `=======` está tu versión; entre `=======` y `>>>>>>> redondeo`, la de la otra rama.](../capturas/03_conflicto_vim.png)

### 5.10 Recuadro: no subas secretos

> **Ojo: secretos y `.env`.** Claves de API, tokens, contraseñas de bases de datos y similares **nunca** van al repositorio. Los repos públicos son leídos por bots que buscan claves, y las encuentran en minutos. Además, aun si lo borrás en un commit posterior, el secreto queda en el **historial**.
>
> **Prevención (hacelo antes del primer commit):**
>
> 1. Guardá los secretos en un archivo `.env` y agregalo al `.gitignore`:
>
>    ```text
>    .env
>    .env.*
>    !.env.example
>    ```
>
> 2. Subí un `.env.example` **sin valores reales**, para que los demás sepan qué variables definir:
>
>    ```text
>    OPENAI_API_KEY=
>    DATABASE_URL=
>    ```
>
> 3. Antes de cada commit, mirá `git status` y `git diff --staged`. Evitá `git add .` a ciegas.
> 4. Si el archivo ya estaba trackeado, `.gitignore` no alcanza: sacalo del índice con `git rm --cached .env`.
>
> **Si ya subiste un secreto:**
>
> 1. **Revocá o rotá la clave de inmediato**, en el sitio que la emitió (OpenAI, AWS, tu base de datos, etc.). Este es el paso que realmente te protege. Asumí que ya está comprometida.
> 2. Generá una clave nueva y ponela en tu `.env` local.
> 3. Sacá el archivo del repo (`git rm --cached .env`, commit y push). Esto solo lo oculta de la versión actual.
> 4. Limpiar el historial (con `git filter-repo` u otra herramienta) es opcional y delicado, porque reescribe commits y obliga a todo el equipo a re-sincronizar. Nunca reemplaza al paso 1. La guía oficial de GitHub explica cómo (ver referencias).
>
> Además, GitHub tiene *push protection* y *secret scanning*, que a veces bloquean el push si detectan un secreto con formato conocido. No dependas de eso: es una red de contención, no un permiso para descuidarte.
>
> *Chiste de rigor:* la única contraseña segura en un repo público es la que no está.

## 6. Resumen de errores y cómo salir

| Síntoma | Causa | Arreglo |
|---|---|---|
| `fatal: not a git repository` | Estás en la carpeta equivocada | `cd` al proyecto |
| `fatal: Authentication failed` | Credenciales inválidas o contraseña de cuenta | `gh auth login` |
| `Permission denied (publickey).` | SSH sin llave cargada o sin subir | Sección 5.2, SSH |
| `rejected ... (fetch first)` | El remoto tiene commits que no tenés | `git pull` y luego `git push` |
| `fatal: refusing to merge unrelated histories` | Dos historias sin ancestro común | `git pull --allow-unrelated-histories` |
| `There is no tracking information for the current branch` | Falta `-u` | `git push -u origin <rama>` |
| `error: Pulling is not possible because you have unmerged files.` | Conflicto sin resolver | Resolvelo, `git add`, `git commit` |
| `SyntaxError` en `<<<<<<< HEAD` | Quedaron marcadores | Borrarlos y commitear de nuevo |

## 7. Ejercicio central en parejas: "Los dos tocamos el mismo archivo"

**Objetivo:** provocar un conflicto a propósito y resolverlo vía PR, como pasa en un equipo real.

Roles: **Ana** y **Beto** (usen sus nombres). Si el grupo es impar, la tercera persona hace de **revisora** de ambos PR y puede, además, hacer su propio cambio en `main` para tener un conflicto triple si se anima.

El programa es el `notas.py` de la sección 5.3. Los dos van a modificar **la misma función**, `promedio`, con cambios incompatibles.

### Paso 0: preparación

1. **Ana** tiene el repo `taller-git-remoto` del paso 5 (con `main` subido). Si no, rehacé los pasos 5.3 y 5.4.
2. Ana invita a Beto: en GitHub, repo, **Settings**, **Collaborators**, **Add people**, y pone el usuario de Beto. (Alternativa: `gh api` o simplemente hacerlo desde la web.) Beto acepta la invitación (le llega un mail, o entra desde sus notificaciones).
3. **Beto** clona el repo:

   ```bash
   git clone https://github.com/usuario-de-ana/taller-git-remoto.git
   cd taller-git-remoto
   ```

4. Los dos verifican que corre: `python notas.py` debe imprimir `Promedio: 7.5`.

### Paso 1: cada uno en su rama, tocando la misma línea

Los dos parten de `main` actualizado y **no se pasan los cambios entre sí**.

**Ana:**

```bash
git switch -c ana/promedio-redondeado
```

Cambia la última línea de `promedio` por:

```python
    return round(suma / len(notas), 2)
```

```bash
git commit -am "Redondea el promedio a 2 decimales"
git push -u origin ana/promedio-redondeado
```

**Beto:**

```bash
git switch -c beto/promedio-lista-vacia
```

Cambia la **misma** línea por:

```python
    return suma / max(len(notas), 1)
```

```bash
git commit -am "Evita ZeroDivisionError con lista vacia"
git push -u origin beto/promedio-lista-vacia
```

### Paso 2: abrir los PR y revisarse mutuamente

Cada uno abre su PR contra `main` (web o `gh pr create`) con una descripción siguiendo la plantilla de la sección 5.8. Después **cada uno revisa el PR del otro**:

- Dejá al menos **un comentario en una línea** (una pregunta o sugerencia concreta).
- Aprobá con **Approve** cuando la respuesta te convenza.

### Paso 3: mergear el primero

Ana mergea su PR (**Merge pull request**) y borra la rama. Ahora `main` en GitHub tiene la versión de Ana.

### Paso 4: el conflicto aparece

Beto vuelve a su PR en GitHub. Verá un aviso:

```text
This branch has conflicts that must be resolved
Conflicting files: notas.py
```

El botón de merge queda deshabilitado. Es lo esperado: el PR de Beto fue pensado sobre un `main` que ya cambió.

### Paso 5: Beto resuelve en su compu

```bash
git switch beto/promedio-lista-vacia
git fetch
git merge origin/main
```

```text
Auto-merging notas.py
CONFLICT (content): Merge conflict in notas.py
Automatic merge failed; fix conflicts and then commit the result.
```

Beto corre `git status`, abre `notas.py` y ve:

```text
<<<<<<< HEAD
    return suma / max(len(notas), 1)
=======
    return round(suma / len(notas), 2)
>>>>>>> origin/main
```

Acá hay que **decidir en conjunto** (hablen entre ustedes: es trabajo en equipo). Una solución razonable combina las dos ideas:

```python
    return round(suma / max(len(notas), 1), 2)
```

Beto borra los marcadores, prueba con `python notas.py`, y cierra:

```bash
git add notas.py
git commit
git push
```

(Si prefiere dudar antes, `git merge --abort` lo deja como estaba.)

### Paso 6: cerrar el PR

El PR de Beto se actualiza solo y el aviso de conflicto desaparece. **Ana** lo revisa de nuevo (ahora incluye el commit de merge), aprueba, y Beto mergea.

### Paso 7: sincronizar

Los dos:

```bash
git switch main
git pull
git log --oneline --graph
```

Los dos deben ver el mismo historial, con los dos cambios integrados.

### Terminaste cuando...

- [ ] `git log --oneline --graph` muestra lo mismo en las dos compus.
- [ ] `python notas.py` imprime `Promedio: 7.5` y, con `notas = []`, **no** explota.
- [ ] No queda ningún marcador `<<<<<<<` en el repo (`grep -rn "<<<<<<<" .` no devuelve nada).
- [ ] Cada PR tiene descripción clara, al menos un comentario de revisión y una aprobación.
- [ ] Los dos PR figuran como **Merged** en GitHub.

> **Pista de rescate:** si se enredaron, `git status` te dice dónde estás. Si el merge está a medias y no saben cómo seguir, `git merge --abort` y empiezan el paso 5 de nuevo.

## 8. Ejercicios graduados

### Básicos

1. **Tu primer remoto.** Creá un repo nuevo en GitHub, conectalo a una carpeta local con `git remote add`, y subí un commit con `git push -u`. *Terminaste cuando* ves tu archivo en la página del repo y `git status` dice `Your branch is up to date with 'origin/main'`.
2. **Clone y mirada.** Cloná un repo público a elección (por ejemplo el de un compañero) y listá sus últimos 5 commits. *Terminaste cuando* `git remote -v` muestra el `origin` correcto y `git log --oneline -5` imprime cinco líneas. Pista: `git log` acepta `-n`.
3. **Fetch con ojos.** Pedile a tu pareja que suba un commit. Sin hacer `pull`, averiguá qué cambió. *Terminaste cuando* podés decir qué archivo se modificó antes de integrarlo. Pista: `git fetch` y después `git log main..origin/main` o `git diff main origin/main`.

### Intermedios

4. **PR de una sola idea.** En tu repo, abrí un PR que agregue una función nueva `maximo(notas)` a `notas.py`, con descripción completa (qué, por qué, cómo probarlo). *Terminaste cuando* tu pareja dejó un comentario en una línea, lo respondiste con un commit nuevo y se mergeó.
5. **Revisión útil.** Revisá un PR ajeno y escribí un comentario que proponga una mejora concreta (no solo "está bien"). *Terminaste cuando* el autor te contesta y el cambio se incorpora. Pista: la sugerencia puede incluir un bloque de código en el comentario.
6. **Conflicto en solitario.** Repetí el mini-experimento de la sección 5.9 pero resolviéndolo en Vim, sin VS Code. *Terminaste cuando* el merge está commiteado y `git log --oneline --graph` muestra el rombo del merge. Pista: `/<<<<<<<` para ubicar el marcador.

### Desafío

7. **Conflicto con tres personas (o dos conflictos en un mismo PR).** Armá el escenario: tres ramas que modifican la misma función y también la misma línea del `main()`. Mergeá las tres vía PR en secuencia, resolviendo cada conflicto que aparezca. *Terminaste cuando* las tres ramas están mergeadas, el programa corre, y cada PR documenta en su descripción cómo se resolvió el conflicto. Pista: después de mergear el primero, el segundo PR necesita traer `origin/main` antes de poder mergearse; y el tercero, de nuevo.
8. **Simulacro de incidente.** En un repo de práctica (**nunca** con una clave real), subí por error un `.env` con un valor falso `API_KEY=clave-de-mentira`. Aplicá la receta del recuadro de secretos: `.gitignore`, `git rm --cached` y un `.env.example`. *Terminaste cuando* `.env` no figura en `git ls-files`, el `.gitignore` lo cubre, y podés explicar con tus palabras por qué rotar la clave sería el paso más importante en un caso real.

## 9. Chuleta de comandos

| Quiero... | Comando |
|---|---|
| Ver mi autenticación | `gh auth status` |
| Iniciar sesión en GitHub | `gh auth login` |
| Generar clave SSH | `ssh-keygen -t ed25519 -C "mail"` |
| Probar SSH | `ssh -T git@github.com` |
| Ver remotos | `git remote -v` |
| Agregar un remoto | `git remote add origin <url>` |
| Cambiar la URL del remoto | `git remote set-url origin <url>` |
| Copiar un repo | `git clone <url> [carpeta]` |
| Subir por primera vez una rama | `git push -u origin <rama>` |
| Subir (ya con upstream) | `git push` |
| Bajar novedades sin integrar | `git fetch` |
| Ver qué llegó | `git log main..origin/main --oneline` |
| Bajar e integrar | `git pull` |
| Crear y pasar a una rama | `git switch -c <rama>` |
| Cambiar de rama | `git switch <rama>` |
| Abrir un PR | `gh pr create` |
| Listar / ver PR | `gh pr list` / `gh pr view <n>` |
| Probar el PR de otro | `gh pr checkout <n>` |
| Mergear un PR | `gh pr merge <n> --merge --delete-branch` |
| Traer main a mi rama | `git fetch` y `git merge origin/main` |
| Ver estado de un conflicto | `git status` |
| Marcar archivo como resuelto | `git add <archivo>` |
| Terminar el merge | `git commit` |
| Abortar el merge | `git merge --abort` |
| Buscar marcadores olvidados | `grep -rn "<<<<<<<" .` |
| Dejar de trackear un archivo | `git rm --cached <archivo>` |
| Borrar rama local | `git branch -d <rama>` |

Marcadores de conflicto:

```text
<<<<<<< HEAD         tu versión
=======              separador
>>>>>>> otra-rama    la versión de la otra rama
```

## 10. Para seguir aprendiendo

Consultadas para verificar los comandos de este cuadernillo. El texto es propio; ahí encontrás el detalle completo.

- GitHub CLI, manual de `gh auth login`: <https://cli.github.com/manual/gh_auth_login>
- GitHub CLI, manual de `gh pr create`: <https://cli.github.com/manual/gh_pr_create>
- GitHub Docs (es), "Generar una nueva clave SSH y agregarla al ssh-agent": <https://docs.github.com/es/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent>
- GitHub Docs (es), "Resolver un conflicto de fusión con la línea de comandos": <https://docs.github.com/es/pull-requests/collaborating-with-pull-requests/addressing-merge-conflicts/resolving-a-merge-conflict-using-the-command-line>
- GitHub Docs (es), "Eliminar datos confidenciales de un repositorio": <https://docs.github.com/es/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository>
- Pro Git (es), "Trabajar con repositorios remotos": <https://git-scm.com/book/es/v2/Fundamentos-de-Git-Trabajar-con-Remotos>
- Pro Git (es), "Procedimientos básicos de ramificación y fusión" (conflictos): <https://git-scm.com/book/es/v2/Ramificaciones-en-Git-Procedimientos-B%C3%A1sicos-para-Ramificar-y-Fusionar>
- Software Carpentry, "Control de versiones con Git" (es), lecciones "Repositorios remotos en GitHub" y "Conflictos": <https://swcarpentry.github.io/git-novice-es/>
- Git Credential Manager (repositorio oficial): <https://github.com/git-ecosystem/git-credential-manager>

> **Nota para quien enseña:** los comandos de `gh auth login` y de generación de claves SSH ed25519 se contrastaron con la documentación oficial vigente al preparar el cuadernillo. Si alguna URL cambia, buscá el título en el sitio oficial correspondiente. Los textos de salida de ejemplo (hashes, tiempos) son ilustrativos y en tu pantalla van a variar.
