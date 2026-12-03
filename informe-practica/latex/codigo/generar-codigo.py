"""Genera las páginas de código del informe: todo el código OpenSCAD de las cajas y paneles
(codigo/codigo-paneles.tex), del bote (codigo/codigo-bote.tex) y de la carcasa de tacto48
(codigo/codigo-tacto48.tex), cortado en líneas de ANCHO
caracteres (o el ancho propio del proyecto, si su letra es más grande), para mostrarlo como textura.
Uso (desde informe-practica/latex): python3 codigo/generar-codigo.py"""
import os
ANCHO = 45
# tacto48 tiene poco código, así que va con letra más grande (\codigoyficha[1.85] en cuerpo.tex) y líneas más cortas
ANCHO_TACTO48 = 24
PROYECTOS = [
    ('codigo/popusintes-cajas-paneles', ['comun', 'plantilla', 'grilla', 'ataconso', 'compa', 'envo',
     'noti', 'pane', 'recta', 'relo', 'rerelo', 'secu'], 'codigo/codigo-paneles.tex'),
    ('codigo/bote', ['hardware/bote-v-0-rev-a', 'hardware/bote-v-0-rev-b', 'hardware/bote-v-0-rev-c',
     'hardware/bote-v-0-rev-d', 'hardware/bote-v-0-rev-e'], 'codigo/codigo-bote.tex'),
    ('codigo/tacto48', ['modelado-caja'], 'codigo/codigo-tacto48.tex', ANCHO_TACTO48),
]
ESC = {'\\': r'\textbackslash{}', '{': r'\{', '}': r'\}', '$': r'\$', '&': r'\&', '#': r'\#',
       '%': r'\%', '_': r'\_', '^': r'\^{}', '~': r'\~{}', ' ': '~'}

def esc(t):
    return ''.join(ESC.get(c, c) for c in t)

def generar(BASE, ORDEN, SALIDA, ancho=ANCHO):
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
        # las rutas largas pueden cortarse después de cada / y de cada _
        out.append(r'\archivocodigo{%s}' % esc(f[len(BASE) + 1:]).replace('/', r'/\allowbreak{}').replace(r'\_', r'\_\allowbreak{}'))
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
            while len(l) > ancho:
                out.append(r'\lineacodigo{%s}' % esc(l[:ancho]))
                l = l[ancho:]
            out.append(r'\lineacodigo{%s}' % esc(l))
    open(SALIDA, 'w', encoding='utf-8').write('\n'.join(out) + '\n')
    print(SALIDA, len(archivos), 'archivos,', lineas_codigo, 'líneas,', len(out), 'renglones')


for proyecto in PROYECTOS:
    generar(*proyecto)
