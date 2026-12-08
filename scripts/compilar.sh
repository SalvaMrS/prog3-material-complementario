#!/usr/bin/env bash
# Compila los cuadernillos a PDF con pandoc + LaTeX (tectonic).
# Uso: scripts/compilar.sh [cuadernillos/01_*.md ...]
set -euo pipefail
cd "$(dirname "$0")/.."

REPO_URL="${REPO_URL:-https://github.com/SalvaMrS/prog3-material-complementario}"
VERSION="$(date +%Y-%m-%d)"
if git rev-parse --short HEAD >/dev/null 2>&1; then VERSION="$VERSION · $(git rev-parse --short HEAD)"; fi

etiqueta() {
  case "$1" in
    00) echo "Referencia transversal|64748B" ;;
    01) echo "Módulo 1|2563EB" ;;
    02) echo "Módulo 2|7C3AED" ;;
    03) echo "Módulo 3|059669" ;;
    04) echo "Módulo 4|D97706" ;;
    05) echo "Guía docente|0F766E" ;;
    06) echo "Banco de dudas|BE185D" ;;
    07) echo "Contrato y evaluación|0369A1" ;;
    *)  echo "Cuadernillo|2563EB" ;;
  esac
}

mkdir -p pdf build latex/figuras
export FIGURAS_DIR="$PWD/latex/figuras"
export REPO_DIR="$PWD"
archivos=("$@")
[ ${#archivos[@]} -eq 0 ] && archivos=(cuadernillos/0*.md)

for md in "${archivos[@]}"; do
  base="$(basename "$md" .md)"
  IFS='|' read -r etq color <<<"$(etiqueta "${base:0:2}")"
  sed -E 's/^```vim +(normal|insertar|comando|visual)[[:space:]]*$/```vim-\1/' "$md" | pandoc -f gfm+yaml_metadata_block -t latex -s \
    --template latex/plantilla.tex --lua-filter latex/filtros.lua \
    --syntax-highlighting=breezedark --columns=50 \
    -V etiqueta="$etq" -V color="$color" -V assets="$PWD/latex/assets" \
    -V materia="Programación 3" \
    -V carrera="Tecnicatura Universitaria en Inteligencia Artificial" \
    -V espacio="Material complementario · Clases de consulta" \
    -V autor="Salvador Sanchez" \
    -V institucion="Facultad de Ciencias Exactas, Ingeniería y Agrimensura · Universidad Nacional de Rosario" \
    -V version="$VERSION" -V repo="$REPO_URL" \
    -o "build/$base.tex"
  tectonic -X compile --keep-logs --outdir build "build/$base.tex" >"build/$base.salida" 2>&1 \
    || { tail -30 "build/$base.salida"; exit 1; }
  mv "build/$base.pdf" "pdf/$base.pdf"
  echo "OK pdf/$base.pdf"
done
