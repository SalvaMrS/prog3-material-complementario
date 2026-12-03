---
title: "Banco de dudas"
subtitle: "Me pasa esto: por qué pasa y cómo lo resuelvo"
---

# Banco de dudas

Este banco junta los errores y las dudas que más aparecen cuando trabajás con la terminal, los entornos virtuales, Git, GitHub y proyectos ajenos.

La idea es que puedas resolver solo la mayoría antes de la clase de consulta, y que lo que no se resuelva llegue a la consulta bien armado, así la aprovechamos para lo difícil.

> **Analogía:** esto es la guardia de un hospital chico. No reemplaza al médico, pero la mitad de las veces el problema se arregla con una curita y una explicación. Y si hace falta el médico, llegás con los estudios hechos.

---

## 1. Cómo usar este banco

**Buscá por el mensaje textual.** Copiá una parte distintiva del error (por ejemplo `fetch first` o `externally-managed`) y buscala con `Ctrl+F` en el PDF. Elegí palabras del mensaje, no de tu proyecto: tu archivo se llama distinto, pero el error es el mismo para todos.

**O buscá por tema.** Si no tenés un mensaje (por ejemplo, "Vim no me deja salir"), andá a la sección del tema o al índice rápido de la sección 2. Ahí cada fila dice el ID de la entrada y el módulo donde se explica el tema con calma.

**Cómo leer un error: la última línea primero.** Los mensajes largos asustan, pero casi siempre la información importante está al final.

En un `Traceback` de Python, la última línea dice *qué* pasó (`ModuleNotFoundError: No module named 'rich'`) y la anteúltima *dónde*. En Git y en `uv`, las líneas que empiezan con `fatal:` o `error:` dicen qué falló, y las que empiezan con `hint:` te sugieren qué hacer. Leé en este orden:

1. La última línea (o la que dice `error:` / `fatal:`): qué pasó.
2. Las líneas `hint:` o `cause:`: por qué y qué probar.
3. Recién después, el resto: dónde pasó (archivo y número de línea).

```text
Traceback (most recent call last):
  File "/tmp/bd/uvt/m.py", line 1, in <module>
    import rich
ModuleNotFoundError: No module named 'rich'
```

Acá la última línea ya te da la respuesta: Python no encuentra el paquete `rich`. Todo lo de arriba es el "recorrido" hasta el accidente.

> **Tip de terminal:** si la salida no entra en la pantalla, mandá todo a un archivo para leerlo tranquilo.
>
> - Corré el comando de nuevo con la salida redirigida: `uv sync > salida.txt 2>&1`.
> - El `2>&1` hace que también se guarden los errores.

**Cada entrada tiene la misma forma:** el mensaje, por qué pasa, cómo lo resolvés, cómo verificás que quedó, qué traer a la consulta si no se resuelve y dónde se explica el tema.

Los mensajes que dicen *(mensaje de referencia, puede variar)* no se pudieron reproducir en todos los sistemas (por ejemplo, los de Windows): la idea es la misma aunque cambie alguna palabra.

> **Ojo:** los mensajes están en inglés porque así salen por defecto.
>
> - Si tu sistema está en español, vas a ver la traducción (`orden no encontrada` en vez de `command not found`).
> - Para buscar en este banco, probá con la parte que no se traduce: el nombre del comando o del archivo.

---

## 2. Índice rápido

| Mensaje o síntoma | ID | Módulo |
|---|---|---|
| `uv: command not found` / `'uv' is not recognized` | D-01 | Módulo 1 |
| `Activate.ps1 cannot be loaded because running scripts is disabled` | D-02 | Módulo 1 |
| `Python was not found` (abre la Microsoft Store) | D-03 | Módulo 1 |
| `Command 'python' not found` | D-04 | Módulo 1 |
| `cd: carpeta: No such file or directory` | D-05 | Terminal y Vim |
| `xcrun: error: invalid active developer path` (macOS) | D-06 | Módulo 1 |
| `LF will be replaced by CRLF` | D-07 | Módulo 1 |
| `A parameter cannot be found that matches parameter name 'rf'` | D-08 | Terminal y Vim |
| Laboratorio: desapareció mi carpeta (`ls: cannot access`) | D-09 | Módulo 3 |
| `Request failed after 3 retries` / `Failed to fetch` | D-10 | Módulo 1 |
| `error: externally-managed-environment` | D-11 | Módulo 1 |
| `pip: command not found` | D-12 | Módulo 1 |
| `ModuleNotFoundError: No module named ...` | D-13 | Módulo 1 |
| `No 'pyproject.toml' found in current directory` | D-14 | Módulo 1 |
| `error: Failed to spawn: main.py` | D-15 | Módulo 1 |
| `No virtual environment found; run 'uv venv'` | D-16 | Módulo 4 |
| `.venv/bin/activate: No such file or directory` | D-17 | Módulo 1 |
| `deactivate: command not found` | D-18 | Módulo 1 |
| `Cannot initialize a project ... 'pyproject.toml' already exists` | D-19 | Módulo 1 |
| `No solution found` / `was not found in the package registry` | D-20 | Módulo 4 |
| `ensurepip is not available` | D-21 | Módulo 1 |
| `Author identity unknown` | D-22 | Módulo 1 |
| `hint: Using 'master' as the name for the initial branch` | D-23 | Módulo 1 |
| `fatal: not a git repository` | D-24 | Módulo 3 |
| `pathspec ... did not match any files` | D-25 | Módulo 1 |
| `nothing added to commit but untracked files present` | D-26 | Módulo 1 |
| `Your local changes ... would be overwritten by checkout` | D-27 | Módulo 2 |
| `a branch named ... already exists` | D-28 | Módulo 2 |
| `fatal: invalid reference` | D-29 | Módulo 2 |
| `HEAD detached at ...` | D-30 | Módulo 2 |
| `.env` sigue apareciendo aunque está en `.gitignore` | D-31 | Módulo 1 |
| `git stash pop` con `CONFLICT` / `The stash entry is kept` | D-32 | Módulo 2 |
| `ambiguous argument 'HEAD~5': unknown revision` | D-33 | Módulo 2 |
| `git: '...' is not a git command` | D-34 | Módulo 2 |
| `Authentication failed` / `Password authentication is not supported` | D-35 | Módulo 3 |
| `git@github.com: Permission denied (publickey).` | D-36 | Módulo 3 |
| `Repository not found` / `Permission ... denied` / `error: 403` | D-37 | Módulo 3 |
| `! [rejected] main -> main (fetch first)` | D-38 | Módulo 3 |
| `! [rejected] main -> main (non-fast-forward)` | D-39 | Módulo 2 |
| `You have divergent branches` / `Need to specify how to reconcile` | D-40 | Módulo 3 |
| `CONFLICT (content): Merge conflict in ...` | D-41 | Módulo 3 |
| `Pulling (o Committing) is not possible because you have unmerged files` | D-42 | Módulo 3 |
| `refusing to merge unrelated histories` | D-43 | Módulo 3 |
| `The current branch ... has no upstream branch` | D-44 | Módulo 3 |
| `There is no tracking information for the current branch` | D-45 | Módulo 3 |
| `remote origin already exists` | D-46 | Módulo 3 |
| `destination path ... already exists` | D-47 | Módulo 3 |
| `incompatible with the project's Python requirement` | D-48 | Módulo 4 |
| `No interpreter found for Python ...` | D-49 | Módulo 4 |
| `SyntaxError: invalid syntax` en código ajeno (versión de Python) | D-50 | Módulo 4 |
| `FileNotFoundError: [Errno 2] No such file or directory` | D-51 | Módulo 4 |
| `KeyError: 'API_KEY'` (falta una variable de entorno) | D-52 | Módulo 3 |
| `The lockfile at 'uv.lock' needs to be updated` | D-53 | Módulo 4 |
| `Failed to build` / `No module named 'distutils'` | D-54 | Módulo 4 |
| Proyecto con `requirements.txt` y sin `pyproject.toml` | D-55 | Módulo 4 |
| `SyntaxError` en una línea con `>>>>>>>` | D-56 | Módulo 3 |
| `git commit` abrió Vim y no sé salir | D-57 | Módulo 1 |
| `E37: No write since last change` | D-58 | Terminal y Vim |
| `Ctrl+C` no cierra Vim / `Type :qa! and press <Enter>` | D-59 | Terminal y Vim |
| `Aborting commit due to empty commit message.` | D-60 | Módulo 1 |
| `E325: ATTENTION` / `Found a swap file` | D-61 | Terminal y Vim |
| `code: command not found` | D-62 | Módulo 1 |
| IA: me dio un comando que no entiendo, ¿lo corro? | D-63 | Módulo 2 |
| IA: me dice `git push --force` | D-64 | Módulo 3 |
| IA: me dice `sudo pip install` o `--break-system-packages` | D-65 | Módulo 1 |
| IA: el comando que me dio no existe (`git undo`) | D-66 | Módulo 2 |
| IA: me resolvió el problema y no sé explicarlo | D-67 | Banco, sección 10 |

---

## 3. Instalación y terminal

### D-01 · Me pasa: la terminal no encuentra `uv` (o `git`) recién instalado

```text
bash: line 1: uv: command not found
```

En PowerShell *(mensaje de referencia, puede variar)*:

```text
uv : The term 'uv' is not recognized as the name of a cmdlet, function, script file, or operable program.
```

**Por qué pasa.** La terminal busca los programas en una lista de carpetas llamada `PATH`. El instalador agregó la carpeta de `uv` a esa lista, pero las terminales que ya estaban abiertas leyeron el `PATH` viejo.

**Cómo lo resolvés.**

1. Cerrá **todas** las terminales (y VS Code, si usás su terminal) y abrí una nueva.
2. Si sigue igual en Linux o macOS, cargá el `PATH` a mano y probá:

```bash
source $HOME/.local/bin/env
uv --version
```

3. Si sigue igual, reinstalá con el comando del Módulo 1 (sección 3.3) y leé la última línea del instalador: dice en qué carpeta lo dejó.

**Cómo verificás que quedó.** `uv --version` muestra algo como `uv 0.x.y`.

**Si no se resuelve, traé a la consulta:** tu sistema operativo, la salida completa del instalador y la de `echo $PATH` (en PowerShell, `$env:Path`).

**Ver también:** Módulo 1, sección 3.3 (Instalar uv).

### D-02 · Me pasa: PowerShell no me deja activar el entorno virtual

*(mensaje de referencia, puede variar)*

```text
.venv\Scripts\Activate.ps1 cannot be loaded because running scripts is disabled on this system.
```

**Por qué pasa.** Windows bloquea por defecto los scripts de PowerShell, y activar un entorno es correr un script. No rompiste nada: es una política de seguridad.

**Cómo lo resolvés.**

1. Lo más simple: no actives. `uv run` usa el entorno sin activarlo.

```powershell
uv run main.py
```

2. Si necesitás activar, permití scripts solo para tu usuario (no pide administrador) y volvé a intentar:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
.venv\Scripts\Activate.ps1
```

3. Si la máquina es del laboratorio y no te deja cambiar la política, usá `cmd` con `.venv\Scripts\activate.bat` o Git Bash con `source .venv/Scripts/activate`.

**Cómo verificás que quedó.** El prompt empieza con `(.venv)` y `python -c "import sys; print(sys.prefix)"` muestra una ruta que termina en `.venv`.

**Si no se resuelve, traé a la consulta:** el mensaje completo y la salida de `Get-ExecutionPolicy -List`.

**Ver también:** Módulo 1, sección 5.1 (Camino clásico: `python -m venv`).

### D-03 · Me pasa: en Windows, `python` abre la Microsoft Store o dice que no existe

*(mensaje de referencia, puede variar)*

```text
Python was not found; run without arguments to install from the Microsoft Store, or disable this shortcut from Settings > Manage App Execution Aliases.
```

**Por qué pasa.** Windows trae un "alias" llamado `python` que no es Python: es un atajo a la tienda. Si Python no está instalado (o está, pero el alias le gana), te manda a la tienda.

**Cómo lo resolvés.**

1. Probá el lanzador oficial, que suele estar aunque `python` falle:

```powershell
py --version
```

2. Con `uv` no necesitás el Python del sistema: dejá que `uv` lo instale y lo use.

```powershell
uv python install 3.12
uv run python --version
```

3. Para apagar el alias: Configuración, Aplicaciones, Configuración avanzada de aplicaciones, Alias de ejecución de aplicaciones, y desactivá `python.exe` y `python3.exe`.

**Cómo verificás que quedó.** `uv run python --version` muestra `Python 3.12.x` (o la que pida el proyecto).

**Si no se resuelve, traé a la consulta:** la salida de `py --version`, `uv python list` y `where.exe python`.

**Ver también:** Módulo 1, sección 3.1 (Chequeo rápido) y Módulo 4, sección 5.

### D-04 · Me pasa: en Linux, `python` no existe pero `python3` sí

*(mensaje de referencia, puede variar; es el de Ubuntu)*

```text
Command 'python' not found, did you mean:
  command 'python3' from deb python3
  command 'python' from deb python-is-python3
```

**Por qué pasa.** Muchas distribuciones solo instalan el comando `python3`. El nombre `python` a secas quedó de la época de Python 2 y no viene por defecto.

**Cómo lo resolvés.**

1. Usá `python3` donde el material dice `python`, o directamente `uv run python`, que siempre usa el Python del proyecto.

```bash
python3 --version
uv run python --version
```

2. Si querés que `python` funcione en Ubuntu o Debian, instalá el paquete que te sugiere el mensaje:

```bash
sudo apt install python-is-python3
```

**Cómo verificás que quedó.** `python --version` o `uv run python --version` muestran `Python 3.x`.

**Si no se resuelve, traé a la consulta:** tu distribución (`cat /etc/os-release`) y la salida de `which python3`.

**Ver también:** Módulo 1, sección 3.1 (Chequeo rápido).

### D-05 · Me pasa: `cd` dice que la carpeta no existe, pero yo la veo

```text
bash: line 1: cd: carpeta: No such file or directory
```

**Por qué pasa.** `cd carpeta` busca `carpeta` *adentro de donde estás parado ahora*. Si estás en otro lado, o si el nombre tiene una mayúscula distinta o espacios, no la encuentra.

**Cómo lo resolvés.**

```bash
pwd
ls
cd "Mis Proyectos/tp-notas"
```

1. `pwd` te dice dónde estás; `ls`, qué hay ahí.
2. Escribí las primeras letras y apretá `Tab`: la terminal completa el nombre bien escrito.
3. Si el nombre tiene espacios, ponelo entre comillas.

**Cómo verificás que quedó.** Después del `cd`, `pwd` muestra la ruta que esperabas.

**Si no se resuelve, traé a la consulta:** la salida de `pwd` y de `ls`, y la ruta a la que querías ir.

**Ver también:** Terminal y Vim de supervivencia, secciones 1.1 y 1.4.

### D-06 · Me pasa: en macOS, `git` dice "invalid active developer path"

*(mensaje de referencia, puede variar)*

```text
xcrun: error: invalid active developer path (/Library/Developer/CommandLineTools), missing xcrun at: /Library/Developer/CommandLineTools/usr/bin/xcrun
```

**Por qué pasa.** En macOS, `git` viene con las herramientas de línea de comandos de Apple. Después de una actualización del sistema esas herramientas a veces quedan desinstaladas.

**Cómo lo resolvés.**

```bash
xcode-select --install
```

Aceptá la ventana que aparece y esperá a que termine (tarda unos minutos, ideal para un mate).

**Cómo verificás que quedó.** `git --version` muestra la versión sin errores.

**Si no se resuelve, traé a la consulta:** tu versión de macOS y la salida completa de `xcode-select --install`.

**Ver también:** Módulo 1, sección 3.2 (Instalar Git).

### D-07 · Me pasa: Git me avisa algo de `LF` y `CRLF`

```text
warning: in the working copy of 'b.txt', LF will be replaced by CRLF the next time Git touches it
```

**Por qué pasa.** Windows termina las líneas de texto con dos caracteres (`CRLF`) y Linux y macOS con uno (`LF`). Git en Windows convierte automáticamente y te avisa. Es una advertencia, no un error: el `add` se hizo igual.

**Cómo lo resolvés.** En general, nada. Si te molesta o trabajás en equipo con sistemas mezclados, dejá la configuración recomendada para Windows:

```powershell
git config --global core.autocrlf true
```

En Linux y macOS:

```bash
git config --global core.autocrlf input
```

**Cómo verificás que quedó.** `git config --global core.autocrlf` muestra el valor que pusiste.

**Si no se resuelve, traé a la consulta:** la salida de `git diff` si ves archivos enteros marcados como cambiados sin que los hayas tocado.

**Ver también:** Módulo 1, sección 3.4 (Configurar Git la primera vez).

### D-08 · Me pasa: `rm -rf` no anda en PowerShell

*(mensaje de referencia, puede variar)*

```text
Remove-Item : A parameter cannot be found that matches parameter name 'rf'.
```

**Por qué pasa.** En PowerShell, `rm` es otro nombre de `Remove-Item`, que tiene sus propias opciones. `-rf` es de bash y PowerShell no lo entiende.

**Cómo lo resolvés.** Usá la forma de PowerShell (o abrí Git Bash, donde `rm -rf` funciona):

```powershell
Remove-Item -Recurse -Force .venv
```

> **Ojo:** este comando no pregunta y no manda nada a la papelera.
>
> - Antes, mirá con `pwd` dónde estás.
> - Mirá con `ls` qué vas a borrar.

**Cómo verificás que quedó.** `ls` ya no muestra la carpeta.

**Si no se resuelve, traé a la consulta:** el comando exacto que corriste y la salida de `pwd`.

**Ver también:** Terminal y Vim de supervivencia, sección 1.2 (`rm`: la advertencia).

### D-09 · Me pasa: en la compu del laboratorio desapareció mi carpeta

```text
ls: cannot access 'tp-notas': No such file or directory
```

**Por qué pasa.** Muchas máquinas del laboratorio están "congeladas": al reiniciarse vuelven a como estaban antes de la clase. Lo que guardaste en el disco local se borra, y también tu configuración de Git (nombre y mail).

**Cómo lo resolvés.**

1. Lo que ya está en GitHub no se perdió: clonalo de nuevo.

```bash
git clone https://github.com/tu-usuario/tp-notas.git
cd tp-notas
uv sync
```

2. Volvé a decirle a Git quién sos (ver D-22).
3. Para la próxima: al terminar, hacé `git push`. Si todavía no tenés remoto, copiá la carpeta del proyecto (sin `.venv`, con `.git`) a un pendrive o mandátela comprimida por mail.

**Cómo verificás que quedó.** `git log --oneline` muestra tus commits de la última vez.

**Si no se resuelve, traé a la consulta:** la URL de tu repositorio y la salida de `git log --oneline -5`.

**Ver también:** Módulo 3, sección 5.5 (`git clone`).

### D-10 · Me pasa: `uv` no puede descargar nada (red de la facultad o proxy)

```text
error: Request failed after 3 retries in 5.8s
  cause: Failed to fetch: https://pypi.org/simple/requests/
  cause: error sending request for url (https://pypi.org/simple/requests/)
  cause: client error (Connect)
  cause: tunnel error: failed to create underlying connection
  cause: tcp connect error
  cause: Connection refused (os error 111)
```

**Por qué pasa.** `uv` no pudo conectarse a PyPI, el sitio de donde salen los paquetes. Las líneas `cause:` van de lo general a lo particular: la última (`Connection refused`) dice que la conexión fue rechazada, típico de un proxy mal configurado o de una red que bloquea el acceso.

**Cómo lo resolvés.**

1. Probá si hay internet de verdad: abrí `https://pypi.org` en el navegador.
2. Si el paquete ya lo bajaste alguna vez en esa máquina, `uv` lo tiene en caché:

```bash
uv sync --offline
```

3. Si la red usa proxy, pedí los datos al personal del laboratorio y configuralos en la terminal:

```bash
export HTTPS_PROXY=http://proxy.ejemplo:3128
uv sync
```

4. Si nada anda, seguí con la parte de Git, que no necesita red, y hacé el `uv sync` en tu casa.

**Cómo verificás que quedó.** `uv sync` termina con `Installed N packages` o `Audited N packages`.

**Si no se resuelve, traé a la consulta:** el error completo (todas las líneas `cause:`) y si estabas en la red de la facultad o en tu casa.

**Ver también:** Módulo 1, sección 5.6 (Reproducir el proyecto: `uv sync`).

---

## 4. Entornos virtuales con venv y uv

### D-11 · Me pasa: `pip install` dice `externally-managed-environment`

```text
error: externally-managed-environment

× This environment is externally managed
╰─> To install Python packages system-wide, try 'pacman -S
    python-xyz', where xyz is the package you are trying to
    install.
    [...]
note: If you believe this is a mistake, please contact your Python installation or OS distribution provider. You can override this, at the risk of breaking your Python installation or OS, by passing --break-system-packages.
hint: See PEP 668 for the detailed specification.
```

(Este es el de Arch Linux; en Ubuntu sugiere `apt install python3-xyz`. La primera línea es la misma.)

**Por qué pasa.** Estás instalando en el Python del sistema operativo, que lo usa el propio sistema para funcionar. Las distribuciones nuevas lo protegen para que un paquete tuyo no rompa nada.

**Cómo lo resolvés.** Instalá dentro de un entorno, nunca en el sistema:

```bash
uv init
uv add rich
uv run main.py
```

O, con el camino clásico:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install rich
```

> **Ojo:** el mensaje sugiere `--break-system-packages`.
>
> - El nombre ya avisa: "rompé los paquetes del sistema".
> - No lo uses.

**Cómo verificás que quedó.** `uv run python -c "import rich; print('ok')"` imprime `ok`.

**Si no se resuelve, traé a la consulta:** el comando exacto que corriste y la salida de `which python3 pip` (o `where.exe python pip` en Windows).

**Ver también:** Módulo 1, sección 4.1 y Módulo 4, sección 6.

### D-12 · Me pasa: `pip: command not found`

```text
bash: line 1: pip: command not found
```

**Por qué pasa.** En muchos sistemas `pip` no viene instalado, o se llama `pip3`, o solo existe dentro de un entorno activado.

**Cómo lo resolvés.** No hace falta `pip` si usás `uv`:

```bash
uv add rich
```

Si estás en el camino clásico, activá el entorno primero: adentro, `pip` existe.

```bash
source .venv/bin/activate
pip --version
```

**Cómo verificás que quedó.** `pip --version` muestra una ruta que incluye `.venv`.

**Si no se resuelve, traé a la consulta:** la salida de `uv --version`, `python3 --version` y `ls .venv/bin` (o `dir .venv\Scripts`).

**Ver también:** Módulo 1, secciones 5.1 y 5.2.

### D-13 · Me pasa: `ModuleNotFoundError` aunque instalé el paquete

```text
Traceback (most recent call last):
  File "/tmp/bd/uvt/m.py", line 1, in <module>
    import rich
ModuleNotFoundError: No module named 'rich'
```

**Por qué pasa.** El paquete está instalado en *un* Python (el del entorno), pero estás corriendo el programa con *otro* (el del sistema). Es como guardar la yerba en la alacena de tu casa y buscarla en la de tu abuela.

**Cómo lo resolvés.**

1. Corré con `uv run`, que siempre usa el entorno del proyecto:

```bash
uv run main.py
```

2. Si el paquete no está en el proyecto, agregalo:

```bash
uv add rich
```

3. Si usás `python main.py`, activá antes el entorno. En VS Code, elegí el intérprete de `.venv` (paleta de comandos, "Python: Select Interpreter").

**Cómo verificás que quedó.** `uv run python -c "import rich; print(rich.__file__)"` muestra una ruta dentro de `.venv`.

**Si no se resuelve, traé a la consulta:** el comando con el que corrés el programa, el `pyproject.toml` y la salida de `uv pip list`.

**Ver también:** Módulo 1, sección 4.1 (¿Qué es un entorno virtual?).

### D-14 · Me pasa: `uv` no encuentra `pyproject.toml`

```text
error: No `pyproject.toml` found in current directory or any parent directory
```

**Por qué pasa.** `uv sync`, `uv add` y `uv run` trabajan sobre un proyecto, y un proyecto se reconoce por su `pyproject.toml`. Estás parado en una carpeta que no es la del proyecto (o el proyecto todavía no se creó).

**Cómo lo resolvés.**

```bash
pwd
ls
cd tp-notas
uv sync
```

Si es un proyecto nuevo y todavía no existe `pyproject.toml`, crealo:

```bash
uv init
```

Si el proyecto ajeno trae solo `requirements.txt`, mirá D-55.

**Cómo verificás que quedó.** `ls` muestra `pyproject.toml` y `uv sync` termina sin error.

**Si no se resuelve, traé a la consulta:** la salida de `pwd` y `ls -a`.

**Ver también:** Módulo 1, sección 5.2 (Camino moderno: `uv`).

### D-15 · Me pasa: `uv run main.py` dice `Failed to spawn`

```text
error: Failed to spawn: main.py
  cause: No such file or directory (os error 2)
```

**Por qué pasa.** `uv` no encontró `main.py` en la carpeta actual. O estás en otra carpeta, o el archivo se llama distinto (`Main.py`, `main.py.txt`, `app.py`).

**Cómo lo resolvés.**

```bash
pwd
ls
uv run app.py
```

En Windows, si el Explorador oculta las extensiones, puede que tu archivo sea `main.py.txt`. Mirá el nombre real con `ls` desde la terminal.

**Cómo verificás que quedó.** `uv run <archivo>.py` corre el programa.

**Si no se resuelve, traé a la consulta:** la salida de `pwd` y `ls`.

**Ver también:** Módulo 1, sección 5.2.

### D-16 · Me pasa: `uv pip install` dice que no hay entorno virtual

```text
error: No virtual environment found; run `uv venv` to create an environment, or pass `--system` to install into a non-virtual environment
```

**Por qué pasa.** `uv pip` imita a `pip` y necesita un entorno donde instalar. Busca un `.venv` en la carpeta actual o más arriba, y no encontró ninguno.

**Cómo lo resolvés.**

```bash
uv venv
uv pip install -r requirements.txt
```

Si el proyecto tiene `pyproject.toml`, mejor todavía: `uv sync` crea el entorno e instala todo de una.

> **Ojo:** no uses `--system` en tu computadora: es instalar en el Python del sistema, lo mismo que evita D-11.

**Cómo verificás que quedó.** `ls -a` muestra `.venv` y `uv pip list` lista los paquetes.

**Si no se resuelve, traé a la consulta:** la salida de `pwd`, `ls -a` y el comando exacto.

**Ver también:** Módulo 4, sección 6 (Recuadros de errores frecuentes).

### D-17 · Me pasa: `activate` no existe

```text
bash: line 1: .venv/bin/activate: No such file or directory
```

**Por qué pasa.** Una de tres: el entorno no se creó en esta carpeta, estás en otra carpeta, o estás en Windows con Git Bash, donde la ruta es `.venv/Scripts/activate`.

**Cómo lo resolvés.**

```bash
ls -a
uv venv
source .venv/bin/activate
```

En Git Bash (Windows):

```bash
source .venv/Scripts/activate
```

En PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

**Cómo verificás que quedó.** El prompt empieza con `(.venv)`.

**Si no se resuelve, traé a la consulta:** tu sistema, qué terminal usás (PowerShell, Git Bash, bash, zsh) y la salida de `ls -a .venv`.

**Ver también:** Módulo 1, sección 5.1 (tabla de activación).

### D-18 · Me pasa: `deactivate: command not found`

```text
bash: line 1: deactivate: command not found
```

**Por qué pasa.** `deactivate` solo existe *mientras* hay un entorno activo. Si no estabas en ninguno (o abriste otra terminal), no hay nada que desactivar.

**Cómo lo resolvés.** Nada: ya estás afuera. Si querés salir sí o sí de cualquier entorno, cerrá la terminal y abrí otra.

**Cómo verificás que quedó.** El prompt no empieza con `(.venv)` y `which python3` no apunta a `.venv`.

**Si no se resuelve, traé a la consulta:** una captura del prompt y la salida de `which python3`.

**Ver también:** Módulo 1, sección 5.1.

### D-19 · Me pasa: `uv init` dice que ya existe `pyproject.toml`

```text
error: Cannot initialize a project in `/tmp/bd/uvt/proy` because `pyproject.toml` already exists
```

**Por qué pasa.** El proyecto ya estaba creado. `uv init` es para empezar uno nuevo; no lo "reinicia".

**Cómo lo resolvés.** Si querés instalar lo que el proyecto declara, el comando es otro:

```bash
uv sync
```

Si de verdad querés empezar de cero, creá el proyecto en una carpeta nueva:

```bash
cd ..
uv init tp-nuevo
cd tp-nuevo
```

**Cómo verificás que quedó.** `uv sync` termina sin error, o la carpeta nueva tiene su `pyproject.toml`.

**Si no se resuelve, traé a la consulta:** qué querías lograr con `uv init` y la salida de `ls -a`.

**Ver también:** Módulo 1, sección 4.3 (Los archivos de un proyecto con uv).

### D-20 · Me pasa: `uv add` dice `No solution found` y que el paquete no existe

```text
error: Failed to add dependencies
  cause: No solution found when resolving dependencies
  cause: Because paquete-que-no-existe-xyz123 was not found in the package registry and your project depends on paquete-que-no-existe-xyz123, we can conclude that your project's requirements are unsatisfiable.
```

**Por qué pasa.** El nombre no existe en PyPI. Casi siempre es un error de tipeo, o el nombre para instalar es distinto del nombre para importar (se importa `sklearn` pero se instala `scikit-learn`; se importa `cv2` pero se instala `opencv-python`).

**Cómo lo resolvés.**

1. Buscá el paquete en `https://pypi.org` y copiá el nombre exacto de la línea `pip install ...`.
2. Agregalo con ese nombre:

```bash
uv add scikit-learn
```

> **Ojo:** antes de instalar un nombre "parecido", fijate que sea el paquete real.
>
> - Hay paquetes maliciosos con nombres casi iguales a los conocidos.
> - Esos paquetes esperan que cometas un error de tipeo.

**Cómo verificás que quedó.** El paquete aparece en `dependencies` dentro de `pyproject.toml`.

**Si no se resuelve, traé a la consulta:** el nombre que intentaste, el `import` que querés hacer y el error completo.

**Ver también:** Módulo 4, sección 4.2 (Cómo declara un proyecto sus dependencias).

### D-21 · Me pasa: `python3 -m venv` dice que falta `ensurepip`

*(mensaje de referencia, puede variar; es el de Ubuntu y Debian)*

```text
The virtual environment was not created successfully because ensurepip is not
available.  On Debian/Ubuntu systems, you need to install the python3-venv
package using the following command.

    apt install python3.12-venv
```

**Por qué pasa.** Debian y Ubuntu separan el módulo `venv` en un paquete aparte, y no viene instalado.

**Cómo lo resolvés.** Dos caminos:

```bash
sudo apt install python3-venv
python3 -m venv .venv
```

O directamente con `uv`, que no necesita ese paquete:

```bash
uv venv
```

**Cómo verificás que quedó.** `ls .venv/bin` muestra `python` y `activate`.

**Si no se resuelve, traé a la consulta:** la salida de `cat /etc/os-release` y `python3 --version`.

**Ver también:** Módulo 1, sección 5.1.

---

## 5. Git local

### D-22 · Me pasa: Git me pregunta quién soy (`Author identity unknown`)

```text
Author identity unknown

*** Please tell me who you are.

Run

  git config --global user.email "you@example.com"
  git config --global user.name "Your Name"

to set your account's default identity.
Omit --global to set the identity only in this repository.

fatal: unable to auto-detect email address (got 'ana@mi-pc.(none)')
```

(La parte entre paréntesis cambia: es tu usuario y tu máquina.)

**Por qué pasa.** Cada commit lleva nombre y mail del autor. Git no sabe quién sos porque es la primera vez en esa computadora, o porque la máquina del laboratorio se reinició y borró la configuración.

**Cómo lo resolvés.** Con tus datos (usá el mismo mail que en GitHub):

```bash
git config --global user.name "Ana Pérez"
git config --global user.email "ana@ejemplo.com"
git commit -m "Mensaje del commit"
```

**Cómo verificás que quedó.** `git config --global --list` muestra `user.name` y `user.email`, y el commit se hace.

**Si no se resuelve, traé a la consulta:** la salida de `git config --list --show-origin`.

**Ver también:** Módulo 1, sección 3.4 (Configurar Git la primera vez).

### D-23 · Me pasa: `git init` me tira un montón de `hint:` sobre `master`

```text
hint: Using 'master' as the name for the initial branch. This default branch name
hint: will change to "main" in Git 3.0. To configure the initial branch name
hint: to use in all of your new repositories, which will suppress this warning,
hint: call:
hint:
hint: 	git config --global init.defaultBranch <name>
```

**Por qué pasa.** No es un error: es un aviso. Git todavía llama `master` a la primera rama, y GitHub y este material usan `main`.

**Cómo lo resolvés.** Configurá `main` para siempre y renombrá la rama del repo que acabás de crear:

```bash
git config --global init.defaultBranch main
git branch -m main
```

**Cómo verificás que quedó.** `git status` dice `On branch main`.

**Si no se resuelve, traé a la consulta:** la salida de `git branch -a` y `git config --global --list`.

**Ver también:** Módulo 1, sección 5.4 (Git desde el día uno).

### D-24 · Me pasa: `fatal: not a git repository`

```text
fatal: not a git repository (or any of the parent directories): .git
```

**Por qué pasa.** Estás en una carpeta que no es un repositorio, ni está adentro de uno. Casi siempre es que no hiciste `cd` al proyecto, o que te olvidaste del `git init`.

**Cómo lo resolvés.**

```bash
pwd
cd tp-notas
git status
```

Si el proyecto todavía no es un repositorio y querés que lo sea, estando **adentro** de la carpeta del proyecto:

```bash
git init
```

> **Ojo:** no hagas `git init` en tu carpeta personal (`~`) ni en `Documentos`.
>
> - Git va a querer seguir todo tu disco.
> - Si ya lo hiciste, `git rev-parse --show-toplevel` te dice dónde quedó el repo.
> - Traelo a la consulta antes de borrar nada.

**Cómo verificás que quedó.** `git status` muestra `On branch main` en vez del error.

**Si no se resuelve, traé a la consulta:** la salida de `pwd` y `ls -a`.

**Ver también:** Módulo 3, sección 6 (Resumen de errores y cómo salir).

### D-25 · Me pasa: `pathspec ... did not match any files`

```text
fatal: pathspec 'noexiste.py' did not match any files
```

**Por qué pasa.** Le pediste a Git que agregue un archivo que no existe con ese nombre en esa carpeta. Error de tipeo, mayúscula distinta o carpeta equivocada.

**Cómo lo resolvés.**

```bash
git status
ls
git add notas.py
```

Usá `Tab` para completar el nombre: si no completa, el archivo no está ahí.

**Cómo verificás que quedó.** `git status` muestra el archivo en verde, en `Changes to be committed`.

**Si no se resuelve, traé a la consulta:** la salida de `git status` y `ls`.

**Ver también:** Módulo 1, sección 5.4.

### D-26 · Me pasa: hago commit y dice `nothing added to commit`

```text
On branch main
Your branch is up to date with 'origin/main'.

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	nuevo.py

nothing added to commit but untracked files present (use "git add" to track)
```

**Por qué pasa.** Te salteaste el `git add`. Un commit guarda lo que está en el *staging*, y ahí no había nada. Ojo que `git commit -am` tampoco sirve para archivos nuevos: solo agrega los que Git ya conocía.

**Cómo lo resolvés.**

```bash
git add nuevo.py
git commit -m "Agrega nuevo.py"
```

**Cómo verificás que quedó.** `git log --oneline -1` muestra tu commit y `git status` dice `nothing to commit, working tree clean`.

**Si no se resuelve, traé a la consulta:** la salida de `git status` antes y después del `add`.

**Ver también:** Módulo 1, sección 4.5 (Git en tres áreas).

### D-27 · Me pasa: no puedo cambiar de rama porque "se pisarían" mis cambios

```text
error: Your local changes to the following files would be overwritten by checkout:
	a
Please commit your changes or stash them before you switch branches.
Aborting
```

**Por qué pasa.** Tenés cambios sin commitear en un archivo que también es distinto en la otra rama. Si Git cambiara de rama, perderías tus cambios, así que se niega. Es Git cuidándote.

**Cómo lo resolvés.** Elegí una:

```bash
# Opción 1: guardar los cambios en un commit
git add a
git commit -m "Avance a medias"
git switch mejora
```

```bash
# Opción 2: guardarlos en el cajón y recuperarlos después
git stash push -m "a medias"
git switch mejora
git switch main
git stash pop
```

**Cómo verificás que quedó.** `git status` muestra la rama nueva y `git stash list` muestra lo que guardaste (si usaste la opción 2).

**Si no se resuelve, traé a la consulta:** la salida de `git status` y `git stash list`.

**Ver también:** Módulo 2, secciones 5.8 (ramas) y 5.10 (`git stash`).

### D-28 · Me pasa: `a branch named ... already exists`

```text
fatal: a branch named 'mejora' already exists
```

**Por qué pasa.** `git switch -c` crea una rama nueva, y esa ya existía.

**Cómo lo resolvés.** Si querés ir a esa rama, sin `-c`:

```bash
git switch mejora
```

Si querés otra rama distinta, elegí otro nombre. Para ver las que hay: `git branch`.

**Cómo verificás que quedó.** `git branch` marca con `*` la rama en la que estás.

**Si no se resuelve, traé a la consulta:** la salida de `git branch -a`.

**Ver también:** Módulo 2, sección 5.8.

### D-29 · Me pasa: `invalid reference` al cambiar de rama

```text
fatal: invalid reference: nada
```

**Por qué pasa.** La rama a la que querés ir no existe (todavía), o está escrita distinto.

**Cómo lo resolvés.**

```bash
git branch -a
git switch -c nada
```

Usá la segunda línea solo si querés *crear* la rama. Si la rama existe en GitHub pero no en tu compu, primero traela con `git fetch` y después `git switch nada`.

**Cómo verificás que quedó.** `git status` dice `On branch nada`.

**Si no se resuelve, traé a la consulta:** la salida de `git branch -a` y `git remote -v`.

**Ver también:** Módulo 2, sección 5.8 y Módulo 3, sección 5.6.

### D-30 · Me pasa: dice `HEAD detached` y "desaparecieron" mis commits

```text
HEAD is now at 57b9fa2 uno
HEAD detached at 57b9fa2
nothing to commit, working tree clean
```

**Por qué pasa.** Te moviste a un commit viejo en vez de a una rama. Estás mirando una foto del pasado, sin rama que avance. Tus commits no se borraron: siguen en su rama.

**Cómo lo resolvés.**

1. Si no hiciste commits nuevos estando así, volvé a tu rama:

```bash
git switch main
```

2. Si hiciste commits, creá una rama ahí mismo **antes** de salir, y después fusionala:

```bash
git switch -c rescate
git switch main
git merge rescate
```

3. Si ya saliste y perdiste el rastro, `git reflog` muestra los últimos lugares donde estuviste; buscá el hash y hacé `git switch -c rescate <hash>`.

**Cómo verificás que quedó.** `git status` dice `On branch main` y `git log --oneline` muestra tus commits.

**Si no se resuelve, traé a la consulta:** la salida de `git status` y `git reflog -10`.

**Ver también:** Módulo 2, sección 4.3 (HEAD: el "usted está aquí").

### D-31 · Me pasa: agregué `.env` al `.gitignore` y Git lo sigue mostrando

```text
 M .env
?? .gitignore
```

**Por qué pasa.** El `.gitignore` solo ignora archivos **nuevos**. Si `.env` (o `.venv`, o `__pycache__`) ya estaba en un commit, Git lo sigue siguiendo.

**Cómo lo resolvés.** Sacalo del seguimiento sin borrarlo de tu disco:

```bash
git rm --cached .env
git add .gitignore
git commit -m "Deja de versionar .env"
```

Para una carpeta, agregá `-r`: `git rm -r --cached .venv`.

> **Ojo:** si `.env` tenía una clave real y ya hiciste `push`, la clave está publicada aunque la saques ahora.
>
> - Lo primero es revocarla y generar una nueva en el sitio que la emitió.
> - Después, este arreglo.

**Cómo verificás que quedó.** `git check-ignore -v .env` muestra la regla del `.gitignore`, y `git status` ya no lista `.env`.

**Si no se resuelve, traé a la consulta:** la salida de `git status`, tu `.gitignore` y `git ls-files | head`.

**Ver también:** Módulo 1, sección 5.3 y Módulo 3, sección 5.10 (No subas secretos).

### D-32 · Me pasa: `git stash pop` dio conflicto

```text
Auto-merging s.py
CONFLICT (content): Merge conflict in s.py
[...]
The stash entry is kept in case you need it again.
```

**Por qué pasa.** Mientras tus cambios estaban guardados en el stash, el mismo archivo cambió en la rama. Git no sabe qué versión querés. La buena noticia: el mensaje te dice que el stash **no se borró**.

**Cómo lo resolvés.** Igual que un conflicto de merge (ver D-41): abrí el archivo, elegí qué queda, borrá las marcas y después:

```bash
git add s.py
git stash drop
```

El `drop` es solo si ya recuperaste todo; si dudás, dejalo en la lista.

**Cómo verificás que quedó.** `git status` no muestra `Unmerged paths` y el archivo no tiene `<<<<<<<`.

**Si no se resuelve, traé a la consulta:** la salida de `git status`, `git stash list` y el archivo con las marcas.

**Ver también:** Módulo 2, sección 5.10 (`git stash`).

### D-33 · Me pasa: `HEAD~5` es `ambiguous argument`

```text
fatal: ambiguous argument 'HEAD~5': unknown revision or path not in the working tree.
Use '--' to separate paths from revisions, like this:
'git <command> [<revision>...] -- [<file>...]'
```

**Por qué pasa.** Pediste ir 5 commits para atrás y la historia no tiene tantos. Git no encuentra ese commit, y piensa que quizás era un nombre de archivo.

**Cómo lo resolvés.** Mirá cuántos commits hay y usá el hash del que querés:

```bash
git log --oneline
git show 57b9fa2
```

> **Ojo:** antes de cualquier `git reset`, corré `git status` y `git log --oneline -5`.
>
> - Si dudás, usá `git revert`, que no reescribe la historia.

**Cómo verificás que quedó.** `git show <hash>` muestra el commit que buscabas.

**Si no se resuelve, traé a la consulta:** el comando exacto, qué querías deshacer y la salida de `git log --oneline -10`.

**Ver también:** Módulo 2, sección 4.6 (Tres formas de "volver atrás").

### D-34 · Me pasa: `git: '...' is not a git command`

```text
git: 'comit' is not a git command. See 'git --help'.

The most similar command is
	commit
```

**Por qué pasa.** Error de tipeo. Git, muy amable, te sugiere el más parecido.

**Cómo lo resolvés.** Corregí el comando. La flecha arriba trae el anterior para editarlo sin escribir todo de nuevo:

```bash
git commit -m "Corrige promedio"
```

Si la sugerencia no tiene sentido (por ejemplo, para `git undo` te sugiere `bundle`), es que ese comando no existe: mirá D-66.

**Cómo verificás que quedó.** El comando corre sin ese mensaje.

**Si no se resuelve, traé a la consulta:** el comando que querías correr y de dónde lo sacaste.

**Ver también:** Módulo 2, sección 9 (Referencia rápida de comandos).

---

## 6. Git remoto y GitHub

### D-35 · Me pasa: `Authentication failed` y mi contraseña "es la correcta"

```text
remote: Invalid username or token. Password authentication is not supported for Git operations.
fatal: Authentication failed for 'https://github.com/octocat/Hello-World.git/'
```

**Por qué pasa.** GitHub no acepta la contraseña de tu cuenta para `push` ni `clone` por HTTPS desde 2021. Necesita un token o una sesión iniciada con `gh`. Tu contraseña es correcta, pero es la llave equivocada para esa puerta.

**Cómo lo resolvés.**

```bash
gh auth login
gh auth setup-git
git push
```

Elegí `GitHub.com`, `HTTPS` y "Login with a web browser". En Windows, si quedó guardada una credencial vieja: Administrador de credenciales, Credenciales de Windows, borrá la de `git:https://github.com` y probá de nuevo.

**Cómo verificás que quedó.** `gh auth status` dice `Logged in to github.com` y el `push` funciona.

**Si no se resuelve, traé a la consulta:** la salida de `gh auth status`, `git remote -v` y `git config --show-origin --get-all credential.helper`. **Nunca** traigas ni pegues tu token.

**Ver también:** Módulo 3, sección 5.2 (Autenticarte).

### D-36 · Me pasa: `Permission denied (publickey)` con SSH

```text
git@github.com: Permission denied (publickey).
```

**Por qué pasa.** Usás la URL SSH (`git@github.com:...`) y GitHub no reconoce ninguna llave tuya. O no creaste la llave, o no subiste la parte pública a GitHub, o el agente no la tiene cargada.

**Cómo lo resolvés.**

```bash
ls ~/.ssh
ssh-add -l
ssh -T git@github.com
```

1. Si no hay `id_ed25519.pub`, creá la llave y subí **la `.pub`** a GitHub (Settings, SSH and GPG keys), siguiendo el Módulo 3.
2. Si `ssh-add -l` no la lista, cargala con `ssh-add ~/.ssh/id_ed25519`.
3. Si preferís evitar SSH, pasá el remoto a HTTPS y usá `gh auth login` (D-35):

```bash
git remote set-url origin https://github.com/tu-usuario/tp-notas.git
```

**Cómo verificás que quedó.** `ssh -T git@github.com` responde `Hi tu-usuario! You've successfully authenticated...`.

**Si no se resuelve, traé a la consulta:** la salida de `ssh -T git@github.com`, `ssh-add -l` y `git remote -v`. Nunca la llave privada (el archivo sin `.pub`).

**Ver también:** Módulo 3, sección 5.2 (opción SSH).

### D-37 · Me pasa: `Repository not found` o `Permission ... denied`

*(mensajes de referencia, pueden variar)*

```text
remote: Repository not found.
fatal: repository 'https://github.com/tu-usuario/tp-notas.git/' not found
```

```text
remote: Permission to otra-persona/tp-notas.git denied to tu-usuario.
fatal: unable to access 'https://github.com/otra-persona/tp-notas.git/': The requested URL returned error: 403
```

**Por qué pasa.** El primero: la URL está mal escrita, el repo es privado y tu cuenta no tiene acceso, o estás autenticado con otra cuenta. El segundo: el repo existe, pero es de otra persona y no sos colaborador.

**Cómo lo resolvés.**

```bash
git remote -v
gh auth status
```

1. Compará la URL con la que muestra GitHub en el botón verde "Code".
2. Si el repo es de un compañero, pedile que te agregue como colaborador (Settings, Collaborators), o hacé un *fork* y trabajá sobre tu copia.
3. Si la URL estaba mal: `git remote set-url origin <url-correcta>`.

**Cómo verificás que quedó.** `git fetch` termina sin error.

**Si no se resuelve, traé a la consulta:** la salida de `git remote -v` y `gh auth status`, y quién es el dueño del repo.

**Ver también:** Módulo 3, sección 5.3 y Módulo 4, sección 5.

### D-38 · Me pasa: el `push` es rechazado con `fetch first`

```text
To /tmp/bd/remoto.git
 ! [rejected]        main -> main (fetch first)
error: failed to push some refs to '/tmp/bd/remoto.git'
hint: Updates were rejected because the remote contains work that you do not
hint: have locally. This is usually caused by another repository pushing to
hint: the same ref. If you want to integrate the remote changes, use
hint: 'git pull' before pushing again.
```

(Con GitHub, en vez de la ruta aparece la URL del repo.)

**Por qué pasa.** Alguien (tu compañero, o vos desde otra compu, o GitHub al crear un README) subió commits que vos no tenés. Git no deja que tu push los pise.

**Cómo lo resolvés.** Traé lo nuevo, integralo y volvé a subir:

```bash
git pull --no-rebase
git push
```

Si el `pull` da conflicto, seguí con D-41. Si dice `divergent branches`, mirá D-40.

> **Ojo:** no uses `git push --force` para "destrabar".
>
> - Borra del remoto el trabajo de los demás.

**Cómo verificás que quedó.** `git status` dice `Your branch is up to date with 'origin/main'`.

**Si no se resuelve, traé a la consulta:** la salida de `git status`, `git log --oneline -5` y `git log --oneline -5 origin/main`.

**Ver también:** Módulo 3, sección 5.4 (`git push -u`).

### D-39 · Me pasa: el `push` es rechazado con `non-fast-forward`

```text
To /tmp/bd/remoto.git
 ! [rejected]        main -> main (non-fast-forward)
error: failed to push some refs to '/tmp/bd/remoto.git'
hint: Updates were rejected because the tip of your current branch is behind
hint: its remote counterpart. If you want to integrate the remote changes,
hint: use 'git pull' before pushing again.
```

**Por qué pasa.** Tu historia y la del remoto se separaron. Pasa típicamente después de un `git commit --amend` o un `git reset` sobre un commit que **ya habías subido**: para Git, reescribiste el pasado.

**Cómo lo resolvés.** En un trabajo compartido, integrá en vez de pisar:

```bash
git pull --no-rebase
git push
```

Si el `pull` muestra un conflicto entre tu versión corregida y la vieja, quedate con la corregida (D-41). Para la próxima: `--amend` y `reset` solo sobre commits que **no** subiste.

**Cómo verificás que quedó.** `git status` dice `up to date with 'origin/main'`.

**Si no se resuelve, traé a la consulta:** la salida de `git status`, `git log --oneline -5`, `git log --oneline -5 origin/main` y qué comando hiciste antes del push.

**Ver también:** Módulo 2, sección 5.7 (`git reset`: mover la rama).

### D-40 · Me pasa: `git pull` dice `divergent branches`

```text
hint: You have divergent branches and need to specify how to reconcile them.
hint: You can do so by running one of the following commands sometime before
hint: your next pull:
hint:
hint:   git config pull.rebase false  # merge
hint:   git config pull.rebase true   # rebase
hint:   git config pull.ff only       # fast-forward only
[...]
fatal: Need to specify how to reconcile divergent branches.
```

**Por qué pasa.** Vos y el remoto tienen commits distintos desde el último punto en común. Git puede juntarlos de varias maneras y quiere que elijas una. No se perdió nada.

**Cómo lo resolvés.** Elegí *merge*, que es lo que usamos en el material, y dejalo configurado:

```bash
git config --global pull.rebase false
git pull
```

**Cómo verificás que quedó.** El `pull` termina con un commit de merge (se abre el editor con un mensaje armado: guardá y salí) o con un conflicto para resolver (D-41).

**Si no se resuelve, traé a la consulta:** la salida de `git status` y `git log --oneline --graph --all -10`.

**Ver también:** Módulo 3, sección 5.6 (`git fetch` y `git pull`).

### D-41 · Me pasa: `CONFLICT (content): Merge conflict in ...`

```text
Auto-merging notas.py
CONFLICT (content): Merge conflict in notas.py
Automatic merge failed; fix conflicts and then commit the result.
```

**Por qué pasa.** Vos y otra persona (o vos en otra rama) cambiaron **las mismas líneas** del mismo archivo. Git no adivina cuál querés: te hace una pregunta. No rompiste nada.

**Cómo lo resolvés.**

1. Mirá qué archivos están en conflicto (`both modified`):

```bash
git status
```

2. Abrí el archivo. Vas a ver tres marcas: `<<<<<<< HEAD` (lo tuyo), `=======` (separador) y `>>>>>>>` (lo otro). Dejá el código como tiene que quedar y **borrá las tres marcas**.
3. Verificá que no quedó ninguna marca, probá el programa y cerrá el merge:

```bash
grep -n "<<<<<<<\|>>>>>>>" notas.py
uv run notas.py
git add notas.py
git commit
```

Si te asustaste y querés volver a como estaba antes del merge:

```bash
git merge --abort
```

**Cómo verificás que quedó.** `git status` no muestra `Unmerged paths` y el programa corre.

**Si no se resuelve, traé a la consulta:** la salida de `git status` y el archivo con las marcas tal cual quedó. Si el conflicto es con un compañero, vengan los dos.

**Ver también:** Módulo 3, sección 5.9 (Conflictos de merge).

### D-42 · Me pasa: `Pulling is not possible because you have unmerged files`

```text
error: Pulling is not possible because you have unmerged files.
hint: Fix them up in the work tree, and then use 'git add/rm <file>'
hint: as appropriate to mark resolution and make a commit.
fatal: Exiting because of an unresolved conflict.
```

Con `git commit` el mensaje es casi igual: `Committing is not possible because you have unmerged files.`

**Por qué pasa.** Tenés un conflicto a medio resolver de antes. Hasta que no lo cierres, Git no hace otro `pull` ni un commit común.

**Cómo lo resolvés.** Terminá el conflicto como en D-41 (editar, borrar marcas, `git add`, `git commit`), o abandonalo:

```bash
git merge --abort
```

Si dice `There is no merge to abort (MERGE_HEAD missing).`, el conflicto viene de un `stash pop` (D-32) o de un `revert`: resolvé el archivo y hacé `git add`.

**Cómo verificás que quedó.** `git status` no muestra `Unmerged paths` y el `pull` funciona.

**Si no se resuelve, traé a la consulta:** la salida de `git status`.

**Ver también:** Módulo 3, sección 6 (Resumen de errores y cómo salir).

### D-43 · Me pasa: `refusing to merge unrelated histories`

```text
From /tmp/bd/remoto
 * branch            main       -> FETCH_HEAD
fatal: refusing to merge unrelated histories
```

**Por qué pasa.** Tu repo local y el remoto nacieron por separado: hiciste `git init` en tu compu y además creaste el repo en GitHub con un README. Son dos historias sin ningún commit en común, y Git no las junta sin que se lo pidas.

**Cómo lo resolvés.**

```bash
git pull --no-rebase origin main --allow-unrelated-histories
git push -u origin main
```

Si hay conflicto (suele ser en `README.md`), resolvelo como en D-41. Para la próxima: si el proyecto ya existe en tu compu, creá el repo en GitHub **vacío**, sin README ni `.gitignore`.

**Cómo verificás que quedó.** `git log --oneline --graph` muestra las dos historias unidas en un merge.

**Si no se resuelve, traé a la consulta:** la salida de `git log --oneline --graph --all -10`.

**Ver también:** Módulo 3, secciones 5.1 y 5.4.

### D-44 · Me pasa: `has no upstream branch` al hacer `git push`

```text
fatal: The current branch rama has no upstream branch.
To push the current branch and set the remote as upstream, use

    git push --set-upstream origin rama
```

**Por qué pasa.** La rama es nueva y solo existe en tu compu. Git no sabe a qué rama del remoto mandarla.

**Cómo lo resolvés.** La primera vez, con `-u` (es lo mismo que `--set-upstream`):

```bash
git push -u origin rama
```

Después alcanza con `git push`.

**Cómo verificás que quedó.** `git status` dice `Your branch is up to date with 'origin/rama'` y la rama aparece en GitHub.

**Si no se resuelve, traé a la consulta:** la salida de `git branch -vv` y `git remote -v`.

**Ver también:** Módulo 3, sección 5.4 (`git push -u`).

### D-45 · Me pasa: `There is no tracking information for the current branch`

```text
There is no tracking information for the current branch.
Please specify which branch you want to merge with.
See git-pull(1) for details.

    git pull <remote> <branch>

If you wish to set tracking information for this branch you can do so with:

    git branch --set-upstream-to=origin/<branch> rama
```

**Por qué pasa.** Es el mismo problema que D-44, visto desde el `pull`: tu rama no está conectada con ninguna del remoto.

**Cómo lo resolvés.** Si la rama todavía no está en GitHub, subila con `-u`. Si ya está, conectala:

```bash
git push -u origin rama
```

```bash
git branch --set-upstream-to=origin/rama rama
git pull
```

**Cómo verificás que quedó.** `git branch -vv` muestra `[origin/rama]` al lado de tu rama.

**Si no se resuelve, traé a la consulta:** la salida de `git branch -vv` y `git branch -r`.

**Ver también:** Módulo 3, secciones 5.4 y 5.6.

### D-46 · Me pasa: `remote origin already exists`

```text
error: remote origin already exists.
```

**Por qué pasa.** Ya habías conectado el repo con un remoto llamado `origin` (o lo clonaste, que lo conecta solo). No se pueden tener dos con el mismo nombre.

**Cómo lo resolvés.** Mirá adónde apunta y, si está mal, cambiale la URL:

```bash
git remote -v
git remote set-url origin https://github.com/tu-usuario/tp-notas.git
```

**Cómo verificás que quedó.** `git remote -v` muestra la URL correcta para `fetch` y `push`.

**Si no se resuelve, traé a la consulta:** la salida de `git remote -v` y la URL que querés usar.

**Ver también:** Módulo 3, sección 5.3 (`git remote`).

### D-47 · Me pasa: `git clone` dice que la carpeta ya existe

```text
fatal: destination path 'ana' already exists and is not an empty directory.
```

**Por qué pasa.** Ya tenés una carpeta con ese nombre donde estás parado, seguramente de un clone anterior.

**Cómo lo resolvés.** Si es el mismo repo, no hace falta clonar: entrá y actualizá.

```bash
cd ana
git pull
```

Si querés una copia nueva aparte, dale otro nombre:

```bash
git clone https://github.com/tu-usuario/ana.git ana-copia
```

**Cómo verificás que quedó.** `git log --oneline -3` muestra los últimos commits del remoto.

**Si no se resuelve, traé a la consulta:** la salida de `ls` y de `git -C ana remote -v`.

**Ver también:** Módulo 3, sección 5.5 (`git clone`).

---

## 7. Reproducir proyectos ajenos

### D-48 · Me pasa: el proyecto pide otra versión de Python (`requires-python`)

```text
error: The Python request from `.python-version` resolved to Python 3.12.16, which is incompatible with the project's Python requirement: `>=3.15` (from `project.requires-python`)
Use `uv python pin` to update the `.python-version` file to a compatible version
```

**Por qué pasa.** El proyecto dice en `pyproject.toml` qué versiones de Python acepta (`requires-python`), y el archivo `.python-version` pide una que no entra en ese rango. Las dos "recetas" se contradicen.

**Cómo lo resolvés.**

```bash
cat .python-version
grep requires-python pyproject.toml
uv python pin 3.12
uv sync
```

Fijá en `.python-version` una versión que cumpla `requires-python`. Si el proyecto es de un compañero, avisale: el error está en su receta.

**Cómo verificás que quedó.** `uv run python --version` muestra una versión dentro del rango y `uv sync` termina sin error.

**Si no se resuelve, traé a la consulta:** el contenido de `.python-version` y la sección `[project]` del `pyproject.toml`.

**Ver también:** Módulo 4, sección 5 (paso de diagnóstico de versión).

### D-49 · Me pasa: `No interpreter found for Python ...`

```text
error: No interpreter found for Python 3.99 in managed installations or search path

hint: uv embeds available Python downloads and may require an update to install new versions. Consider retrying on a newer version of uv.
```

**Por qué pasa.** El proyecto pide una versión de Python que `uv` no tiene ni sabe descargar. O la versión no existe (un error de tipeo en `.python-version`), o tu `uv` es viejo y no conoce las versiones nuevas.

**Cómo lo resolvés.**

```bash
cat .python-version
uv python list
uv self update
uv sync
```

Si la versión era un error, corregila con `uv python pin 3.12`. Si instalaste `uv` con otro gestor (pip, brew, winget), actualizalo con ese mismo.

**Cómo verificás que quedó.** `uv python list` muestra la versión pedida como instalada o disponible.

**Si no se resuelve, traé a la consulta:** la salida de `uv --version`, `cat .python-version` y `uv python list`.

**Ver también:** Módulo 4, sección 5.

### D-50 · Me pasa: `SyntaxError` en código que "anda en la compu del autor"

```text
  File "/tmp/bd/mt.py", line 1
    match 1:
          ^
SyntaxError: invalid syntax
```

**Por qué pasa.** El código usa algo de una versión de Python más nueva que la tuya (acá, `match`, que existe desde 3.10). Para tu Python viejo, esa línea no es Python válido.

**Cómo lo resolvés.** Corré con la versión que usó el autor:

```bash
uv run python --version
uv python install 3.12
uv run --python 3.12 main.py
```

Si el proyecto no declara versión, sugerile al autor agregar `requires-python` y `.python-version` (`uv python pin 3.12`).

**Cómo verificás que quedó.** El programa corre con `uv run`.

**Si no se resuelve, traé a la consulta:** la salida de `uv run python --version` y el error completo.

**Ver también:** Módulo 4, sección 4.4 (Diagnóstico: leer el error, formular hipótesis).

### D-51 · Me pasa: `FileNotFoundError` con un archivo que sí está

```text
Traceback (most recent call last):
  File "/tmp/bd/tp/main.py", line 1, in <module>
    with open("datos/libros.csv") as f:
         ~~~~^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: 'datos/libros.csv'
```

**Por qué pasa.** La ruta `datos/libros.csv` es relativa a *donde estás parado* cuando corrés el programa, no a donde está `main.py`. Si lo corrés desde otra carpeta, la ruta apunta a otro lado. También pasa con rutas absolutas del autor (`C:\Users\Juan\...`) que en tu compu no existen.

**Cómo lo resolvés.**

1. Lo rápido: corré desde la carpeta del proyecto.

```bash
cd tp
uv run main.py
```

2. Lo prolijo: que el programa arme la ruta a partir de su propio archivo.

```python
from pathlib import Path

DATOS = Path(__file__).parent / "datos" / "libros.csv"
with open(DATOS) as f:
    print(f.read())
```

**Cómo verificás que quedó.** El programa corre desde cualquier carpeta (probá `uv run tp/main.py` desde afuera).

**Si no se resuelve, traé a la consulta:** la salida de `pwd`, `ls datos` y la línea del `open`.

**Ver también:** Módulo 4, sección 5 (Rutas absolutas).

### D-52 · Me pasa: `KeyError` con una variable de entorno (`API_KEY`)

```text
Traceback (most recent call last):
  File "/tmp/bd/k.py", line 2, in <module>
    clave = os.environ["API_KEY"]
            ~~~~~~~~~~^^^^^^^^^^^
  File "<frozen os>", line 709, in __getitem__
KeyError: 'API_KEY'
```

**Por qué pasa.** El programa espera una configuración (una clave, una URL) que el autor tiene en su `.env` y que, bien hecho, **no** subió al repo. Vos no la tenés.

**Cómo lo resolvés.**

1. Buscá un `.env.example` o la sección del README que explica qué variables hacen falta.
2. Creá tu propio `.env` con tus valores (nunca los del autor):

```bash
cp .env.example .env
```

3. Confirmá que `.env` está en el `.gitignore` antes de cualquier commit:

```bash
git check-ignore -v .env
```

**Cómo verificás que quedó.** El programa arranca y `git status` no lista `.env`.

**Si no se resuelve, traé a la consulta:** el nombre de la variable que falta y cómo la lee el programa. No traigas el valor de la clave.

**Ver también:** Módulo 3, sección 5.10 (No subas secretos).

### D-53 · Me pasa: `uv sync --locked` dice que el lockfile necesita actualizarse

```text
error: The lockfile at `uv.lock` needs to be updated, but `--locked` was provided.

hint: To update the lockfile, run `uv lock`.
```

**Por qué pasa.** Alguien cambió las dependencias en `pyproject.toml` pero no actualizó `uv.lock`. La receta y la lista exacta de ingredientes ya no coinciden.

**Cómo lo resolvés.**

```bash
uv lock
uv sync
git diff uv.lock
git add pyproject.toml uv.lock
git commit -m "Actualiza uv.lock"
```

Si el proyecto es ajeno, avisale al autor o mandá el arreglo como pull request.

**Cómo verificás que quedó.** `uv sync --locked` termina sin error.

**Si no se resuelve, traé a la consulta:** la salida de `git diff pyproject.toml` y `uv lock`.

**Ver también:** Módulo 4, sección 6 y Módulo 1, sección 4.3.

### D-54 · Me pasa: una librería "no se instala" y sale un error larguísimo

```text
   Building numpy==1.21.0
error: Failed to add dependencies
  cause: Failed to build `numpy==1.21.0`
  cause: The build backend returned an error
  [...]
         ModuleNotFoundError: No module named 'distutils'

hint: `distutils` was removed from the standard library in Python 3.12. Consider adding a constraint (like `numpy >1.21.0`) to avoid building a version of `numpy` that depends on `distutils`.
```

**Por qué pasa.** El proyecto fija una versión vieja de la librería que no tiene versión lista para tu Python, así que `uv` intenta compilarla y falla. Es el error de versión disfrazado de otro.

**Cómo lo resolvés.** Leé el `hint:` del final, que suele decir exactamente qué pasa. Después, una de dos:

```bash
uv python pin 3.9
uv sync
```

(usar un Python tan viejo como el del proyecto) o, mejor, actualizar la librería a una versión que soporte tu Python:

```bash
uv add "numpy>=2"
uv run main.py
```

**Cómo verificás que quedó.** `uv sync` termina y el programa corre.

**Si no se resuelve, traé a la consulta:** el error completo en un archivo (`uv sync > error.txt 2>&1`) y la salida de `uv run python --version`.

**Ver también:** Módulo 4, sección 5 (versión de Python) y sección 6.

### D-55 · Me pasa: el proyecto solo tiene `requirements.txt`

```text
error: No `pyproject.toml` found in current directory or any parent directory
```

(Al hacer `uv sync` en un proyecto que solo trae `requirements.txt`.)

**Por qué pasa.** `uv sync` lee `pyproject.toml`. Los proyectos clásicos declaran sus dependencias en `requirements.txt`, que se instala de otra forma.

**Cómo lo resolvés.**

```bash
uv venv
uv pip install -r requirements.txt
uv run main.py
```

Si dice `error: File not found: requirements.txt`, el archivo tiene otro nombre (`requerimientos.txt`, `requirements-dev.txt`): mirá con `ls`.

**Cómo verificás que quedó.** `uv pip list` muestra los paquetes del `requirements.txt` y el programa corre.

**Si no se resuelve, traé a la consulta:** la salida de `ls -a` y el contenido de `requirements.txt`.

**Ver también:** Módulo 4, sección 4.3 (Árbol de decisión: ¿cómo lo instalo?).

### D-56 · Me pasa: Python marca `SyntaxError` en una línea con `>>>>>>>`

```text
  File "/tmp/bd/ana/notas.py", line 6
    >>>>>>> 89599d483231140d5352758c92a636a31a9c23d1
                ^
SyntaxError: invalid decimal literal
```

**Por qué pasa.** Quedaron marcas de un conflicto de merge en el archivo (y quizás ya las commiteaste). Para Python, `<<<<<<<` y `>>>>>>>` no significan nada.

**Cómo lo resolvés.**

```bash
grep -n "<<<<<<<\|=======\|>>>>>>>" notas.py
```

Abrí el archivo, decidí qué código queda, borrá las tres marcas, y:

```bash
uv run notas.py
git add notas.py
git commit -m "Termina de resolver el conflicto en notas.py"
```

**Cómo verificás que quedó.** El `grep` no encuentra nada y el programa corre.

**Si no se resuelve, traé a la consulta:** el archivo tal como está y la salida de `git log --oneline -5`.

**Ver también:** Módulo 3, sección 5.9 (Conflictos de merge).

---

## 8. Vim y editores

### D-57 · Me pasa: hice `git commit` y quedé atrapado en una pantalla rara

No hay mensaje de error: ves un texto con líneas que empiezan con `#` y abajo el nombre `COMMIT_EDITMSG`.

```vim normal
# Please enter the commit message for your changes. Lines starting
# with '#' will be ignored, and an empty message aborts the commit.
```

**Por qué pasa.** Hiciste `git commit` sin `-m` y Git abrió su editor por defecto, que suele ser Vim. Vim tiene modos: arranca en **Normal**, no en **Insertar**. Bienvenido al club más grande de la informática.

**Cómo lo resolvés.**

1. Apretá <kbd>i</kbd> (entrás en **Insertar**) y escribí el mensaje en la primera línea.
2. Apretá `Esc`.
3. Escribí `:wq` y `Enter` (guardar y salir).

Para no volver a pasar por esto:

```bash
git commit -m "Mensaje del commit"
git config --global core.editor "nano"
```

(o `"code --wait"` si usás VS Code).

**Cómo verificás que quedó.** Volvés a la terminal y `git log --oneline -1` muestra tu mensaje.

**Si no se resuelve, traé a la consulta:** una foto de la pantalla y la salida de `git config --global core.editor`.

**Ver también:** Módulo 1, sección 5.5 (Cuando Git abre Vim) y Terminal y Vim de supervivencia, sección 2.

### D-58 · Me pasa: Vim dice `E37: No write since last change`

*(mensaje de referencia de Vim; Neovim muestra `E37: No write since last change` sin el paréntesis)*

```text
E37: No write since last change (add ! to override)
```

**Por qué pasa.** Quisiste salir con `:q`, pero hay cambios sin guardar. Vim no te deja perderlos sin avisar.

**Cómo lo resolvés.** Elegí:

- `:wq` y `Enter`: guardar y salir.
- `:q!` y `Enter`: salir **sin** guardar.

**Cómo verificás que quedó.** Volvés a la terminal.

**Si no se resuelve, traé a la consulta:** una foto de la pantalla con la última línea visible.

**Ver también:** Terminal y Vim de supervivencia, sección 2.4 (Cómo salir de Vim).

### D-59 · Me pasa: aprieto `Ctrl+C` y Vim no se cierra

*(mensaje de referencia, puede variar)*

```text
Type  :qa!  and press <Enter> to abandon all changes and exit Vim
```

**Por qué pasa.** En Vim, `Ctrl+C` no cierra: cancela lo que estabas haciendo y te recuerda cómo salir. Y `Ctrl+Z` tampoco: lo manda a segundo plano y vas a ver `Suspended` (con `fg` volvés).

**Cómo lo resolvés.** Hacé lo que dice el mensaje: `Esc`, `:qa!`, `Enter`. Si apretaste teclas al azar y la pantalla parece rota, `Esc` dos o tres veces y de nuevo `:qa!`. Si abajo dice `recording @q`, apretá <kbd>q</kbd> para cortar la grabación.

**Cómo verificás que quedó.** Volvés al prompt de la terminal.

**Si no se resuelve, traé a la consulta:** una foto de la pantalla.

**Ver también:** Terminal y Vim de supervivencia, sección 2.4.

### D-60 · Me pasa: `Aborting commit due to empty commit message`

```text
Aborting commit due to empty commit message.
```

**Por qué pasa.** Saliste del editor sin escribir un mensaje (o lo escribiste en una línea con `#`, que Git ignora). Git no hace commits sin mensaje y cancela. Tus cambios siguen en staging, no se perdió nada.

**Cómo lo resolvés.**

```bash
git status
git commit -m "Corrige el cálculo del promedio"
```

**Cómo verificás que quedó.** `git log --oneline -1` muestra el commit.

**Si no se resuelve, traé a la consulta:** la salida de `git status` y `git config --global core.editor`.

**Ver también:** Módulo 1, sección 5.5.

### D-61 · Me pasa: Vim avisa `E325: ATTENTION` al abrir un archivo

*(mensaje de referencia, puede variar)*

```text
E325: ATTENTION
Found a swap file by the name ".COMMIT_EDITMSG.swp"
[...]
Swap file ".COMMIT_EDITMSG.swp" already exists!
[O]pen Read-Only, (E)dit anyway, (R)ecover, (D)elete it, (Q)uit, (A)bort:
```

**Por qué pasa.** Vim guarda un archivo de respaldo (`.swp`) mientras editás. Si la vez anterior cerraste la terminal a la fuerza, ese respaldo quedó tirado y Vim cree que alguien más está editando.

**Cómo lo resolvés.** Si es un mensaje de commit (no tiene nada valioso), apretá <kbd>D</kbd> para borrar el respaldo y seguí. Si era un archivo tuyo con trabajo a medias, apretá <kbd>R</kbd> para recuperarlo, guardá con `:w` y después borrá el `.swp` a mano.

**Cómo verificás que quedó.** El archivo abre sin el aviso.

**Si no se resuelve, traé a la consulta:** una foto de la pantalla y la salida de `ls -a` en la carpeta del archivo.

**Ver también:** Terminal y Vim de supervivencia, sección 2.

### D-62 · Me pasa: configuré VS Code como editor y dice `code: command not found`

```text
bash: line 1: code: command not found
```

**Por qué pasa.** VS Code está instalado, pero el comando `code` no está en el `PATH` (es como D-01, pero con VS Code).

**Cómo lo resolvés.**

1. En macOS: abrí VS Code, paleta de comandos (`Cmd+Shift+P`) y elegí "Shell Command: Install 'code' command in PATH".
2. En Windows: reinstalá VS Code marcando "Add to PATH" y abrí una terminal nueva.
3. En Linux: si lo instalaste con un paquete oficial, ya está; si no, reinstalalo con el `.deb` o `.rpm` de la web.
4. Mientras tanto, usá `nano` como editor de Git:

```bash
git config --global core.editor "nano"
```

**Cómo verificás que quedó.** `code --version` muestra la versión y `git commit` abre VS Code.

**Si no se resuelve, traé a la consulta:** tu sistema y la salida de `git config --global core.editor`.

**Ver también:** Módulo 1, sección 5.5.

---

## 9. Uso de IA

Usar IA está bien. La regla es que vos sigas siendo quien entiende y decide. Estas entradas no tienen un mensaje de error de la terminal: el "error" es la situación.

### D-63 · Me pasa: la IA me dio un comando que no entiendo, ¿lo corro?

```text
(sin mensaje de error: la IA te sugiere algo como "corré git reset --hard origin/main")
```

**Por qué pasa.** La IA responde con seguridad aunque no conozca tu situación: no vio tu `git status`, no sabe qué tenés sin commitear y no va a perder tu trabajo, vos sí.

**Cómo lo resolvés.** Antes de correr cualquier comando que no entendés:

1. Preguntale a la IA qué hace **cada parte** del comando y qué se puede perder.
2. Buscalo en la referencia rápida del módulo correspondiente o en `git help <comando>`.
3. Si borra, reescribe o fuerza algo (`rm -rf`, `reset --hard`, `--force`, `sudo`, `chmod 777`), probalo primero en una copia:

```bash
cp -r tp-notas /tmp/prueba-tp
cd /tmp/prueba-tp
git status
```

4. Antes de correrlo en el proyecto real, mirá `git status` y `git log --oneline -5` para saber desde dónde partís.

**Cómo verificás que quedó.** Podés explicar con tus palabras qué hizo el comando, y `git status` muestra lo que esperabas.

**Si no se resuelve, traé a la consulta:** el comando, la pregunta que le hiciste a la IA y la salida de `git status`.

**Ver también:** Módulo 2, sección 4.6 (Tres formas de "volver atrás").

### D-64 · Me pasa: la IA me dice que haga `git push --force`

```text
 ! [rejected]        main -> main (fetch first)
```

(Le pegaste este error y la respuesta fue "usá `git push --force`".)

**Por qué pasa.** `--force` "arregla" el rechazo borrando del remoto lo que vos no tenés. Si eso era trabajo de tu compañero, lo borraste. La IA eligió el camino más corto, no el más seguro.

**Cómo lo resolvés.** Integrá en vez de pisar:

```bash
git pull --no-rebase
git push
```

Si ya forzaste y tu compañero perdió commits, que **no** haga nada en su compu: sus commits todavía están ahí, y desde su copia se pueden volver a subir. Vengan juntos a la consulta.

**Cómo verificás que quedó.** `git log --oneline origin/main` muestra los commits de los dos.

**Si no se resuelve, traé a la consulta:** la salida de `git log --oneline -10` en las dos computadoras.

**Ver también:** Módulo 3, sección 5.4 y D-38.

### D-65 · Me pasa: la IA me dice `sudo pip install` o `--break-system-packages`

```text
error: externally-managed-environment
```

(Le pegaste este error y la respuesta fue agregar `sudo` o `--break-system-packages`.)

**Por qué pasa.** Esos atajos instalan en el Python del sistema operativo, justo lo que el error quiere evitar. Funciona hoy y te rompe algo del sistema mañana.

**Cómo lo resolvés.** El camino correcto es un entorno (D-11):

```bash
uv add rich
uv run main.py
```

**Cómo verificás que quedó.** `uv run python -c "import rich"` no da error, y no usaste `sudo`.

**Si no se resuelve, traé a la consulta:** el comando que te sugirió la IA y el error original.

**Ver también:** Módulo 1, sección 4.1 y Módulo 4, sección 6.

### D-66 · Me pasa: el comando que me dio la IA no existe

```text
git: 'undo' is not a git command. See 'git --help'.

The most similar command is
	bundle
```

**Por qué pasa.** Las IA a veces inventan comandos u opciones que suenan razonables pero no existen. `git undo` no existe; tampoco existe `uv install`.

**Cómo lo resolvés.**

1. Verificá en la fuente: `git help -a` lista los comandos de Git; `uv help`, los de uv.
2. Volvé a preguntarle a la IA, pero con contexto (ver la plantilla de la sección 10): qué querías hacer, qué pasó y la salida de `git status`.
3. Para "deshacer" en Git hay tres caminos distintos (`restore`, `revert`, `reset`) según qué quieras deshacer: están en el Módulo 2.

**Cómo verificás que quedó.** El comando que usás aparece en `git help -a` (o en `uv help`) y hace lo que esperabas.

**Si no se resuelve, traé a la consulta:** qué querías lograr, el comando que te dio la IA y la salida de `git status`.

**Ver también:** Módulo 2, sección 4.6.

### D-67 · Me pasa: la IA me resolvió el problema y no sé explicar qué hizo

```text
(sin mensaje de error: anda, pero si te preguntan por qué, no sabés)
```

**Por qué pasa.** Pediste la solución en vez de una pista. Funciona, pero no aprendiste a resolverlo, y la próxima vez vas a depender de nuevo de la IA (y a lo mejor esa vez se equivoca).

**Cómo lo resolvés.**

1. Pedile que te explique paso a paso el *porqué*, no el *qué*.
2. Probá romperlo y arreglarlo vos en una copia en `/tmp`.
3. Para la próxima, preguntá así: "Estoy aprendiendo Git. Me aparece este error: [error]. Creo que pasa porque [tu hipótesis]. ¿Es correcta? No me des el comando, decime qué debería verificar."

**Cómo verificás que quedó.** Podés reproducir el problema y resolverlo sin mirar la respuesta de la IA.

**Si no se resuelve, traé a la consulta:** la conversación con la IA y qué parte no entendés.

**Ver también:** la sección 10 de este banco.

---

## 10. Cómo hacer una buena consulta

Si probaste lo del banco y no se resolvió, buenísimo: ahora tenés una duda de verdad, y eso es lo que más se aprovecha en la clase de consulta. Para que no se vaya media consulta en "a ver, ¿qué hiciste?", traé esto:

1. **El comando exacto** que corriste, copiado, no de memoria.
2. **El error completo**, copiado como texto (no una foto borrosa del monitor). Si es largo, guardalo con `comando > error.txt 2>&1`.
3. **Dónde estabas parado:** la salida de `pwd`.
4. **El estado de Git:** la salida de `git status` y de `git log --oneline -5`.
5. **Las versiones:** `git --version`, `uv --version` y `uv run python --version`.
6. **Tu sistema:** Windows, macOS o Linux, y qué terminal (PowerShell, Git Bash, bash, zsh). Si es una compu del laboratorio, decilo.
7. **Qué probaste:** las entradas del banco que intentaste y qué pasó con cada una.
8. **Tu hipótesis:** qué creés que pasa, aunque no estés seguro. Equivocarse acá está perfecto: es la mitad del razonamiento.

> **Ojo:** antes de pegar una salida, fijate que no tenga claves, tokens ni contraseñas (por ejemplo, el contenido de tu `.env`).
>
> - Si aparece uno, borralo del mensaje.
> - Si ya lo mandaste, revocalo.

Para juntar todo de una, corré esto en la carpeta del proyecto y pegá el resultado:

```bash
pwd
git --version
uv --version
uv run python --version
git status
git log --oneline -5
git remote -v
```

**Plantilla para el foro o el mail** (copiala y completala):

```text
Asunto: [Programación 3] Duda: <mensaje de error corto o síntoma>

Qué quería hacer:
<ej.: subir mi rama a GitHub para abrir un pull request>

Comando que corrí:
<copiado tal cual>

Error completo:
<copiado tal cual, desde la primera línea hasta la última>

Sistema y terminal:
<ej.: Windows 11, Git Bash / compu del laboratorio, Linux>

Versiones:
<salida de git --version, uv --version y uv run python --version>

Estado de Git:
<salida de git status y git log --oneline -5>

Qué probé:
<ej.: entradas D-38 y D-40 del banco de dudas; el pull dio conflicto en notas.py>

Qué creo que pasa:
<tu hipótesis, aunque no estés seguro>
```

> **Tip:** muchas veces, al completar la plantilla, la duda se resuelve sola.
>
> - No es magia: ordenar el problema es la mitad de resolverlo.
> - Si te pasa, mandala igual con un "ya lo resolví, era esto": le sirve al próximo.

---

## 11. Tus propias entradas

Si te encontrás con un error que no está en el banco, podés sumar una entrada. Copiá esta ficha, completala y mandala.

```text
### D-NN · Me pasa: <mensaje corto o síntoma>

**Mensaje de error.**

<pegá el mensaje completo, o "sin mensaje de error">

**Por qué pasa.** <...>

**Cómo lo resolvés.**

<comandos o pasos>

**Cómo verificás que quedó.** <...>

**Si no se resuelve, traé a la consulta:** <...>

**Ver también:** <...>
```

Antes de mandarla, leé `CONTRIBUTING.md` para ver el formato y cómo proponer el cambio.
