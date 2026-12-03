# Cómo contribuir

Este es material complementario de **Programación 3** (TUIA, FCEIA, UNR) para las **clases de consulta**. **Cualquiera puede proponer cambios** para adecuar el apunte a más casos: la cátedra, los ayudantes, los estudiantes, docentes de otras materias o de otras facultades que quieran adaptarlo. No hace falta pedir permiso: se propone con un issue o con un pull request desde un fork. No hace falta ser experto: si encontraste un error, una explicación confusa o una duda que se repite, tu aporte sirve.

Antes de escribir, leé [GUIA_ESTILO.md](GUIA_ESTILO.md). Ahí están el enfoque, la terminología y las reglas de redacción. Este archivo es el trámite; la guía es el cómo.

## Qué tipo de cambios sirven

- Un caso que el material no cubre: otro sistema operativo, otro editor, otra versión de una herramienta.
- Un error nuevo para el banco de dudas.
- Un ejercicio con otra situación o con otro nivel de dificultad.
- Una explicación que a tu grupo no le quedó clara, reescrita como a vos te funcionó.
- Una corrección de un comando, un resultado o un dato.

Si no tenés permisos de escritura en el repositorio, hacé un *fork*, creá la rama ahí y abrí el pull request contra `main`.

## Flujo: issue, rama y pull request

1. **Abrí un issue.** Contá qué querés cambiar y por qué. Hay tres plantillas:
   - **Duda nueva**: un error que te trabó y que todavía no está en el banco de dudas.
   - **Error en el material**: algo que dice mal, que falta o que confunde.
   - **Situación docente nueva**: una situación de clase que la guía docente no contempla (para el equipo docente).
2. **Esperá una respuesta** antes de escribir mucho. Así evitamos trabajo repetido o cambios que no van.
3. **Creá una rama** desde `main`, con un nombre corto y descriptivo:

   ```bash
   git switch main
   git pull
   git switch -c banco-duda-uv-path
   ```

4. **Hacé el cambio** y compilá (ver abajo).
5. **Abrí un pull request** contra `main`. El PR tiene una plantilla: completala. Si el cambio es chico, alcanza con dos o tres líneas.
6. **Revisión.** La cátedra comenta el PR. Si hay que ajustar algo, sumá commits a la misma rama.
7. **Merge.** Cuando está aprobado, se mergea a `main`. GitHub Actions recompila los PDF y los publica en Releases.

## Editar los módulos

Las fuentes están en `cuadernillos/`, en Markdown. Eso es lo que se edita: los PDF son un producto, no se tocan a mano.

- `cuadernillos/00_terminal_y_vim_supervivencia.md`: referencia rápida de comandos.
- `cuadernillos/01_entornos_virtuales_y_git.md` a `04_proyecto_reproducible.md`: Módulo 1 a Módulo 4.
- `cuadernillos/05_guia_docente.md`: guía docente.
- `cuadernillos/06_banco_de_dudas.md`: banco de dudas.

Reglas de estilo, en resumen:

- Español rioplatense con voseo ("abrí", "probá"), tono cercano y claro.
- Cada cuadernillo es un **Módulo N**; la instancia presencial es la **clase de consulta**; el conjunto es **material complementario**. Nada de otro nombre para esas cosas.
- Cada concepto con una analogía, un ejemplo concreto y qué se ve en pantalla.
- Comandos exactos, con la salida esperada y qué significa.
- Recuadros con blockquote: `> **Ojo:** ...`, `> **Tip de terminal:** ...`.
- Ejercicios con el formato `> **Ejercicio N.M · Título.**` y su solución en `## Soluciones`.
- Una sección empieza en una página nueva.

El detalle completo está en [GUIA_ESTILO.md](GUIA_ESTILO.md). Si tu cambio toca la redacción, leelo entero.

## Compilar

Requiere `pandoc` 3.x, `tectonic` y Node.js (para los diagramas Mermaid).

```bash
scripts/compilar.sh                                              # todos los módulos
scripts/compilar.sh cuadernillos/01_entornos_virtuales_y_git.md  # uno solo
```

Los PDF quedan en `pdf/`. Si `tectonic` falla, el script muestra las últimas 30 líneas del log.

Para revisar los saltos de página:

```bash
python3 scripts/revisar_saltos.py
```

Tiene que terminar sin avisos. Si marca algo, corregí el cuadernillo antes de abrir el PR.

## Agregar una entrada al banco de dudas

El banco de dudas vive en `cuadernillos/06_banco_de_dudas.md`. Una entrada nueva se agrega al final, con el siguiente ID correlativo (`D-07`, `D-08`, ...) y con esta forma:

````markdown
### D-NN · Me pasa: <síntoma en una línea>

```text
<mensaje de error textual, tal como sale>
```

**Por qué pasa.** <la causa, en dos o tres frases>

**Cómo lo resolvés.**

1. <paso>
2. <paso>

**Cómo verificás que quedó.** <comando y salida esperada>

**Si no se resuelve, traé a la consulta:** <qué datos>

**Ver también:** Módulo N, sección X.Y (<título de la sección>).
````

Además, sumá la fila al índice rápido de la sección 2, con el mensaje, el ID y el módulo.

Reglas para una entrada:

- El título empieza con "Me pasa:" y describe el síntoma, no la solución.
- El mensaje de error va textual, en bloque `text`. Si no lo pudiste reproducir en todos los sistemas, agregá *(mensaje de referencia, puede variar)*.
- Explicá primero por qué pasa y después cómo se resuelve. Los pasos van numerados.
- Si el mensaje sale en inglés, no lo traduzcas: es lo que la persona ve en pantalla.
- Probá la solución en un directorio temporal antes de escribirla.

## Probar comandos nuevos

Todo comando que agregues al material se prueba de verdad, en un directorio temporal:

```bash
mkdir -p /tmp/prueba && cd /tmp/prueba
# correr el comando, comprobar la salida y copiarla al material
```

No alcanza con que el comando "debería andar". Si toca Git o `uv`, probalo con Git y `uv` reales. Si toca Windows o macOS y no tenés esa máquina, decilo en el PR: así alguien más lo verifica.

## Anotar el cambio en el CHANGELOG

Cada cambio que se mergea se anota en [CHANGELOG.md](CHANGELOG.md), con la fecha, qué cambió y por qué. Va en la entrada de la fecha del merge, como ítem de lista. Un cambio de redacción chico también se anota: el registro es para quien lee el material y quiere saber qué se movió.

## Licencia

El material se publica con licencia [CC BY-SA 4.0](LICENSE). Al proponer un cambio, aceptás que tu aporte se publique con esa misma licencia. Los logos de la FCEIA y la UNR pertenecen a sus instituciones y no están incluidos en la licencia.
