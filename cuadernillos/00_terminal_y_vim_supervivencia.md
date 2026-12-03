---
title: "Terminal y Vim de supervivencia"
subtitle: "Referencia rápida de comandos para todo el material complementario"
---

# Terminal y Vim de supervivencia

Referencia rápida para todo el material complementario de Programación 3, pensada para consultarla por tu cuenta y traer tus dudas a la clase de consulta.

Se usa "al pasar": cuando aparece una pantalla rara (por ejemplo, `git commit` sin `-m` abre Vim), abrís esta hoja y seguís. No hace falta leerla de corrido.

> **Analogía:** la terminal es el mostrador de un negocio de barrio: le pedís las cosas por su nombre exacto y el que atiende hace justo lo que dijiste, ni más ni menos. Por eso es poderosa y por eso hay que hablarle claro.

### Mapa del módulo

La problemática de esta hoja: **te cruzás con una pantalla de terminal o de Vim que no conocés y no sabés cómo seguir sin romper nada**. La dividimos en cinco problemas chicos.

| Problema | Dónde se ve | Ejercicios |
|---|---|---|
| Ubicarme y armar la estructura de un TP | Sección 1.1 | 0.1 |
| Borrar sin llevarme puesto lo que no quería | Sección 1.2 | 0.2 |
| Saber adónde apunta una ruta | Sección 1.4 | 0.3 |
| Escribir y guardar un texto en Vim | Sección 2.3 | 0.4 |
| Salir de Vim sin estropear el archivo | Sección 2.4 | 0.5 |

---

## 1. Terminal

### 1.1. Dónde estoy y qué hay acá

| Quiero... | bash (Linux/macOS, Git Bash) | PowerShell (Windows) |
|---|---|---|
| Ver en qué carpeta estoy | `pwd` | `pwd` (alias de `Get-Location`) |
| Listar archivos | `ls` | `ls` (alias de `Get-ChildItem`) |
| Listar con ocultos y detalle | `ls -la` | `ls -Force` |
| Entrar a una carpeta | `cd carpeta` | `cd carpeta` |
| Subir un nivel | `cd ..` | `cd ..` |
| Ir a mi carpeta personal | `cd ~` | `cd ~` |
| Crear una carpeta | `mkdir nombre` | `mkdir nombre` (alias de `New-Item -ItemType Directory`) |
| Crear un archivo vacío | `touch archivo.txt` | `New-Item archivo.txt` |
| Copiar | `cp origen destino` | `cp origen destino` (alias de `Copy-Item`) |
| Copiar una carpeta | `cp -r carpeta copia` | `cp -Recurse carpeta copia` |
| Mover o renombrar | `mv viejo nuevo` | `mv viejo nuevo` (alias de `Move-Item`) |
| Borrar un archivo | `rm archivo` | `rm archivo` (alias de `Remove-Item`) |
| Borrar una carpeta | `rm -r carpeta` | `rm -Recurse carpeta` |
| Ver un archivo entero | `cat archivo` | `cat archivo` (alias de `Get-Content`) |
| Ver un archivo paginado | `less archivo` | `more archivo` |
| Limpiar la pantalla | `clear` | `cls` o `clear` |

Lo bueno: en PowerShell muchos nombres de bash **funcionan como alias**, así que `ls`, `cd`, `cp`, `mv`, `cat` y `pwd` se escriben igual. Lo que cambia son las opciones (`-r` contra `-Recurse`).

Ejemplo de lo que ves en pantalla:

```text
$ pwd
/home/ana/tp-biblioteca
$ ls
README.md  main.py  src
$ cd src
$ pwd
/home/ana/tp-biblioteca/src
```

> **Ejercicio 0.1 · Armá la estructura de un TP**
>
> **Situación.** Te dan un TP vacío y tenés que dejar lista la carpeta con su código, antes de escribir una línea. Este es el problema "Ubicarme y armar la estructura de un TP" del mapa.
>
> **Necesitás.** Una carpeta de pruebas (por ejemplo, `/tmp/practica`).
>
> **Hacé esto:**
>
> - **a)** Creá `tp-prueba` con la subcarpeta `src` adentro.
> - **b)** Creá `main.py` en `tp-prueba` y `src/utils.py`, ambos vacíos.
> - **c)** Copiá `main.py` como `copia.py`.
> - **d)** Renombrá `copia.py` a `respaldo.py`.
>
> **Terminaste cuando** `ls` dentro de `tp-prueba` muestra `main.py`, `respaldo.py` y `src`, y `ls src` muestra `utils.py`.
>
> **Si te trabás:** `mkdir -p` crea carpetas anidadas y `mv` también sirve para renombrar.

### 1.2. `rm`: la advertencia

> **Ojo: `rm` no tiene papelera.** Lo que borrás con `rm` desaparece para siempre.
>
> - `rm -r` borra carpetas enteras sin preguntar.
> - Corré primero `ls` con el mismo patrón para ver qué vas a llevarte puesto.
> - Fijate bien en qué carpeta estás con `pwd`.
> - **Nunca** copies y pegues un `rm -rf` de internet sin entenderlo. `rm -rf /` o `rm -rf ~` son los clásicos que arruinan tardes (y carreras).
> - Si está en Git y estaba commiteado, se recupera. Si no, no. Otra razón para commitear seguido.

> **Ejercicio 0.2 · Predecí qué se lleva `rm`**
>
> **Situación.** Tenés una carpeta con basura temporal mezclada con tu código y querés limpiar sin perder nada. Este es el problema "Borrar sin llevarme puesto lo que no quería".
>
> **Necesitás.** Una carpeta de pruebas con `a.tmp`, `b.tmp` y `keep.py` (se crean con `touch`).
>
> **Hacé esto:**
>
> - **a)** Predecí por escrito qué imprime `ls *.tmp`.
> - **b)** Predecí qué muestra `ls` después de correr `rm *.tmp`.
> - **c)** Ejecutá `ls *.tmp`, `rm *.tmp` y `ls`, y compará con tus predicciones.
> - **d)** Explicá para qué sirve correr primero `ls` con el mismo patrón.
>
> **Terminaste cuando** tu predicción coincide con la salida y podés explicar la utilidad de la prueba previa con `ls`.
>
> **Si te trabás:** la terminal reemplaza `*.tmp` por la lista de archivos que coinciden, antes de ejecutar el comando.

### 1.3. Moverse rápido

**Tab completion.** Escribís las primeras letras y apretás `Tab`: la terminal completa el nombre. Si hay varias opciones, apretás `Tab` dos veces y te las muestra.

```text
$ cd tp-bib<Tab>
$ cd tp-biblioteca/
```

Ahorra tipeo y, sobre todo, errores de tipeo.

Si `Tab` no completa, probablemente el nombre no existe donde creés que estás.

**Historial.**

- **`↑`:** trae el comando anterior (y el anterior, y el anterior...); `↓` vuelve.
- **`Ctrl+R`:** búsqueda en el historial. Apretás `Ctrl+R`, escribís un pedacito del comando (por ejemplo `commit`) y aparece el último que lo contiene. `Enter` lo ejecuta; `←` o `→` lo deja para editar. En PowerShell, `Ctrl+R` también busca hacia atrás.
- **`history`:** lista todo lo que escribiste.

**Cortar lo que está corriendo: `Ctrl+C`.** Si un programa quedó colgado o corre un bucle infinito, `Ctrl+C` lo interrumpe. (No es "copiar": en la terminal, copiar suele ser `Ctrl+Shift+C`.)

> **Tip de terminal:** en bash y en la mayoría de las terminales de Linux/macOS:
>
> - `Ctrl+L` limpia la pantalla.
> - `Ctrl+A` salta al inicio de la línea.
> - `Ctrl+E` salta al final.

### 1.4. Rutas relativas y absolutas

Una **ruta** es la dirección de un archivo. Hay dos formas de darla.

- **Absoluta:** desde la raíz del disco, como una dirección completa con ciudad y país.
  - Linux: `/home/ana/tp-biblioteca/main.py`
  - macOS: `/Users/ana/tp-biblioteca/main.py`
  - Windows: `C:\Users\ana\tp-biblioteca\main.py`
- **Relativa:** desde donde estás parado, como decir "dos cuadras para allá".

```text
.     la carpeta actual
..    la carpeta de arriba (el padre)
~     tu carpeta personal
```

Ejemplos, parado en `/home/ana/tp-biblioteca`:

| Ruta relativa | Apunta a |
|---|---|
| `main.py` | `/home/ana/tp-biblioteca/main.py` |
| `src/utils.py` | `/home/ana/tp-biblioteca/src/utils.py` |
| `../otro-proyecto` | `/home/ana/otro-proyecto` |

Una ruta absoluta funciona en una sola máquina. Una relativa funciona en cualquiera.

Por eso en el código siempre **relativas** (esa es la historia del Módulo 4).

> **Ejercicio 0.3 · ¿Adónde apunta?**
>
> **Situación.** Un compañero te pasa una ruta relativa y no sabés a qué archivo apunta desde donde estás parado. Este es el problema "Saber adónde apunta una ruta".
>
> **Necesitás.** Imaginar que estás parado en `/home/ana/tp-biblioteca/src`.
>
> **Hacé esto:**
>
> - **a)** Escribí la ruta absoluta de `..`.
> - **b)** Escribí la ruta absoluta de `../../otro-proyecto`.
> - **c)** Escribí la ruta absoluta de `./utils.py` y de `~/main.py`.
> - **d)** Verificá al menos una: creá las carpetas en `/tmp` y usá `realpath ../..` (en PowerShell, `Resolve-Path ../..`).
>
> **Terminaste cuando** tenés las cuatro respuestas y una verificación hecha con `realpath`.
>
> **Si te trabás:** cada `..` sube un nivel; `.` es donde estás y `~` es tu carpeta personal.

> **Ojo:** las rutas cambian de forma según el sistema.
>
> - En Windows las rutas usan `\` y en Linux/macOS `/`.
> - En Git Bash y en la mayoría del código Python podés usar `/` en todos lados.
> - Si una ruta tiene espacios, ponela entre comillas: `cd "Mis Documentos"`.

### 1.5. Mensajes que vas a ver

```text
bash: cd: carpeta: No such file or directory
```

No existe esa carpeta *desde donde estás*. Hacé `pwd` y `ls` para orientarte.

```text
cp: cannot stat 'archivo': No such file or directory
```

El archivo origen no está donde decís (revisá el nombre con `Tab`).

```text
bash: comando: command not found
```

Mal escrito, o no está instalado o no está en el `PATH`. En PowerShell: `The term 'comando' is not recognized...`.

---

## 2. Vim

Vim es un editor de texto que viene instalado en casi todos lados. Lo vas a encontrar sin buscarlo: Git lo abre cuando hacés `git commit` sin `-m`. Para sobrevivir alcanzan unos pocos comandos.

### 2.1. La idea clave: modos

Vim es un **editor modal**: las mismas teclas hacen cosas distintas según el modo. Es como un control remoto con dos posiciones: en una, los botones mueven el volumen; en la otra, escriben texto.

```mermaid
stateDiagram-v2
    Normal --> Insertar: i
    Insertar --> Normal: Esc
    Normal --> Comando: dos puntos
    Comando --> Normal: Esc o Enter
    Normal --> Visual: v
    Visual --> Normal: Esc
```

| Modo | Qué hacés | Cómo sabés que estás ahí |
|---|---|---|
| **Normal** | Te movés, borrás y ejecutás comandos. | No hay cartel abajo: la barra inferior muestra el nombre del archivo. |
| **Insertar** | Escribís texto como en cualquier editor. | Abajo dice `-- INSERTAR --`. |
| **Comando** | Escribís comandos con `:` y los confirmás con `Enter`. | Abajo aparece el `:` con lo que tipeás. |
| **Visual** | Seleccionás texto para operar sobre él. | Abajo dice `-- VISUAL --`. |

Vim **arranca en Normal**. Si tipeás y no aparece nada (o pasan cosas raras), es porque estás en **Normal**. Ante la duda: `Esc`.

### 2.2. Lo mínimo

| Quiero... | Tecla(s) | Desde el modo |
|---|---|---|
| Empezar a escribir | <kbd>i</kbd> | **Normal** |
| Volver al modo **Normal** | `Esc` | **Insertar** |
| Guardar | `:w` y `Enter` | **Normal** |
| Salir (si no cambié nada) | `:q` y `Enter` | **Normal** |
| Guardar y salir | `:wq` y `Enter` (o <kbd>Z</kbd><kbd>Z</kbd>) | **Normal** |
| Salir **sin guardar** | `:q!` y `Enter` | **Normal** |
| Borrar la línea | <kbd>d</kbd><kbd>d</kbd> | **Normal** |
| Deshacer | <kbd>u</kbd> | **Normal** |
| Rehacer | `Ctrl+R` | **Normal** |
| Buscar texto | `/palabra` y `Enter` | **Normal** |
| Siguiente resultado | <kbd>n</kbd> | **Normal** |
| Resultado anterior | <kbd>N</kbd> | **Normal** |

Detalles:

- `:q` solo falla si hay cambios sin guardar y te avisa: `E37: No write since last change (add ! to override)`. Entonces elegís: `:wq` (guardar) o `:q!` (descartar).
- En la búsqueda, `Esc` cancela.
- Con las flechas del teclado te movés incluso en modo **Normal**. Los clásicos <kbd>h</kbd> <kbd>j</kbd> <kbd>k</kbd> <kbd>l</kbd> también, pero no hace falta aprenderlos hoy.

### 2.3. Ejemplo: escribir el mensaje de un commit

Hacés `git commit` sin `-m` y se abre Vim con el archivo del mensaje. Los pasos:

1. Apretás <kbd>i</kbd>. Abajo aparece `-- INSERT --` (o `-- INSERTAR --`).
2. Escribís: `Agrega validacion de datos`.
3. Apretás `Esc`. Desaparece el cartel.
4. Escribís `:wq` y `Enter`.

```text
[main 4e1c2fa] Agrega validacion de datos
 1 file changed, 8 insertions(+)
```

Si te arrepentís del commit, dejá el mensaje vacío (o `:q!`) y Git aborta con `Aborting commit due to empty commit message.`

> **Ejercicio 0.4 · Tu primer mensaje en Vim**
>
> **Situación.** Hacés `git commit` sin `-m` y se abre Vim pidiendo un mensaje. Este es el problema "Escribir y guardar un texto en Vim".
>
> **Necesitás.** Una carpeta de pruebas y Vim instalado.
>
> **Hacé esto:**
>
> - **a)** Abrí un archivo nuevo con `vim mensaje.txt`.
> - **b)** Pasá a modo **Insertar** y escribí `Agrega validacion de datos`.
> - **c)** Volvé a modo **Normal**, guardá y salí.
> - **d)** Mostrá el contenido con `cat mensaje.txt`.
>
> **Terminaste cuando** `cat mensaje.txt` imprime exactamente tu frase y sabés qué tecla apretaste justo antes de escribir `:wq`.
>
> **Si te trabás:** si no aparece texto al tipear, estás en modo **Normal**; probá con <kbd>i</kbd>.

### 2.4. Cómo salir de Vim (con humor)

Es un meme histórico: millones de personas se quedaron "atrapadas" en Vim. Hay hasta una pregunta famosa de Stack Overflow con más de dos millones de visitas.

No te va a pasar a vos:

1. **Apretá `Esc`** (dos veces, por las dudas). Eso te deja en modo **Normal**, seguro.
2. Elegí tu destino:
   - Guardar y salir: `:wq` y `Enter`.
   - Salir sin guardar: `:q!` y `Enter`.
3. Si seguís vivo en Vim, repetí el paso 1. Respirá.

> **Ojo:** algunos atajos parecen salidas y no lo son.
>
> - `Ctrl+C` no sale de Vim (te recuerda que `:qa` existe).
> - `Ctrl+Z` lo manda a segundo plano, así que **no** lo cierra: vas a ver `Suspended`. Con `fg` volvés.
> - No cierres la terminal por la fuerza: alcanza con `Esc` y `:q!`.

> **Tip de Vim:** si querés evitarte todo esto, cambiá el editor de Git.
>
> - Configuralo con `git config --global core.editor "nano"` (o `"code --wait"` para VS Code).
> - Saber salir de Vim sigue valiendo: te lo vas a cruzar en servidores, en `ssh` y en pantallas de otros.

> **Ejercicio 0.5 · Elegí cómo salir**
>
> **Situación.** Abriste `vim main.py` por error, tipeaste un par de teclas y modificaste el archivo sin querer. Este es el problema "Salir de Vim sin estropear el archivo".
>
> **Necesitás.** Una copia de prueba de `main.py` (con `cp main.py prueba.py`).
>
> **Hacé esto:**
>
> - **a)** Elegí cuál de estas opciones usás para irte sin guardar: `:q`, `:wq`, `:q!` o <kbd>Z</kbd><kbd>Z</kbd>.
> - **b)** Justificá por qué las otras no sirven o son riesgosas.
> - **c)** Nombrá el mensaje que da `:q` en este caso.
> - **d)** Comprobá en la copia que el archivo original queda igual.
>
> **Terminaste cuando** elegiste una opción, nombraste el mensaje de `:q` y comprobaste que `main.py` no cambió.
>
> **Si te trabás:** antes de cualquier comando con `:`, apretá `Esc`.

---

## 3. Referencia rápida en una hoja

| Terminal | | Vim | |
|---|---|---|---|
| `pwd` | dónde estoy | <kbd>i</kbd> | escribir |
| `ls` / `ls -la` | listar | `Esc` | volver a **Normal** |
| `cd carpeta` / `cd ..` | entrar / subir | `:w` | guardar |
| `mkdir x` | crear carpeta | `:q` | salir |
| `touch x` / `New-Item x` | crear archivo | `:wq` | guardar y salir |
| `cp a b` | copiar | `:q!` | salir sin guardar |
| `mv a b` | mover o renombrar | <kbd>d</kbd><kbd>d</kbd> | borrar línea |
| `rm x` | borrar (sin papelera) | <kbd>u</kbd> | deshacer |
| `cat x` / `less x` | leer archivo | `/texto` | buscar |
| `Tab` | completar | <kbd>n</kbd> | siguiente |
| `↑` / `Ctrl+R` | historial | <kbd>Z</kbd><kbd>Z</kbd> | guardar y salir |
| `Ctrl+C` | cortar proceso | | |

---

## 4. Soluciones

Probadas con comandos reales en una carpeta temporal. Intentá antes por tu cuenta: la terminal perdona más de lo que parece (salvo `rm`).

### Ejercicio 0.1 · Armá la estructura de un TP

**Idea.** Crear, copiar y renombrar son tres comandos distintos: `mkdir`, `cp` y `mv`.

**Paso a) Crear `tp-prueba` con `src`**

```bash
mkdir -p tp-prueba/src
cd tp-prueba
```

*Qué hace este paso:* `mkdir -p` crea también las carpetas intermedias; `cd` te deja adentro de `tp-prueba`.

**Paso b) Crear los archivos vacíos**

```bash
touch main.py src/utils.py
```

*Qué hace este paso:* `touch` crea archivos vacíos. En PowerShell: `New-Item main.py`.

**Paso c) Copiar `main.py`**

```bash
cp main.py copia.py
```

*Qué hace este paso:* `cp` deja el original y crea `copia.py`.

**Paso d) Renombrar la copia y comprobar**

```bash
mv copia.py respaldo.py
ls
ls src
```

Salida esperada:

```text
main.py  respaldo.py  src
utils.py
```

*Qué hace este paso:* `mv` renombra; los dos `ls` muestran el resultado final.

**Error típico.** Hacer `touch src/utils.py` antes de que exista `src`: da `touch: cannot touch 'src/utils.py': No such file or directory`.

**Para pensar.** ¿Qué pasaría con `mv copia.py main.py`? ¿Y con `cp` en lugar de `mv`?

### Ejercicio 0.2 · Predecí qué se lleva `rm`

**Idea.** La terminal expande `*.tmp` a la lista de archivos que coinciden, así que `ls` te anticipa lo que `rm` va a borrar.

**Paso a) Predecir `ls *.tmp`**

Tu predicción: `a.tmp  b.tmp`. No incluye `keep.py` porque no termina en `.tmp`.

**Paso b) Predecir `ls` después del `rm`**

Tu predicción: solo `keep.py`.

**Paso c) Ejecutar y comparar**

```bash
touch a.tmp b.tmp keep.py
ls *.tmp
rm *.tmp
ls
```

```text
a.tmp  b.tmp
keep.py
```

*Qué hace este paso:* `touch` arma el escenario, el primer `ls` muestra lo que va a caer y el segundo confirma lo que quedó.

**Paso d) Explicar la prueba previa**

Corrés `ls` con el mismo patrón porque la terminal lo expande igual que a `rm`: ves la lista exacta antes de borrar.

**Error típico.** Escribir `rm * .tmp` (con un espacio de más): borra **todo** y después se queja de `.tmp`.

**Para pensar.** ¿Qué patrón usarías para borrar solo los archivos `.tmp` que empiezan con `a`?

### Ejercicio 0.3 · ¿Adónde apunta?

**Idea.** Cada `..` sube un nivel desde donde estás parado.

**Paso a) Ruta de `..`**

Desde `/home/ana/tp-biblioteca/src`, `..` es `/home/ana/tp-biblioteca`.

**Paso b) Ruta de `../../otro-proyecto`**

Subís dos niveles (a `/home/ana`) y bajás a `otro-proyecto`: `/home/ana/otro-proyecto`.

**Paso c) Rutas de `./utils.py` y `~/main.py`**

| Ruta | Absoluta |
|---|---|
| `./utils.py` | `/home/ana/tp-biblioteca/src/utils.py` |
| `~/main.py` | `/home/ana/main.py` |

*Qué hace este paso:* `.` es la carpeta actual; `~` es tu carpeta personal sin importar dónde estés.

**Paso d) Verificar con carpetas de prueba**

```bash
mkdir -p /tmp/ana/tp-biblioteca/src /tmp/ana/otro-proyecto
cd /tmp/ana/tp-biblioteca/src
realpath ../../otro-proyecto
```

```text
/tmp/ana/otro-proyecto
```

*Qué hace este paso:* `realpath` resuelve la ruta relativa y te muestra la absoluta.

**Error típico.** Contar mal los `..`: uno sube a `tp-biblioteca`, dos a `ana`.

**Para pensar.** ¿Por qué en el código de un TP conviene usar rutas relativas y no `/home/ana/...`?

### Ejercicio 0.4 · Tu primer mensaje en Vim

**Idea.** Se escribe en modo **Insertar** y se guarda desde modo **Normal**.

**Paso a) Abrir el archivo**

```bash
vim mensaje.txt
```

*Qué hace este paso:* abre Vim (en modo **Normal**) con un archivo nuevo.

**Paso b) Escribir la frase**

Apretás <kbd>i</kbd> y escribís `Agrega validacion de datos`.

*Qué hace este paso:* `i` entra en modo **Insertar**; ahí lo que tipeás es texto.

**Paso c) Guardar y salir**

Apretás `Esc`, escribís `:wq` y `Enter`.

*Qué hace este paso:* `Esc` vuelve a modo **Normal**, donde los comandos con `:` funcionan; `:wq` guarda y sale.

**Paso d) Mostrar el contenido**

```bash
cat mensaje.txt
```

```text
Agrega validacion de datos
```

*Qué hace este paso:* `cat` imprime el archivo. Justo antes de `:wq` apretaste `Esc`.

**Error típico.** Escribir `:wq` sin haber apretado `Esc` y encontrar el texto `:wq` dentro del archivo. En ese caso, `Esc`, borrá la línea con <kbd>d</kbd><kbd>d</kbd> y repetí.

**Para pensar.** ¿Cómo sabés en qué modo estás sin probar teclas al azar?

### Ejercicio 0.5 · Elegí cómo salir

**Idea.** Salir sin guardar es `:q!`, y siempre después de `Esc`.

**Paso a) Elegir la opción**

La opción es `:q!` (con `Enter`), después de `Esc`.

**Paso b) Descartar las otras**

- `:q`: Vim se niega, justamente porque hay cambios.
- `:wq` y <kbd>Z</kbd><kbd>Z</kbd>: guardan los cambios accidentales, lo contrario de lo que querés.

**Paso c) El mensaje de `:q`**

```text
E37: No write since last change (add ! to override)
```

*Qué hace este paso:* es el aviso de Vim: tiene cambios sin guardar y no sale sin el `!`.

**Paso d) Comprobar en una copia**

```bash
cp main.py prueba.py
vim prueba.py
cmp main.py prueba.py && echo igual
```

Después de modificar y salir con `:q!`:

```text
igual
```

*Qué hace este paso:* `cmp` no imprime nada si los archivos son idénticos, así que el `echo` confirma que no cambió.

**Error típico.** Cerrar la terminal a los manotazos; con `Esc` y `:q!` alcanza.

**Para pensar.** ¿Qué hubieras hecho si querías conservar los cambios?

---

## 5. Referencias

- Vim, manual de usuario, "Capítulo 2: Editing a little bit": <https://vimhelp.org/usr_02.txt.html>
- Vim, índice de ayuda: <https://vimhelp.org/>
- Microsoft Learn, alias de PowerShell (`about_Aliases`): <https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_aliases>
- GNU Coreutils, manual (ls, cp, mv, rm): <https://www.gnu.org/software/coreutils/manual/>
