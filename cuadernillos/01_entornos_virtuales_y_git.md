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

### Mapa del módulo

La problemática central del módulo es "en mi máquina anda": el proyecto funciona en tu computadora y no en la de otra persona. Se divide en cinco problemas, cada uno con su sección y sus ejercicios.

| Problema | Dónde se ve | Ejercicios |
|---|---|---|
| 1. El entorno no se aísla ni viaja: no sabés si estás "adentro" de tu `.venv` | Secciones 4.1 y 5.1 | 1.3 |
| 2. Las dependencias no quedan registradas: ¿qué pedí y qué se instaló? | Secciones 4.3 y 5.2 | 1.4 |
| 3. No saber qué se versiona y qué se ignora | Secciones 4.4 y 5.3 | 1.2, 1.5 |
| 4. Sin historia: Git sin configurar, sin commits y con Vim de sorpresa | Secciones 3.4, 4.5, 5.4 y 5.5 | 1.1, 1.6, 1.7 |
| 5. Reproducir el proyecto en otra máquina | Secciones 5.6 y 5.7 | 1.8 |

Los ejercicios graduados de la sección 6 recorren los mismos cinco problemas de punta a punta.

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

**Windows.** Descargá **Git for Windows** desde <https://git-scm.com/download/win> y ejecutá el instalador. Las opciones por defecto sirven.

Si te pregunta por el editor, elegí uno que no sea Vim si no querés conocerlo todavía (más abajo vas a ver cómo cambiarlo igual). Alternativa por terminal:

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

`uv` es un gestor de paquetes y proyectos de Python escrito en Rust, hecho por Astral.

Es rápido (la analogía: `pip` es ir en colectivo; `uv` es ir en moto) y reemplaza a varias herramientas a la vez: `pip`, `venv`, e incluso instala versiones de Python.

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

> **Ejercicio 1.1 · Completá el comando de configuración**
>
> **Situación.** Tu compañera de TP te dicta: "quiero que Git use `nano` como editor en todos mis repos". Es el problema 4 del mapa (Git sin historia): antes de commitear, Git tiene que estar configurado.
>
> **Para qué.** Aprender la forma `git config --global clave valor` y cómo leer lo que quedó guardado.
>
> **Necesitás.** Una terminal con Git instalado.
>
> **Hacé esto:**
>
> - **a)** Completá los huecos: `git config ____ core.____ "____"`.
> - **b)** Ejecutá el comando completo.
> - **c)** Leé el valor guardado con un segundo `git config`.
>
> **Terminaste cuando** el segundo comando imprime `nano`.
>
> **Si te trabás:** para leer un valor se usa la misma clave, sin el valor al final. Para volver atrás: `git config --global --unset core.editor`.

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

Analogía: `pyproject.toml` es la receta ("harina, huevos"); `uv.lock` es el ticket del supermercado con marca y lote de cada cosa; `.venv` es el plato servido.

Si tenés la receta y el ticket, cualquiera te cocina el mismo plato. El plato servido no lo mandás por correo.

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

> **Ejercicio 1.2 · Decidí qué va a Git y qué no**
>
> **Situación.** Tu TP tiene siete archivos y tenés que decidir cuáles viajan en el repositorio. Es el problema 3 del mapa (no saber qué se versiona).
>
> **Para qué.** Distinguir la receta (se versiona) de lo que se regenera o es secreto (se ignora).
>
> **Necesitás.** Papel y lápiz. Los archivos son `main.py`, `pyproject.toml`, `uv.lock`, `.venv/`, `__pycache__/`, `.env` (con una API key) y `datos_de_prueba.csv` (12 KB, el programa lo necesita para arrancar).
>
> **Hacé esto:**
>
> - **a)** Armá la lista de los archivos que se versionan.
> - **b)** Armá la lista de los que se ignoran.
> - **c)** Escribí una frase de justificación por cada archivo que dejaste afuera.
>
> **Terminaste cuando** tenés las dos listas y una frase por cada archivo ignorado.
>
> **Si te trabás:** preguntate de cada archivo si se puede regenerar con un comando o si contiene un secreto.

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

No imprime nada. Si ahora hacés `ls` (o `dir` en PowerShell) vas a ver la carpeta `.venv`.

El comando significa: "usá el módulo `venv` de Python para crear un entorno en la carpeta `.venv`".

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

> **Ejercicio 1.3 · Predecí si el entorno está activo**
>
> **Situación.** Creaste un `.venv` pero no estás seguro de si estás "adentro". Es el problema 1 del mapa (el entorno no viaja ni se aísla): hay que saber en qué Python estás parado.
>
> **Para qué.** Comprobar con código, y no solo con el prompt, si el entorno está activado.
>
> **Necesitás.** Una carpeta con un `.venv` recién creado con `python -m venv .venv`.
>
> **Hacé esto:**
>
> - **a)** Predecí qué imprime `python -c "import sys; print(sys.prefix == sys.base_prefix)"` **antes** de activar el entorno. Anotalo.
> - **b)** Predecí qué imprime **después** de activarlo. Anotalo.
> - **c)** Ejecutá el comando en los dos momentos.
> - **d)** Compará con tus predicciones y explicá cualquier diferencia.
>
> **Terminaste cuando** tus dos predicciones coinciden con lo que imprime (y si no, sabés explicar por qué).
>
> **Si te trabás:** `sys.prefix` es la carpeta del Python que corre y `sys.base_prefix` la del Python original; compará a qué carpeta apunta cada uno.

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

`uv run` ejecuta tu programa **dentro** del entorno del proyecto, sin que tengas que activar nada.

Antes de correr, comprueba que el entorno esté al día con el `uv.lock` y, si no, lo arregla. Por eso en `uv` casi nunca hace falta `source .venv/bin/activate`.

> **Ojo:** `error: Failed to spawn: main.py ... No such file or directory` o `No pyproject.toml found` casi siempre significa que estás parado en una carpeta que no es la del proyecto. Mirá con `pwd` (en PowerShell también funciona `pwd`) dónde estás y hacé `cd saludador`.

**Si querés activar igual** (por ejemplo, para que tu editor o `python` a secas usen el entorno), es el mismo comando de la tabla de la sección 5.1:

| Sistema | Comando |
|---|---|
| Linux / macOS | `source .venv/bin/activate` |
| Windows PowerShell | `.venv\Scripts\Activate.ps1` |
| Windows cmd | `.venv\Scripts\activate.bat` |

> **Ejercicio 1.4 · Pediste una, llegaron cinco**
>
> **Situación.** Agregás `requests` a un proyecto y `uv` instala más paquetes de los que pediste. Es el problema 2 del mapa (dependencias sin registro): hay que ver qué anota `uv.lock`.
>
> **Para qué.** Entender que `uv.lock` registra también las dependencias de tus dependencias.
>
> **Necesitás.** `uv` instalado y conexión a internet.
>
> **Hacé esto:**
>
> - **a)** Creá el proyecto con `uv init --no-package contador` y entrá a la carpeta.
> - **b)** Agregá `requests` con `uv add requests`.
> - **c)** Contá las entradas del lock con `grep -c '^name = ' uv.lock`.
> - **d)** Quitá la dependencia con `uv remove requests` y contá de nuevo.
> - **e)** Explicá de dónde sale cada número.
>
> **Terminaste cuando** podés explicar de dónde sale cada número.
>
> **Si te trabás:** una de las entradas es tu propio proyecto; las otras son `requests` y lo que necesita.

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

Cada línea es un patrón:

- `.venv/` ignora esa carpeta y todo lo que tiene adentro.
- `*.pyc` ignora cualquier archivo que termine en `.pyc`.
- `.env` ignora el archivo donde suelen ir claves secretas.

> **Ojo:** el `.gitignore` solo evita que se agreguen archivos **nuevos**. Si ya hiciste `git add` de `.venv` antes de ignorarlo, Git lo sigue siguiendo. Se arregla con `git rm -r --cached .venv` (saca la carpeta del seguimiento sin borrarla del disco) y un commit.

> **Ojo:** **no** pongas `uv.lock` en el `.gitignore`. Es el archivo que hace reproducible tu proyecto.

> **Ejercicio 1.5 · Encontrá el error del `.env`**
>
> **Situación.** Un compañero hizo `git init`, creó `main.py` y un `.env` con `API_KEY=abc123`, y recién después de `git add .` y `git commit` se acordó de que no tenía `.gitignore`. Es el problema 3 del mapa (qué se versiona): el secreto ya quedó adentro.
>
> **Para qué.** Aprender que `.gitignore` no alcanza si el archivo ya está en el seguimiento.
>
> **Necesitás.** Una carpeta nueva y vacía.
>
> **Hacé esto:**
>
> - **a)** Reproducí la situación: `git init`, `main.py`, `.env` con la clave, `git add .` y primer commit.
> - **b)** Escribí un `.gitignore` que ignore `.env`.
> - **c)** Sacá `.env` del seguimiento sin borrarlo del disco.
> - **d)** Commiteá el arreglo y verificá el estado.
>
> **Terminaste cuando** `git status` dice `working tree clean`, `ls -a` todavía muestra `.env` y `git ls-files` no lo lista.
>
> **Si te trabás:** buscá la opción de `git rm` que actúa solo sobre el índice. Lo que no tiene que hacer es borrar el archivo.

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

El punto en `git add .` significa "todo lo de esta carpeta (menos lo ignorado)".

Ahora los archivos están en *staging*: listos para la foto. Para agregar uno solo: `git add main.py`.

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

> **Ejercicio 1.6 · Predecí el `git status`**
>
> **Situación.** Ya tenés `saludador` commiteado y empezás a cambiar cosas. Es el problema 4 del mapa (sin historia): hay que leer bien en qué estado está cada archivo.
>
> **Para qué.** Leer `git status` sin sorpresas: modificado, sin seguimiento, preparado e ignorado.
>
> **Necesitás.** El proyecto `saludador` con su primer commit.
>
> **Hacé esto:**
>
> - **a)** Agregale una línea a `main.py`, creá `notas.txt` y generá `__pycache__/x.pyc` con `mkdir -p __pycache__ && touch __pycache__/x.pyc`.
> - **b)** Predecí qué archivos va a mostrar `git status` y en qué sección. Anotalo.
> - **c)** Ejecutá `git status` y compará con tu predicción.
> - **d)** Hacé `git add notas.txt` y predecí la salida de `git status --short`.
> - **e)** Ejecutalo y compará.
>
> **Terminaste cuando** tu predicción coincide con la pantalla en las dos consultas.
>
> **Si te trabás:** en la versión corta, la primera columna es el staging y la segunda el directorio de trabajo.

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

Entraste a **Vim** (o a veces a `nano`, según el sistema). No te asustes: es un editor de texto de los años 70, muy poderoso y con una particularidad famosa: **no se sabe salir de él**.

Es tal el mito que en internet hay un chiste con millones de visitas sobre gente que lleva años atrapada ahí. Vos vas a salir en 10 segundos.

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

El `--wait` de VS Code es importante: hace que Git espere hasta que cierres la pestaña del mensaje.

Sin él, Git cree que terminaste enseguida y aborta.

> **Ojo:** `code: command not found` significa que VS Code no tiene el comando `code` en el `PATH`. En Windows se agrega marcando la opción al instalar; en macOS desde la paleta de comandos ("Shell Command: Install 'code' command in PATH").

Y el atajo para evitar el editor por completo: `git commit -m "mensaje"`. Con la práctica, la mitad de los commits se hacen así; el editor queda para mensajes largos.

![Captura real: `git commit` sin `-m` abrió Vim. Se escribió el mensaje en la primera línea (con `i`), se apretó `Esc` y abajo se ve `:wq` listo para guardar y salir.](../capturas/01_vim_commit.png)

> **Ejercicio 1.7 · Seguí la receta de Vim**
>
> **Situación.** Hacés `git commit` sin `-m` y se abre Vim. Es el problema 4 del mapa (sin historia): no podés quedar atrapada en el editor.
>
> **Para qué.** Practicar el orden de las cuatro acciones de Vim hasta que sea automático.
>
> **Necesitás.** Un repo de práctica con al menos un commit. Si no se abre Vim, usá `GIT_EDITOR=vim git commit`.
>
> **Hacé esto:**
>
> - **a)** Anotá en orden las cuatro acciones y qué pasa si te salteás el `Esc`.
> - **b)** Hacé un cambio en cualquier archivo y `git add`.
> - **c)** Commiteá sin `-m` y escribí el mensaje `Agrega despedida` siguiendo la receta.
> - **d)** Verificá el mensaje con `git log --format=%s -1`.
>
> **Terminaste cuando** `git log --format=%s -1` imprime exactamente `Agrega despedida`.
>
> **Si te trabás:** si la pantalla parece rota, `Esc` dos veces y `:q!` siempre alcanza para salir sin guardar.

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

**Opción B: copiar por pendrive, mail o ZIP.** Copiá la carpeta del proyecto *sin* `.venv` (si no la excluís, ni la copies: se ignora y se regenera).

Quien la recibe hace `uv sync` y listo. Si la compartieron con Git, mejor: `git clone`.

> **Ojo:** `error: No `pyproject.toml` found in current directory or any parent directory` significa que `uv sync` se corrió en una carpeta equivocada. Hacé `cd` a la que contiene `pyproject.toml`.

> **Ojo:** si la persona que recibe tiene una versión de Python más vieja que la que pide el proyecto (`requires-python = ">=3.12"`), `uv` puede descargar e instalar la que falta automáticamente. Si no puede, el error dice algo como `No interpreter found for Python >=3.12`; resolvelo con `uv python install 3.12`.

> **Ejercicio 1.8 · Borrá el plato, conservá la receta**
>
> **Situación.** Tu compañera recibe el proyecto sin `.venv` y tiene que reconstruirlo. Es el problema 5 del mapa (reproducir en otra máquina): lo simulás con la copia que hiciste en la sección 5.6.
>
> **Para qué.** Comprobar que el entorno se regenera desde `pyproject.toml` y `uv.lock`, sin tocar Git.
>
> **Necesitás.** La carpeta `saludador-copia` de la sección 5.6.
>
> **Hacé esto:**
>
> - **a)** Entrá a `saludador-copia` y borrá `.venv` (`rm -rf .venv`; en PowerShell `Remove-Item -Recurse -Force .venv`).
> - **b)** Reconstruí el entorno con `uv sync`.
> - **c)** Corré `uv run main.py`.
> - **d)** Revisá `git status`.
>
> **Terminaste cuando** la tabla se ve de nuevo y `git status` dice `working tree clean`: el entorno volvió y Git no se enteró.
>
> **Si te trabás:** si `uv sync` dice `No pyproject.toml found`, estás en la carpeta equivocada; mirá con `pwd`.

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

Hacelos en orden. Cada uno tiene subproblemas, un "terminaste cuando" y una pista.

**Ejercicio 1: tu entorno clásico.**

- **a)** Creá la carpeta `practica-venv` y, adentro, un entorno con `python -m venv .venv`.
- **b)** Activalo con el comando de tu sistema.
- **c)** Instalá `requests` y mostrá su versión con `python -c`.
- **d)** Verificá con `pip --version` que la ruta pase por `.venv`.

*Pista:* revisá la tabla de activación de tu sistema.

*Terminaste cuando* imprimís la versión de `requests` y el prompt muestra `(.venv)`.

**Ejercicio 2: configuración de Git.**

- **a)** Configurá `user.name` y `user.email`.
- **b)** Configurá `init.defaultBranch main`.
- **c)** Mostrá los tres valores con un solo comando.

*Pista:* `git config --global --list` o `git config --global user.name`.

*Terminaste cuando* ves tus tres valores en pantalla.

**Ejercicio 3: primer commit.**

- **a)** En `practica-venv` (o una carpeta nueva), creá `hola.py` con un `print`.
- **b)** Creá un `.gitignore` que ignore `.venv/` y `__pycache__/`.
- **c)** Hacé `git init` y mirá `git status`: `.venv` no debe aparecer.
- **d)** Preparalo con `git add .` y hacé el primer commit.

*Pista:* mirá `git status` antes y después del `git add`.

*Terminaste cuando* `git status` dice `working tree clean` y `git log --oneline` muestra un commit.

### Intermedios

**Ejercicio 4: Vim sin miedo.**

- **a)** Hacé un cambio en `hola.py` y `git add hola.py`.
- **b)** Commiteá **sin** `-m` y escribí el mensaje en Vim.
- **c)** Hacé otro cambio, `git add` y `git commit` sin `-m`.
- **d)** Abortá este segundo commit saliendo con `:q!`.

*Pista:* `i`, `Esc`, `:wq`; para abortar `Esc`, `:q!`. Si querés, cambiá el editor con `core.editor` y repetí.

*Terminaste cuando* tenés un commit hecho desde Vim y viste el aborto (`Aborting commit due to empty commit message.`) sin dañar nada.

**Ejercicio 5: tu proyecto con uv.**

- **a)** Creá el proyecto con `uv init --no-package mini-clima` (o el tema que quieras).
- **b)** Agregale `requests` con `uv add`.
- **c)** Escribí un script que haga un pedido HTTP a una API pública sin clave y muestre el `status_code`.
- **d)** Corrélo con `uv run`.

*Pista:* `requests.get(url)`. Mirá cómo cambió `pyproject.toml` y qué hay en `uv.lock`.

*Terminaste cuando* `uv run main.py` imprime el resultado sin haber activado nada.

**Ejercicio 6: de pip a uv.**

- **a)** Con el entorno clásico del ejercicio 1, generá `requirements.txt` con `pip freeze`.
- **b)** En una carpeta nueva, creá un entorno con `uv venv`.
- **c)** Instalá las dependencias con `uv pip install -r requirements.txt`.
- **d)** Compará cuántos pasos hizo cada camino.

*Pista:* `uv pip` es la interfaz compatible con pip.

*Terminaste cuando* `python -c "import requests"` funciona en el entorno nuevo.

### Desafío: "Reproducilo en la máquina de tu compañero"

Trabajá en pareja (cada quien en su computadora).

**Hacé esto:**

- **a)** Cada integrante arma un proyecto mini con `uv` (por ejemplo, un script con `rich` o `requests`) y hace dos o tres commits que cuenten una historia: estructura, funcionalidad, mejora.
- **b)** Intercambiaron proyectos: copiá la carpeta de tu compañero por pendrive o red del laboratorio, o clonala si comparten una ruta (`git clone <ruta>`). **Excluí `.venv`.**
- **c)** En su máquina, reproduzcan el proyecto ajeno **solo con `uv sync` y `uv run`**.
- **d)** Rompan a propósito algo: agreguen una dependencia con `uv add`, hagan commit y sincronicen del otro lado con `uv sync` después de copiar los cambios.

*Pista:* si algo falla, lo primero es `git status` y `ls -a`: ¿viajaron `pyproject.toml` y `uv.lock`? ¿Hay un `.venv` heredado que molesta? Borralo (`rm -rf .venv` en Linux/macOS, `Remove-Item -Recurse -Force .venv` en PowerShell) y volvé a hacer `uv sync`.

*Terminaste cuando:* tu compañero corre tu script con la misma salida que vos, sin instalar nada a mano, y vos hacés lo mismo con el suyo. Ahora sí, "en mi máquina anda" se convirtió en "en tu máquina también".

### Pregunta para pensar

Pensalo antes de probarlo.

- **a)** Predecí: si borrás `uv.lock` del repositorio y tu compañera hace `uv sync`, ¿puede terminar con una versión distinta de `rich` que la tuya?
- **b)** Predecí qué pasa con las dependencias de `rich`.
- **c)** Probalo y compará con tu predicción.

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

### Ejercicio 1.1 · Completá el comando de configuración

**Idea.** `git config` guarda un valor bajo una clave. Con `--global` vale para todos tus repos.

**Paso a) Completar los huecos.**

Los huecos son `--global`, `editor` y `nano`:

```bash
git config --global core.editor "nano"
```

*Qué hace este paso:* `--global` elige el archivo `~/.gitconfig` de tu usuario, `core.editor` es la clave y `"nano"` el valor.

**Paso b) Ejecutar el comando.**

No imprime nada: si no hay error, quedó guardado.

*Qué hace este paso:* escribe la línea `editor = nano` en tu configuración.

**Paso c) Leer el valor.**

```bash
git config --global core.editor
```

```
nano
```

*Qué hace este paso:* sin valor al final, `git config` lee en vez de escribir.

**Error típico.** Escribir `git config core.editor nano` sin `--global` y sorprenderse de que otro repo siga abriendo Vim: el valor queda solo en el repo actual (y falla con `fatal: not in a git directory` si estás afuera de uno).

**Para pensar.** ¿Qué pasa si configurás el editor con `--global` en una computadora compartida del laboratorio?

### Ejercicio 1.2 · Decidí qué va a Git y qué no

**Idea.** La regla no es "los datos no se versionan", sino "se versiona lo que hace falta para reproducir y no se puede regenerar".

**Paso a) Lista de lo que se versiona.**

`main.py`, `pyproject.toml`, `uv.lock` y `datos_de_prueba.csv`.

*Qué hace este paso:* elige la receta (`pyproject.toml`), el ticket (`uv.lock`), el código y el dato mínimo para arrancar. El CSV es chico y sin él el proyecto de otra persona no arranca.

**Paso b) Lista de lo que se ignora.**

`.venv/`, `__pycache__/` y `.env`.

*Qué hace este paso:* deja afuera lo que se regenera (`.venv/`, `__pycache__/`) y lo secreto (`.env`).

**Paso c) Una frase por archivo ignorado.**

- `.venv/`: pesa mucho, depende de tu sistema operativo y se regenera con `uv sync`.
- `__pycache__/`: basura que Python regenera y cambia en cada corrida.
- `.env`: tiene una clave secreta; una vez en la historia, queda para siempre.

*Qué hace este paso:* obliga a justificar con una razón concreta, no con "porque sí".

**Error típico.** Ignorar `uv.lock` porque "es un archivo generado". Lo genera `uv`, pero justamente por eso se versiona: fija las versiones exactas.

**Para pensar.** Si el CSV pesara 2 GB, ¿seguirías versionándolo? ¿Qué cambia?

### Ejercicio 1.3 · Predecí si el entorno está activo

**Idea.** Un entorno virtual tiene un prefijo propio. Si `sys.prefix` es igual a `sys.base_prefix`, estás en el Python del sistema.

**Paso a) Predecir antes de activar.**

Predicción: `True`.

*Qué hace este paso:* sin activar, `python` es el del sistema, y su prefijo es su propia base.

**Paso b) Predecir después de activar.**

Predicción: `False`.

*Qué hace este paso:* al activar, `python` pasa a ser el del `.venv`, con un prefijo propio distinto del de la base.

**Paso c) Ejecutar en los dos momentos.**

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

*Qué hace este paso:* el primer `python` corre antes de activar y el segundo después; es la versión "de programadora" de mirar el `(.venv)` del prompt.

**Paso d) Comparar.**

Si tus dos predicciones coinciden, listo. Si no, revisá si activaste el entorno antes del segundo comando.

*Qué hace este paso:* convierte el resultado en una explicación y no solo en un número.

**Error típico.** Crear el entorno y creer que ya estás adentro: crear no es activar.

**Para pensar.** ¿Qué imprimiría el comando si lo corrés con `uv run python -c ...` sin activar nada?

### Ejercicio 1.4 · Pediste una, llegaron cinco

**Idea.** `uv.lock` registra también las dependencias de tus dependencias, además de tu propio proyecto.

**Paso a) Crear el proyecto.**

```bash
uv init --no-package contador
cd contador
```

*Qué hace este paso:* arma la carpeta con `pyproject.toml` y `main.py`, sin estructura de paquete.

**Paso b) Agregar `requests`.**

```bash
uv add requests
```

```
Installed 5 packages in 12ms
 + certifi==2026.11.20
 + charset-normalizer==3.5.3
 + idna==3.20
 + requests==2.34.2
 + urllib3==2.8.0
```

*Qué hace este paso:* pediste uno y `uv` instaló cinco: `requests` y sus cuatro dependencias.

**Paso c) Contar las entradas del lock.**

```bash
grep -c '^name = ' uv.lock
```

```
6
```

*Qué hace este paso:* cuenta las líneas que empiezan con `name = `, una por paquete del lock. Son seis: tu proyecto `contador` más los cinco paquetes.

**Paso d) Quitar y contar de nuevo.**

```bash
uv remove requests
grep -c '^name = ' uv.lock
```

```
1
```

*Qué hace este paso:* `uv remove` desinstala todo lo que solo existía por `requests` y queda una sola entrada, la del proyecto.

**Paso e) Explicar los números.**

Seis es el proyecto más `requests` y sus cuatro dependencias (`certifi`, `charset-normalizer`, `idna`, `urllib3`). Uno es el proyecto solo. La cantidad exacta puede variar según la versión de `requests`.

**Error típico.** Ejecutar `uv add` fuera de la carpeta del proyecto y obtener `No pyproject.toml found`.

**Para pensar.** ¿Por qué `pyproject.toml` lista una dependencia y `uv.lock` seis?

### Ejercicio 1.5 · Encontrá el error del `.env`

**Idea.** `.gitignore` solo vale para archivos sin seguimiento. Si el archivo ya se commiteó, hay que sacarlo del índice.

**Paso a) Reproducir la situación.**

```bash
mkdir prueba-env && cd prueba-env
git init
echo 'print("hola")' > main.py
echo 'API_KEY=abc123' > .env
git add .
git commit -m "Primer commit"
```

*Qué hace este paso:* arma el error: `.env` queda commiteado desde el primer momento.

**Paso b) Escribir el `.gitignore`.**

```bash
printf '.env\n__pycache__/\n' > .gitignore
```

*Qué hace este paso:* crea el archivo con dos patrones. Por sí solo no arregla nada, porque `.env` ya está en el seguimiento.

**Paso c) Sacar `.env` del seguimiento.**

```bash
git rm --cached .env
```

```
rm '.env'
```

*Qué hace este paso:* `--cached` lo saca del índice sin borrarlo del disco.

**Paso d) Commitear y verificar.**

```bash
git add .gitignore
git commit -m "Saca .env del seguimiento"
git status
git ls-files
```

```
On branch main
nothing to commit, working tree clean
.gitignore
main.py
```

*Qué hace este paso:* guarda el arreglo. `ls -a` sigue mostrando `.env` y `git ls-files` ya no lo lista.

**Error típico.** Usar `git rm .env` sin `--cached`, que además borra el archivo del disco.

**Para pensar.** La clave sigue viva en el primer commit, en la historia. Si fuera real, ¿qué tendrías que hacer además? (Pista: revocarla y generar una nueva.)

### Ejercicio 1.6 · Predecí el `git status`

**Idea.** Cada archivo está en un estado: modificado, sin seguimiento, preparado o ignorado.

**Paso a) Preparar los cambios.**

```bash
cd saludador
echo 'print("fin")' >> main.py
echo "apuntes" > notas.txt
mkdir -p __pycache__ && touch __pycache__/x.pyc
```

*Qué hace este paso:* modifica un archivo versionado, crea uno nuevo y genera basura que el `.gitignore` ignora.

**Paso b) Predecir `git status`.**

Predicción: `main.py` modificado sin preparar, `notas.txt` sin seguimiento y `__pycache__/` ausente.

*Qué hace este paso:* te obliga a razonar antes de ver la pantalla.

**Paso c) Ejecutar y comparar.**

```bash
git status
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

*Qué hace este paso:* `main.py` ya estaba en Git, así que aparece como *modificado*. `notas.txt` es nuevo: *sin seguimiento*. `__pycache__/` no aparece porque el `.gitignore` de `uv init` lo ignora.

**Paso d) Predecir `git status --short` tras el `add`.**

Predicción: ` M main.py` y `A  notas.txt`.

*Qué hace este paso:* aplica la regla de las dos columnas antes de verla.

**Paso e) Ejecutar y comparar.**

```bash
git add notas.txt
git status --short
```

```
 M main.py
A  notas.txt
```

*Qué hace este paso:* la primera columna es el staging y la segunda el directorio de trabajo: ` M` es "modificado, sin preparar" y `A ` es "agregado y preparado".

**Error típico.** Esperar ver `__pycache__` o `.venv` y asustarse de que no estén; que no aparezcan es justamente lo correcto.

**Para pensar.** ¿Qué letra aparecería en cada columna si hicieras `git add main.py` y después lo volvieras a editar?

### Ejercicio 1.7 · Seguí la receta de Vim

**Idea.** Vim tiene modos: hay que entrar en inserción para escribir y volver al modo normal para guardar.

**Paso a) Anotar las cuatro acciones.**

Orden: `i` (entrar en modo inserción), escribir, `Esc` (volver al modo normal), `:wq` + Enter (guardar y salir).

*Qué hace este paso:* fija la secuencia por escrito. Si te salteás el `Esc`, estás en modo inserción y `:wq` se escribe como texto dentro del mensaje: Vim sigue abierto y el commit no se hizo.

**Paso b) Hacer el cambio y prepararlo.**

```bash
echo 'print("chau")' >> hola.py
git add hola.py
```

*Qué hace este paso:* deja un cambio listo para commitear.

**Paso c) Commitear en Vim.**

```bash
git commit
```

Dentro de Vim: `i`, escribir `Agrega despedida`, `Esc`, `:wq` y Enter.

```
[main 1cb71e9] Agrega despedida
 1 file changed, 1 insertion(+)
```

*Qué hace este paso:* sin `-m`, Git abre el editor y toma como mensaje lo que guardás.

**Paso d) Verificar el mensaje.**

```bash
git log --format=%s -1
```

```
Agrega despedida
```

*Qué hace este paso:* imprime solo el asunto del último commit.

**Error típico.** Saltearse el `Esc`. Para salir, `Esc` y después `:wq`, y revisá que el mensaje no incluya el `:wq` perdido.

**Para pensar.** ¿Cómo evitarías abrir el editor sin tener que cambiar la configuración?

### Ejercicio 1.8 · Borrá el plato, conservá la receta

**Idea.** `.venv` es un resultado: se regenera desde `pyproject.toml` y `uv.lock`, y Git nunca lo vio.

**Paso a) Borrar `.venv`.**

```bash
cd saludador-copia
rm -rf .venv
```

*Qué hace este paso:* elimina el entorno. Mirá con `pwd` antes, para no borrar el entorno equivocado.

**Paso b) Reconstruir con `uv sync`.**

```bash
uv sync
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

*Qué hace este paso:* `uv sync` reconstruye el `.venv` con las versiones exactas de `uv.lock`.

**Paso c) Correr el programa.**

```bash
uv run main.py
```

*Qué hace este paso:* la tabla vuelve a salir: el entorno funciona.

**Paso d) Revisar Git.**

```bash
git status
```

```
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
```

*Qué hace este paso:* queda limpio porque `.venv` está ignorado: no formaba parte de la historia. El `Your branch is up to date with 'origin/main'` aparece porque la copia se hizo con `git clone`.

**Error típico.** Correr `rm -rf .venv` desde otra carpeta y borrar el entorno equivocado.

**Para pensar.** ¿Qué habría pasado si `uv.lock` no estuviera en el repositorio?

### Ejercicios graduados: tu entorno clásico

**Idea.** Un entorno activado tiene tres señales: `(.venv)` en el prompt, la ruta de `pip` y las librerías instaladas adentro.

**Paso a) Crear la carpeta y el entorno.**

```bash
mkdir practica-venv
cd practica-venv
python -m venv .venv
```

*Qué hace este paso:* crea la carpeta `.venv`. No imprime nada.

**Paso b) Activarlo.**

```bash
source .venv/bin/activate        # Windows PowerShell: .venv\Scripts\Activate.ps1
```

*Qué hace este paso:* el prompt pasa a mostrar `(.venv)`. En Windows, `Activate.ps1` puede quedar bloqueado por la política de ejecución (sección 5.1).

**Paso c) Instalar y mostrar la versión.**

```bash
pip install requests
python -c "import requests; print(requests.__version__)"
```

```
2.34.2
```

*Qué hace este paso:* instala `requests` dentro del entorno y lo importa para leer su versión. La tuya puede ser otra.

**Paso d) Verificar la ruta de `pip`.**

```bash
pip --version
```

```
pip 26.2.1 from /home/ana/practica-venv/.venv/lib/python3.14/site-packages/pip (python 3.14)
```

*Qué hace este paso:* la ruta tiene que pasar por `.venv`; si no, no estás activado.

**Error típico.** Instalar sin activar y que `import requests` falle después con `ModuleNotFoundError`.

**Para pensar.** ¿Dónde habría quedado instalado `requests` si hubieras olvidado activar?

### Ejercicios graduados: configuración de Git

**Idea.** La configuración global se guarda una sola vez por computadora y se lee con `--list`.

**Paso a) Configurar nombre y email.**

```bash
git config --global user.name "Ana Pérez"
git config --global user.email "ana@ejemplo.com"
```

*Qué hace este paso:* guarda la identidad que va a firmar tus commits.

**Paso b) Configurar la rama inicial.**

```bash
git config --global init.defaultBranch main
```

*Qué hace este paso:* los repos nuevos arrancan en `main`.

**Paso c) Mostrar los tres valores.**

```bash
git config --global --list
```

```
user.name=Ana Pérez
user.email=ana@ejemplo.com
init.defaultbranch=main
```

*Qué hace este paso:* lista todo lo global. Git muestra las claves en minúsculas: `init.defaultbranch`. Si ya tenías otras opciones, la lista va a ser más larga.

**Error típico.** Olvidarse de las comillas en un nombre con espacios: `git config --global user.name Ana Pérez` no da error, pero guarda solo `Ana`.

**Para pensar.** ¿Por qué conviene que el email coincida con el de tu cuenta de GitHub?

### Ejercicios graduados: primer commit

**Idea.** El `.gitignore` tiene que existir antes del `git add`, para que Git no vea lo que ignorás.

**Paso a) Crear `hola.py`.**

```bash
cd practica-venv
printf 'print("hola")\n' > hola.py
```

*Qué hace este paso:* crea el archivo de práctica con un `print`.

**Paso b) Crear el `.gitignore`.**

```bash
printf '.venv/\n__pycache__/\n' > .gitignore
```

*Qué hace este paso:* ignora el entorno y la basura de Python.

**Paso c) Inicializar y mirar el estado.**

```bash
git init
git status --short
```

```
Initialized empty Git repository in /home/ana/practica-venv/.git/
?? .gitignore
?? hola.py
```

*Qué hace este paso:* `.venv` no aparece porque el `.gitignore` ya existe. Si generaste un `requirements.txt` (ejercicio 6), aparece también como `?? requirements.txt` y entra en el commit con `git add .`; está bien, pero mirá antes el `status`.

**Paso d) Preparar y commitear.**

```bash
git add .
git commit -m "Primer commit: hola.py y .gitignore"
git status
git log --oneline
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

*Qué hace este paso:* saca la primera foto; `working tree clean` y un commit en el `log` son la prueba.

**Error típico.** Hacer `git add .` sin `.gitignore` y meter todo.

**Para pensar.** ¿Qué verías en `git status` si hubieras creado el `.gitignore` después del `git add`?

### Ejercicios graduados: Vim sin miedo

**Idea.** Abortar un commit es inofensivo: el cambio sigue preparado y el historial no cambia.

**Paso a) Cambio y `git add`.**

```bash
echo 'print("chau")' >> hola.py
git add hola.py
```

*Qué hace este paso:* deja un cambio preparado.

**Paso b) Commitear en Vim.**

```bash
git commit
```

En Vim: `i`, `Agrega despedida`, `Esc`, `:wq` y Enter.

```
[main 567da64] Agrega despedida
 1 file changed, 1 insertion(+)
```

*Qué hace este paso:* guarda el mensaje y cierra el editor; el commit queda hecho.

**Paso c) Otro cambio y `git commit` sin `-m`.**

```bash
echo 'print("fin")' >> hola.py
git add hola.py
git commit
```

*Qué hace este paso:* vuelve a abrir Vim, esta vez para abortar.

**Paso d) Abortar.**

Dejá el mensaje vacío, o salí con `Esc` y `:q!` + Enter:

```
Aborting commit due to empty commit message.
```

*Qué hace este paso:* el cambio sigue preparado (`git status --short` muestra `M  hola.py`) y el historial no cambió.

**Error típico.** `:q` sin `!` con cambios sin guardar, que da `E37: No write since last change`.

**Para pensar.** Después del aborto, ¿qué comando usarías para deshacer el `git add`?

### Ejercicios graduados: tu proyecto con uv

**Idea.** `uv run` usa el `.venv` del proyecto sin que actives nada.

**Paso a) Crear el proyecto.**

```bash
uv init --no-package mini-clima
cd mini-clima
```

*Qué hace este paso:* arma la estructura mínima.

**Paso b) Agregar `requests`.**

```bash
uv add requests
```

*Qué hace este paso:* instala la librería y la registra en `pyproject.toml` y `uv.lock`. Ahora `pyproject.toml` tiene `dependencies = ["requests>=2.34.2"]` (tu versión puede variar).

**Paso c) Escribir el script.**

En `main.py`:

```python
import requests


def main() -> None:
    respuesta = requests.get("https://api.github.com", timeout=10)
    print(respuesta.status_code)


if __name__ == "__main__":
    main()
```

*Qué hace este paso:* hace el pedido y muestra el código de estado. Cualquier API pública sin clave sirve; no uses una con clave en un ejercicio.

**Paso d) Correrlo.**

```bash
uv run main.py
```

```
200
```

*Qué hace este paso:* ejecuta dentro del `.venv` del proyecto, sin activar nada.

**Error típico.** No tener internet (`ConnectionError`), olvidar el `timeout` (un servidor colgado cuelga tu programa) o ejecutar `uv run` desde otra carpeta.

**Para pensar.** ¿Qué parte de este proyecto mandarías por mail a tu compañera, y cuál no?

### Ejercicios graduados: de pip a uv

**Idea.** `uv pip` acepta los mismos comandos que `pip`, pero crea y llena el entorno mucho más rápido.

**Paso a) Generar `requirements.txt`.**

```bash
cd practica-venv
source .venv/bin/activate
pip freeze > requirements.txt
deactivate
```

*Qué hace este paso:* congela las versiones instaladas en el entorno clásico.

**Paso b) Crear un entorno nuevo con `uv venv`.**

```bash
cd ..
mkdir nuevo && cd nuevo
cp ../practica-venv/requirements.txt .
uv venv
```

```
Using CPython 3.12.16
Creating virtual environment at: .venv
Activate with: source .venv/bin/activate
```

*Qué hace este paso:* crea el `.venv` en un solo comando.

**Paso c) Instalar con `uv pip`.**

```bash
uv pip install -r requirements.txt
.venv/bin/python -c "import requests; print('ok')"
```

```
Resolved 5 packages in 3ms
Installed 5 packages in 7ms
 + certifi==2026.11.20
 + charset-normalizer==3.5.3
 + idna==3.20
 + requests==2.34.2
 + urllib3==2.8.0
ok
```

*Qué hace este paso:* instala las versiones congeladas y prueba el import. En Windows el último comando es `.venv\Scripts\python -c "..."`; en cualquier sistema también podés activar el entorno y usar `python`.

**Paso d) Comparar los pasos.**

Camino clásico: crear, activar, instalar (tres pasos manuales). Con `uv pip` son dos, y mucho más rápidos.

*Qué hace este paso:* cuenta los pasos de cada camino.

**Error típico.** Ejecutar `uv pip install` sin haber hecho `uv venv` antes: falla con `error: No virtual environment found`.

**Para pensar.** ¿Qué te sigue faltando en este camino que `uv add` te da gratis?

### Ejercicios graduados: Reproducilo en la máquina de tu compañero

**Idea.** Lo que viaja es la receta (`pyproject.toml` y `uv.lock`) más el código, nunca el `.venv`. Una persona (Ana) arma el proyecto y la otra (Beto) lo reproduce.

**Paso a) Armar el proyecto con historia.**

```bash
uv init --no-package ana
cd ana
uv add rich
git add .
git commit -m "Estructura inicial"
# editar main.py: agregar un saludo con rich
git commit -am "Agrega saludo con rich"
cd ..
```

*Qué hace este paso:* deja dos commits que cuentan una historia.

**Paso b) Pasar el proyecto, sin `.venv`.**

```bash
git clone ana beto
cd beto
```

*Qué hace este paso:* `git clone` copia solo lo versionado. Si lo copian por pendrive en vez de clonar, copien todo menos `.venv`. En dos computadoras, el primer comando de Beto es `git clone <ruta>` (o copiar la carpeta).

**Paso c) Reproducir con `uv sync` y `uv run`.**

```bash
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

*Qué hace este paso:* reconstruye el entorno con las versiones del lock y corre el script. `git clone` imprime además `Cloning into 'beto'...` y `done.` según la versión.

**Paso d) Romper algo y sincronizar.**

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

*Qué hace este paso:* Ana agrega una dependencia y la commitea; Beto trae los cambios con `git pull` y se pone al día con `uv sync`.

**Error típico.** Copiar el `.venv` y que no ande, o commitear `pyproject.toml` pero no `uv.lock`.

**Para pensar.** Si Ana se olvida de commitear `uv.lock`, ¿qué versiones instala Beto?

### Ejercicios graduados: Pregunta para pensar

**Idea.** Sin `uv.lock`, `uv` vuelve a resolver desde cero con lo que pide `pyproject.toml`.

**Paso a) Predecir sobre `rich`.**

Sí, puede terminar con otra versión de `rich`: `rich>=15.0.0` admite cualquier versión posterior.

*Qué hace este paso:* aplica la idea de que `pyproject.toml` fija rangos y no versiones.

**Paso b) Predecir sobre las dependencias de `rich`.**

`markdown-it-py`, `mdurl` y `pygments` no están pedidas en el `pyproject.toml`, así que quedan completamente libres.

*Qué hace este paso:* muestra que lo más suelto son las dependencias de las dependencias.

**Paso c) Probarlo.**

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

*Qué hace este paso:* borra el lock y vuelve a resolver. Resolvió diez paquetes porque el proyecto tenía además `requests`. Además `uv sync` crea un `uv.lock` nuevo, que conviene volver a commitear si querés fijarlo.

**Error típico.** Creer que `pyproject.toml` alcanza para la reproducibilidad exacta; fija los rangos, no las versiones.

**Para pensar.** ¿En qué situación te conviene a propósito volver a resolver sin lock?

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
