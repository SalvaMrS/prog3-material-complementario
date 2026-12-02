# Taller de herramientas de trabajo · Programación 3

Material complementario de las clases de consulta de **Programación 3**
(Tecnicatura Universitaria en Inteligencia Artificial, FCEIA, Universidad Nacional de Rosario).

Autor: Salvador Sanchez. Licencia: [CC BY-SA 4.0](LICENSE).

## Cuadernillos (PDF, última versión)

| Cuadernillo | Tema |
|---|---|
| [00 · Terminal y Vim de supervivencia](https://github.com/SalvaMrS/prog3-taller-herramientas/releases/latest/download/00_terminal_y_vim_supervivencia.pdf) | Referencia rápida de comandos |
| [01 · En mi máquina anda](https://github.com/SalvaMrS/prog3-taller-herramientas/releases/latest/download/01_entornos_virtuales_y_git.pdf) | Entornos virtuales (`venv`, `uv`) y Git desde el día uno |
| [02 · Rompí algo que andaba](https://github.com/SalvaMrS/prog3-taller-herramientas/releases/latest/download/02_git_local.pdf) | Git local: historial, ramas y volver atrás |
| [03 · Los dos tocamos el mismo archivo](https://github.com/SalvaMrS/prog3-taller-herramientas/releases/latest/download/03_git_remoto_colaborativo.pdf) | GitHub, pull requests y conflictos |
| [04 · Me pasaron un proyecto y no corre](https://github.com/SalvaMrS/prog3-taller-herramientas/releases/latest/download/04_proyecto_reproducible.pdf) | Proyecto reproducible sobre un TP real |

Cada cuadernillo trae ejercicios intercalados y, al final, la sección **Soluciones**.

## Material docente

| Documento | Para qué |
|---|---|
| [05 · Guía docente](https://github.com/SalvaMrS/prog3-taller-herramientas/releases/latest/download/05_guia_docente.pdf) | Plan de cada encuentro, guion de live coding, énfasis, manual de situaciones, inseguridades de los estudiantes y respuestas sugeridas, evaluación formativa y registro docente |

Cada cambio que se sube a `main` recompila los PDF automáticamente (GitHub Actions) y los publica en
[Releases](https://github.com/SalvaMrS/prog3-taller-herramientas/releases).

## Ver los cambios

- [CHANGELOG.md](CHANGELOG.md): resumen de qué cambió y por qué.
- [Historial de commits](https://github.com/SalvaMrS/prog3-taller-herramientas/commits/main): cada cambio, línea por línea.
- Sugerencias y errores: abrí un [issue](https://github.com/SalvaMrS/prog3-taller-herramientas/issues) o un pull request.

## Estructura

```
cuadernillos/   fuentes en Markdown (lo que se edita)
latex/          plantilla LaTeX, filtro de pandoc, logos y configuración de diagramas
scripts/        compilar.sh, capturas_terminal.py, capturas_github.py
capturas/       capturas reales (PNG) que usan los cuadernillos
GUIA_ESTILO.md  cómo se escriben los cuadernillos
```

## Compilar localmente

Requiere `pandoc` 3.x, `tectonic` y Node.js (para los diagramas Mermaid).

```bash
scripts/compilar.sh                                   # todos
scripts/compilar.sh cuadernillos/01_entornos_virtuales_y_git.md   # uno
```

Los PDF quedan en `pdf/`.

Los logos de la FCEIA y la UNR pertenecen a sus instituciones y no están incluidos en la licencia CC BY-SA.
