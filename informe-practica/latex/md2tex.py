"""convierte ../README.md (el borrador del informe) en portada.tex y cuerpo.tex.

uso, desde informe-practica/latex:  python3 md2tex.py

reglas:
- lo que está antes de "## Glosario" es la portada (tabla de datos) y el
  índice, que latex arma solo
- "## titulo" es un capítulo, "### Proyecto #n: nombre" abre un proyecto,
  otros "###" y "####" son subtítulos
- el texto va a dos columnas; las tablas, la carta gantt y las imágenes
  muy anchas cortan las columnas y van al ancho de la página
- "**[Pendiente: ...]**" se marca en naranjo
"""

import re
import subprocess
from pathlib import Path

AQUI = Path(__file__).resolve().parent
RAIZ = AQUI.parent.parent
README = AQUI.parent / "README.md"


def escapar(t):
    for a, b in [("\\", r"\textbackslash{}"), ("&", r"\&"), ("%", r"\%"),
                 ("$", r"\$"), ("#", r"\#"), ("_", r"\_"), ("{", r"\{"),
                 ("}", r"\}"), ("~", r"\textasciitilde{}"), ("^", r"\^{}")]:
        t = t.replace(a, b)
    return t


def enlinea(t):
    """negritas, cursivas, links y pendientes de una línea de markdown."""
    guardados = []

    def guardar(s):
        guardados.append(s)
        return f"\x00{len(guardados) - 1}\x00"

    t = re.sub(r"\*\*\[Pendiente: (.*?)\]\*\*",
               lambda m: guardar(r"\pendiente{" + escapar(m.group(1)) + "}"), t)
    t = re.sub(r"\[([^\]]+)\]\(([^)]+)\)",
               lambda m: guardar(r"\href{" + m.group(2).replace("#", r"\#").replace("%", r"\%")
                                 + "}{" + enlinea(m.group(1)) + "}"), t)
    t = escapar(t)
    t = re.sub(r"\*\*(.+?)\*\*", r"\\textbf{\1}", t)
    t = re.sub(r"(?<![\w*])\*(?!\s)(.+?)(?<!\s)\*(?![\w*])", r"\\textit{\1}", t)
    t = re.sub(r"\x00(\d+)\x00", lambda m: guardados[int(m.group(1))], t)
    return t


def proporcion(ruta):
    """ancho / alto de una imagen, con sips."""
    salida = subprocess.run(["sips", "-g", "pixelWidth", "-g", "pixelHeight", str(ruta)],
                            capture_output=True, text=True).stdout
    w = int(re.search(r"pixelWidth: (\d+)", salida).group(1))
    h = int(re.search(r"pixelHeight: (\d+)", salida).group(1))
    return w / h


def celdas(fila):
    return [c.strip() for c in fila.strip().strip("|").split("|")]


def tabla(filas):
    cab = celdas(filas[0])
    cuerpo = [celdas(f) for f in filas[2:]]
    if all(c == "" for c in cab):
        # ficha de dos columnas sin encabezado
        out = [r"\begin{ficha}"]
        for c in cuerpo:
            out.append(enlinea(c[0].strip("*")) + " & " + enlinea(c[1]) + r" \\")
        out.append(r"\end{ficha}")
        return "\n".join(out), False
    if cab[0] == "Tarea":
        return gantt(cab, cuerpo), True
    # la columna con más texto se estira
    largos = [sum(len(f[i]) for f in cuerpo) for i in range(len(cab))]
    larga = largos.index(max(largos))
    formato = "".join("X" if i == larga else "l" for i in range(len(cab)))
    out = [r"\par\medskip{\small\renewcommand{\arraystretch}{1.3}",
           r"\begin{tabularx}{\linewidth}{@{}" + formato + "@{}}", r"\toprule",
           " & ".join(r"\textbf{" + enlinea(c) + "}" for c in cab) + r" \\", r"\midrule"]
    for f in cuerpo:
        out.append(" & ".join(enlinea(c) for c in f) + r" \\")
    out += [r"\bottomrule", r"\end{tabularx}}\par\medskip"]
    return "\n".join(out), True


def gantt(cab, cuerpo):
    n = len(cab) - 1
    out = [r"\par\medskip\noindent\resizebox{\linewidth}{!}{%",
           r"\begin{ganttchart}[hgrid={*1{draw=grisclaro}}, vgrid={*1{draw=grisclaro}},",
           r"  x unit=0.62cm, y unit chart=0.55cm, title height=1, bar height=0.55,",
           r"  bar/.append style={fill=acento, draw=none},",
           r"  title/.append style={fill=none, draw=none},",
           r"  title label font=\scriptsize, bar label font=\scriptsize]{1}{" + str(n) + "}",
           r"\gantttitle{semanas de práctica}{" + str(n) + r"} \\",
           r"\gantttitlelist{1,...," + str(n) + r"}{1} \\"]
    for f in cuerpo:
        marcas = [i + 1 for i, c in enumerate(f[1:]) if c == "■"]
        tramos = []
        for m in marcas:
            if tramos and tramos[-1][1] == m - 1:
                tramos[-1][1] = m
            else:
                tramos.append([m, m])
        linea = r"\ganttbar{" + enlinea(f[0]) + "}{" + str(tramos[0][0]) + "}{" + str(tramos[0][1]) + "}"
        for a, b in tramos[1:]:
            linea += r" \ganttbar{}{" + str(a) + "}{" + str(b) + "}"
        out.append(linea + r" \\")
    out[-1] = out[-1][:-3]
    out += [r"\end{ganttchart}}\par\medskip"]
    return "\n".join(out)


def portada(lineas):
    datos = {}
    for l in lineas:
        m = re.match(r"\|\s*\*\*(.+?)\*\*\s*\|\s*(.+?)\s*\|", l)
        if m:
            datos[m.group(1)] = m.group(2)
    d = lambda k: escapar(datos.get(k, ""))
    return rf"""\begin{{titlepage}}
\fontsize{{8.8}}{{13}}\selectfont
\noindent\begin{{minipage}}[c]{{0.6\linewidth}}
\IfFileExists{{figuras/logo-faad.png}}{{\includegraphics[height=1.1cm]{{logo-faad.png}}}}{{%
  {{\titulossemi\small\color{{acento}}udp \color{{black}}FACULTAD DE\\ARQUITECTURA, ARTE Y DISEÑO}}}}
\end{{minipage}}\hfill
\begin{{minipage}}[c]{{0.3\linewidth}}\raggedleft
\IfFileExists{{figuras/logo-piruetas.png}}{{\includegraphics[height=1.1cm]{{logo-piruetas.png}}}}{{%
  {{\titulossemi\small {d('Empresa')}}}}}
\end{{minipage}}

\vspace*{{3.2cm}}
\begin{{center}}
  {{\titulos\fontsize{{30}}{{34}}\selectfont\color{{turquesa}} INFORME DE\\PRÁCTICA PROFESIONAL\par}}
  \vspace{{0.4cm}}
  {{\titulossemi\large {d('Alumna')}\par}}
  \vspace{{0.15cm}}
  {{\small\color{{gris}}Escuela de Diseño · Universidad Diego Portales\par}}
\end{{center}}

\vfill
\noindent\begin{{minipage}}[t]{{0.5\linewidth}}
  \textbf{{Inicio:}} {d('Inicio')}\\
  \textbf{{Término:}} {d('Término')}
\end{{minipage}}\hfill
\begin{{minipage}}[t]{{0.4\linewidth}}\raggedleft
  {d('Empresa')}\\
  {d('Total de horas')}
\end{{minipage}}

\vspace{{0.9cm}}
\noindent\resizebox{{\linewidth}}{{!}}{{\input{{figuras/paneles-portada}}}}
\end{{titlepage}}
"""


def cuerpo(lineas):
    out = []
    en_columnas = False

    def abrir():
        nonlocal en_columnas
        if not en_columnas:
            out.append(r"\begin{multicols}{2}")
            en_columnas = True

    def cerrar():
        nonlocal en_columnas
        if en_columnas:
            out.append(r"\end{multicols}")
            en_columnas = False

    i = 0
    while i < len(lineas):
        l = lineas[i].rstrip()
        if not l:
            i += 1
            continue
        if l.startswith("## "):
            cerrar()
            t = enlinea(l[3:])
            out.append(r"\capitulo{" + t + "}{" + t.upper() + "}{" + t.lower() + "}")
        elif m := re.match(r"### Proyecto #(\d+): (.+)", l):
            cerrar()
            out.append(r"\proyecto{" + m.group(1) + "}{" + enlinea(m.group(2)) + "}")
        elif l.startswith("### "):
            abrir()
            out.append(r"\seccion{" + enlinea(l[4:]) + "}")
        elif l.startswith("#### "):
            abrir()
            out.append(r"\subseccion{" + enlinea(l[5:]) + "}")
        elif l.startswith("|"):
            filas = []
            while i < len(lineas) and lineas[i].startswith("|"):
                filas.append(lineas[i])
                i += 1
            tex, ancha = tabla(filas)
            if ancha or tex.startswith(r"\begin{ficha}"):
                cerrar()
            else:
                abrir()
            out.append(tex)
            continue
        elif m := re.match(r"!\[[^\]]*\]\(\./imagenes/([\w-]+)\.svg\)", l):
            # dibujo vectorial propio: se usa su versión tikz de figuras/
            descripcion = ""
            j = i + 1
            while j < len(lineas) and not lineas[j].strip():
                j += 1
            if j < len(lineas) and re.match(r"^\*[^*].*\*$", lineas[j].strip()):
                descripcion = enlinea(lineas[j].strip()[1:-1])
                i = j
            cerrar()
            out.append(r"\par\medskip\noindent\resizebox{\textwidth}{!}{\input{figuras/" + m.group(1) + r"}}\par\vspace{0.4em}"
                       + r"{\centering\scriptsize\color{gris}\itshape " + descripcion + r"\par}\medskip")
        elif m := re.match(r"!\[[^\]]*\]\(\.\./([^)]+)\)", l):
            ruta = m.group(1)
            descripcion = ""
            j = i + 1
            while j < len(lineas) and not lineas[j].strip():
                j += 1
            if j < len(lineas) and re.match(r"^\*[^*].*\*$", lineas[j].strip()):
                descripcion = enlinea(lineas[j].strip()[1:-1])
                i = j
            if proporcion(RAIZ / ruta) > 2:
                cerrar()
                out.append(r"\figura[\textwidth]{" + ruta + "}{" + descripcion + "}")
            else:
                abrir()
                out.append(r"\figura{" + ruta + "}{" + descripcion + "}")
        elif re.match(r"(\d+\.|-) ", l):
            abrir()
            numerada = l[0].isdigit()
            entorno = "enumerate" if numerada else "itemize"
            out.append(r"\begin{" + entorno + "}")
            while i < len(lineas) and re.match(r"(\d+\.|-) ", lineas[i]):
                out.append(r"\item " + enlinea(re.sub(r"^(\d+\.|-) ", "", lineas[i].rstrip())))
                i += 1
                while i < len(lineas) and not lineas[i].strip() and i + 1 < len(lineas) \
                        and re.match(r"(\d+\.|-) ", lineas[i + 1]):
                    i += 1
            out.append(r"\end{" + entorno + "}")
            continue
        else:
            abrir()
            out.append(enlinea(l) + "\n")
        i += 1
    cerrar()
    return "\n".join(out) + "\n"


def main():
    lineas = README.read_text().split("\n")
    corte = lineas.index("## Glosario")
    (AQUI / "portada.tex").write_text(portada(lineas[:corte]))
    (AQUI / "cuerpo.tex").write_text(cuerpo(lineas[corte:]))
    print("listo: portada.tex y cuerpo.tex")


main()
