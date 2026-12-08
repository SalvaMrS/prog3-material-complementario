"""Genera capturas reales de terminal (tmux + nvim --clean + git + uv) como PNG.

Uso: uv run --no-project --with playwright --with ansi2html python scripts/capturas_terminal.py
Cada escena corre comandos reales en un directorio temporal dentro de tmux,
captura la pantalla con colores y la renderiza en una ventana tipo terminal.
"""
import shutil
import subprocess
import tempfile
import time
from pathlib import Path

from ansi2html import Ansi2HTMLConverter
from playwright.sync_api import sync_playwright

REPO = Path(__file__).resolve().parent.parent
SALIDA = REPO / "capturas"
SESION = "capturas-material"
ANCHO, ALTO = 92, 20


def tmux(*args):
    return subprocess.run(["tmux", *args], check=True, capture_output=True, text=True).stdout


def escribir(texto, enter=True, espera=0.8):
    tmux("send-keys", "-t", SESION, "-l", texto)
    if enter:
        tmux("send-keys", "-t", SESION, "Enter")
    time.sleep(espera)


def tecla(*teclas, espera=0.5):
    tmux("send-keys", "-t", SESION, *teclas)
    time.sleep(espera)


def capturar():
    return tmux("capture-pane", "-t", SESION, "-e", "-p")


def limpiar():
    escribir("clear", espera=0.4)


def preparar(tmp: Path):
    env = (f"env -i HOME={tmp} TERM=xterm-256color PATH={Path(shutil.which('uv')).parent}:/usr/bin:/bin "
           f"GIT_EDITOR='nvim --clean' UV_PYTHON_PREFERENCE=only-system LANG=es_AR.UTF-8 LC_ALL=es_AR.UTF-8 "
           f"PS1='\\[\\e[1;32m\\]estudiante@lab\\[\\e[0m\\]:\\[\\e[1;36m\\]\\w\\[\\e[0m\\]$ ' bash --norc --noprofile")
    subprocess.run(["tmux", "kill-session", "-t", SESION], capture_output=True)
    tmux("new-session", "-d", "-s", SESION, "-x", str(ANCHO), "-y", str(ALTO), "-c", str(tmp), env)
    time.sleep(1)
    escribir("git config --global user.name 'Ana Pérez'; git config --global user.email ana@ejemplo.com; "
             "git config --global init.defaultBranch main; git config --global color.ui always", espera=0.5)
    limpiar()


def escenas(tmp: Path):
    capturas = {}

    # 1. Error clásico: falta una librería
    escribir("mkdir tp && cd tp && printf 'import pandas as pd\\nprint(pd.read_csv(\"notas.csv\").describe())\\n' > main.py")
    limpiar()
    escribir("python3 main.py", espera=1.5)
    capturas["01_modulenotfound"] = ("Terminal", capturar())

    # 2. uv: crear proyecto, agregar dependencia y correr
    limpiar()
    escribir("cd ~ && uv init --no-package saludador && cd saludador && uv add rich", espera=8)
    capturas["01_uv_init_add"] = ("Terminal", capturar())

    # 3. git status y primer commit
    limpiar()
    escribir("git status", espera=1)
    capturas["01_git_status"] = ("Terminal", capturar())
    limpiar()
    escribir("git add . && git commit -m 'Primer commit: proyecto con uv y rich' && git log --oneline", espera=1.5)
    capturas["01_primer_commit"] = ("Terminal", capturar())

    # 4. git commit sin -m abre el editor (Vim)
    escribir("echo '# Saludador' >> README.md && git add README.md", espera=0.6)
    limpiar()
    escribir("git commit", espera=1.5)
    tecla("i")
    escribir("Agrega título al README", enter=False, espera=0.3)
    tecla("Escape")
    escribir(":wq", enter=False, espera=0.4)
    capturas["01_vim_commit"] = ("Terminal · Vim", capturar())
    tecla("Enter", espera=1)

    # 5. Historial con ramas
    limpiar()
    escribir("cd ~ && mkdir notas && cd notas && git init -q && "
             "printf 'def promedio(notas):\\n    return sum(notas) / len(notas)\\n' > notas.py && "
             "git add . && git commit -qm 'Agrega promedio' && "
             "git switch -qc redondeo && sed -i 's#return sum(notas) / len(notas)#return round(sum(notas) / len(notas), 2)#' notas.py && "
             "git commit -qam 'Redondea el promedio a dos decimales' && "
             "git switch -q main && sed -i 's#return sum(notas) / len(notas)#return sum(notas) / max(len(notas), 1)#' notas.py && "
             "git commit -qam 'Evita dividir por cero'", espera=1.5)
    limpiar()
    escribir("git merge redondeo", espera=1.5)
    capturas["03_conflicto_merge"] = ("Terminal", capturar())
    limpiar()
    escribir("git status", espera=1)
    capturas["03_conflicto_status"] = ("Terminal", capturar())
    limpiar()
    escribir("nvim --clean notas.py", espera=1.5)
    capturas["03_conflicto_vim"] = ("Terminal · Vim", capturar())
    escribir(":q!", espera=0.8)
    escribir("git merge --abort", espera=0.5)
    escribir("git merge -q -X theirs redondeo -m 'Integra redondeo' >/dev/null", espera=1)
    limpiar()
    escribir("git log --oneline --graph --all", espera=1)
    capturas["02_log_graph"] = ("Terminal", capturar())

    # 6. git diff con colores
    escribir("sed -i 's#, 2)#, 1)#' notas.py", espera=0.4)
    limpiar()
    escribir("git diff", espera=1)
    capturas["02_git_diff"] = ("Terminal", capturar())
    return capturas


def recortar(texto: str) -> str:
    lineas = texto.rstrip("\n").split("\n")
    while lineas and not lineas[-1].strip():
        lineas.pop()
    return "\n".join(lineas)


def html_ventana(titulo, ansi):
    conv = Ansi2HTMLConverter(dark_bg=True, scheme="xterm", inline=True)
    cuerpo = conv.convert(ansi, full=False)
    return f"""<!doctype html><html><head><meta charset="utf-8"><style>
body {{ margin:0; padding:18px; background:transparent; }}
.win {{ display:inline-block; border-radius:10px; overflow:hidden; box-shadow:0 6px 18px rgba(0,0,0,.35);
       background:#1e1e2e; min-width:720px; }}
.bar {{ background:#11111b; color:#a6adc8; font:12px 'Liberation Sans',sans-serif; padding:7px 12px; }}
.bar i {{ display:inline-block; width:11px; height:11px; border-radius:50%; margin-right:6px; vertical-align:-1px; }}
pre {{ margin:0; padding:10px 14px 14px; color:#cdd6f4; font:14px/1.35 'Liberation Mono',monospace; font-variant-ligatures:none; font-feature-settings:'liga' 0,'calt' 0; white-space:pre; }}
</style></head><body><div class="win"><div class="bar"><i style="background:#ef4444"></i><i style="background:#f59e0b"></i><i style="background:#22c55e"></i>&nbsp;{titulo}</div><pre>{cuerpo}</pre></div></body></html>"""


def main():
    SALIDA.mkdir(exist_ok=True)
    tmp = Path("/tmp/home-estudiante")
    shutil.rmtree(tmp, ignore_errors=True)
    tmp.mkdir()
    if True:
        preparar(tmp)
        try:
            capturas = escenas(tmp)
        finally:
            subprocess.run(["tmux", "kill-session", "-t", SESION], capture_output=True)
            shutil.rmtree(tmp, ignore_errors=True)
    with sync_playwright() as p:
        nav = p.chromium.launch(executable_path="/usr/bin/chromium")
        pg = nav.new_page(device_scale_factor=2)
        for nombre, (titulo, ansi) in capturas.items():
            pg.set_content(html_ventana(titulo, recortar(ansi)))
            pg.locator(".win").screenshot(path=str(SALIDA / f"{nombre}.png"))
            print("OK", nombre)
        nav.close()


if __name__ == "__main__":
    main()
