"""Capturas reales de páginas públicas de GitHub del propio repositorio del material.

Uso: uv run --no-project --with playwright python scripts/capturas_github.py [URL_PR]
"""
import sys
from pathlib import Path

from playwright.sync_api import sync_playwright

REPO_URL = "https://github.com/SalvaMrS/prog3-material-complementario"
SALIDA = Path(__file__).resolve().parent.parent / "capturas"

PAGINAS = {
    "03_github_repo": (REPO_URL, 1280, 860),
    "03_github_commits": (f"{REPO_URL}/commits/main", 1280, 700),
}


def main():
    paginas = dict(PAGINAS)
    if len(sys.argv) > 1:
        pr = sys.argv[1]
        paginas["03_github_pr"] = (pr, 1280, 900)
        paginas["03_github_pr_archivos"] = (f"{pr}/files", 1280, 900)
    SALIDA.mkdir(exist_ok=True)
    with sync_playwright() as p:
        nav = p.chromium.launch(executable_path="/usr/bin/chromium")
        ctx = nav.new_context(locale="es-AR", color_scheme="light", device_scale_factor=1.5,
                              viewport={"width": 1280, "height": 900})
        pg = ctx.new_page()
        for nombre, (url, ancho, alto) in paginas.items():
            pg.set_viewport_size({"width": ancho, "height": alto})
            pg.goto(url, wait_until="domcontentloaded", timeout=60000)
            pg.add_style_tag(content="header.HeaderMktg, .js-header-wrapper, [data-testid='banner'], .flash-full {display:none !important}")
            pg.wait_for_timeout(5000)
            pg.screenshot(path=str(SALIDA / f"{nombre}.png"))
            print("OK", nombre)
        nav.close()


if __name__ == "__main__":
    main()
