---
title: "Encuentro 4: Me pasaron un proyecto y no corre"
subtitle: "Proyecto reproducible sobre un TP real: uv, README y pull request"
---

# Encuentro 4: "Me pasaron un proyecto y no corre"

Integración sobre un TP real: reproducir un proyecto ajeno con `uv`, escribir un buen README y proponer una mejora por pull request.

---

## 1. Problema de arranque

Es martes a la noche. Un compañero de cursada te escribe:

> "Te paso mi TP de Programación 3, en mi máquina anda perfecto. Está en GitHub, fijate vos."

Clonás el repo, escribís `python main.py` y la terminal te devuelve esto:

```text
Traceback (most recent call last):
  File "main.py", line 1, in <module>
    import pandas as pd
ModuleNotFoundError: No module named 'pandas'
```

Instalás pandas. Corrés de nuevo y aparece otro error. Lo arreglás. Aparece un tercero, y después un cuarto. A la hora y media estás pensando en dedicarte a la apicultura.

Esto le pasa a todo el mundo, y casi nunca es culpa de nadie en particular: el proyecto funciona en *una* máquina porque esa máquina tiene un montón de cosas instaladas que nadie anotó. Hoy vamos a aprender a hacer **dos cosas**:

1. Cuando te pasan un proyecto ajeno, **reproducirlo** de forma metódica, sin adivinar.
2. Cuando vos pasás un proyecto, **dejarlo reproducible** para que a nadie le pase lo de arriba.

> Un proyecto reproducible es como una receta de cocina bien escrita: ingredientes con cantidades, pasos en orden y tiempo de horno. "Hacé una torta como la de mi abuela" no es una receta.

---

## 2. Qué vas a lograr

Al terminar este encuentro vas a poder:

1. Leer un repositorio ajeno y **detectar cómo declara sus dependencias** (`requirements.txt`, `pyproject.toml`, `uv.lock`).
2. **Reproducir el entorno** con `uv` en pocos comandos, incluyendo la versión de Python correcta.
3. **Diagnosticar errores típicos** (`ModuleNotFoundError`, versión de Python incompatible, rutas absolutas, archivos de datos faltantes) leyendo el mensaje textual y formulando hipótesis.
4. **Escribir un README** que diga cómo instalar, cómo correr y cómo probar.
5. **Mejorar el proyecto en una rama** y proponer el cambio con un **pull request**.

---

## 3. Antes de empezar

Este encuentro integra todo lo anterior. Necesitás tener funcionando:

| Herramienta | Para qué | Cómo verificar |
|---|---|---|
| `git` 2.40 o superior | clonar, ramas, commits | `git --version` |
| `uv` | entornos y dependencias | `uv --version` |
| Cuenta de GitHub | fork y pull request | entrar a github.com |
| `gh` (opcional) | crear el PR desde la terminal | `gh --version` |
| Un editor (VS Code, Vim, etc.) | leer y editar archivos | abrirlo |

No hace falta tener Python instalado a mano: `uv` puede descargarlo por vos (lo vemos más abajo).

### Instalar uv

**Linux y macOS:**

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

**Windows (PowerShell):**

```powershell
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

Cerrá y volvé a abrir la terminal, y verificá:

```bash
uv --version
```

Salida esperada (el número cambia según la versión):

```text
uv 0.x.y
```

### Instalar gh (opcional)

- **Windows:** `winget install --id GitHub.cli`
- **macOS:** `brew install gh`
- **Linux:** seguí las instrucciones de tu distribución en <https://cli.github.com>.

Después, una sola vez: `gh auth login`. Si no querés instalar `gh`, el PR se puede crear desde la página de GitHub; lo mostramos en los dos formatos.

### El proyecto de práctica

Para el taller el docente te va a pasar el enlace a un repositorio de práctica, un TP ficticio llamado `tp-biblioteca` (un programa que lee un CSV de libros y muestra estadísticas). Tiene a propósito varios problemas. En esta guía lo llamamos `tp-biblioteca`; reemplazá la URL por la que te den.

> **Ojo:** nunca ejecutes código desconocido de internet en tu máquina sin mirarlo antes. Con un TP del taller o de un compañero no hay problema, pero acostumbrate a *leer antes de correr*. Justamente de eso trata el primer paso.

---

## 4. Conceptos

### 4.1. Por qué "en mi máquina anda"

Un programa de Python no depende solo de su código. Depende de:

```mermaid
flowchart TD
    A[Tu código] --> B[Versión de Python]
    A --> C[Librerías y sus versiones]
    A --> D[Archivos de datos]
    A --> E[Rutas del sistema]
    A --> F[Variables de entorno]
```

Cada flecha es una posible fuente de "en mi máquina anda". Reproducir un proyecto es **recrear esas cinco cosas** en otra máquina.

### 4.2. Cómo declara un proyecto sus dependencias

Hay tres formas habituales. Podés encontrar una o varias en el mismo repo:

| Archivo | Qué es | Analogía |
|---|---|---|
| `requirements.txt` | Lista de paquetes, uno por línea, a veces con versiones | La lista del supermercado |
| `pyproject.toml` | Metadatos del proyecto: nombre, versión de Python requerida, dependencias | La ficha técnica del producto |
| `uv.lock` | Las versiones **exactas** de todo (incluidas dependencias de dependencias) | El ticket de compra: qué se compró realmente |
| `.python-version` | La versión de Python que usa el proyecto | La temperatura del horno |

Ejemplo de `requirements.txt`:

```text
pandas>=2.0
matplotlib
requests==2.32.3
```

- `pandas>=2.0`: cualquier versión desde la 2.0.
- `matplotlib`: cualquier versión (riesgo: mañana puede cambiar).
- `requests==2.32.3`: exactamente esa versión.

Ejemplo de `pyproject.toml`:

```toml
[project]
name = "tp-biblioteca"
version = "0.1.0"
requires-python = ">=3.12"
dependencies = [
    "pandas>=2.0",
    "matplotlib>=3.8",
]
```

La clave `requires-python` dice con qué Python anda el proyecto. Es la respuesta a "¿qué versión uso?".

### 4.3. Árbol de decisión: ¿cómo lo instalo?

```mermaid
flowchart TD
    S[Clonaste el repo] --> Q1{¿Hay uv.lock<br/>o pyproject.toml?}
    Q1 -- Sí --> R1["uv sync"]
    Q1 -- No --> Q2{¿Hay requirements.txt?}
    Q2 -- Sí --> R2["uv venv<br/>uv pip install -r requirements.txt"]
    Q2 -- No --> R3[Leer el código:<br/>buscar los import<br/>y armar la lista]
```

La idea: si hay `pyproject.toml` (y mejor aún `uv.lock`), `uv sync` hace todo. Si solo hay `requirements.txt`, usás la interfaz de compatibilidad con pip de uv. Si no hay nada, toca detective (y después vas a dejar el proyecto mejor de lo que lo encontraste).

### 4.4. Diagnóstico: leer el error, formular hipótesis

El método es siempre el mismo, y es lo más valioso de este encuentro:

1. **Leé el error de abajo hacia arriba.** La última línea dice *qué* pasó; las de arriba dicen *dónde*.
2. **Copiá el mensaje textual**, no lo parafrasees.
3. **Formulá una hipótesis** ("creo que falta instalar X"). Una sola.
4. **Probá la hipótesis** con un comando que la confirme o la descarte.
5. Si se confirma, arreglá. Si no, volvé al paso 3 con otra hipótesis.

> Analogía: es el médico y el síntoma. No te da el remedio por intuición; te pregunta, hace una prueba y recién ahí receta. Y nunca cambies tres cosas a la vez: si anda, no sabés cuál lo arregló.

---

## 5. Paso a paso guiado

### Paso 1: leer antes de tocar

Clonamos y **miramos**, todavía sin ejecutar nada:

```bash
git clone https://github.com/USUARIO/tp-biblioteca.git
cd tp-biblioteca
ls -a
```

(En PowerShell, `ls` también funciona; para ver archivos ocultos usá `ls -Force`.)

Salida esperada:

```text
.git  .gitignore  README.md  main.py  requirements.txt  src  tests
```

Qué significa: hay `requirements.txt` pero **no** hay `pyproject.toml` ni `uv.lock`. Ya sabemos por qué rama del árbol vamos. Ahora el README:

```bash
cat README.md
```

Salida esperada:

```text
# TP Biblioteca
Programa que analiza libros.
Correr con python main.py
```

Qué significa: el README existe pero no dice qué Python, ni cómo instalar, ni dónde están los datos. Anotá las preguntas que te quedan; después las contestamos.

Miramos las dependencias y el código de arranque:

```bash
cat requirements.txt
head -n 15 main.py
```

```text
pandas
matplotlib
```

```python
import pandas as pd
from src.estadisticas import resumen

DATOS = "C:/Users/Marcos/Desktop/tp/data/libros.csv"

def main():
    df = pd.read_csv(DATOS)
    print(resumen(df))
```

Ojo con esas dos líneas: ya vemos a ojo un problema (`DATOS` es una ruta absoluta de la computadora de Marcos). Anotalo, pero no lo arregles todavía: primero reproducimos.

> **Tip de terminal:** `cat archivo` imprime todo, `head -n 15 archivo` solo las primeras 15 líneas y `less archivo` te deja navegar (salís con `q`). En PowerShell, `Get-Content archivo -TotalCount 15` hace lo del `head`.

### Paso 2: crear el entorno

Como hay `requirements.txt` y no hay `pyproject.toml`, vamos por la rama del medio del árbol:

```bash
uv venv
uv pip install -r requirements.txt
```

Salida esperada, aproximada:

```text
Using CPython 3.13.x interpreter at: /usr/bin/python3
Creating virtual environment at: .venv
Activate with: source .venv/bin/activate
Resolved 7 packages in 300ms
Installed 7 packages in 1.2s
 + matplotlib==3.10.x
 + numpy==2.x.y
 + pandas==2.x.y
 ...
```

Qué significa: `uv venv` creó la carpeta `.venv` (el entorno virtual del Encuentro 1) y `uv pip install -r` instaló la lista. Fijate que dice qué Python eligió: guardá ese dato.

Para correr sin activar el entorno, usá `uv run`:

```bash
uv run python main.py
```

Si preferís activarlo a mano como en el Encuentro 1:

```bash
source .venv/bin/activate        # Linux y macOS
.venv\Scripts\Activate.ps1       # Windows PowerShell
```

### Paso 3: primer error y primera hipótesis

```text
Traceback (most recent call last):
  File "main.py", line 12, in <module>
    main()
  File "main.py", line 8, in main
    df = pd.read_csv(DATOS)
  ...
FileNotFoundError: [Errno 2] No such file or directory: 'C:/Users/Marcos/Desktop/tp/data/libros.csv'
```

Leemos de abajo hacia arriba:

- **Última línea:** `FileNotFoundError ... 'C:/Users/Marcos/...'`. No encuentra un archivo.
- **Hipótesis:** la ruta es absoluta y pertenece a la máquina de Marcos. En la tuya no existe.
- **Prueba:** ¿existe el archivo dentro del repo?

```bash
ls data
```

```text
ls: cannot access 'data': No such file or directory
```

Nueva información: tampoco existe la carpeta `data/`. Segunda hipótesis: el CSV no se subió al repo (quizás está en `.gitignore`).

```bash
cat .gitignore
```

```text
.venv/
__pycache__/
data/
```

Confirmado: `data/` está ignorado, así que los datos nunca viajaron. Dos problemas distintos con el mismo síntoma:

1. La ruta es absoluta (frágil).
2. Los datos no están en el repo.

Esto es lo más común: **un síntoma, varias causas**. Por eso se arregla de a una.

### Paso 4: catálogo de errores típicos

Estos son los cuatro que vas a ver el 90% del tiempo.

#### a) `ModuleNotFoundError`

```text
ModuleNotFoundError: No module named 'pandas'
```

- **Significa:** Python no encuentra ese paquete **en el intérprete que está usando**.
- **Hipótesis 1:** nunca se instaló. **Hipótesis 2 (muy común):** se instaló, pero en *otro* Python (el del sistema) y estás corriendo el del entorno, o al revés.
- **Prueba:**

```bash
uv pip list
uv run python -c "import sys; print(sys.executable)"
```

La segunda línea debería imprimir una ruta que contiene `.venv`. Si no, no estás usando el entorno del proyecto.
- **Arreglo:** instalá con `uv pip install -r requirements.txt` y corré con `uv run python main.py`.
- **Ojo extra:** a veces el nombre del paquete no es el del `import`. `import cv2` se instala con `opencv-python`; `import sklearn` con `scikit-learn`; `import yaml` con `pyyaml`.

#### b) Versión de Python incompatible

```text
ERROR: Package 'tp-biblioteca' requires a different Python: 3.10.12 not in '>=3.12'
```

o, ya en ejecución:

```text
  File "main.py", line 5
    match comando:
          ^
SyntaxError: invalid syntax
```

- **Significa:** el proyecto usa una versión de Python que no es la tuya (`match` necesita 3.10 o más; otras cosas, 3.12).
- **Hipótesis:** el Python que eligió `uv` es más viejo o más nuevo que el que usó el autor.
- **Prueba:**

```bash
uv run python --version
cat .python-version
grep requires-python pyproject.toml
```

- **Arreglo con uv:** que descargue la versión pedida.

```bash
uv python install 3.12
uv venv --python 3.12
```

Si el repo tiene un archivo `.python-version`, `uv` lo respeta solo al crear el entorno, y si falta esa versión de Python en tu máquina la descarga cuando hace falta. Para ver qué hay instalado: `uv python list`. Para dejar fijada la versión en el proyecto: `uv python pin 3.12` (crea `.python-version`).

> **Ojo:** el error de versión puede aparecer disfrazado de otro. Una librería que "no se instala" muchas veces es una librería que todavía no soporta tu Python, por ejemplo uno muy nuevo. Antes de pelear con la librería, chequeá la versión.

#### c) Rutas absolutas

Ya lo vimos: `'C:/Users/Marcos/Desktop/...'`. En Linux o macOS aparece como `/home/marcos/...` o `/Users/marcos/...`.

- **Hipótesis:** el código tiene una ruta del disco del autor.
- **Prueba:** buscarlas todas de una vez.

```bash
grep -rn "C:/\|C:\\\\\|/home/\|/Users/" --include="*.py" .
```

(En PowerShell: `Get-ChildItem -Recurse -Filter *.py | Select-String "C:/|/home/|/Users/"`.)

- **Arreglo:** usar rutas **relativas al archivo**, con `pathlib`:

```python
from pathlib import Path

RAIZ = Path(__file__).resolve().parent
DATOS = RAIZ / "data" / "libros.csv"
```

`Path(__file__)` es la ubicación del script; `.parent` es su carpeta. Así funciona en cualquier máquina y desde cualquier directorio. Además `/` entre `Path` funciona igual en Windows, Linux y macOS.

#### d) Archivos de datos faltantes

```text
FileNotFoundError: [Errno 2] No such file or directory: '.../data/libros.csv'
```

- **Hipótesis:** el archivo no está en el repo (ignorado, muy pesado o nunca subido).
- **Prueba:** `git ls-files data` (¿git lo conoce?) y `cat .gitignore`.
- **Arreglo, según el caso:**
  - Si el dato es **chico y público**: subirlo al repo (sacar `data/` del `.gitignore`).
  - Si es **grande o privado**: no se sube; el README explica de dónde bajarlo y dónde ponerlo.
  - Si es **generable**: un script que lo genera (por ejemplo `python scripts/generar_datos.py`).
  - En todos los casos, el programa tiene que dar un **error claro** si falta, no un traceback críptico.

```python
if not DATOS.exists():
    raise SystemExit(f"Falta {DATOS}. Mirá el README, sección 'Datos'.")
```

> Si te quedás con una sola idea de este paso: nunca "arregles" una ruta absoluta poniendo *tu* ruta absoluta. Eso solo le cambia el problema de dueño.

### Paso 5: cuando el proyecto sí tiene `pyproject.toml` y `uv.lock`

En un proyecto armado con `uv`, todo se resume en **un comando**:

```bash
uv sync
```

Salida esperada:

```text
Using CPython 3.12.x
Creating virtual environment at: .venv
Resolved 12 packages in 5ms
Installed 12 packages in 800ms
 + pandas==2.2.x
 ...
```

Qué significa: `uv sync` crea `.venv` con la versión de Python correcta, e instala **exactamente** lo que dice `uv.lock`. Si no hay `.venv`, la crea. Después corrés:

```bash
uv run python main.py
```

`uv run` además verifica que el entorno esté al día con el lockfile antes de ejecutar, así que no hay que acordarse de nada.

Comparación rápida:

| Situación | Comando |
|---|---|
| Hay `pyproject.toml` / `uv.lock` | `uv sync` |
| Solo hay `requirements.txt` | `uv venv` + `uv pip install -r requirements.txt` |
| Falta la versión de Python | `uv python install 3.12` |
| Correr un script | `uv run python main.py` |

### Paso 6: arreglar y comprobar que anda

Con las hipótesis confirmadas, vamos a trabajar **en una rama**, no en `main` (Encuentro 2). Antes, por si no sos colaborador del repo, hacé un **fork** en GitHub (botón *Fork*) y cloná *tu* fork. Si el repo es tuyo, salteá el fork.

```bash
git switch -c mejora/reproducibilidad
```

```text
Switched to a new branch 'mejora/reproducibilidad'
```

Cambios mínimos, uno por vez, y probando cada uno:

1. **Ruta relativa** (código de la sección anterior en `main.py`).
2. **Datos:** agregamos un CSV de ejemplo chico y sacamos `data/` del `.gitignore`.
3. **Dependencias con `pyproject.toml`:** si no existe, lo generamos.

Para el punto 3 con uv:

```bash
uv init --bare
uv add pandas matplotlib
```

`uv init --bare` crea solo un `pyproject.toml` mínimo, sin ejemplos ni carpetas extra. `uv add` agrega las dependencias a ese archivo, actualiza `uv.lock` y sincroniza `.venv`. Después fijamos Python:

```bash
uv python pin 3.12
```

Comprobamos que el estado es el esperado:

```bash
git status --short
```

```text
 M .gitignore
 M main.py
?? .python-version
?? data/libros.csv
?? pyproject.toml
?? uv.lock
```

Y, lo más importante, **probamos desde cero**, como lo haría un desconocido. Borramos el entorno y reproducimos:

```bash
rm -rf .venv
uv sync
uv run python main.py
```

(En PowerShell: `Remove-Item -Recurse -Force .venv`.)

Si imprime el resumen de libros sin errores, el proyecto es reproducible. Esa prueba "borrar y rehacer" es tu mejor amiga.

> **Tip:** `uv.lock` y `.python-version` **se commitean**. `.venv/` **no** (por eso está en `.gitignore`). Analogía: se manda la receta, no la cocina.

### Paso 7: escribir un buen README

El README es la puerta de entrada. Un buen README responde tres preguntas, en este orden: **¿cómo instalo? ¿cómo corro? ¿cómo pruebo?** Plantilla:

````markdown
# TP Biblioteca

Analiza un CSV de libros y muestra estadísticas por autor y por año.

## Requisitos

- [uv](https://docs.astral.sh/uv/) instalado.
- Python 3.12 (uv lo descarga solo si falta).

## Instalación

```bash
git clone https://github.com/USUARIO/tp-biblioteca.git
cd tp-biblioteca
uv sync
```

## Cómo correr

```bash
uv run python main.py
```

Salida esperada:

```text
Libros: 120 | Autores: 45 | Año más frecuente: 2008
```

## Datos

El CSV de ejemplo está en `data/libros.csv`. Para usar otro archivo:
`uv run python main.py --datos ruta/a/otro.csv`.

## Cómo probar

```bash
uv run pytest
```

## Problemas frecuentes

- `ModuleNotFoundError`: corriste con `python` en vez de `uv run python`.
- `FileNotFoundError` sobre `libros.csv`: ejecutá desde la raíz del repo.
````

Checklist de calidad del README:

- ¿Un desconocido puede copiar y pegar los comandos y que ande?
- ¿Aclara la versión de Python?
- ¿Muestra **qué debería verse** al correr?
- ¿Dice dónde están los datos?
- ¿Dice cómo correr los tests?

> Prueba de fuego: pedile a un compañero que siga *solo* tu README, sin preguntarte nada. Donde se trabe, el README tiene un hueco.

![Captura real: GitHub muestra el README en la portada del repo. Es lo primero que lee quien llega a tu proyecto.](../capturas/03_github_repo.png)

### Paso 8: commits, push y pull request

Hacemos commits chicos y con mensaje claro (Encuentros 1 y 2):

```bash
git add main.py data/ .gitignore
git commit -m "Usa ruta relativa y agrega CSV de ejemplo"
git add pyproject.toml uv.lock .python-version
git commit -m "Declara dependencias con pyproject.toml y fija Python 3.12"
git add README.md
git commit -m "Reescribe README: instalacion, uso y pruebas"
```

Salida típica de cada commit:

```text
[mejora/reproducibilidad 3f2a1bc] Usa ruta relativa y agrega CSV de ejemplo
 3 files changed, 25 insertions(+), 2 deletions(-)
```

> **Tip de Vim:** si escribís `git commit` sin `-m`, se abre un editor (a menudo Vim). Escribí el mensaje con `i`, apretá `Esc`, y guardá y salí con `:wq`. Si te trabaste, mirá la chuleta `00_terminal_y_vim_supervivencia.md`.

Subimos la rama (Encuentro 3):

```bash
git push -u origin mejora/reproducibilidad
```

```text
remote: Create a pull request for 'mejora/reproducibilidad' on GitHub by visiting:
remote:      https://github.com/TU_USUARIO/tp-biblioteca/pull/new/mejora/reproducibilidad
```

Ahora el **pull request**. Dos caminos equivalentes:

**Desde la web:** abrí la URL que imprimió `git push` (o entrá al repo y apretá el banner amarillo *Compare & pull request*). Elegí la rama base (`main`) y tu rama, escribí título y descripción y apretá *Create pull request*.

**Desde la terminal con gh:**

```bash
gh pr create --base main --title "Hace el proyecto reproducible" --body-file pr.md
```

Una buena descripción de PR (guardala en `pr.md` o pegala en la web):

```markdown
## Qué cambia
- Ruta de datos relativa con pathlib (antes apuntaba a C:/Users/Marcos/...).
- Agrega data/libros.csv de ejemplo.
- Declara dependencias en pyproject.toml, con uv.lock y Python 3.12.
- README con instalación, uso y pruebas.

## Cómo probarlo
git switch mejora/reproducibilidad
uv sync
uv run python main.py
```

Qué significa cada parte: *qué cambia* le ahorra al dueño leer todo el diff; *cómo probarlo* le permite verificar en dos minutos. Un PR que se revisa fácil se acepta rápido.

> **Ojo:** `fatal: could not read Username` o `Permission denied (publickey)` al hacer push significa que no tenés permisos sobre ese repo o no configuraste la autenticación. Solución: hacé un fork, cloná tu fork y pusheá ahí; o corré `gh auth login`.

---

## 6. Recuadros de errores frecuentes

> **Ojo:** `error: externally-managed-environment` al usar `pip install` directo. El sistema protege su Python. No uses `--break-system-packages`: usá siempre un entorno (`uv venv` o `uv sync`).

> **Ojo:** `uv pip install` instala en el entorno activo o en el `.venv` que encuentre en el directorio actual o en uno superior. Si no hay ninguno, falla con un error de que no encuentra un entorno virtual: creá uno antes con `uv venv`.

> **Ojo:** `Failed to parse` o `No solution found when resolving dependencies` al hacer `uv sync`. Dos paquetes piden versiones incompatibles, o una librería no soporta tu Python. Leé qué paquete y qué versión nombra el mensaje, y probá con la versión de Python que pide el proyecto.

> **Ojo:** `uv.lock` aparece modificado después de `uv sync`. No es grave, pero revisá con `git diff uv.lock`: si cambió sin que tocaras dependencias, podría ser que alguien editó `pyproject.toml` sin relockear.

> **Tip de terminal:** `Ctrl+C` corta un programa que quedó colgado. Flecha arriba repite el comando anterior; `Ctrl+R` busca en el historial.

---

## 7. ¿Y los contenedores? (opcional)

Si todo esto de versiones, rutas y sistemas operativos te parece mucho, te cuento un secreto: hay una herramienta que lo evita **empaquetando todo el sistema**.

**Docker** funciona como un *contenedor de transporte marítimo*. En vez de mandar tu mercadería suelta y esperar que el barco tenga lugar, la metés en un contenedor estándar, cerrado y con todo adentro. Da igual si el puerto es Rosario o Rotterdam: el contenedor se abre igual.

En términos de software: una **imagen** es la receta congelada (Python, librerías, tu código) y un **contenedor** es esa imagen corriendo. Quien la recibe no instala nada de Python: solo necesita Docker.

Cuándo importa: cuando el proyecto necesita bases de datos, servicios o librerías del sistema operativo, y `uv` ya no alcanza. Para un TP de Python puro, `uv` + un buen README suele ser suficiente.

No lo vamos a enseñar acá. Si te dio curiosidad, está el material asincrónico: *(el docente indica el enlace del material de contenedores en el campus virtual)*. Para una primera mirada oficial: la guía "Get started" de Docker (ver referencias).

---

## 8. Ejercicios

### Básicos

1. **Detective de archivos.** Cloná el repo de práctica y, sin ejecutar nada, completá esta tabla: ¿qué archivos declaran dependencias?, ¿qué versión de Python se necesita?, ¿hay `uv.lock`? *Terminaste cuando* tenés las tres respuestas y la fuente (el archivo) de cada una.
   *Pista:* `ls -a`, `cat`, `grep requires-python`.
2. **Reproducir.** Dejá el proyecto corriendo con `uv`. *Terminaste cuando* `uv run python main.py` imprime el resumen sin errores en tu máquina.
   *Pista:* mirá el árbol de decisión de la sección 4.3.
3. **Diario de errores.** Anotá cada error que viste, con el mensaje textual, tu hipótesis y cómo la comprobaste. *Terminaste cuando* tenés al menos dos errores con su hipótesis confirmada o descartada.

### Intermedios

4. **Cazar rutas absolutas.** Buscá todas las rutas absolutas del código y reemplazalas por rutas relativas con `pathlib`. *Terminaste cuando* el programa corre desde otra carpeta (`cd ..` y `uv run python tp-biblioteca/main.py`).
   *Pista:* `Path(__file__).resolve().parent`.
5. **Pasar de requirements a pyproject.** Migrá las dependencias de `requirements.txt` a `pyproject.toml` con `uv`. *Terminaste cuando* existen `pyproject.toml`, `uv.lock` y `.python-version`, y borrar `.venv` + `uv sync` reproduce el entorno.
   *Pista:* `uv init --bare`, `uv add`, `uv python pin`.
6. **Error claro.** Hacé que, si falta el CSV, el programa muestre un mensaje entendible y salga, sin traceback. *Terminaste cuando* renombrando el CSV ves un mensaje que dice qué falta y dónde conseguirlo.

### Desafío

7. **PR completo.** En una rama, dejá el proyecto reproducible (ejercicios 4 a 6), reescribí el README con instalación, ejecución y pruebas, y abrí un pull request con buena descripción. Después pedile a un compañero que clone **tu rama** y siga **solo tu README**. *Terminaste cuando* tu compañero logra correr el proyecto sin hacerte ninguna pregunta, y el PR está abierto con "qué cambia" y "cómo probarlo".
   *Pista:* si se trabó en un paso, ese paso falta o está mal en el README.

---

## 9. Cierre integrador: mi proyecto es reproducible si...

Imprimí esta lista y pasala por cada TP antes de entregarlo.

- [ ] Un desconocido puede clonarlo y correrlo siguiendo **solo el README**.
- [ ] El README explica **cómo instalar, cómo correr y cómo probar**.
- [ ] Las dependencias están **declaradas** (`pyproject.toml` o `requirements.txt`), con versiones donde importa.
- [ ] Hay un `uv.lock` commiteado (o versiones fijadas) para que todos tengan lo mismo.
- [ ] La **versión de Python** está indicada (`requires-python` y/o `.python-version`).
- [ ] **No hay rutas absolutas** del disco de nadie en el código.
- [ ] Los **datos** necesarios están en el repo, o el README dice de dónde bajarlos y dónde ponerlos.
- [ ] El programa da **errores claros** si falta algo.
- [ ] `.venv/`, `__pycache__/` y secretos están en `.gitignore`; el `uv.lock` **no**.
- [ ] Probé **borrar `.venv` y reproducir desde cero** (`uv sync` y `uv run ...`) y anduvo.
- [ ] Los cambios viven en una rama y llegan por **pull request** con descripción.

Y la prueba final, la más honesta: ¿se lo pasarías a un compañero sin avisarle de nada? Si la respuesta es sí, ya no existe el "en mi máquina anda": ahora anda en *todas*.

---

## 10. Chuleta final

| Quiero... | Comando |
|---|---|
| Clonar un repo | `git clone URL` |
| Ver archivos ocultos | `ls -a` (PowerShell: `ls -Force`) |
| Instalar con pyproject / uv.lock | `uv sync` |
| Crear entorno | `uv venv` |
| Instalar desde requirements | `uv pip install -r requirements.txt` |
| Ver paquetes instalados | `uv pip list` |
| Instalar una versión de Python | `uv python install 3.12` |
| Ver versiones de Python | `uv python list` |
| Fijar la versión del proyecto | `uv python pin 3.12` |
| Crear pyproject mínimo | `uv init --bare` |
| Agregar una dependencia | `uv add paquete` |
| Correr un script | `uv run python main.py` |
| Correr tests | `uv run pytest` |
| Crear rama | `git switch -c nombre` |
| Subir rama | `git push -u origin nombre` |
| Crear PR desde terminal | `gh pr create --base main` |
| Reproducir desde cero | `rm -rf .venv && uv sync` |

---

## 11. Para seguir aprendiendo

Referencias consultadas para armar este cuadernillo (el texto es propio):

- uv, "Working on projects": <https://docs.astral.sh/uv/guides/projects/>
- uv, "Installing Python": <https://docs.astral.sh/uv/guides/install-python/>
- uv, "Compatibility with pip": <https://docs.astral.sh/uv/pip/compatibility/>
- uv, documentación general: <https://docs.astral.sh/uv/>
- GitHub Docs, "Crear una solicitud de extracción": <https://docs.github.com/es/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/creating-a-pull-request>
- GitHub CLI, manual de `gh pr create`: <https://cli.github.com/manual/gh_pr_create>
- Python, `pathlib`: <https://docs.python.org/3/library/pathlib.html>
- Docker, "Get started" (para la sección opcional): <https://docs.docker.com/get-started/>
