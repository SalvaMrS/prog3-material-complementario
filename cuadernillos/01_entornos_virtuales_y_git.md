---
title: "Módulo 1: En mi máquina anda"
subtitle: "Entornos virtuales (venv y uv) y Git desde el día uno"
---

# Módulo 1: "En mi máquina anda"

Entornos virtuales con `venv` y `uv`, y Git desde el día uno.

Módulo 1 del material complementario de Programación 3, TUIA (FCEIA, UNR). Es autosuficiente: lo trabajás por tu cuenta, a tu ritmo, y traés tus dudas a la clase de consulta.

## 1. Problema de arranque

Es domingo a la noche. Terminaste el TP de Programación 3, corre perfecto, lo mandás a tu compañera y a los diez minutos te llega este mensaje:

```
Traceback (most recent call last):
  File "main.py", line 1, in <module>
    import requests
ModuleNotFoundError: No module named 'requests'
```

Le contestás lo de siempre: **"Qué raro, en mi máquina anda."** Ella te contesta con un emoji que prefiero no describir.

¿Qué pasó? Tres cosas que no viajaron junto con tu código:

1. **Las librerías** que instalaste (`requests`, `rich`, etc.).
2. **Las versiones** de esas librerías (vos tenés la 2.32, ella la 2.20 o ninguna).
3. **La versión de Python** misma (vos 3.12, ella 3.9).

Y hay un cuarto problema, más silencioso: ayer cambiaste tres archivos, rompiste algo, y ahora no te acordás cuál era la versión que andaba. Eso lo resuelve **Git**.

Este módulo ataca los dos problemas juntos, porque son hermanos: **un proyecto reproducible es un proyecto cuyo código está versionado y cuyo entorno se puede reconstruir con un solo comando**.

![Captura real: el mismo síntoma con otra librería. Python no encuentra `pandas` porque nunca se instaló en este entorno.](../capturas/01_modulenotfound.png)

## 2. Qué vas a lograr

Al terminar este módulo vas a poder:

1. Explicar qué es un entorno virtual y crear uno con `python -m venv` y con `uv`.
2. Armar un proyecto con `uv init`, agregarle dependencias con `uv add` y correrlo con `uv run`.
3. Configurar Git por primera vez y versionar un proyecto con `git init`, `git status`, `git add` y `git commit`.
4. Escribir un `.gitignore` y justificar por qué `.venv` no se versiona y `uv.lock` sí.
5. Reproducir el proyecto de otra persona con `uv sync` y sobrevivir al editor Vim cuando Git lo abre sin avisar.

Si algo no te sale, buscá el mensaje de error en el *Banco de dudas* antes de la consulta.

## 3. Antes de empezar

Necesitás tres herramientas: **Python 3.12 o superior**, **Git** y **uv**. Para cada una hay un chequeo que te dice si ya la tenés.

### 3.1 Chequeo rápido

Abrí una terminal (en Windows: PowerShell) y probá:

```bash
python --version
git --version
uv --version
```

Salida esperada (los números pueden variar):

```
Python 3.12.3
git version 2.43.0
uv 0.9.0
```

Si alguno dice "comando no encontrado" o "no se reconoce como nombre de un cmdlet", seguí con la instalación de ese programa.

> **Tip de terminal:** en Linux y macOS, si `python` no existe pero `python3` sí, usá `python3`. En Windows el comando suele ser `python` (o `py`). En el resto del cuadernillo escribo `python`; adaptalo a tu sistema.

### 3.2 Instalar Git

**Windows.** Descargá **Git for Windows** desde <https://git-scm.com/download/win> y ejecutá el instalador. Las opciones por defecto sirven; si te pregunta por el editor, elegí uno que no sea Vim si no querés conocerlo todavía (más abajo vas a ver cómo cambiarlo igual). Alternativa por terminal:

```powershell
winget install --id Git.Git -e
```

Al terminar, **cerrá y volvé a abrir PowerShell** (las terminales ya abiertas no ven los programas recién instalados).

**Linux.** Con el gestor de tu distribución:

```bash
# Debian / Ubuntu / Mint
sudo apt update && sudo apt install git

# Fedora
sudo dnf install git

# Arch
sudo pacman -S git
```

**macOS.** La forma más corta es pedirle la versión a Git; si no está, el sistema ofrece instalar las herramientas de línea de comandos de Xcode:

```bash
git --version
```

O con Homebrew: `brew install git`.

### 3.3 Instalar uv

`uv` es un gestor de paquetes y proyectos de Python escrito en Rust, hecho por Astral. Es rápido (la analogía: `pip` es ir en colectivo; `uv` es ir en moto) y reemplaza a varias herramientas a la vez: `pip`, `venv`, e incluso instala versiones de Python.

**Linux y macOS:**

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

**Windows (PowerShell):**

```powershell
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

**Alternativas:** `brew install uv` (macOS/Linux) o `winget install --id=astral-sh.uv -e` (Windows).

Cerrá y reabrí la terminal y verificá:

```bash
uv --version
```

> **Ojo:** `uv : El término 'uv' no se reconoce como nombre de un cmdlet...` (PowerShell) o `uv: command not found` (bash/zsh) casi siempre significa que no reabriste la terminal, así que el `PATH` todavía no incluye a `uv`. Cerrá la ventana y abrí otra.

> **Tip:** en el laboratorio de la facultad quizá no tengas permisos de administrador. El instalador de `uv` instala en tu carpeta de usuario y no los necesita. Para Git, preguntale al ayudante.

### 3.4 Configurar Git la primera vez (una sola vez por computadora)

Git firma cada cambio con tu nombre y tu email. Se lo decís una vez:

```bash
git config --global user.name "Ana Pérez"
git config --global user.email "ana@ejemplo.com"
git config --global init.defaultBranch main
```

Qué hace cada línea:

| Comando | Para qué sirve |
|---|---|
| `user.name` | El nombre que aparece en cada commit. |
| `user.email` | El email que aparece en cada commit. Más adelante, para GitHub, conviene que coincida con el de tu cuenta. |
| `init.defaultBranch main` | Hace que los repositorios nuevos arranquen en la rama `main` (en vez de `master`). |

Para comprobar:

```bash
git config --global --list
```

```
user.name=Ana Pérez
user.email=ana@ejemplo.com
init.defaultBranch=main
```

> **Ojo:** si te olvidás de este paso, el primer `git commit` falla con:
> `Author identity unknown *** Please tell me who you are.`
> La solución son exactamente los dos `git config` de arriba.

> **Tip de terminal:** `--global` guarda la configuración en tu usuario (archivo `~/.gitconfig`, en Windows `C:\Users\vos\.gitconfig`) para todos los repos. Sin `--global`, vale solo para el repo actual. En una computadora compartida del laboratorio, considerá omitir `--global` y configurar solo dentro de tu proyecto, para no dejar tu identidad pegada a la máquina.

> **Ejercicio 1.1 · Completá el comando.** Tu compañera de TP te dicta: "quiero que Git use `nano` como editor en todos mis repos". Completá los huecos: `git config ____ core.____ "____"`. Ejecutalo y leé el valor con un segundo `git config`. Terminaste cuando ese segundo comando imprime `nano`. (Para volver atrás: `git config --global --unset core.editor`.)

## 4. Conceptos

### 4.1 ¿Qué es un entorno virtual?

Imaginate que Python es una cocina compartida entre todos los proyectos de tu computadora. Si cada proyecto instala sus ingredientes (librerías) en la misma alacena, tarde o temprano el proyecto A necesita sal fina y el B sal gruesa, y se pisan.

Un **entorno virtual** es **una cocina propia para cada proyecto**: una carpeta con su propio intérprete de Python y sus propias librerías, aislada del resto.

```mermaid
flowchart LR
    S[Python del sistema] -.no se toca.-> S
    A[proyecto-A] --> VA[.venv de A<br/>requests 2.32]
    B[proyecto-B] --> VB[.venv de B<br/>requests 2.20]
```

Un entorno virtual es, concretamente, una carpeta (por convención llamada `.venv`) que contiene:

```
.venv/
├── pyvenv.cfg          # dice qué Python se usó
├── bin/  (Scripts\ en Windows)   # python, pip, y los ejecutables instalados
└── lib/  (Lib\ en Windows)       # site-packages: las librerías instaladas
```

### 4.2 Dos caminos para lo mismo

| | `venv` + `pip` (clásico) | `uv` (moderno) |
|---|---|---|
| Crear entorno | `python -m venv .venv` | `uv venv` (o automático) |
| Activar | Siempre hace falta (según SO) | Opcional: `uv run` lo evita |
| Instalar | `pip install requests` | `uv add requests` |
| Dónde queda registrado | A mano: `pip freeze > requirements.txt` | Automático: `pyproject.toml` |
| Versiones exactas | Solo si congelás (`freeze`) | `uv.lock`, siempre |
| Reproducir | `pip install -r requirements.txt` | `uv sync` |
| Velocidad | Aceptable | Muy rápida |

La diferencia clave es **quién se acuerda de las dependencias**. Con `pip`, te tenés que acordar vos de actualizar `requirements.txt` (y la gente se olvida, de ahí el "en mi máquina anda"). Con `uv`, cada `uv add` actualiza solo el registro.

### 4.3 Los archivos de un proyecto con uv

```mermaid
flowchart TD
    P[pyproject.toml<br/>lo que PEDÍS: requests] --> L[uv.lock<br/>lo que SE INSTALÓ: requests 2.32.x + urllib3 + certifi...]
    L --> V[.venv/<br/>el entorno real]
```

- **`pyproject.toml`**: tu pedido. Dice el nombre del proyecto, la versión de Python y las dependencias que elegiste, con rangos ("requests, 2.32 o más").
- **`uv.lock`**: el ticket de compra. Fija la versión **exacta** de cada paquete, incluidos los que no pediste pero que tu paquete necesita (las dependencias de las dependencias). Lo escribe `uv`; no se edita a mano.
- **`.python-version`**: qué versión de Python usa el proyecto.
- **`.venv/`**: el entorno construido. Es un resultado, no una fuente.

Analogía: `pyproject.toml` es la receta ("harina, huevos"); `uv.lock` es el ticket del supermercado con marca y lote de cada cosa; `.venv` es el plato servido. Si tenés la receta y el ticket, cualquiera te cocina el mismo plato. El plato servido no lo mandás por correo.

### 4.4 ¿Qué se versiona y qué no?

| Archivo/carpeta | ¿Va a Git? | Por qué |
|---|---|---|
| Tu código (`*.py`) | Sí | Es tu trabajo. |
| `pyproject.toml` | Sí | Es la receta. |
| `uv.lock` | **Sí** | Garantiza las mismas versiones en todas las máquinas. |
| `.python-version` | Sí | Fija la versión de Python. |
| `.gitignore` | Sí | Para que todos ignoren lo mismo. |
| `.venv/` | **No** | Es enorme (cientos de MB posibles), depende de tu sistema operativo y de tu ruta, y se regenera en segundos con `uv sync`. |
| `__pycache__/` | **No** | Basura que Python genera sola al ejecutar; cambia en cada corrida. |
| Contraseñas, `.env` con claves | **No** | Una vez subidas, quedan en la historia para siempre. |

> **Ojo (concepto clave):** `.venv` tiene rutas absolutas de tu máquina adentro y binarios compilados para tu SO. Copiarlo a la computadora de otra persona suele no funcionar. Lo que viaja es la **receta**, no el plato.

> **Ejercicio 1.2 · ¿Va a Git o no?** Tu TP tiene estos archivos: `main.py`, `pyproject.toml`, `uv.lock`, `.venv/`, `__pycache__/`, `.env` (con una API key) y `datos_de_prueba.csv` (12 KB, el programa lo necesita para arrancar). En papel, elegí cuáles se versionan y cuáles se ignoran. Terminaste cuando tenés las dos listas y una frase de justificación por cada archivo que dejaste afuera.

### 4.5 Git en tres áreas

Git no guarda "archivos": guarda **fotos** (commits) de tu proyecto. Para sacar una foto, primero elegís qué sale en ella.

```mermaid
flowchart LR
    W[Directorio de trabajo<br/>tus archivos] -- git add --> I[Área de preparación<br/>staging]
    I -- git commit --> R[Repositorio<br/>historia de fotos]
```

Analogía: sacarse una foto grupal. El **directorio de trabajo** es la gente en la plaza. El **staging** es la gente que ya se acomodó frente a la cámara (`git add`). El **commit** es el clic (`git commit`). Si alguien no se acomodó, no sale en la foto.

Un archivo pasa por estos estados:

```mermaid
stateDiagram-v2
    [*] --> SinSeguimiento: archivo nuevo
    SinSeguimiento --> Preparado: git add
    Preparado --> Confirmado: git commit
    Confirmado --> Modificado: editás el archivo
    Modificado --> Preparado: git add
```

## 5. Paso a paso guiado

Todo el recorrido tiene dos partes: primero el camino clásico (`venv`, para que entiendas qué resuelve `uv`) y después el camino moderno.

### 5.1 Camino clásico: `python -m venv`

Creá una carpeta de práctica:

```bash
mkdir prueba-venv
cd prueba-venv
```

(En PowerShell esos mismos dos comandos funcionan igual.)

**Crear el entorno:**

```bash
python -m venv .venv
```

No imprime nada. Si ahora hacés `ls` (o `dir` en PowerShell) vas a ver la carpeta `.venv`. Significa: "usá el módulo `venv` de Python para crear un entorno en la carpeta `.venv`".

**Activarlo.** Acá cambia según el sistema:

| Sistema / terminal | Comando |
|---|---|
| Linux y macOS (bash, zsh) | `source .venv/bin/activate` |
| Windows, PowerShell | `.venv\Scripts\Activate.ps1` |
| Windows, cmd.exe | `.venv\Scripts\activate.bat` |
| Linux/macOS con fish | `source .venv/bin/activate.fish` |

Cuando funciona, el prompt cambia y aparece el nombre del entorno entre paréntesis:

```
(.venv) ana@laptop:~/prueba-venv$
```

Ese `(.venv)` es tu señal de "estoy dentro de la cocina del proyecto".

> **Ojo (Windows, PowerShell):** al activar puede aparecer
> `.venv\Scripts\Activate.ps1 cannot be loaded because running scripts is disabled on this system.`
> (en español: "la ejecución de scripts está deshabilitada en este sistema"). Windows bloquea por defecto los scripts de PowerShell. Se arregla una vez, solo para tu usuario:
>
> ```powershell
> Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
> ```
>
> Después volvé a activar. Si no tenés permiso para cambiarlo (laboratorio), usá `cmd.exe` con `activate.bat`, o directamente evitá activar usando `uv run` (sección 5.2).

**Instalar y probar:**

```bash
pip install requests
python -c "import requests; print(requests.__version__)"
```

```
2.32.3
```

Y verificá que `pip` instala *adentro* del entorno y no en el sistema:

```bash
pip --version
```

```
pip 24.0 from /home/ana/prueba-venv/.venv/lib/python3.12/site-packages/pip (python 3.12)
```

La ruta tiene que pasar por `.venv`. Si no, no estás activado.

**Congelar las dependencias** (el camino clásico para compartir):

```bash
pip freeze > requirements.txt
```

```
certifi==2024.8.30
charset-normalizer==3.4.0
idna==3.10
requests==2.32.3
urllib3==2.2.3
```

Notá que aparecen cinco paquetes, no uno: `requests` trajo a sus cuatro amigos. Quien reciba el proyecto hace `python -m venv .venv`, activa, y corre `pip install -r requirements.txt`.

**Salir del entorno:**

```bash
deactivate
```

Los problemas del camino clásico, para entender por qué existe `uv`:

- Si te olvidás de correr `pip freeze`, el archivo queda viejo.
- `requirements.txt` mezcla lo que pediste con lo que vino de yapa: no se sabe cuáles eran tus dependencias reales.
- Si te olvidás de activar el entorno, instalás en el Python del sistema (y después nada anda).
- No controla la versión de Python.

> **Tip de terminal:** `deactivate`, `source`, `ls`, `cd` y las flechas arriba/abajo (para repetir comandos) son tus mejores amigos. Con la tecla **Tab** la terminal autocompleta nombres de archivos: escribí `.venv\Sc` + Tab.

> **Ejercicio 1.3 · Predecí antes de ejecutar.** Dentro de una carpeta con un `.venv` recién creado con `python -m venv .venv`, corré `python -c "import sys; print(sys.prefix == sys.base_prefix)"`. Anotá qué esperás que imprima **antes** de activar y **después** de activar el entorno, y recién ahí ejecutalo. Terminaste cuando tus dos predicciones coinciden con lo que imprime (y si no, sabés explicar por qué).

### 5.2 Camino moderno: `uv`

Salí de la carpeta anterior y creá un proyecto nuevo:

```bash
cd ..
uv init --no-package saludador
cd saludador
ls -a
```

(En PowerShell, `ls -Force` o `dir -Force` muestra también archivos ocultos.)

```
.git  .gitignore  .python-version  README.md  main.py  pyproject.toml
```

> **Nota:** `uv init` ya hace algunas cosas por vos: crea `pyproject.toml`, `.python-version`, `main.py`, `README.md`, un `.gitignore` básico y, si Git está instalado, inicializa el repositorio. Usamos `--no-package` porque en versiones recientes de `uv` el `init` a secas arma un paquete con carpeta `src/` en lugar de un `main.py` simple (probado con uv 0.13.9). Si tu salida no tiene `.git`, no pasa nada: lo hacemos nosotros en la sección 5.4.

Mirá el `pyproject.toml`:

```bash
cat pyproject.toml
```

```toml
[project]
name = "saludador"
version = "0.1.0"
description = "Add your description here"
readme = "README.md"
requires-python = ">=3.12"
dependencies = []
```

`dependencies = []` está vacío: todavía no pediste nada.

**Agregar una dependencia con `uv add`:**

```bash
uv add rich
```

```
Using CPython 3.12.16
Creating virtual environment at: .venv
Resolved 5 packages in 6ms
Installed 4 packages in 29ms
 + markdown-it-py==4.3.0
 + mdurl==0.1.2
 + pygments==2.21.0
 + rich==15.0.0
```

En un solo comando `uv`: creó el `.venv` (si no existía), resolvió las versiones, instaló, actualizó `pyproject.toml` y escribió `uv.lock`. Comprobalo:

```bash
cat pyproject.toml
```

```toml
dependencies = [
    "rich>=15.0.0",
]
```

Y ahora hay un archivo nuevo, `uv.lock`. Abrilo para curiosear (no lo edites): vas a ver cada paquete con su versión exacta y sus hashes.

**Escribir el script.** Reemplazá el contenido de `main.py`:

```python
from rich.console import Console
from rich.table import Table


def main() -> None:
    consola = Console()
    tabla = Table(title="Mi entorno reproducible")
    tabla.add_column("Dato")
    tabla.add_column("Valor")
    tabla.add_row("Materia", "Programación 3")
    tabla.add_row("Herramienta", "uv")
    consola.print(tabla)


if __name__ == "__main__":
    main()
```

**Ejecutarlo con `uv run`:**

```bash
uv run main.py
```

```
  Mi entorno reproducible
┏━━━━━━━━━━━━━┳━━━━━━━━━━━━━━━━┓
┃ Dato        ┃ Valor          ┃
┡━━━━━━━━━━━━━╇━━━━━━━━━━━━━━━━┩
│ Materia     │ Programación 3 │
│ Herramienta │ uv             │
└─────────────┴────────────────┘
```

`uv run` ejecuta tu programa **dentro** del entorno del proyecto, sin que tengas que activar nada. Antes de correr, comprueba que el entorno esté al día con el `uv.lock` y, si no, lo arregla. Por eso en `uv` casi nunca hace falta `source .venv/bin/activate`.

> **Ojo:** `error: Failed to spawn: main.py ... No such file or directory` o `No pyproject.toml found` casi siempre significa que estás parado en una carpeta que no es la del proyecto. Mirá con `pwd` (en PowerShell también funciona `pwd`) dónde estás y hacé `cd saludador`.

**Si querés activar igual** (por ejemplo, para que tu editor o `python` a secas usen el entorno), es el mismo comando de la tabla de la sección 5.1:

| Sistema | Comando |
|---|---|
| Linux / macOS | `source .venv/bin/activate` |
| Windows PowerShell | `.venv\Scripts\Activate.ps1` |
| Windows cmd | `.venv\Scripts\activate.bat` |

> **Ejercicio 1.4 · Pediste una, llegaron cinco.** Creá un proyecto con `uv init --no-package contador`, entrá a la carpeta, agregá `requests` con `uv add` y contá cuántas entradas `name = ` tiene `uv.lock` (`grep -c '^name = ' uv.lock`). Después quitá la dependencia con `uv remove requests` y contá de nuevo. Terminaste cuando podés explicar de dónde sale cada número.

**Otros comandos de uso diario:**

```bash
uv add requests           # agregar otra dependencia
uv remove requests        # quitarla
uv sync                   # dejar el .venv exactamente como dice uv.lock
uv lock --upgrade-package rich   # subir solo rich a una versión más nueva
uv venv                   # crear solo un entorno, sin proyecto (el equivalente de python -m venv)
uv pip install requests   # interfaz compatible con pip, para casos sueltos
```

> **Tip:** `uv venv` + `uv pip install` sirve para probar cosas rápido o para proyectos viejos con `requirements.txt` (`uv pip install -r requirements.txt`). Para proyectos propios, preferí `uv init` / `uv add`: dejan registro solos.

![Captura real: `uv init` y `uv add rich` crean el proyecto, el entorno `.venv` e instalan la librería en menos de un segundo.](../capturas/01_uv_init_add.png)

### 5.3 Qué se versiona y el `.gitignore`

Un `.gitignore` es un archivo de texto con patrones de lo que Git debe **ignorar**. Analogía: la lista de "esto no entra en la foto".

`uv init` crea uno con lo básico. Mirá el tuyo:

```bash
cat .gitignore
```

```
# Python-generated files
__pycache__/
*.py[oc]
build/
dist/
wheels/
*.egg-info

# Virtual environments
.venv
```

Si no lo tuvieras (o si hicieras el camino con `venv`), creá uno a mano con este contenido mínimo:

```
.venv/
__pycache__/
*.pyc
.env
```

Cada línea es un patrón: `.venv/` ignora esa carpeta y todo lo que tiene adentro; `*.pyc` ignora cualquier archivo que termine en `.pyc`; `.env` ignora el archivo donde suelen ir claves secretas.

> **Ojo:** el `.gitignore` solo evita que se agreguen archivos **nuevos**. Si ya hiciste `git add` de `.venv` antes de ignorarlo, Git lo sigue siguiendo. Se arregla con `git rm -r --cached .venv` (saca la carpeta del seguimiento sin borrarla del disco) y un commit.

> **Ojo:** **no** pongas `uv.lock` en el `.gitignore`. Es el archivo que hace reproducible tu proyecto.

> **Ejercicio 1.5 · Encontrá el error.** Un compañero hizo `git init`, creó `main.py` y un `.env` con `API_KEY=abc123`, y recién después de `git add .` y `git commit` se acordó de que no tenía `.gitignore`. Reproducí la situación en una carpeta nueva y dejá el repositorio de modo que `.env` quede ignorado y fuera del seguimiento, sin borrar el archivo del disco. Terminaste cuando `git status` dice `working tree clean`, `ls -a` todavía muestra `.env` y `git ls-files` no lo lista.

### 5.4 Git desde el día uno: init, status, add, commit

Si `uv init` ya creó el repositorio, saltá al paso de `git status`. Si no, estando dentro de la carpeta `saludador`:

```bash
git init
```

```
Initialized empty Git repository in /home/ana/saludador/.git/
```

Eso crea la carpeta oculta `.git`, donde Git guarda toda la historia. **Nunca la borres ni la toques a mano**: es el cerebro del repo.

> **Ojo:** si ves `hint: Using 'master' as the name for the initial branch`, te saltaste la configuración de la sección 3.4. Arreglala con `git config --global init.defaultBranch main` y renombrá la rama actual con `git branch -m main`.

**Mirar el estado, el comando que más vas a usar:**

```bash
git status
```

```
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	.gitignore
	.python-version
	README.md
	main.py
	pyproject.toml
	uv.lock

nothing added to commit but untracked files present (use "git add" to track)
```

Cómo leerlo:

- `On branch main`: estás en la rama `main`.
- `No commits yet`: todavía no hay ninguna foto.
- `Untracked files`: archivos que Git ve pero no sigue.
- **No aparece `.venv/`**: está ignorada. Esa es la prueba de que el `.gitignore` funciona. (Tampoco aparece `__pycache__/`.)

> **Tip de terminal:** si tu sistema muestra el texto en español, dirá "En la rama main", "Archivos sin seguimiento", etc. Es lo mismo.

**Preparar los archivos (`git add`):**

```bash
git add .
git status
```

```
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
	new file:   .gitignore
	new file:   .python-version
	new file:   README.md
	new file:   main.py
	new file:   pyproject.toml
	new file:   uv.lock
```

El punto en `git add .` significa "todo lo de esta carpeta (menos lo ignorado)". Ahora los archivos están en *staging*: listos para la foto. Para agregar uno solo: `git add main.py`.

> **Tip:** antes de hacer `git add .` mirá siempre el `git status`. Es el hábito que evita subir `.venv`, claves o archivos de 300 MB por accidente.

**Sacar la foto (`git commit`):**

```bash
git commit -m "Primer commit: proyecto saludador con uv y rich"
```

```
[main (root-commit) a1b2c3d] Primer commit: proyecto saludador con uv y rich
 6 files changed, 94 insertions(+)
 create mode 100644 .gitignore
 ...
```

`-m` significa "mensaje": le pasás el texto del commit directamente. `a1b2c3d` es el identificador corto del commit (el tuyo será otro).

```bash
git status
```

```
On branch main
nothing to commit, working tree clean
```

"Working tree clean" es la frase más tranquilizadora de Git: todo lo que tenías está guardado.

**Un buen mensaje de commit** describe qué hace el cambio, en una línea, en tiempo verbal consistente: `Agrega tabla con rich`, `Corrige error al leer el archivo`. Evitá `cambios`, `asdf` o `fix fix fix definitivo v2`. El Ana del futuro te lo agradece.

> **Ejercicio 1.6 · Predecí el `git status`.** Con `saludador` ya commiteado, agregale una línea a `main.py`, creá un `notas.txt` nuevo y tirá un archivo `__pycache__/x.pyc` (con `mkdir -p __pycache__ && touch __pycache__/x.pyc`). Antes de correr `git status`, escribí qué archivos esperás ver y en qué sección. Después hacé `git add notas.txt` y predecí `git status --short`. Terminaste cuando tu predicción coincide con la pantalla en las dos consultas.

![Captura real: `git status` antes del primer commit. Fijate que `.venv` no aparece: el `.gitignore` lo está ocultando.](../capturas/01_git_status.png)

![Captura real: el primer commit y el historial con `git log --oneline`.](../capturas/01_primer_commit.png)

### 5.5 Cuando Git abre Vim: guía de supervivencia

Hacé un cambio en `main.py` (por ejemplo, agregá otra fila a la tabla) y probá commitear **sin** `-m`:

```bash
git add main.py
git commit
```

De pronto la terminal se transforma en algo así:

```

# Please enter the commit message for your changes. Lines starting
# with '#' will be ignored, and an empty message aborts the commit.
#
# On branch main
# Changes to be committed:
#	modified:   main.py
#
~
~
~
-- (nada más) --
```

Entraste a **Vim** (o a veces a `nano`, según el sistema). No te asustes: es un editor de texto de los años 70, muy poderoso y con una particularidad famosa: **no se sabe salir de él**. Es tal el mito que en internet hay un chiste con millones de visitas sobre gente que lleva años atrapada ahí. Vos vas a salir en 10 segundos.

> **Tip de Vim:** Vim tiene **modos**. Ahora estás en *modo normal*, donde las teclas **no escriben texto**, son órdenes. Por eso tipeás y no pasa nada (o pasan cosas raras). Es como un auto con la palanca en punto muerto: apretás el acelerador y no avanza.

Los cuatro comandos que necesitás:

| Tecla | Qué hace | Analogía |
|---|---|---|
| `i` | Entra en **modo inserción**: ahora sí podés escribir. | Poner la primera. |
| `Esc` | Vuelve al **modo normal**. | Punto muerto. |
| `:wq` + Enter | **W**rite y **q**uit: guarda y sale. | "Guardar y cerrar". |
| `:q!` + Enter | **Q**uit sin guardar (el `!` es "sí, estoy seguro"). | Abortar misión. |

Receta completa para escribir el mensaje:

1. Apretá `i`. Abajo aparece `-- INSERT --`.
2. Escribí tu mensaje en la primera línea, por ejemplo `Agrega fila de ejemplo a la tabla`.
3. Apretá `Esc`. Desaparece `-- INSERT --`.
4. Escribí `:wq` y Enter.

```
[main 9f8e7d6] Agrega fila de ejemplo a la tabla
 1 file changed, 1 insertion(+)
```

Si te arrepentiste y no querés commitear: `Esc`, luego `:q!` y Enter. Git dice `Aborting commit due to empty commit message.` y no pasa nada malo.

> **Ojo:** si Vim te muestra `E37: No write since last change (add ! to override)` es porque intentaste `:q` sin guardar. Elegí: `:wq` para guardar y salir, o `:q!` para salir sin guardar.

> **Ojo:** si apretaste teclas a lo loco y la pantalla parece rota, apretá `Esc` dos veces y probá `:q!`. Siempre alcanza.

> **Tip de Vim:** si te sale `nano` en vez de Vim, abajo hay una ayuda: `Ctrl+O` guarda, Enter confirma y `Ctrl+X` sale.

**Cambiar el editor.** Si no querés pasar por esto cada vez, decile a Git cuál usar:

```bash
git config --global core.editor "nano"
```

Otras opciones frecuentes:

| Editor | Comando |
|---|---|
| nano (Linux/macOS) | `git config --global core.editor "nano"` |
| VS Code | `git config --global core.editor "code --wait"` |
| Notepad (Windows) | `git config --global core.editor "notepad"` |

El `--wait` de VS Code es importante: hace que Git espere hasta que cierres la pestaña del mensaje. Sin él, Git cree que terminaste enseguida y aborta.

> **Ojo:** `code: command not found` significa que VS Code no tiene el comando `code` en el `PATH`. En Windows se agrega marcando la opción al instalar; en macOS desde la paleta de comandos ("Shell Command: Install 'code' command in PATH").

Y el atajo para evitar el editor por completo: `git commit -m "mensaje"`. Con la práctica, la mitad de los commits se hacen así; el editor queda para mensajes largos.

![Captura real: `git commit` sin `-m` abrió Vim. Se escribió el mensaje en la primera línea (con `i`), se apretó `Esc` y abajo se ve `:wq` listo para guardar y salir.](../capturas/01_vim_commit.png)

> **Ejercicio 1.7 · La receta de Vim.** Hacé un cambio en cualquier archivo de un repo de práctica, `git add` y `git commit` sin `-m` (si no se abre Vim, ejecutá `GIT_EDITOR=vim git commit`). Escribí el mensaje `Agrega despedida` siguiendo la receta, pero antes anotá en orden las cuatro acciones y qué pasa si te salteás el `Esc`. Terminaste cuando `git log --format=%s -1` imprime exactamente `Agrega despedida`.

### 5.6 Reproducir el proyecto: `uv sync`

Esta es la prueba de fuego: demostrar que **el entorno se reconstruye desde cero** con lo que está en Git. Simulemos a tu compañera, aunque lo hagas solo.

**Opción A: clonar el repositorio local** (sin servidor ni GitHub; funciona con una ruta del disco):

```bash
cd ..
git clone saludador saludador-copia
cd saludador-copia
ls -a
```

```
.git  .gitignore  .python-version  README.md  main.py  pyproject.toml  uv.lock
```

Mirá lo que falta: **no hay `.venv`**. No viajó, porque nunca estuvo en Git. Tampoco hay `__pycache__`.

**Reconstruir el entorno:**

```bash
uv sync
```

```
Using CPython 3.12.16
Creating virtual environment at: .venv
Resolved 5 packages in 1ms
Installed 4 packages in 23ms
 + markdown-it-py==4.3.0
 + mdurl==0.1.2
 + pygments==2.21.0
 + rich==15.0.0
```

Mismas versiones exactas que en el original: las lee del `uv.lock`. Y probá:

```bash
uv run main.py
```

Misma tabla que antes. **Reproducido.**

**Opción B: copiar por pendrive, mail o ZIP.** Copiá la carpeta del proyecto *sin* `.venv` (si no la excluís, ni la copies: se ignora y se regenera). Quien la recibe hace `uv sync` y listo. Si la compartieron con Git, mejor: `git clone`.

> **Ojo:** `error: No `pyproject.toml` found in current directory or any parent directory` significa que `uv sync` se corrió en una carpeta equivocada. Hacé `cd` a la que contiene `pyproject.toml`.

> **Ojo:** si la persona que recibe tiene una versión de Python más vieja que la que pide el proyecto (`requires-python = ">=3.12"`), `uv` puede descargar e instalar la que falta automáticamente. Si no puede, el error dice algo como `No interpreter found for Python >=3.12`; resolvelo con `uv python install 3.12`.

> **Ejercicio 1.8 · Borrar el plato, conservar la receta.** En `saludador-copia`, borrá la carpeta `.venv` (`rm -rf .venv`; en PowerShell `Remove-Item -Recurse -Force .venv`), reconstruila con `uv sync` y corré `uv run main.py`. Terminaste cuando la tabla se ve de nuevo y `git status` dice `working tree clean`: el entorno volvió y Git no se enteró.

### 5.7 Y lo mismo, con el camino clásico

Para comparar: el compañero que recibe un proyecto con `requirements.txt` hace

```bash
python -m venv .venv
source .venv/bin/activate        # Windows PowerShell: .venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

Son tres pasos manuales (y dependen de que `requirements.txt` esté al día) contra un solo `uv sync`. Los dos funcionan; el segundo tiene menos lugares donde equivocarse.

## 6. Ejercicios

Hacelos en este orden. Cada uno tiene un "terminaste cuando...". Intentalos primero con las pistas y `git status` / `--help`; las soluciones están en la sección 8.

### Básicos

**Ejercicio 1: tu entorno clásico.**
Creá una carpeta `practica-venv`, un entorno con `python -m venv .venv`, activalo, instalá `requests` y mostrá su versión con `python -c`.
*Pista:* revisá la tabla de activación de tu sistema; verificá con `pip --version` que la ruta pase por `.venv`.
*Terminaste cuando* imprimís la versión de `requests` y el prompt muestra `(.venv)`.

**Ejercicio 2: configuración de Git.**
Configurá `user.name`, `user.email` y `init.defaultBranch main`, y mostralos con un solo comando.
*Pista:* `git config --global --list` o `git config --global user.name`.
*Terminaste cuando* ves tus tres valores en pantalla.

**Ejercicio 3: primer commit.**
Dentro de `practica-venv` (o una carpeta nueva), creá un archivo `hola.py` con un `print`, un `.gitignore` que ignore `.venv/` y `__pycache__/`, hacé `git init` y un primer commit.
*Pista:* mirá `git status` antes y después del `git add`; `.venv` no debe aparecer.
*Terminaste cuando* `git status` dice `working tree clean` y `git log --oneline` muestra un commit.

### Intermedios

**Ejercicio 4: Vim sin miedo.**
Hacé un cambio en `hola.py`, `git add`, y commiteá **sin** `-m`. Escribí el mensaje en Vim. Después repetí con otro cambio, pero abortá el commit con `:q!`.
*Pista:* `i`, `Esc`, `:wq`; para abortar `Esc`, `:q!`. Si querés, cambiá el editor con `core.editor` y repetí.
*Terminaste cuando* tenés un commit hecho desde Vim y viste el aborto (`Aborting commit due to empty commit message.`) sin dañar nada.

**Ejercicio 5: tu proyecto con uv.**
Con `uv init --no-package` creá un proyecto `mini-clima` (o el tema que quieras), agregale `requests` con `uv add`, y escribí un script que haga un pedido HTTP a una API pública y muestre algo (por ejemplo, el `status_code`). Corrélo con `uv run`.
*Pista:* `requests.get(url)`; elegí una API que no pida clave. Mirá cómo cambió `pyproject.toml` y qué hay en `uv.lock`.
*Terminaste cuando* `uv run main.py` imprime el resultado sin haber activado nada.

**Ejercicio 6: de pip a uv.**
Con el entorno clásico del ejercicio 1, generá `requirements.txt` con `pip freeze`. Después, en una carpeta nueva, reconstruí el entorno con `uv venv` y `uv pip install -r requirements.txt`. Compará cuántos pasos hizo cada camino.
*Pista:* `uv pip` es la interfaz compatible con pip.
*Terminaste cuando* `python -c "import requests"` funciona en el entorno nuevo.

### Desafío: "Reproducilo en la máquina de tu compañero"

Trabajá en pareja (cada quien en su computadora).

1. Cada integrante arma un proyecto mini con `uv` (ej. un script con `rich` o `requests`), con dos o tres commits que cuenten una historia: primer commit con la estructura, segundo con la funcionalidad, tercero con alguna mejora.
2. Intercambiaron proyectos: copiá la carpeta de tu compañero por pendrive o red del laboratorio, o clonala si comparten una ruta (`git clone <ruta>`). **Excluí `.venv`.**
3. En su máquina, reproduzcan el proyecto ajeno **solo con `uv sync` y `uv run`**.
4. Rompan a propósito algo: agreguen una dependencia nueva con `uv add`, hagan commit, y vuelvan a sincronizar del otro lado con `uv sync` después de copiar los cambios.

*Pista:* si algo falla, lo primero es `git status` y `ls -a`: ¿viajaron `pyproject.toml` y `uv.lock`? ¿Hay un `.venv` heredado que molesta? Borralo (`rm -rf .venv` en Linux/macOS, `Remove-Item -Recurse -Force .venv` en PowerShell) y volvé a hacer `uv sync`.

*Terminaste cuando:* tu compañero corre tu script con la misma salida que vos, sin instalar nada a mano, y vos hacés lo mismo con el suyo. Ahora sí, "en mi máquina anda" se convirtió en "en tu máquina también".

### Pregunta para pensar

Si borrás `uv.lock` del repositorio y tu compañera hace `uv sync`, ¿puede terminar con una versión distinta de `rich` que la tuya? ¿Qué pasa con las dependencias de `rich`? (Pensalo antes de probarlo.)

## 7. Referencia rápida de comandos

### Entornos

| Qué quiero hacer | venv + pip | uv |
|---|---|---|
| Crear entorno | `python -m venv .venv` | `uv venv` |
| Activar (Linux/macOS) | `source .venv/bin/activate` | idem (opcional) |
| Activar (PowerShell) | `.venv\Scripts\Activate.ps1` | idem (opcional) |
| Activar (cmd) | `.venv\Scripts\activate.bat` | idem (opcional) |
| Salir | `deactivate` | `deactivate` |
| Nuevo proyecto | (a mano) | `uv init --no-package nombre` |
| Instalar paquete | `pip install paquete` | `uv add paquete` |
| Quitar paquete | `pip uninstall paquete` | `uv remove paquete` |
| Ejecutar | `python main.py` (activado) | `uv run main.py` |
| Guardar dependencias | `pip freeze > requirements.txt` | automático (`pyproject.toml` + `uv.lock`) |
| Reproducir | `pip install -r requirements.txt` | `uv sync` |
| Subir un paquete | `pip install -U paquete` | `uv lock --upgrade-package paquete` |

### Git

| Comando | Para qué |
|---|---|
| `git config --global user.name "Nombre"` | Tu nombre en los commits |
| `git config --global user.email "mail"` | Tu email en los commits |
| `git config --global init.defaultBranch main` | Rama inicial `main` |
| `git config --global core.editor "nano"` | Cambiar el editor |
| `git init` | Crear un repositorio |
| `git status` | Ver el estado (usalo siempre) |
| `git add archivo` / `git add .` | Preparar cambios |
| `git commit -m "mensaje"` | Guardar una foto |
| `git commit` | Guardar abriendo el editor |
| `git log --oneline` | Ver la historia resumida |
| `git clone ruta-o-url carpeta` | Copiar un repositorio |

### Vim de supervivencia

| Teclas | Efecto |
|---|---|
| `i` | Empezar a escribir |
| `Esc` | Dejar de escribir |
| `:wq` + Enter | Guardar y salir |
| `:q!` + Enter | Salir sin guardar |

### Qué va a Git y qué no

Sí: código, `pyproject.toml`, `uv.lock`, `.python-version`, `.gitignore`. No: `.venv/`, `__pycache__/`, `.env`.

## 8. Soluciones

Mirá esta sección **después** de intentarlo: un `git status` sin pensar no enseña nada. Los directorios y nombres son de ejemplo; las versiones de los paquetes (y los hashes de los commits) van a ser distintas en tu máquina.

### Ejercicio 1.1

```bash
git config --global core.editor "nano"
git config --global core.editor
```

```
nano
```

Los huecos son `--global`, `editor` y `nano`. `--global` guarda el valor en tu usuario y vale para todos los repos. Error típico: escribir `git config core.editor nano` sin `--global` y después sorprenderse de que otro repo siga abriendo Vim: sin `--global` el valor queda solo en el repo actual (y falla con `fatal: not in a git directory` si estás afuera de uno).

### Ejercicio 1.2

Se versionan: `main.py`, `pyproject.toml`, `uv.lock` y `datos_de_prueba.csv`. Se ignoran: `.venv/`, `__pycache__/` y `.env`.

- `.venv/`: pesa mucho, depende de tu sistema operativo y se regenera con `uv sync`.
- `__pycache__/`: basura que Python regenera y cambia en cada corrida.
- `.env`: tiene una clave secreta; una vez en la historia, queda para siempre.
- El CSV sí va: es chico y sin él el proyecto de otra persona no arranca. La regla no es "los datos no se versionan", sino "se versiona lo que hace falta para reproducir y no se puede regenerar".

Error típico: ignorar `uv.lock` porque "es un archivo generado". Lo genera `uv`, pero justamente por eso se versiona: fija las versiones exactas.

### Ejercicio 1.3

```bash
python -m venv .venv
python -c "import sys; print(sys.prefix == sys.base_prefix)"
source .venv/bin/activate        # Windows PowerShell: .venv\Scripts\Activate.ps1
python -c "import sys; print(sys.prefix == sys.base_prefix)"
```

```
True
False
```

Sin activar, `python` es el del sistema: su prefijo es su propia base, así que la comparación da `True`. Al activar, `python` pasa a ser el del `.venv`: tiene un prefijo propio (la carpeta `.venv`) distinto del de la base, y da `False`. Es la versión "de programadora" de mirar el `(.venv)` del prompt. Error típico: crear el entorno y creer que ya estás adentro; crear no es activar.

### Ejercicio 1.4

```bash
uv init --no-package contador
cd contador
uv add requests
grep -c '^name = ' uv.lock
uv remove requests
grep -c '^name = ' uv.lock
```

```
6
1
```

Con `requests` hay seis: tu propio proyecto `contador` más `requests` y sus cuatro dependencias (`certifi`, `charset-normalizer`, `idna`, `urllib3`). Al quitarlo, `uv remove` desinstala todo lo que solo existía por él y queda una sola entrada, la del proyecto. La cantidad exacta puede variar según la versión de `requests`. Error típico: ejecutar `uv add` fuera de la carpeta del proyecto y obtener `No pyproject.toml found`.

### Ejercicio 1.5

```bash
mkdir prueba-env && cd prueba-env
git init
echo 'print("hola")' > main.py
echo 'API_KEY=abc123' > .env
git add .
git commit -m "Primer commit"
printf '.env\n__pycache__/\n' > .gitignore
git rm --cached .env
git add .gitignore
git commit -m "Saca .env del seguimiento"
git status
git ls-files
```

```
rm '.env'
...
On branch main
nothing to commit, working tree clean
.gitignore
main.py
```

El error fue ignorar el archivo **después** de haberlo commiteado: `.gitignore` solo vale para archivos sin seguimiento. `git rm --cached` lo saca del índice sin borrarlo del disco (`ls -a` sigue mostrando `.env`). Ojo: la clave sigue viva en el primer commit, en la historia. Si fuera una clave real, hay que revocarla y generar una nueva. Error típico: usar `git rm .env` sin `--cached`, que además borra el archivo del disco.

### Ejercicio 1.6

```bash
cd saludador
echo 'print("fin")' >> main.py
echo "apuntes" > notas.txt
mkdir -p __pycache__ && touch __pycache__/x.pyc
git status
git add notas.txt
git status --short
```

```
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   main.py

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	notas.txt

no changes added to commit (use "git add" and/or "git commit -a")
```

```
 M main.py
A  notas.txt
```

`main.py` ya estaba en Git, así que aparece como *modificado* y sin preparar. `notas.txt` es nuevo: *sin seguimiento*. `__pycache__/` no aparece, porque el `.gitignore` de `uv init` lo ignora. En la versión corta, la primera columna es el staging y la segunda el directorio de trabajo: ` M` es "modificado, sin preparar" y `A ` es "agregado y preparado". Error típico: esperar ver `__pycache__` o `.venv` y asustarse de que no estén; que no aparezcan es justamente lo correcto.

### Ejercicio 1.7

```bash
echo 'print("chau")' >> hola.py
git add hola.py
git commit
```

Dentro de Vim: `i`, escribir `Agrega despedida`, `Esc`, `:wq` y Enter.

```bash
git log --format=%s -1
```

```
Agrega despedida
```

Orden: `i` (entrar en modo inserción), escribir, `Esc` (volver al modo normal), `:wq` + Enter (guardar y salir). Si te salteás el `Esc`, estás en modo inserción y `:wq` se escribe como texto dentro del mensaje: Vim sigue abierto y el commit no se hizo. Para salir, `Esc` y después `:wq`, y revisá que el mensaje no incluya el `:wq` perdido.

### Ejercicio 1.8

```bash
cd saludador-copia
rm -rf .venv
uv sync
uv run main.py
git status
```

```
Creating virtual environment at: .venv
Resolved 5 packages in 1ms
Installed 4 packages in 25ms
 + markdown-it-py==4.3.0
 + mdurl==0.1.2
 + pygments==2.21.0
 + rich==15.0.0
```

```
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
```

`uv sync` reconstruye el `.venv` desde `pyproject.toml` y `uv.lock`, y la tabla vuelve a salir. `git status` queda limpio porque `.venv` está ignorado: no formaba parte de la historia. El `Your branch is up to date with 'origin/main'` aparece porque la copia se hizo con `git clone`. Error típico: correr `rm -rf .venv` desde otra carpeta y borrar el entorno equivocado; mirá con `pwd` antes.

### Ejercicios graduados: tu entorno clásico

```bash
mkdir practica-venv
cd practica-venv
python -m venv .venv
source .venv/bin/activate        # Windows PowerShell: .venv\Scripts\Activate.ps1
pip install requests
python -c "import requests; print(requests.__version__)"
pip --version
```

```
2.34.2
pip 26.2.1 from /home/ana/practica-venv/.venv/lib/python3.14/site-packages/pip (python 3.14)
```

La versión de `requests` y la de `pip` van a ser otras en tu máquina. Lo que importa: el prompt muestra `(.venv)` y la ruta de `pip` pasa por `.venv`. Error típico: instalar sin activar y que `import requests` falle después con `ModuleNotFoundError`. En Windows, `Activate.ps1` puede quedar bloqueado por la política de ejecución (sección 5.1).

### Ejercicios graduados: configuración de Git

```bash
git config --global user.name "Ana Pérez"
git config --global user.email "ana@ejemplo.com"
git config --global init.defaultBranch main
git config --global --list
```

```
user.name=Ana Pérez
user.email=ana@ejemplo.com
init.defaultbranch=main
```

Si ya tenías otras opciones, la lista va a ser más larga (con un `.gitconfig` ajeno el listado puede incluir `alias.*`, `pull.rebase`, etc.). Git muestra las claves en minúsculas: `init.defaultbranch`. Error típico: olvidarse de las comillas en un nombre con espacios (`git config --global user.name Ana Pérez` no da error, pero guarda solo `Ana`: el segundo argumento se interpreta como otra cosa).

### Ejercicios graduados: primer commit

```bash
cd practica-venv
printf 'print("hola")\n' > hola.py
printf '.venv/\n__pycache__/\n' > .gitignore
git init
git status --short
git add .
git commit -m "Primer commit: hola.py y .gitignore"
git status
git log --oneline
```

```
Initialized empty Git repository in /home/ana/practica-venv/.git/
?? .gitignore
?? hola.py
```

```
[main (root-commit) 24e40d1] Primer commit: hola.py y .gitignore
 2 files changed, 3 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 hola.py
On branch main
nothing to commit, working tree clean
24e40d1 Primer commit: hola.py y .gitignore
```

`.venv` no aparece en el primer `git status --short` porque el `.gitignore` ya existe antes del `git add`. Si en esta carpeta generaste un `requirements.txt` (ejercicio 6), aparece también como `?? requirements.txt` y entra en el commit con `git add .`; está bien, pero mirá antes el `status`. Error típico: hacer `git add .` sin `.gitignore` y meter todo.

### Ejercicios graduados: Vim sin miedo

```bash
echo 'print("chau")' >> hola.py
git add hola.py
git commit
```

En Vim: `i`, `Agrega despedida`, `Esc`, `:wq` y Enter.

```
[main 567da64] Agrega despedida
 1 file changed, 1 insertion(+)
```

Para el aborto, otro cambio, `git add hola.py`, `git commit` y esta vez dejá el mensaje vacío (o salí con `Esc` y `:q!` + Enter):

```
Aborting commit due to empty commit message.
```

El cambio sigue preparado (`git status --short` muestra `M  hola.py`) y el historial no cambió. Abortar es inofensivo. Error típico: `:q` sin `!` con cambios sin guardar, que da `E37: No write since last change`.

### Ejercicios graduados: tu proyecto con uv

```bash
uv init --no-package mini-clima
cd mini-clima
uv add requests
```

`main.py`:

```python
import requests


def main() -> None:
    respuesta = requests.get("https://api.github.com", timeout=10)
    print(respuesta.status_code)


if __name__ == "__main__":
    main()
```

```bash
uv run main.py
```

```
200
```

`pyproject.toml` ahora tiene `dependencies = ["requests>=2.34.2"]` (tu número de versión puede variar) y `uv.lock` lista `requests` más sus dependencias. No activaste nada: `uv run` usa el `.venv` del proyecto. Cualquier API pública sin clave sirve (esta es la de GitHub); no uses una con clave en un ejercicio. Errores típicos: no tener internet (`ConnectionError`), olvidar el `timeout` (un servidor colgado cuelga tu programa) o ejecutar `uv run` desde otra carpeta.

### Ejercicios graduados: de pip a uv

```bash
cd practica-venv
source .venv/bin/activate
pip freeze > requirements.txt
deactivate
cd ..
mkdir nuevo && cd nuevo
cp ../practica-venv/requirements.txt .
uv venv
uv pip install -r requirements.txt
.venv/bin/python -c "import requests; print('ok')"
```

```
Using CPython 3.12.16
Creating virtual environment at: .venv
Activate with: source .venv/bin/activate
Resolved 5 packages in 3ms
Installed 5 packages in 7ms
 + certifi==2026.11.20
 + charset-normalizer==3.5.3
 + idna==3.20
 + requests==2.34.2
 + urllib3==2.8.0
ok
```

Camino clásico: crear, activar, instalar (tres pasos manuales); con `uv pip` son dos y mucho más rápidos. En Windows el último comando es `.venv\Scripts\python -c "..."`; en cualquier sistema también podés activar el entorno y usar `python`. Error típico: ejecutar `uv pip install` sin haber hecho `uv venv` antes: falla con `error: No virtual environment found`.

### Ejercicios graduados: Reproducilo en la máquina de tu compañero

Por pareja. Una persona (Ana) arma el proyecto y la otra (Beto) lo reproduce:

```bash
uv init --no-package ana
cd ana
uv add rich
git add .
git commit -m "Estructura inicial"
# editar main.py: agregar un saludo con rich
git commit -am "Agrega saludo con rich"
cd ..
git clone ana beto
cd beto
uv sync
uv run main.py
```

```
Using CPython 3.12.16
Creating virtual environment at: .venv
Resolved 5 packages in 1ms
Installed 4 packages in 20ms
 + markdown-it-py==4.3.0
 + mdurl==0.1.2
 + pygments==2.21.0
 + rich==15.0.0
Hola
```

(`git clone` imprime `Cloning into 'beto'...` y `done.` según la versión). Para el punto 4, Ana agrega algo nuevo y Beto lo sincroniza:

```bash
cd ../ana
uv add requests
git add .
git commit -m "Agrega requests"
cd ../beto
git pull
uv sync
```

```
Installed 5 packages in 12ms
 + certifi==2026.11.20
 + charset-normalizer==3.5.3
 + idna==3.20
 + requests==2.34.2
 + urllib3==2.8.0
```

Si lo copian por pendrive en vez de `git clone`, usen la misma lógica copiando todo menos `.venv`. Ana y Beto en dos computadoras: el primer comando de Beto es `git clone <ruta>` (o copiar la carpeta). Error típico: copiar el `.venv` y que no ande, o commitear `pyproject.toml` pero no `uv.lock`.

### Ejercicios graduados: Pregunta para pensar

```bash
git rm uv.lock
rm -rf .venv
uv sync
ls
```

```
Resolved 10 packages in 9ms
Installed 9 packages in 35ms
README.md  main.py  pyproject.toml  uv.lock
```

Sí, puede terminar con otra versión de `rich` y de todo lo que `rich` trae. Sin `uv.lock`, `uv` vuelve a resolver desde cero y elige las versiones más nuevas que cumplan los rangos de `pyproject.toml` (`rich>=15.0.0` admite cualquier versión posterior). Las dependencias de `rich` (`markdown-it-py`, `mdurl`, `pygments`) no están pedidas en el `pyproject.toml`, así que quedan completamente libres. El ejemplo anterior resolvió diez paquetes porque el proyecto tenía además `requests`. Además `uv sync` crea un `uv.lock` nuevo, que conviene volver a commitear si querés fijarlo. Error típico: creer que `pyproject.toml` alcanza para la reproducibilidad exacta; fija los rangos, no las versiones.

## 9. Para seguir aprendiendo

Material consultado y verificado para armar este cuadernillo. El texto es propio; ahí está el original para profundizar.

- Astral. *uv: Working on projects* (uv init, add, run, sync, lock; qué se versiona). <https://docs.astral.sh/uv/guides/projects/>
- Astral. *uv: Installation* (instalación en Linux, macOS y Windows). <https://docs.astral.sh/uv/getting-started/installation/>
- Astral. *uv: Documentación general*. <https://docs.astral.sh/uv/>
- Python Software Foundation. *venv: Creation of virtual environments* (tabla de activación por shell, nota sobre la política de ejecución de PowerShell). <https://docs.python.org/3/library/venv.html>
- Python Packaging User Guide. *Installing packages using pip and virtual environments*. <https://packaging.python.org/en/latest/guides/installing-using-pip-and-virtual-environments/>
- Chacon, S. y Straub, B. *Pro Git* (en español), especialmente "Obteniendo un repositorio Git", "Guardando cambios en el repositorio" y "Configurando Git por primera vez". <https://git-scm.com/book/es/v2>
- Git. *Descargas* (Git for Windows, macOS y Linux). <https://git-scm.com/downloads>
- Software Carpentry. *Control de versiones con Git* (en español, versión git-novice-es). <https://swcarpentry.github.io/git-novice-es/>
- Git. *gitignore: Specifies intentionally untracked files to ignore*. <https://git-scm.com/docs/gitignore>
- GitHub. *github/gitignore: plantillas de .gitignore por lenguaje* (la de Python es un buen punto de partida). <https://github.com/github/gitignore>
