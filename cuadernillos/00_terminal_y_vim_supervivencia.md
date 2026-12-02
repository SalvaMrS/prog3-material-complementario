---
title: "Terminal y Vim de supervivencia"
subtitle: "Chuleta transversal para todo el taller"
---

# Terminal y Vim de supervivencia

Chuleta transversal para el taller. Se usa "al pasar": cuando aparece una pantalla rara (por ejemplo, `git commit` sin `-m` abre Vim), abrís esta hoja y seguís. No hace falta leerla de corrido.

> **Analogía:** la terminal es el mostrador de un negocio de barrio: le pedís las cosas por su nombre exacto y el que atiende hace justo lo que dijiste, ni más ni menos. Por eso es poderosa y por eso hay que hablarle claro.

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

Ejemplo de lo que ves:

```text
$ pwd
/home/ana/tp-biblioteca
$ ls
README.md  main.py  src
$ cd src
$ pwd
/home/ana/tp-biblioteca/src
```

### 1.2. `rm`: la advertencia

> **Ojo: `rm` no tiene papelera.** Lo que borrás con `rm` desaparece, no va a la papelera de reciclaje. Y `rm -r` borra carpetas enteras sin preguntar. Antes de borrar:
>
> - Corré primero `ls` con el mismo patrón para ver qué vas a llevarte puesto.
> - Fijate bien en qué carpeta estás con `pwd`.
> - **Nunca** copies y pegues un `rm -rf` de internet sin entenderlo. `rm -rf /` o `rm -rf ~` son los clásicos que arruinan tardes (y carreras).
> - Si está en Git y estaba commiteado, se recupera. Si no, no. Otra razón para commitear seguido.

### 1.3. Moverse rápido

**Tab completion.** Escribís las primeras letras y apretás `Tab`: la terminal completa el nombre. Si hay varias opciones, apretás `Tab` dos veces y te las muestra.

```text
$ cd tp-bib<Tab>
$ cd tp-biblioteca/
```

Ahorra tipeo y, sobre todo, errores de tipeo. Si `Tab` no completa, probablemente el nombre no existe donde creés que estás.

**Historial.**

- **Flecha arriba:** trae el comando anterior (y el anterior, y el anterior...). Flecha abajo vuelve.
- **`Ctrl+R`:** búsqueda en el historial. Apretás `Ctrl+R`, escribís un pedacito del comando (por ejemplo `commit`) y aparece el último que lo contiene. `Enter` lo ejecuta; flecha izquierda o derecha lo deja para editar. En PowerShell, `Ctrl+R` también busca hacia atrás.
- **`history`:** lista todo lo que escribiste.

**Cortar lo que está corriendo: `Ctrl+C`.** Si un programa quedó colgado o corre un bucle infinito, `Ctrl+C` lo interrumpe. (No es "copiar": en la terminal, copiar suele ser `Ctrl+Shift+C`.)

> **Tip de terminal:** `Ctrl+L` limpia la pantalla, `Ctrl+A` salta al inicio de la línea y `Ctrl+E` al final (en bash y en la mayoría de las terminales de Linux/macOS).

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

Una ruta absoluta funciona en una sola máquina. Una relativa funciona en cualquiera. Por eso en el código siempre **relativas** (esa es la historia del Encuentro 4).

> **Ojo:** en Windows las rutas usan `\` y en Linux/macOS `/`. En Git Bash y en la mayoría del código Python podés usar `/` en todos lados. Si una ruta tiene espacios, ponela entre comillas: `cd "Mis Documentos"`.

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
flowchart LR
    N["Modo Normal<br/>(comandos)"] -- "i" --> I["Modo Insertar<br/>(escribir texto)"]
    I -- "Esc" --> N
    N -- ":" --> C["Línea de comandos<br/>(:w  :q  :wq)"]
    C -- "Enter o Esc" --> N
```

Vim **arranca en modo Normal**. Si tipeás y no aparece nada (o pasan cosas raras), es porque estás en Normal. Ante la duda: `Esc`.

### 2.2. Lo mínimo

| Quiero... | Tecla(s) | Desde el modo |
|---|---|---|
| Empezar a escribir | `i` | Normal |
| Volver al modo Normal | `Esc` | Insertar |
| Guardar | `:w` y `Enter` | Normal |
| Salir (si no cambié nada) | `:q` y `Enter` | Normal |
| Guardar y salir | `:wq` y `Enter` (o `ZZ`) | Normal |
| Salir **sin guardar** | `:q!` y `Enter` | Normal |
| Borrar la línea | `dd` | Normal |
| Deshacer | `u` | Normal |
| Rehacer | `Ctrl+R` | Normal |
| Buscar texto | `/palabra` y `Enter` | Normal |
| Siguiente resultado | `n` | Normal |
| Resultado anterior | `N` | Normal |

Detalles:

- `:q` solo falla si hay cambios sin guardar y te avisa: `E37: No write since last change (add ! to override)`. Entonces elegís: `:wq` (guardar) o `:q!` (descartar).
- En la búsqueda, `Esc` cancela.
- Con las flechas del teclado te movés incluso en modo Normal. Los clásicos `h j k l` también, pero no hace falta aprenderlos hoy.

### 2.3. Ejemplo: escribir el mensaje de un commit

Hacés `git commit` sin `-m` y se abre Vim con el archivo del mensaje.

1. Apretás `i`. Abajo aparece `-- INSERT --` (o `-- INSERTAR --`).
2. Escribís: `Agrega validacion de datos`.
3. Apretás `Esc`. Desaparece el cartel.
4. Escribís `:wq` y `Enter`.

```text
[main 4e1c2fa] Agrega validacion de datos
 1 file changed, 8 insertions(+)
```

Si te arrepentís del commit: dejá el mensaje vacío (o `:q!`) y Git aborta con `Aborting commit due to empty commit message.`

### 2.4. Cómo salir de Vim (con humor)

Es un meme histórico: millones de personas se quedaron "atrapadas" en Vim. Hay hasta una pregunta famosa de Stack Overflow con más de dos millones de visitas. No te va a pasar a vos:

1. **Apretá `Esc`** (dos veces, por las dudas). Eso te deja en modo Normal, seguro.
2. Elegí tu destino:
   - Guardar y salir: `:wq` y `Enter`.
   - Salir sin guardar: `:q!` y `Enter`.
3. Si seguís vivo en Vim, repetí el paso 1. Respirá.

> **Ojo:** `Ctrl+C` no sale de Vim (te recuerda que `:qa` existe) y `Ctrl+Z` lo manda a segundo plano, así que **no** lo cierra: vas a ver `Suspended`. Con `fg` volvés. Tampoco hay que cerrar la terminal por la fuerza: alcanza con `Esc` y `:q!`.

> **Tip de Vim:** si querés evitarte todo esto, configurá otro editor para Git: `git config --global core.editor "nano"` (o `"code --wait"` para VS Code). Pero saber salir de Vim sigue valiendo: te lo vas a cruzar en servidores, en `ssh` y en pantallas de otros.

---

## 3. Sección para el docente: mostrar las teclas pulsadas

Cuando proyectás la terminal o Vim, el público no ve **qué tecla** apretás, y con Vim eso lo cambia todo (`Esc`, `:wq`, `dd`). Una herramienta que muestre las teclas en pantalla evita el clásico "¿qué apretaste?".

| Sistema | Herramienta | Instalación | Notas |
|---|---|---|---|
| Linux con X11 | `screenkey` | Debian/Ubuntu: `sudo apt-get install screenkey`<br/>Arch: `sudo pacman -S screenkey`<br/>Fedora: `sudo dnf install screenkey` | Solo captura aplicaciones X11. No ve las teclas de apps nativas de Wayland. |
| Linux con Wayland | `showmethekey` | Arch: `sudo pacman -S showmethekey`<br/>Fedora: habilitar el COPR `pesader/showmethekey` y `sudo dnf install showmethekey`<br/>Otras: ver el repositorio | Lee los eventos con libinput, no depende del servidor gráfico. Se abre con `showmethekey-gtk`. Pide contraseña (polkit) para leer los dispositivos de entrada. |
| macOS | `KeyCastr` | `brew install --cask keycastr` | En macOS 10.15 o más nuevo, habilitarlo en Ajustes > Privacidad y seguridad > Monitorización de entrada. |
| Windows | `Carnac` | Chocolatey: `cinst carnac`, o bajar el instalador zip desde la página de releases y ejecutar `Setup.exe` | Requiere .NET 4.5.2. Se actualiza solo. |

Cómo saber si estás en X11 o Wayland: `echo $XDG_SESSION_TYPE` imprime `x11` o `wayland`.

Prueba rápida de `screenkey` con ajustes: `screenkey --show-settings` abre el diálogo para elegir posición y tamaño (útil si no hay ícono en la bandeja). Para `showmethekey`: ventana de teclas en pantalla con el interruptor de la app; en el escritorio de Wayland puede que haya que fijarla "siempre visible" con las reglas de ventana de tu compositor (en el repositorio están los pasos para GNOME, KDE, Sway y Hyprland).

> **Ojo:** estas herramientas muestran **todo** lo que tecleás, incluidas contraseñas. Pausalas (o cerralas) antes de entrar a una cuenta o de usar `sudo`. En `showmethekey`, apretar `Alt` dos veces pausa; en `screenkey` se puede desactivar desde el ícono.

### Consejos de proyección

- **Fuente grande:** en la terminal, 20 a 24 pt como mínimo. Desde la última fila del aula tiene que leerse. Para ampliar y reducir rápido: `Ctrl +` y `Ctrl -` (o `Ctrl+Shift++`) en la mayoría de las terminales.
- **Tema claro y alto contraste:** un proyector deslava los colores. Fondo claro con texto oscuro, sin grises tenues ni verde sobre negro.
- **Prompt corto:** un prompt largo (usuario, máquina, ruta completa, rama) se come el ancho de la pantalla. Probá `PS1='$ '` en bash, y en PowerShell `function prompt { "PS> " }`. Se pierde al cerrar la terminal, que es lo que querés.
- **Ventana de teclas visible:** ubicala abajo y a un costado, sin tapar el código.
- **Un solo comando por vez:** escribí despacio, dejá que se vea el resultado y recién ahí seguí.
- **Pantalla limpia:** `clear` o `Ctrl+L` antes de cada ejemplo nuevo.
- **Vim:** `:set number` muestra números de línea; sirve para señalar "mirá la línea 12".
- **Probar antes:** hacé un ensayo con el proyector real, que la resolución cambia lo que se ve.

---

## 4. Chuleta de una hoja

| Terminal | | Vim | |
|---|---|---|---|
| `pwd` | dónde estoy | `i` | escribir |
| `ls` / `ls -la` | listar | `Esc` | volver a Normal |
| `cd carpeta` / `cd ..` | entrar / subir | `:w` | guardar |
| `mkdir x` | crear carpeta | `:q` | salir |
| `touch x` / `New-Item x` | crear archivo | `:wq` | guardar y salir |
| `cp a b` | copiar | `:q!` | salir sin guardar |
| `mv a b` | mover o renombrar | `dd` | borrar línea |
| `rm x` | borrar (sin papelera) | `u` | deshacer |
| `cat x` / `less x` | leer archivo | `/texto` | buscar |
| `Tab` | completar | `n` | siguiente |
| flecha arriba / `Ctrl+R` | historial | `ZZ` | guardar y salir |
| `Ctrl+C` | cortar proceso | | |

---

## 5. Referencias

- Vim, manual de usuario, "Capítulo 2: Editing a little bit": <https://vimhelp.org/usr_02.txt.html>
- Vim, índice de ayuda: <https://vimhelp.org/>
- screenkey, repositorio y README: <https://gitlab.com/screenkey/screenkey>
- showmethekey, repositorio y README: <https://github.com/AlynxZhou/showmethekey>
- KeyCastr, repositorio: <https://github.com/keycastr/keycastr>
- Carnac, repositorio: <https://github.com/Code52/carnac>
- Microsoft Learn, alias de PowerShell (`about_Aliases`): <https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_aliases>
- GNU Coreutils, manual (ls, cp, mv, rm): <https://www.gnu.org/software/coreutils/manual/>
