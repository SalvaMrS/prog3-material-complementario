"""Busca en los PDF títulos o etiquetas que quedan colgados al pie de una página.

Uso: python3 scripts/revisar_saltos.py [pdf/*.pdf]
Heurística: mira la última línea de contenido de cada página (antes del pie) y avisa si
es un título numerado ("4.2 ..."), una etiqueta en negrita típica ("Cómo lo resolvés.",
"Paso a.", "Solución", "Ejercicio") o una línea que termina en ":".
"""
import re
import subprocess
import sys
from pathlib import Path

SOSPECHOSAS = [
    re.compile(r"^\d+\.\d+(\.\d+)?\s+\S"),
    re.compile(r"^(Paso [a-z0-9]+[.)]|Cómo lo resolvés\.|Por qué pasa\.|Idea\.|Error típico\.|Solución)\s*.{0,40}$"),
    re.compile(r":\s*$"),
]
PIE = re.compile(r"(CC BY-SA 4\.0|Página \d+)")


def paginas(pdf: Path) -> int:
    info = subprocess.run(["pdfinfo", str(pdf)], capture_output=True, text=True).stdout
    return int(re.search(r"Pages:\s+(\d+)", info).group(1))


def ultima_linea(pdf: Path, n: int) -> str:
    texto = subprocess.run(["pdftotext", "-f", str(n), "-l", str(n), "-layout", str(pdf), "-"],
                           capture_output=True, text=True).stdout
    lineas = [l.strip() for l in texto.splitlines() if l.strip() and not PIE.search(l)]
    return lineas[-1] if lineas else ""


def main():
    pdfs = [Path(a) for a in sys.argv[1:]] or sorted(Path("pdf").glob("*.pdf"))
    total = 0
    for pdf in pdfs:
        for n in range(2, paginas(pdf) + 1):
            linea = ultima_linea(pdf, n)
            if any(p.search(linea) for p in SOSPECHOSAS):
                total += 1
                print(f"{pdf.name} p.{n}: {linea[:90]}")
    print(f"Total sospechosos: {total}")


if __name__ == "__main__":
    main()
