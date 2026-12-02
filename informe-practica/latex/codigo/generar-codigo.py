"""Genera las páginas de código del informe: todo el código OpenSCAD de las cajas y paneles
(codigo/codigo-paneles.tex) y del bote (codigo/codigo-bote.tex), cortado en líneas de ANCHO
caracteres, para mostrarlo como textura.
Uso (desde informe-practica/latex): python3 codigo/generar-codigo.py"""
import os
ANCHO = 58
PROYECTOS = [
    ('codigo/popusintes-cajas-paneles', ['comun', 'plantilla', 'grilla', 'ataconso', 'compa', 'envo',
     'noti', 'pane', 'recta', 'relo', 'rerelo', 'secu'], 'codigo/codigo-paneles.tex'),
    ('codigo/bote', ['hardware/bote-v-0-rev-a', 'hardware/bote-v-0-rev-b', 'hardware/bote-v-0-rev-c',
     'hardware/bote-v-0-rev-d', 'hardware/bote-v-0-rev-e'], 'codigo/codigo-bote.tex'),
]
ESC = {'\\': r'\textbackslash{}', '{': r'\{', '}': r'\}', '$': r'\$', '&': r'\&', '#': r'\#',
       '%': r'\%', '_': r'\_', '^': r'\^{}', '~': r'\~{}', ' ': '~'}

def esc(t):
    return ''.join(ESC.get(c, c) for c in t)

def generar(BASE, ORDEN, SALIDA):
    archivos = []
    for d in ORDEN:
        p = os.path.join(BASE, d)
        if os.path.isdir(p):
            archivos += [os.path.join(p, f) for f in sorted(os.listdir(p)) if f.endswith('.scad')]
    todos = {os.path.join(r, f) for r, _, fs in os.walk(BASE) for f in fs if f.endswith('.scad')}
    assert set(archivos) == todos, todos - set(archivos)

    lineas_codigo = 0
    out = ['% Generado por codigo/generar-codigo.py: no editar a mano.']
    for f in archivos:
        out.append(r'\archivocodigo{%s}' % esc(f[len(BASE) + 1:]))
        anterior_vacia = False
        for l in open(f, encoding='utf-8').read().rstrip('\n').split('\n'):
            lineas_codigo += 1
            l = l.rstrip().replace('\t', '    ')
            if not l:
                if not anterior_vacia:
                    out.append(r'\lineacodigo{}')
                anterior_vacia = True
                continue
            anterior_vacia = False
            while len(l) > ANCHO:
                out.append(r'\lineacodigo{%s}' % esc(l[:ANCHO]))
                l = l[ANCHO:]
            out.append(r'\lineacodigo{%s}' % esc(l))
    open(SALIDA, 'w', encoding='utf-8').write('\n'.join(out) + '\n')
    print(SALIDA, len(archivos), 'archivos,', lineas_codigo, 'líneas,', len(out), 'renglones')


for proyecto in PROYECTOS:
    generar(*proyecto)
