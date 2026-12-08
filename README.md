# Material complementario · Programación 3

Material complementario de **Programación 3** (Tecnicatura Universitaria en Inteligencia Artificial,
FCEIA, Universidad Nacional de Rosario) para trabajar en las **clases de consulta**:
entornos virtuales (`venv`, `uv`), Git y GitHub, y proyectos reproducibles.

Autor: Salvador Sanchez. Licencia: [CC BY-SA 4.0](LICENSE).

> **Este material es abierto: cualquiera puede proponer cambios.** Si tu grupo, tu carrera o tu laboratorio tiene otro caso (otro sistema operativo, otro editor, otra herramienta, un error que acá no aparece), abrí un *issue* o mandá un *pull request* para adecuar el apunte. No hace falta pedir permiso ni conocer el repositorio: la guía está en [CONTRIBUTING.md](CONTRIBUTING.md).

El material tiene tres partes:

1. **Para el alumno**: módulos autosuficientes con ejercicios y soluciones, y un banco de dudas para resolver los errores más comunes antes de consultar.
2. **Cómo dictarlo**: la guía docente, con el plan de cada módulo para una clase de consulta.
3. **Cómo resolver las dudas de cada alumno**: el banco de dudas (alumno) y el protocolo de atención de consultas de la guía docente.

## Para el alumno (PDF, última versión)

| Documento | Tema |
|---|---|
| [00 · Terminal y Vim de supervivencia](https://github.com/SalvaMrS/prog3-material-complementario/releases/latest/download/00_terminal_y_vim_supervivencia.pdf) | Referencia rápida de comandos para todos los módulos |
| [Módulo 1 · En mi máquina anda](https://github.com/SalvaMrS/prog3-material-complementario/releases/latest/download/01_entornos_virtuales_y_git.pdf) | Entornos virtuales (`venv`, `uv`) y Git desde el día uno |
| [Módulo 2 · Rompí algo que andaba](https://github.com/SalvaMrS/prog3-material-complementario/releases/latest/download/02_git_local.pdf) | Git local: historial, ramas y volver atrás |
| [Módulo 3 · Los dos tocamos el mismo archivo](https://github.com/SalvaMrS/prog3-material-complementario/releases/latest/download/03_git_remoto_colaborativo.pdf) | GitHub, pull requests y conflictos |
| [Módulo 4 · Me pasaron un proyecto y no corre](https://github.com/SalvaMrS/prog3-material-complementario/releases/latest/download/04_proyecto_reproducible.pdf) | Proyecto reproducible sobre un TP real |
| [Banco de dudas](https://github.com/SalvaMrS/prog3-material-complementario/releases/latest/download/06_banco_de_dudas.pdf) | "Me pasa esto": por qué pasa, cómo lo resolvés y qué traer a la consulta |
| [Contrato de trabajo y evaluación](https://github.com/SalvaMrS/prog3-material-complementario/releases/latest/download/07_contrato_y_evaluacion.pdf) | Qué se espera de vos, qué se evalúa, cómo se devuelve y qué hacemos si pasa algo |

Cada módulo trae ejercicios intercalados y, al final, la sección **Soluciones**.

## Para el docente

| Documento | Para qué |
|---|---|
| [Guía docente](https://github.com/SalvaMrS/prog3-material-complementario/releases/latest/download/05_guia_docente.pdf) | Cómo dictar cada módulo en una clase de consulta y cómo atender las dudas de cada alumno: protocolo de atención, escalera de ayuda, situaciones frecuentes, inseguridades con respuestas sugeridas y registro de consultas |

## Para proponer y acordar con la cátedra

- [CONTRIBUTING.md](CONTRIBUTING.md): cómo proponer cambios (issue, rama y pull request) y cómo sumar una duda al banco.
- [docs/mail_a_la_catedra.md](docs/mail_a_la_catedra.md), [docs/presentacion_catedra.md](docs/presentacion_catedra.md) y [docs/modelo_de_acta.md](docs/modelo_de_acta.md): pedido de reunión, guion de 5 diapositivas y modelo de acta para dejar constancia del aval.

## Ver los cambios

Cada cambio que se sube a `main` recompila los PDF automáticamente (GitHub Actions) y los publica en
[Releases](https://github.com/SalvaMrS/prog3-material-complementario/releases).

- [CHANGELOG.md](CHANGELOG.md): qué cambió y por qué. Las dudas nuevas que aparecen en las consultas se agregan al banco de dudas y quedan registradas acá.
- [Historial de commits](https://github.com/SalvaMrS/prog3-material-complementario/commits/main): cada cambio, línea por línea.
- Sugerencias y errores: abrí un [issue](https://github.com/SalvaMrS/prog3-material-complementario/issues) o un pull request.

## Estructura

```
cuadernillos/   fuentes en Markdown (lo que se edita)
capturas/       capturas reales (PNG) que usan los módulos
latex/          plantilla LaTeX, filtro de pandoc, logos y configuración de diagramas
scripts/        compilar.sh, capturas_terminal.py, capturas_github.py
docs/           mail, presentación y acta para el aval de la cátedra
GUIA_ESTILO.md  enfoque, terminología y cómo se escribe el material
```

## Compilar localmente

Requiere `pandoc` 3.x, `tectonic` y Node.js (para los diagramas Mermaid).

```bash
scripts/compilar.sh                                              # todos
scripts/compilar.sh cuadernillos/01_entornos_virtuales_y_git.md  # uno
```

Los PDF quedan en `pdf/`.

Los logos de la FCEIA y la UNR pertenecen a sus instituciones y no están incluidos en la licencia CC BY-SA.
