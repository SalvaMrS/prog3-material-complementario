---
title: "Módulo 4: Me pasaron un proyecto y no corre"
subtitle: "Proyecto reproducible sobre un TP real: uv, README y pull request"
---

# Módulo 4: "Me pasaron un proyecto y no corre"

Integración sobre un TP real: reproducir un proyecto ajeno con `uv`, escribir un buen README y proponer una mejora por pull request.

Módulo 4 del material complementario de Programación 3, TUIA (FCEIA, UNR). Es autosuficiente: lo trabajás por tu cuenta, a tu ritmo, y traés tus dudas a la clase de consulta.

---

## 1. Problema de arranque

Es martes a la noche. Un compañero de cursada, Lucas, te pasa el enlace de su TP de Programación 3 en GitHub:

> "Fijate vos, en mi máquina anda perfecto."

Clonás el repo y no hay README. Nadie te explica cómo instalarlo, cómo correrlo ni con qué Python. Tenés que investigarlo como un detective: mirar qué archivos hay, leer el historial y el código antes de ejecutar nada.

Cuando por fin escribís `python main.py`, la terminal te devuelve esto:

```text
Traceback (most recent call last):
  File "main.py", line 15, in <module>
    main()
  File "main.py", line 7, in main
    with open(DATOS, newline="", encoding="utf-8") as archivo:
FileNotFoundError: [Errno 2] No such file or directory: 'C:/Users/Lucas/Desktop/libros.csv'
```

El código busca un archivo en el escritorio de Lucas. Lo arreglás y aparece otro error: falta una librería. Lo arreglás y aparece un tercero, y después un cuarto. A la hora y media estás pensando en dedicarte a la apicultura.

Esto le pasa a todo el mundo, y casi nunca es culpa de nadie en particular: el proyecto funciona en *una* máquina porque esa máquina tiene un montón de cosas que nadie anotó (carpetas, archivos, librerías, una versión de Python).

Hoy vamos a aprender a hacer **dos cosas**:

1. Cuando te pasan un proyecto ajeno, **reproducirlo** de forma metódica, sin adivinar.
2. Cuando vos pasás un proyecto, **dejarlo reproducible** para que a nadie le pase lo de arriba.

> Un proyecto reproducible es como una receta de cocina bien escrita: ingredientes con cantidades, pasos en orden y tiempo de horno. "Hacé una torta como la de mi abuela" no es una receta.

---

## 2. Qué vas a lograr

Al terminar este módulo vas a poder:

1. Leer un repositorio ajeno y **detectar cómo declara sus dependencias** (`requirements.txt`, `pyproject.toml`, `uv.lock`).
2. **Reproducir el entorno** con `uv` en pocos comandos, incluyendo la versión de Python correcta.
3. **Diagnosticar errores típicos** (rutas absolutas, archivos de datos faltantes, `ModuleNotFoundError`, versión de Python incompatible) leyendo el mensaje textual y formulando hipótesis.
4. **Escribir un README** que diga cómo instalar, cómo correr y cómo probar.
5. **Mejorar el proyecto en una rama** y proponer el cambio con un **pull request**.

Si algo no te sale, buscá el mensaje de error en el *Banco de dudas* antes de la consulta.

### Mapa del módulo

La problemática de este módulo: **te pasan un proyecto que "en mi máquina anda" y no corre en la tuya, y tenés que reproducirlo y dejarlo reproducible sin adivinar**. La dividimos en cinco problemas.

| Problema | Dónde se ve | Ejercicios |
|---|---|---|
| 1. Saber qué declara el proyecto y cómo instalarlo | Secciones 4.2 y 4.3 | 4.1, 4.2 y graduados 1 y 2 |
| 2. Leer cada error y formular una hipótesis | Pasos 2, 3 y 4 | 4.3, 4.4 y graduado 3 |
| 3. Arreglar rutas y datos que no viajan | Pasos 2 y 5 | 4.5 y graduados 4 y 6 |
| 4. Declarar dependencias y decidir qué se commitea | Paso 6 | 4.6, 4.7 y graduado 5 |
| 5. Documentar y proponer el cambio | Pasos 7 y 8 | 4.8 y graduado 7 |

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

Para practicar se usa un repositorio de práctica (pedí el enlace en la clase de consulta), un TP ficticio llamado `tp-biblioteca`, de un compañero imaginario, Lucas (un programa que lee un CSV de libros y muestra estadísticas). No trae README y tiene a propósito varios problemas.

En esta guía lo llamamos `tp-biblioteca`; reemplazá la URL por la que te den.

> **Ojo:** leer antes de correr.
>
> - Nunca ejecutes código desconocido de internet en tu máquina sin mirarlo antes.
> - Con un TP de práctica o de un compañero no hay problema, pero acostumbrate a *leer antes de correr*.
> - De eso trata el primer paso.

---

## 4. Conceptos

### 4.1. Por qué "en mi máquina anda"

El porqué del "en mi máquina anda" ya lo vimos en el Módulo 1 (sección 1, *Problema de arranque*, y su mapa del módulo), así que no lo repetimos acá.

Lo que importa para este módulo es qué hay que recrear en otra máquina:

- La versión de Python.
- Las librerías y sus versiones.
- Los archivos de datos.
- Las rutas del sistema.
- Las variables de entorno.

Reproducir un proyecto es **recrear esas cinco cosas**. Cuando no hay README, cada una es una pista que hay que encontrar leyendo el repo.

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

> **Ejercicio 4.1 · Qué cambia con el tiempo**
>
> **Situación.** Tu compañero armó hoy el `requirements.txt` de arriba y vos clonás el repo dentro de seis meses, cuando ya salieron versiones nuevas de todo. Es el problema 1 del mapa: saber qué declara el proyecto.
>
> **Necesitás.** El `requirements.txt` de la sección 4.2 (`pandas>=2.0`, `matplotlib` y `requests==2.32.3`). No hay que ejecutar nada.
>
> **Hacé esto:**
>
> - **a)** Predecí si `pandas>=2.0` te puede instalar una versión distinta de la de tu compañero.
> - **b)** Predecí lo mismo para `matplotlib`.
> - **c)** Predecí lo mismo para `requests==2.32.3`.
> - **d)** Nombrá el archivo del repo que evitaría la diferencia.
>
> **Terminaste cuando** justificaste cada una de las tres líneas y nombraste el archivo.
>
> **Si te trabás:** fijate qué dice el signo después del nombre (`>=`, `==` o nada).

### 4.3. Árbol de decisión: ¿cómo lo instalo?

```mermaid
flowchart TD
    S[Clonaste el repo] --> Q1{¿Hay uv.lock<br/>o pyproject.toml?}
    Q1 -- Sí --> R1["uv sync"]
    Q1 -- No --> Q2{¿Hay requirements.txt?}
    Q2 -- Sí --> R2["uv venv<br/>uv pip install -r requirements.txt"]
    Q2 -- No --> R3[Leer el código:<br/>buscar los import<br/>y armar la lista]
```

La idea, en tres casos:

- Si hay `pyproject.toml` (y mejor aún `uv.lock`), `uv sync` hace todo.
- Si solo hay `requirements.txt`, usás la interfaz de compatibilidad con pip de uv.
- Si no hay nada, toca detective, como en el proyecto de Lucas: leés los `import` del código y armás la lista (y después dejás el proyecto mejor de lo que lo encontraste).

> **Ejercicio 4.2 · Tres repos, tres comandos**
>
> **Situación.** Llegan tres repos distintos y cada uno se instala diferente. Es el problema 1 del mapa: elegir el camino del árbol de decisión.
>
> **Necesitás.** El árbol de decisión de arriba. Repo A: tiene `pyproject.toml` y `uv.lock`. Repo B: tiene solo `requirements.txt`. Repo C: tiene solo `main.py`, que empieza con `import numpy` e `import requests`.
>
> **Hacé esto:**
>
> - **a)** Elegí el comando (o la secuencia) para el repo A y justificalo en una frase.
> - **b)** Elegí el comando para el repo B y justificalo.
> - **c)** Elegí el comando para el repo C y justificalo.
> - **d)** Explicá por qué el C es el más trabajoso.
>
> **Terminaste cuando** escribiste un comando (o una secuencia) por repo y explicaste por qué el C es el más trabajoso.
>
> **Si te trabás:** empezá por la pregunta del árbol: ¿hay `uv.lock` o `pyproject.toml`?

### 4.4. Diagnóstico: leer el error, formular hipótesis

El método es siempre el mismo, y es lo más valioso de este módulo. Los pasos:

1. **Leé el error de abajo hacia arriba.** La última línea dice *qué* pasó; las de arriba dicen *dónde*.
2. **Copiá el mensaje textual**, no lo parafrasees.
3. **Formulá una hipótesis** ("creo que falta instalar X"). Una sola.
4. **Probá la hipótesis** con un comando que la confirme o la descarte.
5. Si se confirma, arreglá. Si no, volvé al paso 3 con otra hipótesis.

```mermaid
flowchart TD
    E[Aparece un error] --> L[Leer la última línea<br/>y copiar el mensaje]
    L --> H[Formular UNA hipótesis]
    H --> P[Probarla con un comando]
    P --> Q{¿Se confirma?}
    Q -- Sí --> A[Arreglar un solo cambio]
    A --> C[Correr de nuevo]
    C --> N{¿Otro error?}
    N -- Sí --> E
    N -- No --> F[Listo: reproducido]
    Q -- No --> H
```

> Analogía: es el médico y el síntoma. No te da el remedio por intuición; te pregunta, hace una prueba y recién ahí receta. Y nunca cambies tres cosas a la vez: si anda, no sabés cuál lo arregló.

---

## 5. Paso a paso guiado

Seguimos el orden de un detective: primero leer sin tocar, después atender los errores **en el orden en que aparecen** (ruta, dependencias, versión de Python) y recién al final documentar y proponer el cambio.

### Paso 1: leer antes de tocar

Clonamos y **miramos**, todavía sin ejecutar nada. No hay README, así que la única fuente de información es el propio repo:

```bash
git clone https://github.com/USUARIO/tp-biblioteca.git
cd tp-biblioteca
ls -a
```

(En PowerShell, `ls` también funciona; para ver archivos ocultos usá `ls -Force`.)

Salida esperada:

```text
.  ..  .git  .gitignore  main.py  src  tests
```

Qué significa: no hay `README.md`, ni `requirements.txt`, ni `pyproject.toml`, ni `uv.lock`, ni `.python-version`. En el árbol de la sección 4.3 caemos en la última rama: hay que leer el código y deducir qué hace falta.

El historial cuenta la historia del proyecto:

```bash
git log --oneline
```

```text
192eb61 Paso a Python 3.12 en mi compu
12f61ae Uso StrEnum para las columnas
d2258a9 Agrega estadisticas con pandas
21ac3aa Primer commit del TP
```

Qué significa: ya hay una pista de versión ("Python 3.12") y otra de dependencias ("pandas").

Ahora el código de arranque, los `import` de todo el proyecto y el `.gitignore`:

```bash
cat main.py
grep -rn "import" --include="*.py" .
cat .gitignore
```

```python
import csv

DATOS = "C:/Users/Lucas/Desktop/libros.csv"


def main():
    with open(DATOS, newline="", encoding="utf-8") as archivo:
        filas = list(csv.DictReader(archivo))
    from src.estadisticas import resumen

    print(resumen(filas))
```

```text
./src/estadisticas.py:1:import pandas as pd
./src/estadisticas.py:2:from enum import StrEnum
./main.py:1:import csv
./main.py:9:    from src.estadisticas import resumen
./tests/test_estadisticas.py:1:from src.estadisticas import resumen
```

```text
.venv/
__pycache__/
data/
```

Lo que encontramos sin ejecutar nada:

- **Ruta absoluta:** `DATOS` apunta al escritorio de Lucas, una carpeta que en tu computadora no existe.
- **Datos que no viajan:** `data/` figura en el `.gitignore`, así que el CSV nunca llegó al repo.
- **Dependencias:** de todos los `import`, solo `pandas` viene de afuera; `csv` y `enum` son de la biblioteca estándar y `src` es el propio código.
- **Versión de Python:** no está declarada. `StrEnum` existe desde Python 3.11 y el historial dice 3.12.

Anotá estas cuatro pistas y no arregles nada todavía. Pandas se importa recién dentro de `main()`, después de leer el CSV: por eso el primer error va a ser el de la ruta y no el de la librería.

> **Tip de terminal:** tres formas de leer un archivo sin editarlo.
>
> - `cat archivo` imprime todo.
> - `head -n 15 archivo` imprime solo las primeras 15 líneas.
> - `less archivo` te deja navegar y salís con <kbd>q</kbd>.
> - En PowerShell, `Get-Content archivo -TotalCount 15` hace lo del `head`.

### Paso 2: primer error, la ruta absoluta

Ahora sí ejecutamos, con el Python que tengas a mano:

```bash
python main.py
```

```text
Traceback (most recent call last):
  File "main.py", line 15, in <module>
    main()
  File "main.py", line 7, in main
    with open(DATOS, newline="", encoding="utf-8") as archivo:
FileNotFoundError: [Errno 2] No such file or directory: 'C:/Users/Lucas/Desktop/libros.csv'
```

Leemos de abajo hacia arriba:

- **Última línea:** `FileNotFoundError ... 'C:/Users/Lucas/...'`. No encuentra un archivo.
- **Hipótesis:** la ruta es absoluta y pertenece a la máquina de Lucas. En la tuya no existe.
- **Prueba:** buscar todas las rutas de ese estilo y ver si el archivo existe dentro del repo.

```bash
grep -rn "C:/\|C:\\\\\|/home/\|/Users/" --include="*.py" .
ls data
```

(En PowerShell: `Get-ChildItem -Recurse -Filter *.py | Select-String "C:/|/home/|/Users/"`.)

```text
./main.py:3:DATOS = "C:/Users/Lucas/Desktop/libros.csv"
ls: cannot access 'data': No such file or directory
```

Dos problemas distintos con el mismo síntoma:

1. La ruta es absoluta (frágil).
2. Los datos no están en el repo: ya vimos que `data/` está en el `.gitignore`.

Esto es lo más común: **un síntoma, varias causas**. Por eso se arregla de a una.

> **Ejercicio 4.3 · Quién ignora a quién**
>
> **Situación.** Los datos nunca llegaron a tu clon y sospechás del `.gitignore`. Es el problema 2 del mapa: probar una hipótesis con un comando.
>
> **Necesitás.** El repo `tp-biblioteca` clonado. No crees ni muevas nada.
>
> **Hacé esto:**
>
> - **a)** Escribí un comando de Git que compruebe que Git no conoce ningún archivo dentro de `data/`.
> - **b)** Escribí un comando de Git que diga qué regla ignora `data/libros.csv`.
> - **c)** Leé la salida y decí el nombre del archivo y el número de línea responsables.
>
> **Terminaste cuando** tenés los dos comandos y podés decir el nombre del archivo y el número de línea responsables.
>
> **Si te trabás:** buscá en `git ls-files` y en `git check-ignore -v`.

Para poder seguir investigando, hacemos el arreglo mínimo **en una rama**, no en `main` (Módulo 2). Si no sos colaborador del repo, antes hacé un **fork** en GitHub (botón *Fork*) y cloná *tu* fork.

```bash
git switch -c mejora/reproducibilidad
```

```text
Switched to a new branch 'mejora/reproducibilidad'
```

Dos cambios, uno por vez:

1. En `main.py`, ruta relativa al archivo (la explicamos en el Paso 5):

```python
from pathlib import Path

DATOS = Path(__file__).resolve().parent / "data" / "libros.csv"
```

2. Un CSV chico de ejemplo en `data/libros.csv` (si podés, pedile el real a Lucas):

```bash
mkdir data
printf 'titulo,autor,anio\nEl tunel,Sabato,1948\nSobre heroes,Sabato,1961\nFicciones,Borges,1944\nEl Aleph,Borges,1944\nRayuela,Cortazar,1963\n' > data/libros.csv
```

> **Ojo:** `data/` sigue en el `.gitignore`.
>
> - El CSV existe en tu carpeta, pero Git todavía lo ignora.
> - Lo resolvemos en el Paso 6, antes de commitear.

### Paso 3: segundo error, faltan las dependencias

Volvemos a ejecutar:

```text
Traceback (most recent call last):
  File "main.py", line 16, in <module>
    main()
  File "main.py", line 10, in main
    from src.estadisticas import resumen
  File "src/estadisticas.py", line 1, in <module>
    import pandas as pd
ModuleNotFoundError: No module named 'pandas'
```

El error de la ruta desapareció y apareció el que estaba escondido atrás. Esto también es progreso.

- **Significa:** Python no encuentra ese paquete **en el intérprete que está usando**.
- **Hipótesis 1:** nunca se instaló. **Hipótesis 2 (muy común):** se instaló, pero en *otro* Python (el del sistema) y estás corriendo el del entorno, o al revés.
- **Prueba:** creamos un entorno propio para el proyecto y miramos qué hay adentro.

Como no hay `requirements.txt` ni `pyproject.toml`, vamos por la rama de abajo del árbol de la sección 4.3, con la lista de `import` que armamos en el Paso 1:

```bash
uv venv
uv pip list
uv run python -c "import sys; print(sys.executable)"
```

```text
Using CPython 3.9.x interpreter at: /usr/bin/python3
Creating virtual environment at: .venv
Activate with: source .venv/bin/activate
/home/ana/tp-biblioteca/.venv/bin/python
```

Qué significa: `uv venv` creó la carpeta `.venv` (el entorno virtual del Módulo 1) y eligió **Python 3.9**: guardá ese dato. `uv pip list` no mostró nada porque el entorno está vacío, y la ruta de `sys.executable` contiene `.venv`, así que estamos usando el entorno del proyecto.

Instalamos lo que deducimos de los `import`:

```bash
uv pip install pandas
```

```text
Installed 6 packages in 77ms
 + numpy==2.x.y
 + pandas==2.x.y
 ...
```

Para correr sin activar el entorno, usá `uv run`:

```bash
uv run python main.py
```

Si preferís activarlo a mano como en el Módulo 1:

```bash
source .venv/bin/activate        # Linux y macOS
.venv\Scripts\Activate.ps1       # Windows PowerShell
```

**Ojo extra:** a veces el nombre del paquete no es el del `import`. `import cv2` se instala con `opencv-python`; `import sklearn` con `scikit-learn`; `import yaml` con `pyyaml`.

> **Ejercicio 4.4 · Encontrá el error**
>
> **Situación.** Una compañera ve `ModuleNotFoundError: No module named 'yaml'` y, muy segura, escribe `uv pip install yaml`. Le sale un error y no entiende por qué. Es el problema 2 del mapa.
>
> **Necesitás.** Una carpeta de prueba vacía y `uv`.
>
> **Hacé esto:**
>
> - **a)** Creá un entorno con `uv venv`, corré el comando de tu compañera y leé el error.
> - **b)** Explicá qué le pasó.
> - **c)** Escribí el comando correcto e instalalo.
> - **d)** Comprobá con `.venv/bin/python -c "import yaml"` (en Windows, `.venv\Scripts\python`).
>
> **Terminaste cuando** el `import yaml` no imprime ningún error.
>
> **Si te trabás:** en PyPI el paquete que se importa como `yaml` se llama distinto.

### Paso 4: tercer problema, la versión de Python

Con pandas instalado, `uv run python main.py` muestra otro error:

```text
Traceback (most recent call last):
  ...
  File "src/estadisticas.py", line 2, in <module>
    from enum import StrEnum
ImportError: cannot import name 'StrEnum' from 'enum' (.../python3.9/enum.py)
```

- **Significa:** el proyecto usa algo que tu Python no tiene. `StrEnum` apareció en Python 3.11 y el entorno se creó con 3.9.
- **Hipótesis:** el Python que eligió `uv` es más viejo que el que usó Lucas.
- **Prueba:** ver qué versión estamos usando y si el repo declara alguna.

```bash
uv run python --version
cat .python-version
git log --oneline | grep -i python
```

```text
Python 3.9.25
cat: .python-version: No such file or directory
192eb61 Paso a Python 3.12 en mi compu
```

Qué significa: usamos 3.9, el repo no declara versión y el único dato está en un mensaje de commit. Por eso conviene dejarla escrita (Paso 6).

Arreglo con `uv`: que descargue la versión pedida y rehacemos el entorno.

```bash
uv python install 3.12
uv venv --clear --python 3.12
uv pip install pandas
uv run python main.py
```

```text
Libros: 5 | Autores: 3 | Año más frecuente: 1944
```

Llegamos al resultado. Si el repo tuviera un archivo `.python-version`, `uv` lo respetaría solo al crear el entorno y descargaría esa versión si falta.

Otras formas en las que se presenta el mismo problema:

```text
ERROR: Package 'tp-biblioteca' requires a different Python: 3.10.12 not in '>=3.12'
```

```text
  File "main.py", line 5
    match comando:
          ^
SyntaxError: invalid syntax
```

Para ver qué versiones hay instaladas: `uv python list`. Para dejar fijada la versión en el proyecto: `uv python pin 3.12` (crea `.python-version`).

> **Ojo:** el error de versión puede aparecer disfrazado de otro.
>
> - Una librería que "no se instala" muchas veces es una librería que todavía no soporta tu Python, por ejemplo uno muy nuevo.
> - Antes de pelear con la librería, chequeá la versión.

### Paso 5: rutas y datos que viajan bien

En el Paso 2 usamos `Path(__file__)` sin explicarlo. `Path(__file__)` es la ubicación del script y `.parent` es su carpeta:

```python
from pathlib import Path

RAIZ = Path(__file__).resolve().parent
DATOS = RAIZ / "data" / "libros.csv"
```

Así la ruta funciona en cualquier máquina y desde cualquier directorio. Además `/` entre `Path` funciona igual en Windows, Linux y macOS.

> **Ejercicio 4.5 · Predecí antes de correr**
>
> **Situación.** El `FileNotFoundError` del Paso 2 aparece solo según desde qué carpeta corrés el script. Es el problema 3 del mapa: rutas.
>
> **Necesitás.** Una carpeta `p` con este `hola.py` adentro y una subcarpeta `p/otra`:
>
> ```python
> from pathlib import Path
>
> print(Path(__file__).resolve().parent)
> print(Path.cwd())
> ```
>
> **Hacé esto:**
>
> - **a)** Parate en `p/otra` y predecí por escrito qué imprimen las dos líneas al correr `python ../hola.py`.
> - **b)** Ejecutá el comando.
> - **c)** Compará con tu predicción y explicá por qué las dos líneas son distintas.
>
> **Terminaste cuando** anotaste tu predicción, ejecutaste y la comparaste con la salida real.
>
> **Si te trabás:** una línea depende del archivo y la otra de dónde estás parado.

Con los datos hay que decidir según el caso:

- Si el dato es **chico y público**: subirlo al repo (sacar `data/` del `.gitignore`).
- Si es **grande o privado**: no se sube; el README explica de dónde bajarlo y dónde ponerlo.
- Si es **generable**: un script que lo genera (por ejemplo `python scripts/generar_datos.py`).
- En todos los casos, el programa tiene que dar un **error claro** si falta, no un traceback críptico.

```python
if not DATOS.exists():
    raise SystemExit(f"Falta {DATOS}. Mirá el README, sección 'Datos'.")
```

> Si te quedás con una sola idea de este paso: nunca "arregles" una ruta absoluta poniendo *tu* ruta absoluta. Eso solo le cambia el problema de dueño.

### Paso 6: dejar todo declarado y probar desde cero

Hasta acá armamos el entorno a mano. Para que cualquiera lo repita con **un comando**, lo declaramos en un proyecto de `uv`. Cuando el repo ya trae `pyproject.toml` y `uv.lock`, todo se resume en:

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

Qué significa: `uv sync` crea `.venv` con la versión de Python correcta, e instala **exactamente** lo que dice `uv.lock`. Si no hay `.venv`, la crea.

Después corrés:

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

> **Ejercicio 4.6 · Reproducir desde cero**
>
> **Situación.** Tu compañero dice que le anda y vos querés demostrar que el entorno se reconstruye sin recordar nada. Es el problema 4 del mapa.
>
> **Necesitás.** Una carpeta de prueba vacía y `uv`.
>
> **Hacé esto:**
>
> - **a)** Creá un proyecto con `uv init --no-package demo`, entrá y agregá `requests` con `uv add`.
> - **b)** Borrá `.venv`.
> - **c)** Reconstruilo con un solo comando.
> - **d)** Comprobá que `requests` se importa.
>
> **Terminaste cuando** `uv run python -c "import requests; print(requests.__version__)"` imprime una versión sin errores.
>
> **Si te trabás:** el comando del paso c) es el de la rama "hay `pyproject.toml`" del árbol.

Ahora lo hacemos en el proyecto de Lucas, que no tenía nada declarado. Seguimos en la rama `mejora/reproducibilidad`:

1. **Dependencias con `pyproject.toml`:** lo generamos.
2. **Python fijado:** `.python-version`.
3. **Datos:** sacamos `data/` del `.gitignore` para que el CSV de ejemplo viaje.

Para el punto 1 con uv:

```bash
uv init --bare
uv add pandas
```

`uv init --bare` crea solo un `pyproject.toml` mínimo, sin ejemplos ni carpetas extra. `uv add` agrega las dependencias a ese archivo, actualiza `uv.lock` y sincroniza `.venv`.

Después fijamos Python:

```bash
uv python pin 3.12
```

Para el punto 3, editá `.gitignore` y borrá la línea `data/`. Comprobamos que el estado es el esperado:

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

Si imprime el resumen de libros sin errores, el proyecto es reproducible.

Esa prueba "borrar y rehacer" es tu mejor amiga.

> **Tip:** qué se commitea y qué no.
>
> - `uv.lock` y `.python-version` **se commitean**.
> - `.venv/` **no** (por eso está en `.gitignore`).
> - Analogía: se manda la receta, no la cocina.

> **Ejercicio 4.7 · ¿Va al commit o no?**
>
> **Situación.** Vas a abrir el pull request y tenés que decidir qué archivos suben. Es el problema 4 del mapa.
>
> **Necesitás.** Esta lista: `uv.lock`, `.python-version`, `.venv/`, `data/libros.csv` (40 KB, datos públicos de ejemplo), `data/historico.csv` (900 MB) y `.env` (contiene un token de una API).
>
> **Hacé esto:**
>
> - **a)** Decidí si se commitean `uv.lock` y `.python-version`, y justificá.
> - **b)** Decidí lo mismo para `.venv/`.
> - **c)** Decidí lo mismo para los dos CSV.
> - **d)** Decidí lo mismo para `.env`.
> - **e)** Para los que no se suben, escribí qué hace el README o el `.gitignore` en su lugar.
>
> **Terminaste cuando** tenés seis respuestas con su porqué y, para los que no se suben, qué lo reemplaza.
>
> **Si te trabás:** preguntate si el archivo se puede regenerar, si pesa mucho y si es secreto.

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

El CSV de ejemplo está en `data/libros.csv` y viaja con el repo.

## Cómo probar

```bash
uv run python -m pytest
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

> **Ejercicio 4.8 · README con huecos**
>
> **Situación.** Un desconocido quiere correr tu proyecto y solo tiene este README. Es el problema 5 del mapa.
>
> **Necesitás.** Este README:
>
> ```markdown
> # Mi TP
> Instalar: pip install pandas
> Correr: python main.py (con el CSV que tengo en el escritorio)
> ```
>
> **Hacé esto:**
>
> - **a)** Listá al menos cuatro cosas que le impedirían a un desconocido correr el proyecto.
> - **b)** Reescribí la línea de instalación con un comando de `uv`.
> - **c)** Reescribí la línea de ejecución con un comando de `uv`.
>
> **Terminaste cuando** listaste los huecos y reescribiste las dos líneas con comandos de `uv`.
>
> **Si te trabás:** repasá el checklist de calidad del README.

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

> **Tip de Vim:** si escribís `git commit` sin `-m`, se abre un editor (a menudo Vim).
>
> - Pasá al modo **Insertar** con <kbd>i</kbd> y escribí el mensaje.
> - Volvé al modo **Normal** con `Esc`.
> - Guardá y salí con `:wq` (modo **Comando**).
> - Si te trabaste, mirá el cuadernillo 00, *Terminal y Vim de supervivencia*.

Subimos la rama (Módulo 3):

```bash
git push -u origin mejora/reproducibilidad
```

```text
remote: Create a pull request for 'mejora/reproducibilidad' on GitHub by visiting:
remote:      https://github.com/TU_USUARIO/tp-biblioteca/pull/new/mejora/reproducibilidad
```

Ahora el **pull request**. Dos caminos equivalentes:

**Desde la web:**

Abrí la URL que imprimió `git push` (o entrá al repo y apretá el banner amarillo *Compare & pull request*). Elegí la rama base (`main`) y tu rama, escribí título y descripción y apretá *Create pull request*.

**Desde la terminal con gh:**

El comando:

```bash
gh pr create --base main --title "Hace el proyecto reproducible" --body-file pr.md
```

Una buena descripción de PR (guardala en `pr.md` o pegala en la web):

```markdown
## Qué cambia
- Ruta de datos relativa con pathlib (antes apuntaba a C:/Users/Lucas/Desktop/...).
- Agrega data/libros.csv de ejemplo.
- Declara dependencias en pyproject.toml, con uv.lock y Python 3.12.
- README con instalación, uso y pruebas.

## Cómo probarlo
git switch mejora/reproducibilidad
uv sync
uv run python main.py
```

Qué significa cada parte:

- *Qué cambia* le ahorra al dueño leer todo el diff.
- *Cómo probarlo* le permite verificar en dos minutos.

Un PR que se revisa fácil se acepta rápido.

> **Ojo:** `fatal: could not read Username` o `Permission denied (publickey)` al hacer push.
>
> - Significa que no tenés permisos sobre ese repo o no configuraste la autenticación.
> - Solución 1: hacé un fork, cloná tu fork y pusheá ahí.
> - Solución 2: corré `gh auth login`.

---

## 6. Recuadros de errores frecuentes

> **Ojo:** `error: externally-managed-environment` al usar `pip install` directo.
>
> - El sistema protege su Python.
> - No uses `--break-system-packages`.
> - Usá siempre un entorno (`uv venv` o `uv sync`).

> **Ojo:** `uv pip install` falla porque no encuentra un entorno virtual.
>
> - Instala en el entorno activo o en el `.venv` del directorio actual o de uno superior.
> - Si no hay ninguno, da error.
> - Creá uno antes con `uv venv`.

> **Ojo:** `Failed to parse` o `No solution found when resolving dependencies` al hacer `uv sync`.
>
> - Dos paquetes piden versiones incompatibles, o una librería no soporta tu Python.
> - Leé qué paquete y qué versión nombra el mensaje.
> - Probá con la versión de Python que pide el proyecto.

> **Ojo:** `uv.lock` aparece modificado después de `uv sync`.
>
> - No es grave, pero revisá con `git diff uv.lock`.
> - Si cambió sin que tocaras dependencias, puede ser que alguien editó `pyproject.toml` sin relockear.

> **Tip de terminal:** tres atajos que ahorran tiempo.
>
> - `Ctrl+C` corta un programa que quedó colgado.
> - `↑` repite el comando anterior.
> - `Ctrl+R` busca en el historial.

---

## 7. ¿Y los contenedores? (opcional)

Si todo esto de versiones, rutas y sistemas operativos te parece mucho, te cuento un secreto: hay una herramienta que lo evita **empaquetando todo el sistema**.

**Docker** funciona como un *contenedor de transporte marítimo*. En vez de mandar tu mercadería suelta y esperar que el barco tenga lugar, la metés en un contenedor estándar, cerrado y con todo adentro.

Da igual si el puerto es Rosario o Rotterdam: el contenedor se abre igual.

En términos de software: una **imagen** es la receta congelada (Python, librerías, tu código) y un **contenedor** es esa imagen corriendo. Quien la recibe no instala nada de Python: solo necesita Docker.

Cuándo importa: cuando el proyecto necesita bases de datos, servicios o librerías del sistema operativo, y `uv` ya no alcanza. Para un TP de Python puro, `uv` + un buen README suele ser suficiente.

No lo vamos a enseñar acá.

Si te dio curiosidad, está el material asincrónico: *(el docente indica el enlace del material de contenedores en el campus virtual)*. Para una primera mirada oficial: la guía "Get started" de Docker (ver referencias).

---

## 8. Ejercicios

Cada ejercicio está dividido en subproblemas. Hacelos en orden y, si te trabás, mirá la pista antes que la solución.

### Básicos

1. **Detective de archivos.** Tenés el repo de práctica recién clonado, sin README, y no sabés qué declara.
   - **a)** Cloná el repo y listá todos los archivos, incluidos los ocultos.
   - **b)** Averiguá si hay algún archivo que declare las dependencias y, si no, cuáles se deducen de los `import`.
   - **c)** Averiguá qué versión de Python se necesita y si hay `uv.lock`.

   *Terminaste cuando* tenés las tres respuestas y la fuente (archivo, código o historial) de cada una.

   *Pista:* `ls -a`, `git log --oneline`, `grep -rn "import" --include="*.py" .`.

2. **Reproducir.** Querés correr el proyecto en tu máquina.
   - **a)** Creá el entorno con `uv`, con la versión de Python que corresponde.
   - **b)** Instalá las dependencias que encontraste en el ejercicio 1.
   - **c)** Corré el programa y leé el resultado.

   *Terminaste cuando* `uv run python main.py` imprime el resumen sin errores en tu máquina (para eso ya arreglaste la ruta y conseguiste el CSV: ejercicio 4 y Paso 2).

   *Pista:* mirá el árbol de decisión de la sección 4.3.

3. **Diario de errores.** Querés dejar registro de lo que te falló.
   - **a)** Copiá el mensaje textual del primer error y escribí una hipótesis.
   - **b)** Probala con un comando.
   - **c)** Anotá si se confirmó o se descartó y repetí con un segundo error.

   *Terminaste cuando* tenés al menos dos errores con su hipótesis confirmada o descartada.

   *Pista:* una hipótesis por vez.

### Intermedios

4. **Cazar rutas absolutas.** El proyecto tiene rutas del disco de su autor.
   - **a)** Buscá todas las rutas absolutas del código.
   - **b)** Reemplazalas por rutas relativas con `pathlib`.
   - **c)** Probá el programa desde otra carpeta.

   *Terminaste cuando* el programa corre desde otra carpeta (`cd ..` y `uv run --project tp-biblioteca python tp-biblioteca/main.py`).

   *Pista:* `Path(__file__).resolve().parent`.

5. **Declarar las dependencias en pyproject.** Querés una sola fuente de verdad para las dependencias.
   - **a)** Creá un `pyproject.toml` mínimo.
   - **b)** Agregá con `uv` las dependencias que deduciste de los `import`.
   - **c)** Fijá la versión de Python.
   - **d)** Borrá `.venv` y reconstruilo.

   *Terminaste cuando* existen `pyproject.toml`, `uv.lock` y `.python-version`, y borrar `.venv` y correr `uv sync` reproduce el entorno.

   *Pista:* `uv init --bare`, `uv add`, `uv python pin`.

6. **Error claro.** Hoy, si falta el CSV, ves un traceback críptico.
   - **a)** Agregá un chequeo que avise qué falta y dónde conseguirlo.
   - **b)** Renombrá el CSV y corré el programa.
   - **c)** Dejá el CSV en su lugar.

   *Terminaste cuando* renombrando el CSV ves un mensaje que dice qué falta y dónde conseguirlo, sin traceback.

   *Pista:* `SystemExit` con un mensaje.

### Desafío

7. **PR completo.** Querés proponer el arreglo al dueño del repo.
   - **a)** Creá una rama para el trabajo.
   - **b)** Dejá el proyecto reproducible (ejercicios 4 a 6), reescribí el README con instalación, ejecución y pruebas y hacé commits chicos.
   - **c)** Subí la rama.
   - **d)** Abrí un pull request con "qué cambia" y "cómo probarlo".
   - **e)** Pedile a un compañero que clone **tu rama** y siga **solo tu README**.

   *Terminaste cuando* tu compañero logra correr el proyecto sin hacerte ninguna pregunta, y el PR está abierto con "qué cambia" y "cómo probarlo".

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
| Correr tests | `uv run python -m pytest` |
| Crear rama | `git switch -c nombre` |
| Subir rama | `git push -u origin nombre` |
| Crear PR desde terminal | `gh pr create --base main` |
| Reproducir desde cero | `rm -rf .venv && uv sync` |

---

## 11. Soluciones

Probadas con `git` y `uv` reales en una carpeta temporal. Los números de versión cambian con el tiempo; lo que importa es la forma de la salida.

Intentá resolver cada ejercicio antes de mirar acá: es como espiar la última página de la novela.

### Ejercicio 4.1 · Qué cambia con el tiempo

**Idea.** `>=` es un piso, no un techo: solo `==` fija una versión, y el archivo que fija todo es `uv.lock`.

**Paso a) `pandas>=2.0`**

```text
pandas>=2.0
```

*Qué hace este paso:* significa "2.0 o más", así que dentro de seis meses podés recibir una versión mucho más nueva que la del autor. **Puede cambiar.**

**Paso b) `matplotlib`**

```text
matplotlib
```

*Qué hace este paso:* sin restricción vale cualquier versión. **Puede cambiar.**

**Paso c) `requests==2.32.3`**

```text
requests==2.32.3
```

*Qué hace este paso:* fija una única versión, siempre la misma. **No cambia.**

**Paso d) El archivo que evita la diferencia**

El archivo es `uv.lock`.

*Qué hace este paso:* guarda las versiones **exactas** de todo, incluidas las dependencias de las dependencias.

**Error típico.** Pensar que `pandas>=2.0` "fija" pandas.

**Para pensar.** Si `requests==2.32.3` fija su versión, ¿por qué igual conviene tener `uv.lock`?

### Ejercicio 4.2 · Tres repos, tres comandos

**Idea.** El árbol de decisión se recorre mirando qué archivos hay: primero `uv.lock` o `pyproject.toml`, después `requirements.txt`, y si no hay nada, el código.

**Paso a) Repo A**

```bash
uv sync
```

*Qué hace este paso:* hay `pyproject.toml` y `uv.lock`, así que `uv sync` crea `.venv` e instala exactamente lo del lockfile.

**Paso b) Repo B**

```bash
uv venv
uv pip install -r requirements.txt
```

*Qué hace este paso:* no hay `pyproject.toml`, pero sí una lista de paquetes; se usa la interfaz tipo pip de `uv`.

**Paso c) Repo C**

```bash
uv venv
uv pip install numpy requests
```

*Qué hace este paso:* no hay ninguna lista, así que leés el código, buscás cada `import` y deducís el paquete.

**Paso d) Por qué el C es el más trabajoso**

Hay que adivinar nombres de paquetes (el `import` no siempre coincide con el paquete) y versiones. Es el que más se equivoca.

*Qué hace este paso:* lo recomendable es después declarar todo con `uv init --bare` y `uv add`.

**Error típico.** En el repo B usar `uv sync`, que falla porque no hay `pyproject.toml`.

**Para pensar.** ¿Qué dejarías escrito en el repo C para que el próximo no repita el trabajo de detective?

### Ejercicio 4.3 · Quién ignora a quién

**Idea.** Git puede decirte qué conoce (`ls-files`) y qué regla ignora un archivo (`check-ignore -v`).

**Paso a) Comprobar que Git no conoce nada en `data/`**

```bash
git ls-files data
```

El comando no imprime nada.

*Qué hace este paso:* `git ls-files` lista los archivos que Git versiona; vacío significa que ninguno de `data/` está versionado.

**Paso b) Encontrar la regla que ignora**

```bash
git check-ignore -v data/libros.csv
```

```text
.gitignore:3:data/	data/libros.csv
```

*Qué hace este paso:* `-v` muestra la regla, y funciona aunque el archivo todavía no exista.

**Paso c) Leer la salida**

Se lee `archivo:línea:patrón` y luego la ruta consultada: la línea 3 del `.gitignore`, con el patrón `data/`, ignora ese archivo.

*Qué hace este paso:* el responsable es el archivo `.gitignore`, línea 3.

**Error típico.** Creer que `git ls-files` vacío significa que la carpeta no existe; solo dice que no está versionada.

**Para pensar.** Si el CSV pesa 40 KB y es público, ¿cómo cambiarías esa regla?

### Ejercicio 4.4 · Encontrá el error

**Idea.** El nombre que se escribe en `import` no siempre es el nombre del paquete en PyPI.

**Paso a) Reproducir el error**

```bash
uv venv
uv pip install yaml
```

```text
error: No solution found when resolving dependencies
  cause: Because there are no versions of yaml and you require yaml, we can conclude that your requirements are unsatisfiable.
```

*Qué hace este paso:* `uv venv` crea el entorno y el segundo comando intenta instalar un paquete que no existe con ese nombre.

**Paso b) Explicar qué pasó**

En PyPI no existe un paquete llamado `yaml`. El paquete se llama `pyyaml`, aunque se importe como `yaml`.

*Qué hace este paso:* el mensaje "there are no versions of yaml" es la pista: no encontró ese nombre.

**Paso c) Instalar con el nombre correcto**

```bash
uv pip install pyyaml
```

```text
Installed 1 package in 236ms
 + pyyaml==6.0.4
```

*Qué hace este paso:* instala el paquete correcto dentro de `.venv`.

**Paso d) Comprobar**

```bash
.venv/bin/python -c "import yaml"
```

El comando termina sin imprimir nada.

*Qué hace este paso:* ejecuta el `import` con el Python del entorno; silencio es éxito. En Windows: `.venv\Scripts\python`.

**Error típico.** Insistir con variantes al azar (`pip3 install yaml`) en vez de buscar el nombre del paquete.

**Para pensar.** ¿Qué paquete instalarías si el error dijera `No module named 'cv2'`?

### Ejercicio 4.5 · Predecí antes de correr

**Idea.** `Path(__file__)` es la carpeta del script y `Path.cwd()` es la carpeta desde donde ejecutás.

**Paso a) Predecir**

Si `p` está en `/home/ana`, tu predicción: la primera línea `/home/ana/p` y la segunda `/home/ana/p/otra`.

*Qué hace este paso:* la primera línea sale de `__file__` y la segunda de dónde estás parado.

**Paso b) Ejecutar**

```bash
mkdir -p p/otra
cd p/otra
python ../hola.py
```

```text
/home/ana/p
/home/ana/p/otra
```

*Qué hace este paso:* crea la subcarpeta, entra y corre el script con una ruta relativa.

**Paso c) Comparar y explicar**

La primera línea es la carpeta **del script**, siempre la misma. La segunda es la carpeta **desde donde lo ejecutaste**, que cambia con cada `cd`.

*Qué hace este paso:* por eso la ruta de los datos se arma a partir de `__file__`.

**Error típico.** Usar una ruta relativa suelta como `"data/libros.csv"`, que se interpreta respecto de `cwd` y anda solo si corrés desde la raíz del repo.

**Para pensar.** ¿Qué imprimiría la segunda línea si corrieras `python hola.py` parado en `p`?

### Ejercicio 4.6 · Reproducir desde cero

**Idea.** `pyproject.toml` y `uv.lock` alcanzan para reconstruir el entorno con un solo comando.

**Paso a) Crear el proyecto y agregar `requests`**

```bash
uv init --no-package demo
cd demo
uv add requests
```

```text
Initialized project `demo` at `/home/ana/demo`
 + idna==3.x
 + requests==2.x.y
 + urllib3==2.x.y
```

*Qué hace este paso:* `uv init` crea el proyecto, `uv add` declara `requests`, actualiza `uv.lock` y arma `.venv`.

**Paso b) Borrar el entorno**

```bash
rm -rf .venv
```

*Qué hace este paso:* destruye `.venv`. En PowerShell: `Remove-Item -Recurse -Force .venv`.

**Paso c) Reconstruir con un solo comando**

```bash
uv sync
```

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
```

*Qué hace este paso:* `uv sync` reconstruyó el entorno leyendo `pyproject.toml` y `uv.lock`; no hizo falta recordar nada.

**Paso d) Comprobar el import**

```bash
uv run python -c "import requests; print(requests.__version__)"
```

```text
2.x.y
```

*Qué hace este paso:* corre Python dentro del entorno recién creado e imprime la versión.

**Error típico.** Correr `uv add` fuera de un proyecto, que da ``error: No `pyproject.toml` found in current directory or any parent directory``. La solución es entrar a la carpeta del proyecto.

**Para pensar.** ¿Qué archivo habría que commitear para que otra persona haga el mismo `uv sync`?

### Ejercicio 4.7 · ¿Va al commit o no?

**Idea.** Se commitea lo que hace falta para reproducir y es chico; no se sube lo que se regenera, pesa mucho o es secreto.

**Paso a) `uv.lock` y `.python-version`**

- `uv.lock`: **sí**. Garantiza las mismas versiones para todos.
- `.python-version`: **sí**. Es una línea y dice con qué Python anda el proyecto.

*Qué hace este paso:* son la receta; sin ellos cada máquina elige distinto.

**Paso b) `.venv/`**

```bash
git check-ignore -v .venv
```

```text
.gitignore:1:.venv/	.venv
```

*Qué hace este paso:* **no** se commitea. Es enorme, depende de tu sistema operativo y se regenera con `uv sync`.

**Paso c) Los dos CSV**

- `data/libros.csv` (40 KB, público): **sí**. Hace que el proyecto corra sin pasos extra.
- `data/historico.csv` (900 MB): **no**. Va en `.gitignore` y el README dice de dónde bajarlo y en qué carpeta ponerlo.

*Qué hace este paso:* decide por tamaño y por si se puede publicar.

**Paso d) `.env`**

```bash
git check-ignore -v .env
```

```text
.gitignore:4:.env	.env
```

*Qué hace este paso:* **nunca** se commitea un token. Va en `.gitignore`; en el repo se sube a lo sumo un `.env.example` sin valores reales.

**Paso e) Qué reemplaza a lo que no se sube**

- `.venv/`: lo reemplaza `uv sync`, documentado en el README.
- `data/historico.csv`: el README, sección "Datos".
- `.env`: el `.env.example` y una línea en el README.

*Qué hace este paso:* lo que no viaja por Git se explica por escrito.

**Error típico.** Sacar `data/` entero del `.gitignore` para subir el CSV chico y, sin querer, subir también el de 900 MB. Y lo peor: un token que ya se subió queda en el historial aunque lo borres; hay que revocarlo.

**Para pensar.** ¿Cómo ignorarías solo `data/historico.csv` sin ignorar todo `data/`?

### Ejercicio 4.8 · README con huecos

**Idea.** Un README sirve si un desconocido puede copiar y pegar y que ande.

**Paso a) Huecos posibles**

1. Dice `pip install pandas`: instala en el Python del sistema, no en un entorno, y no hay versión ni lista completa.
2. Falta `matplotlib` y cualquier otra dependencia.
3. No indica la versión de Python.
4. No dice cómo obtener el repo (`git clone`).
5. El CSV está "en el escritorio" de quien escribió el README, o sea, en ningún lado útil.
6. No dice qué debería verse al correr ni cómo probar.

*Qué hace este paso:* cualquiera de cuatro de estos cumple la consigna.

**Paso b) Reescribir la instalación**

```markdown
Instalar: `uv sync` (necesita uv; descarga Python 3.12 si falta)
```

*Qué hace este paso:* un solo comando que crea el entorno, instala las dependencias y trae la versión de Python.

**Paso c) Reescribir la ejecución**

```markdown
Correr: `uv run python main.py` (usa `data/libros.csv`, incluido en el repo)
```

*Qué hace este paso:* corre dentro del entorno y dice dónde están los datos.

**Error típico.** Arreglar el README con comandos que funcionan solo en tu máquina. Probalo siempre desde una carpeta nueva.

**Para pensar.** ¿Qué línea agregarías para mostrar qué debería verse al correr?

### Ejercicios graduados: Detective de archivos

**Idea.** Antes de ejecutar nada, se lee el repo para saber qué declara.

**Paso a) Clonar y listar**

```bash
git clone https://github.com/USUARIO/tp-biblioteca.git
cd tp-biblioteca
ls -a
```

```text
.  ..  .git  .gitignore  main.py  src  tests
```

*Qué hace este paso:* `ls -a` muestra también los ocultos. No hay `README.md`, `pyproject.toml` ni `uv.lock`.

**Paso b) Buscar las dependencias**

```bash
ls requirements.txt
grep -rn "import" --include="*.py" .
```

```text
ls: cannot access 'requirements.txt': No such file or directory
./src/estadisticas.py:1:import pandas as pd
./src/estadisticas.py:2:from enum import StrEnum
./main.py:1:import csv
./main.py:9:    from src.estadisticas import resumen
./tests/test_estadisticas.py:1:from src.estadisticas import resumen
```

*Qué hace este paso:* ningún archivo declara las dependencias, así que se deducen de los `import`: solo `pandas` viene de afuera (`csv` y `enum` son de la biblioteca estándar y `src` es el propio código).

**Paso c) Buscar la versión de Python**

```bash
grep requires-python pyproject.toml
cat .python-version
git log --oneline
```

```text
grep: pyproject.toml: No such file or directory
cat: .python-version: No such file or directory
192eb61 Paso a Python 3.12 en mi compu
12f61ae Uso StrEnum para las columnas
d2258a9 Agrega estadisticas con pandas
21ac3aa Primer commit del TP
```

*Qué hace este paso:* los errores son parte de la respuesta: la versión de Python **no está declarada**. La pista está en el historial ("Python 3.12") y en el código (`StrEnum` pide 3.11 o más). Tampoco hay `uv.lock`.

**Error típico.** Ejecutar `python main.py` "para ver qué pasa" antes de leer. Primero se lee.

**Para pensar.** ¿Qué archivo agregarías para que el próximo no tenga que preguntar la versión de Python?

### Ejercicios graduados: Reproducir

**Idea.** El entorno se puede crear bien y el programa igual fallar por otra causa: son problemas distintos.

**Paso a) Crear el entorno**

```bash
uv python install 3.12
uv venv --python 3.12
```

```text
Using CPython 3.12.x
Creating virtual environment at: .venv
Activate with: source .venv/bin/activate
```

*Qué hace este paso:* crea `.venv` con Python 3.12, la versión que dejó escrita Lucas en el historial. Sin `--python`, `uv` usa el Python que encuentre (por ejemplo uno viejo).

**Paso b) Instalar las dependencias**

```bash
uv pip install pandas
```

```text
Installed 6 packages in 1.2s
 + pandas==3.x.y
 ...
```

*Qué hace este paso:* instala dentro del entorno la única librería externa que encontraste en los `import`.

**Paso c) Correr y leer el resultado**

```bash
uv run python main.py
```

En el repo tal como llega, termina con:

```text
FileNotFoundError: [Errno 2] No such file or directory: 'C:/Users/Lucas/Desktop/libros.csv'
```

*Qué hace este paso:* entorno y dependencias quedaron bien, pero el resumen recién aparece cuando arreglás la ruta (graduado 4) y conseguís el CSV (Pasos 2 y 6).

Entonces imprime algo como `Libros: 5 | Autores: 3 | Año más frecuente: 1944`.

**Error típico.** Correr `python main.py` en vez de `uv run python main.py`, y que Python use el del sistema, sin las librerías.

**Para pensar.** Si el error cambia después de instalar, ¿eso es progreso o retroceso?

### Ejercicios graduados: Diario de errores

**Idea.** Un diario separa el mensaje textual, la hipótesis, la prueba y el resultado.

**Paso a) Copiar el primer error y formular la hipótesis**

| Mensaje textual | Hipótesis |
|---|---|
| `FileNotFoundError: ... 'C:/Users/Lucas/Desktop/libros.csv'` | La ruta es absoluta y de otra máquina |

*Qué hace este paso:* se copia el mensaje sin parafrasear y se formula **una** hipótesis.

**Paso b) Probarla con un comando**

```bash
grep -rn "C:/" --include="*.py" --exclude-dir=.venv .
```

```text
./main.py:3:DATOS = "C:/Users/Lucas/Desktop/libros.csv"
```

*Qué hace este paso:* busca la ruta en el código y la encuentra en `main.py:3`. Hipótesis **confirmada**.

**Paso c) Anotar el resultado y repetir con otro error**

| Mensaje textual | Hipótesis | Prueba | Resultado |
|---|---|---|---|
| Mismo error, tras arreglar la ruta | El CSV no está en el repo | `ls data` y `git check-ignore -v data/libros.csv` | Confirmada: `data/` en `.gitignore` |
| `ModuleNotFoundError: No module named 'pandas'` | Falta instalar pandas en el entorno | `uv pip list` | Confirmada: pandas no figura en la lista |

*Qué hace este paso:* con dos filas completas y verificadas ya cumplís.

**Error típico.** Anotar "no andaba, lo arreglé" sin el mensaje textual ni la prueba.

**Para pensar.** ¿Qué te cuesta más: formular la hipótesis o diseñar la prueba?

### Ejercicios graduados: Cazar rutas absolutas

**Idea.** Se buscan todas juntas y se reemplazan por rutas relativas al archivo.

**Paso a) Buscar las rutas absolutas**

```bash
grep -rn "C:/\|/home/\|/Users/" --include="*.py" --exclude-dir=.venv .
```

```text
./main.py:3:DATOS = "C:/Users/Lucas/Desktop/libros.csv"
```

*Qué hace este paso:* `--exclude-dir=.venv` evita que busque dentro de las librerías instaladas.

**Paso b) Reemplazar por una ruta relativa**

```python
from pathlib import Path

RAIZ = Path(__file__).resolve().parent
DATOS = RAIZ / "data" / "libros.csv"
```

*Qué hace este paso:* arma la ruta a partir de la ubicación de `main.py`, no de tu carpeta actual.

**Paso c) Probar desde otra carpeta**

```bash
cd ..
uv run --project tp-biblioteca python tp-biblioteca/main.py
```

```text
Libros: 5 | Autores: 3 | Año más frecuente: 1944
```

*Qué hace este paso:* `--project` le dice a `uv` qué entorno usar aunque estés afuera del repo. Hace falta el CSV ya en `data/`.

**Error típico.** Correr `python tp-biblioteca/main.py` con el Python del sistema, que da `ModuleNotFoundError: No module named 'pandas'`. No es un problema de la ruta sino del entorno.

**Para pensar.** ¿Por qué `RAIZ / "data"` funciona igual en Windows y en Linux?

### Ejercicios graduados: Declarar las dependencias en pyproject

**Idea.** Una sola fuente de verdad: `pyproject.toml` más `uv.lock`.

**Paso a) Crear el `pyproject.toml` mínimo**

```bash
rm -rf .venv
uv init --bare
```

```text
Initialized project `tp-biblioteca`
```

*Qué hace este paso:* borra el entorno viejo y crea solo un `pyproject.toml` mínimo.

**Paso b) Agregar las dependencias**

```bash
uv add pandas
```

*Qué hace este paso:* agrega pandas (la dependencia que deduciste de los `import`) a `pyproject.toml`, crea `uv.lock` y arma `.venv`. El resultado en `pyproject.toml`:

```text
[project]
name = "tp-biblioteca"
version = "0.1.0"
requires-python = ">=3.12"
dependencies = [
    "pandas>=3.x.y",
]
```

**Paso c) Fijar Python**

```bash
uv python pin 3.12
```

```text
Pinned `.python-version` to `3.12`
```

*Qué hace este paso:* crea `.python-version`.

**Paso d) Borrar el entorno y reproducir**

```bash
rm -rf .venv
uv sync
uv run python main.py
git status --short
```

```text
?? .python-version
?? pyproject.toml
?? uv.lock
```

*Qué hace este paso:* la prueba "borrar y rehacer". `git status --short` muestra los archivos nuevos además de lo ya modificado.

Si el repo tuviera un `requirements.txt`, podría quedar o borrarse, pero dos listas distintas se desincronizan: conviene dejar una sola.

**Error típico.** `uv add` antes de `uv init --bare`, que da ``error: No `pyproject.toml` found in current directory or any parent directory``.

**Para pensar.** ¿Qué pasa si alguien agrega una librería al código pero no a `pyproject.toml`?

### Ejercicios graduados: Error claro

**Idea.** Si falta el CSV, el programa avisa qué falta y sale con código de error.

**Paso a) Agregar el chequeo**

```python
def main():
    if not DATOS.exists():
        raise SystemExit(f"Falta {DATOS}. Mirá el README, sección 'Datos'.")
    df = pd.read_csv(DATOS)
    print(resumen(df))
```

*Qué hace este paso:* antes de leer el CSV, `SystemExit` con un mensaje corta el programa sin traceback.

**Paso b) Probarlo renombrando el CSV**

```bash
mv data/libros.csv data/x.csv
uv run python main.py
echo $?
```

```text
Falta /home/ana/tp-biblioteca/data/libros.csv. Mirá el README, sección 'Datos'.
1
```

*Qué hace este paso:* un mensaje en una línea, sin traceback, y código de salida 1 (error).

**Paso c) Restaurar el CSV**

```bash
mv data/x.csv data/libros.csv
```

*Qué hace este paso:* deja el archivo en su lugar.

**Error típico.** Hacer solo `print(...)` sin salir: el programa sigue y vuelve el traceback de siempre.

**Para pensar.** ¿Qué información tendría que tener el mensaje para que el usuario sepa cómo conseguir el CSV?

### Ejercicios graduados: PR completo

**Idea.** El cambio viaja por una rama, commits chicos y un PR que se revisa fácil.

**Paso a) Crear la rama**

```bash
git switch -c mejora/reproducibilidad
```

```text
Switched to a new branch 'mejora/reproducibilidad'
```

*Qué hace este paso:* hace falta antes del primer commit, para no dejar commits en `main`.

**Paso b) Hacer los commits**

```bash
git add main.py data/ .gitignore
git commit -m "Usa ruta relativa y agrega CSV de ejemplo"
git add pyproject.toml uv.lock .python-version
git commit -m "Declara dependencias con pyproject.toml y fija Python 3.12"
git add README.md
git commit -m "Reescribe README: instalacion, uso y pruebas"
```

*Qué hace este paso:* un commit por idea. Si en `git add` te olvidás de `data/`, tu compañero va a ver el `FileNotFoundError` claro del ejercicio anterior.

**Paso c) Subir la rama**

```bash
git push -u origin mejora/reproducibilidad
```

```text
branch 'mejora/reproducibilidad' set up to track 'origin/mejora/reproducibilidad'.
```

*Qué hace este paso:* contra GitHub, además, imprime la URL para abrir el PR.

**Paso d) Abrir el pull request**

```bash
gh pr create --base main --title "Hace el proyecto reproducible" --body-file pr.md
```

*Qué hace este paso:* devuelve la URL del pull request. El `pr.md` es el de la sección 5, con "Qué cambia" y "Cómo probarlo".

**Paso e) Chequear con un compañero**

```bash
git switch mejora/reproducibilidad
uv sync
uv run python main.py
```

*Qué hace este paso:* tu compañero sigue **solo** tu README en su clon. Si se traba, ese paso falta o está mal.

**Error típico.** Commitear antes de `git switch -c` y quedar con los commits en `main`; el `git push -u origin mejora/reproducibilidad` entonces falla con ``error: src refspec mejora/reproducibilidad does not match any``.

**Para pensar.** ¿Qué agregarías a la descripción del PR para que se revise en dos minutos?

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
