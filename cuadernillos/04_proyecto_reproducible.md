---
title: "Módulo 4: Me pasaron un proyecto y no corre"
subtitle: "Proyecto reproducible sobre un TP real: uv, README y pull request"
---

# Módulo 4: "Me pasaron un proyecto y no corre"

Integración sobre un TP real: reproducir un proyecto ajeno con `uv`, escribir un buen README y proponer una mejora por pull request.

Módulo 4 del material complementario de Programación 3, TUIA (FCEIA, UNR). Es autosuficiente: lo trabajás por tu cuenta, a tu ritmo, y traés tus dudas a la clase de consulta.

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

Al terminar este módulo vas a poder:

1. Leer un repositorio ajeno y **detectar cómo declara sus dependencias** (`requirements.txt`, `pyproject.toml`, `uv.lock`).
2. **Reproducir el entorno** con `uv` en pocos comandos, incluyendo la versión de Python correcta.
3. **Diagnosticar errores típicos** (`ModuleNotFoundError`, versión de Python incompatible, rutas absolutas, archivos de datos faltantes) leyendo el mensaje textual y formulando hipótesis.
4. **Escribir un README** que diga cómo instalar, cómo correr y cómo probar.
5. **Mejorar el proyecto en una rama** y proponer el cambio con un **pull request**.

Si algo no te sale, buscá el mensaje de error en el *Banco de dudas* antes de la consulta.

---

## 3. Antes de empezar

Este módulo integra todo lo anterior. Necesitás tener funcionando:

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

Para practicar se usa un repositorio de práctica (pedí el enlace en la clase de consulta), un TP ficticio llamado `tp-biblioteca` (un programa que lee un CSV de libros y muestra estadísticas). Tiene a propósito varios problemas. En esta guía lo llamamos `tp-biblioteca`; reemplazá la URL por la que te den.

> **Ojo:** nunca ejecutes código desconocido de internet en tu máquina sin mirarlo antes. Con un TP de práctica o de un compañero no hay problema, pero acostumbrate a *leer antes de correr*. Justamente de eso trata el primer paso.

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

> **Ejercicio 4.1 · Qué cambia con el tiempo.** Mirá otra vez el `requirements.txt` de arriba (`pandas>=2.0`, `matplotlib` y `requests==2.32.3`). Suponé que tu compañero lo armó hoy y vos clonás el repo dentro de seis meses, cuando ya salieron versiones nuevas de todo. Sin ejecutar nada, decí qué líneas te pueden instalar una versión distinta de la que usó él y cuáles no, y qué archivo del repo evitaría la diferencia. *Terminaste cuando* justificaste cada una de las tres líneas y nombraste el archivo.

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

> **Ejercicio 4.2 · Tres repos, tres comandos.** Recorriendo el árbol de decisión, elegí el comando de instalación para cada repo y justificá en una frase. Repo A: tiene `pyproject.toml` y `uv.lock`. Repo B: tiene solo `requirements.txt`. Repo C: tiene solo `main.py`, que empieza con `import numpy` e `import requests`. *Terminaste cuando* escribiste un comando (o una secuencia) por repo y explicaste por qué el C es el más trabajoso.

### 4.4. Diagnóstico: leer el error, formular hipótesis

El método es siempre el mismo, y es lo más valioso de este módulo:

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
Resolved 12 packages in 300ms
Installed 12 packages in 1.2s
 + matplotlib==3.x.y
 + numpy==2.x.y
 + pandas==3.x.y
 ...
```

Qué significa: `uv venv` creó la carpeta `.venv` (el entorno virtual del Módulo 1) y `uv pip install -r` instaló la lista. Fijate que dice qué Python eligió: guardá ese dato.

Para correr sin activar el entorno, usá `uv run`:

```bash
uv run python main.py
```

Si preferís activarlo a mano como en el Módulo 1:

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

> **Ejercicio 4.3 · Quién ignora a quién.** En el repo `tp-biblioteca`, y sin crear ni mover nada, usá comandos de Git para comprobar dos cosas: que Git no conoce ningún archivo dentro de `data/` y qué línea exacta de qué archivo ordena ignorarlo. *Terminaste cuando* tenés dos comandos y podés decir el nombre del archivo y el número de línea responsables.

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

> **Ejercicio 4.4 · Encontrá el error.** Una compañera ve `ModuleNotFoundError: No module named 'yaml'` y, muy segura, escribe `uv pip install yaml`. Le sale un error y no entiende por qué. Explicá qué le pasó y escribí el comando correcto. Probalo en una carpeta de prueba: `uv venv`, tu comando y `.venv/bin/python -c "import yaml"` (en Windows, `.venv\Scripts\python`). *Terminaste cuando* el `import yaml` no imprime ningún error.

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

> **Ejercicio 4.5 · Predecí antes de correr.** Guardá este script como `hola.py` dentro de una carpeta `p`, y creá una subcarpeta `p/otra`:
>
> ```python
> from pathlib import Path
>
> print(Path(__file__).resolve().parent)
> print(Path.cwd())
> ```
>
> Parado en `p/otra`, corrés `python ../hola.py`. Antes de ejecutar, escribí en un papel qué imprimen las dos líneas y por qué son distintas. *Terminaste cuando* anotaste tu predicción, ejecutaste y la comparaste con la salida real.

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
 + pandas==3.x.y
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

> **Ejercicio 4.6 · Reproducir desde cero.** En una carpeta de prueba, creá un proyecto con `uv init --no-package demo`, entrá y agregá `requests` con `uv add`. Después borrá `.venv`, reconstruilo con un solo comando y comprobá que `requests` se importa. *Terminaste cuando* `uv run python -c "import requests; print(requests.__version__)"` imprime una versión sin errores.

### Paso 6: arreglar y comprobar que anda

Con las hipótesis confirmadas, vamos a trabajar **en una rama**, no en `main` (Módulo 2). Antes, por si no sos colaborador del repo, hacé un **fork** en GitHub (botón *Fork*) y cloná *tu* fork. Si el repo es tuyo, salteá el fork.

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
?? data/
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

> **Ejercicio 4.7 · ¿Va al commit o no?** Para cada archivo decidí si se commitea y justificá: `uv.lock`, `.venv/`, `.python-version`, `data/libros.csv` (40 KB, datos públicos de ejemplo), `data/historico.csv` (900 MB) y `.env` (contiene un token de una API). *Terminaste cuando* tenés seis respuestas con su porqué, y para los que no se suben, qué hace el README o el `.gitignore` en su lugar.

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

> **Ejercicio 4.8 · README con huecos.** Leé este README y encontrá al menos cuatro cosas que le impedirían a un desconocido correr el proyecto:
>
> ```markdown
> # Mi TP
> Instalar: pip install pandas
> Correr: python main.py (con el CSV que tengo en el escritorio)
> ```
>
> *Terminaste cuando* listaste los huecos y reescribiste las dos líneas de instalación y ejecución con comandos de `uv`.

> Prueba de fuego: pedile a un compañero que siga *solo* tu README, sin preguntarte nada. Donde se trabe, el README tiene un hueco.

![Captura real: GitHub muestra el README en la portada del repo. Es lo primero que lee quien llega a tu proyecto.](../capturas/03_github_repo.png)

### Paso 8: commits, push y pull request

Hacemos commits chicos y con mensaje claro (Módulos 1 y 2):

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

> **Tip de Vim:** si escribís `git commit` sin `-m`, se abre un editor (a menudo Vim). Escribí el mensaje con `i`, apretá `Esc`, y guardá y salí con `:wq`. Si te trabaste, mirá el cuadernillo 00, *Terminal y Vim de supervivencia*.

Subimos la rama (Módulo 3):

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

4. **Cazar rutas absolutas.** Buscá todas las rutas absolutas del código y reemplazalas por rutas relativas con `pathlib`. *Terminaste cuando* el programa corre desde otra carpeta (`cd ..` y `uv run --project tp-biblioteca python tp-biblioteca/main.py`).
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

## 10. Referencia rápida de comandos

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

## 11. Soluciones

Probadas con `git` y `uv` reales en una carpeta temporal. Los números de versión cambian con el tiempo; lo que importa es la forma de la salida. Intentá resolver cada ejercicio antes de mirar acá: es como espiar la última página de la novela.

### Ejercicio 4.1

Las dos primeras líneas pueden cambiar; la tercera no.

- `pandas>=2.0`: "2.0 o más", así que dentro de seis meses podés recibir una versión mucho más nueva que la del autor.
- `matplotlib`: sin restricción, vale cualquier versión.
- `requests==2.32.3`: fija una única versión, siempre la misma.

El archivo que evita la diferencia es `uv.lock`, que guarda las versiones **exactas** de todo, incluidas las dependencias de las dependencias. Error típico: pensar que `pandas>=2.0` "fija" pandas; el `>=` es un piso, no un techo.

### Ejercicio 4.2

```bash
uv sync                                  # Repo A
uv venv                                  # Repo B
uv pip install -r requirements.txt       # Repo B
uv venv                                  # Repo C
uv pip install numpy requests            # Repo C
```

- A: hay `pyproject.toml` y `uv.lock`, así que `uv sync` crea `.venv` e instala exactamente lo del lockfile.
- B: no hay `pyproject.toml`, pero sí lista de paquetes; se usa la interfaz tipo pip.
- C: no hay ninguna lista. Hay que leer el código, buscar cada `import` y adivinar el nombre del paquete. Es el más trabajoso y el que más se equivoca. Lo recomendable es después declarar todo con `uv init --bare` y `uv add`.

Error típico: en el repo B usar `uv sync`, que falla porque no hay `pyproject.toml`.

### Ejercicio 4.3

```bash
git ls-files data
git check-ignore -v data/libros.csv
```

Salida esperada: el primer comando no imprime nada (Git no conoce ningún archivo de `data/`) y el segundo imprime:

```text
.gitignore:3:data/	data/libros.csv
```

Se lee `archivo:línea:patrón` y luego la ruta consultada: la línea 3 del `.gitignore`, con el patrón `data/`, ignora ese archivo. Error típico: creer que `git ls-files` vacío significa que la carpeta no existe; solo dice que no está versionada. Y `check-ignore` responde aunque el archivo todavía no exista.

### Ejercicio 4.4

```bash
uv venv
uv pip install pyyaml
.venv/bin/python -c "import yaml"
```

El primer intento da:

```text
error: No solution found when resolving dependencies
  cause: Because there are no versions of yaml and you require yaml, we can conclude that your requirements are unsatisfiable.
```

El nombre que se escribe en `import` (`yaml`) no es el nombre del paquete en PyPI (`pyyaml`), y en PyPI no existe un paquete llamado `yaml`. Con `pyyaml` instalado, el último comando termina sin imprimir nada: esa es la señal de éxito. Error típico: insistir con variantes al azar (`pip3 install yaml`) en vez de buscar el nombre del paquete.

### Ejercicio 4.5

```bash
mkdir -p p/otra
cd p/otra
python ../hola.py
```

Salida esperada (si `p` está en `/home/ana`):

```text
/home/ana/p
/home/ana/p/otra
```

La primera línea es la carpeta **del script** (`Path(__file__)`), siempre la misma. La segunda es la carpeta **desde donde lo ejecutaste** (`Path.cwd()`), que cambia con cada `cd`. Por eso la ruta de los datos se arma a partir de `__file__`. Error típico: usar una ruta relativa suelta como `"data/libros.csv"`, que se interpreta respecto de `cwd` y anda solo si corrés desde la raíz del repo.

### Ejercicio 4.6

```bash
uv init --no-package demo
cd demo
uv add requests
rm -rf .venv
uv sync
uv run python -c "import requests; print(requests.__version__)"
```

Salida esperada del `uv sync`, aproximada, y del último comando:

```text
Using CPython 3.12.x
Creating virtual environment at: .venv
Resolved 6 packages in 1ms
Installed 5 packages in 14ms
 + certifi==2026.x.y
 + charset-normalizer==3.x.y
 + idna==3.x
 + requests==2.x.y
 + urllib3==2.x.y
2.x.y
```

`uv sync` reconstruyó el entorno leyendo `pyproject.toml` y `uv.lock`; no hizo falta recordar nada. En PowerShell el borrado es `Remove-Item -Recurse -Force .venv`. Error típico: correr `uv add` fuera de un proyecto, que da ``error: No `pyproject.toml` found in current directory or any parent directory``. La solución es entrar a la carpeta del proyecto.

### Ejercicio 4.7

- `uv.lock`: **sí**. Garantiza las mismas versiones para todos.
- `.venv/`: **no**. Es enorme, depende de tu sistema operativo y se regenera con `uv sync`. Va en `.gitignore`.
- `.python-version`: **sí**. Es una línea y dice con qué Python anda el proyecto.
- `data/libros.csv` (40 KB, público): **sí**. Es chico y hace que el proyecto corra sin pasos extra.
- `data/historico.csv` (900 MB): **no**. Va en `.gitignore` y el README dice de dónde bajarlo y en qué carpeta ponerlo.
- `.env` con un token: **nunca**. Va en `.gitignore`; en el repo se sube a lo sumo un `.env.example` sin valores reales.

Error típico: sacar `data/` entero del `.gitignore` para subir el CSV chico y, sin querer, subir también el de 900 MB. Y lo peor: un token que ya se subió queda en el historial aunque lo borres después; hay que revocarlo.

### Ejercicio 4.8

Huecos posibles:

1. Dice `pip install pandas`: instala en el Python del sistema, no en un entorno, y no hay versión ni lista completa.
2. Falta `matplotlib` y cualquier otra dependencia.
3. No indica la versión de Python.
4. No dice cómo obtener el repo (`git clone`).
5. El CSV está "en el escritorio" de quien escribió el README, o sea, en ningún lado útil.
6. No dice qué debería verse al correr ni cómo probar.

Versión corregida de las dos líneas:

````markdown
Instalar: `uv sync` (necesita uv; descarga Python 3.12 si falta)
Correr: `uv run python main.py` (usa `data/libros.csv`, incluido en el repo)
````

Error típico: arreglar el README con comandos que funcionan solo en tu máquina. Probalo siempre desde una carpeta nueva.

### Ejercicios graduados: Detective de archivos

```bash
git clone https://github.com/USUARIO/tp-biblioteca.git
cd tp-biblioteca
ls -a
cat requirements.txt
grep requires-python pyproject.toml
cat .python-version
```

Salida esperada, en el mismo orden:

```text
.  ..  .git  .gitignore  README.md  main.py  requirements.txt  src  tests
pandas
matplotlib
grep: pyproject.toml: No such file or directory
cat: .python-version: No such file or directory
```

Respuestas con su fuente:

- Dependencias: `requirements.txt` (`pandas` y `matplotlib`, sin versiones).
- Versión de Python: **no está declarada** (no hay `pyproject.toml` ni `.python-version`). Habrá que averiguarla o fijarla.
- `uv.lock`: no hay (se ve en `ls -a`).

Los errores de `grep` y `cat` son parte de la respuesta: confirman que esos archivos no existen. Error típico: ejecutar `python main.py` "para ver qué pasa" antes de leer. Primero se lee.

### Ejercicios graduados: Reproducir

```bash
uv venv
uv pip install -r requirements.txt
uv run python main.py
```

Salida esperada: los dos primeros comandos terminan bien (ver el Paso 2). El tercero, en el repo tal como llega, termina con:

```text
FileNotFoundError: [Errno 2] No such file or directory: 'C:/Users/Marcos/Desktop/tp/data/libros.csv'
```

Entorno y dependencias quedaron bien, pero el resumen recién aparece cuando arreglás la ruta (ejercicio 4) y conseguís el CSV (Paso 6). Una vez hecho, imprime algo como:

```text
Libros: 5 | Autores: 2 | Año más frecuente: 1944
```

Error típico: correr `python main.py` en vez de `uv run python main.py`, y que Python use el del sistema, sin las librerías.

### Ejercicios graduados: Diario de errores

Ejemplo de diario, con los errores de este repo:

| Mensaje textual | Hipótesis | Prueba | Resultado |
|---|---|---|---|
| `FileNotFoundError: ... 'C:/Users/Marcos/Desktop/tp/data/libros.csv'` | La ruta es absoluta y de otra máquina | `grep -rn "C:/" --include="*.py" --exclude-dir=.venv .` | Confirmada: `main.py:4` |
| Mismo error, tras arreglar la ruta | El CSV no está en el repo | `ls data` y `git check-ignore -v data/libros.csv` | Confirmada: `data/` en `.gitignore` |
| `ModuleNotFoundError: No module named 'pandas'` (al correr con el Python del sistema) | Se corre fuera del entorno | `uv run python -c "import sys; print(sys.executable)"` | Descartada con `uv run`: la ruta contiene `.venv` |

Con dos filas completas y verificadas ya cumplís. Error típico: anotar "no andaba, lo arreglé" sin el mensaje textual ni la prueba.

### Ejercicios graduados: Cazar rutas absolutas

```bash
grep -rn "C:/\|/home/\|/Users/" --include="*.py" --exclude-dir=.venv .
```

```text
./main.py:4:DATOS = "C:/Users/Marcos/Desktop/tp/data/libros.csv"
```

(`--exclude-dir=.venv` evita que busque dentro de las librerías instaladas.) Cambio en `main.py`:

```python
from pathlib import Path

RAIZ = Path(__file__).resolve().parent
DATOS = RAIZ / "data" / "libros.csv"
```

Para probar desde otra carpeta, con el CSV ya en `data/`:

```bash
cd ..
uv run --project tp-biblioteca python tp-biblioteca/main.py
```

```text
Libros: 5 | Autores: 2 | Año más frecuente: 1944
```

`--project` le dice a `uv` qué entorno usar aunque estés afuera del repo. Error típico: correr `python tp-biblioteca/main.py` con el Python del sistema, que da `ModuleNotFoundError: No module named 'pandas'`. No es un problema de la ruta sino del entorno.

### Ejercicios graduados: Pasar de requirements a pyproject

```bash
rm -rf .venv
uv init --bare
uv add pandas matplotlib
uv python pin 3.12
rm -rf .venv
uv sync
uv run python main.py
```

`uv init --bare` imprime ``Initialized project `tp-biblioteca` `` y `uv python pin 3.12` imprime ``Pinned `.python-version` to `3.12` ``. El `pyproject.toml` resultante:

```text
[project]
name = "tp-biblioteca"
version = "0.1.0"
requires-python = ">=3.12"
dependencies = [
    "matplotlib>=3.x.y",
    "pandas>=3.x.y",
]
```

Y `git status --short` muestra los archivos nuevos (`.python-version`, `pyproject.toml`, `uv.lock`) además de lo ya modificado. El `requirements.txt` puede quedar o borrarse, pero dos listas distintas se desincronizan: conviene dejar una sola. Error típico: `uv add` antes de `uv init --bare`, que da ``error: No `pyproject.toml` found in current directory or any parent directory``.

### Ejercicios graduados: Error claro

En `main.py`, antes de leer el CSV:

```python
def main():
    if not DATOS.exists():
        raise SystemExit(f"Falta {DATOS}. Mirá el README, sección 'Datos'.")
    df = pd.read_csv(DATOS)
    print(resumen(df))
```

Para probarlo, renombrá el CSV y corré:

```bash
mv data/libros.csv data/x.csv
uv run python main.py
echo $?
mv data/x.csv data/libros.csv
```

```text
Falta /home/ana/tp-biblioteca/data/libros.csv. Mirá el README, sección 'Datos'.
1
```

Un mensaje en una línea, sin traceback, y código de salida 1 (error). No te olvides del último `mv`, que deja el CSV en su lugar. Error típico: hacer solo `print(...)` sin salir; el programa sigue y vuelve el traceback de siempre.

### Ejercicios graduados: PR completo

```bash
git switch -c mejora/reproducibilidad
git add main.py data/ .gitignore
git commit -m "Usa ruta relativa y agrega CSV de ejemplo"
git add pyproject.toml uv.lock .python-version
git commit -m "Declara dependencias con pyproject.toml y fija Python 3.12"
git add README.md
git commit -m "Reescribe README: instalacion, uso y pruebas"
git push -u origin mejora/reproducibilidad
gh pr create --base main --title "Hace el proyecto reproducible" --body-file pr.md
```

Salida esperada del push:

```text
branch 'mejora/reproducibilidad' set up to track 'origin/mejora/reproducibilidad'.
```

(contra GitHub, además, imprime la URL para abrir el PR). `gh pr create` devuelve la URL del pull request. El `pr.md` es el de la sección 5, con "Qué cambia" y "Cómo probarlo". Para el chequeo con tu compañero: que haga `git switch mejora/reproducibilidad` en su clon, `uv sync` y `uv run python main.py` siguiendo **solo** tu README. Error típico: commitear antes de `git switch -c` y quedar con los commits en `main`; el `git push -u origin mejora/reproducibilidad` entonces falla con ``error: src refspec mejora/reproducibilidad does not match any``. Y si en `git add` te olvidás de `data/`, tu compañero va a ver el `FileNotFoundError` claro del ejercicio anterior.

---

## 12. Para seguir aprendiendo

Referencias consultadas para armar este cuadernillo (el texto es propio):

- uv, "Working on projects": <https://docs.astral.sh/uv/guides/projects/>
- uv, "Installing Python": <https://docs.astral.sh/uv/guides/install-python/>
- uv, "Compatibility with pip": <https://docs.astral.sh/uv/pip/compatibility/>
- uv, documentación general: <https://docs.astral.sh/uv/>
- GitHub Docs, "Crear una solicitud de extracción": <https://docs.github.com/es/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/creating-a-pull-request>
- GitHub CLI, manual de `gh pr create`: <https://cli.github.com/manual/gh_pr_create>
- Python, `pathlib`: <https://docs.python.org/3/library/pathlib.html>
- Docker, "Get started" (para la sección opcional): <https://docs.docker.com/get-started/>
