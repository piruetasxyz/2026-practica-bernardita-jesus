"""dibuja los paneles de los popusintes (v0.0.9) para la portada, como tikz.

lee los contornos que exportó openscad en figuras/paneles/*.svg (una
proyección de cada panel) y escribe figuras/paneles-portada.tex y ../imagenes/paneles-portada.svg (y la
versión con los nombres de los módulos, paneles-nombres), con cada
panel relleno de un color distinto y las perforaciones caladas.

uso, desde informe-practica/latex:  python3 paneles-portada.py
"""

import re
from pathlib import Path

AQUI = Path(__file__).resolve().parent
MODULOS = ["ataconso", "compa", "envo", "noti", "pane", "recta", "relo", "rerelo", "secu", "suma"]
COLORES = ["F27BAA", "FFA96B", "F5CC3D", "6FD3A0", "6BB8EE", "A98BE8", "D68BDA", "4FC6BD", "F58E7A", "A9CC6B"]
SEPARACION = 9  # mm entre paneles


def subtrazos(svg):
    d = re.search(r'd="([^"]+)"', svg).group(1)
    trazos = []
    for parte in re.split(r"[Mm]", d)[1:]:
        puntos = [(float(x), -float(y)) for x, y in re.findall(r"(-?[\d.e-]+),(-?[\d.e-]+)", parte)]
        trazos.append(puntos)
    return trazos


def dibujar(nombre, con_nombres):
    """escribe figuras/<nombre>.tex (tikz) e ../imagenes/<nombre>.svg."""
    alto = 128.5
    abajo = 14 if con_nombres else 0  # espacio para los nombres
    salida = [r"\begin{tikzpicture}[x=1mm,y=1mm]"]
    svg = []
    x0 = 0
    for modulo, color in zip(MODULOS, COLORES):
        trazos = subtrazos((AQUI / "figuras" / "paneles" / f"{modulo}.svg").read_text())
        ancho = max(x for t in trazos for x, _ in t)
        camino = " ".join(
            " -- ".join(f"({x0 + x:.2f},{y:.2f})" for x, y in t) + " -- cycle" for t in trazos)
        salida.append(rf"\definecolor{{p{modulo}}}{{HTML}}{{{color}}}")
        salida.append(rf"\fill[p{modulo}, even odd rule] {camino};")
        d = " ".join("M " + " L ".join(f"{x0 + x:.2f},{alto - y:.2f}" for x, y in t) + " Z" for t in trazos)
        svg.append(f'<path fill="#{color}" fill-rule="evenodd" d="{d}"/>')
        if con_nombres:
            salida.append(rf"\node[anchor=base, text=gris, font=\fontsize{{20}}{{24}}\selectfont] "
                          rf"at ({x0 + ancho / 2:.2f},-10) {{{modulo}}};")
            svg.append(f'<text x="{x0 + ancho / 2:.2f}" y="{alto + 9:.2f}" text-anchor="middle" '
                       f'font-family="IBM Plex Mono, monospace" font-size="6" fill="#707070">{modulo}</text>')
        x0 += ancho + SEPARACION
    salida.append(r"\end{tikzpicture}")
    (AQUI / "figuras" / f"{nombre}.tex").write_text("\n".join(salida) + "\n")
    ancho_total = x0 - SEPARACION
    (AQUI.parent / "imagenes").mkdir(exist_ok=True)
    (AQUI.parent / "imagenes" / f"{nombre}.svg").write_text(
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {ancho_total:.2f} {alto + abajo}" '
        f'width="{ancho_total * 4:.0f}" height="{(alto + abajo) * 4:.0f}">\n' + "\n".join(svg) + "\n</svg>\n")
    print(f"listo: figuras/{nombre}.tex e ../imagenes/{nombre}.svg")


# portada: sin nombres; proyecto #1: con el nombre de cada módulo
dibujar("paneles-portada", False)
dibujar("paneles-nombres", True)
