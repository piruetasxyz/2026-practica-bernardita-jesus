// tacto48_plantilla.scad
// plantillas imprimibles para perforar la caja de aluminio 1590A: dos
// tapas que se ponen sobre la caja cerrada y la abrazan por los cuatro
// lados con una falda. la del jack entra por el extremo de abajo y su
// falda llega hasta los agujeros de la pcb en el fondo; la del xlr se
// pone sobre el costado izquierdo. cada una tiene dos versiones:
// "marcar", con un agujero chico en el centro de cada perforacion para
// el punzon, y "perforar", con las perforaciones abiertas para guiar la
// broca

include <./constantes.scad>
include <./formas.scad>

// cara exterior de la plantilla, en la coordenada w de su cara
W_EXTERIOR = -(TOLERANCIA + PLANTILLA_ESPESOR);

// largo de la falda de cada plantilla
function falda(cara) =
  cara == "jack"
    ? max([for (p = posiciones_pcb()) p[0]]) + PLANTILLA_FALDA_MARGEN
    : PLANTILLA_FALDA;

// la plantilla en la posicion de la caja: envolvente gruesa menos la
// caja, recortada a la cara y al largo de su falda hacia adentro. por
// fuera es recta, para que la cara exterior quede plana; por dentro
// sigue el angulo de desmoldeo de la caja
// modo: "marcar" o "perforar"
module plantilla_en_caja(cara, modo = "perforar") {
  difference() {
    intersection() {
      envolvente_recta(TOLERANCIA + PLANTILLA_ESPESOR);
      // region desde afuera de la cara hasta el largo de la falda
      en_cara(cara)
        translate([-100, -100, W_EXTERIOR - 1])
          cube([300, 300, falda(cara) - W_EXTERIOR + 1]);
    }
    envolvente(TOLERANCIA);

    if (modo == "marcar") {
      // agujero chico en el centro de cada perforacion del costado y de
      // los agujeros de la pcb en la falda que cubre el fondo
      cilindros_cara(cara, W_EXTERIOR - 1, PLANTILLA_ESPESOR + 2, MARCA_DIAMETRO);
      if (cara == "jack")
        cilindros_cara("fondo", W_EXTERIOR - 1, PLANTILLA_ESPESOR + 2, MARCA_DIAMETRO);
    } else {
      // perforaciones abiertas. el circulo del xlr (la primera
      // perforacion de esa cara) queda a su diametro final, porque ahi
      // calza el disco; las demas llevan holgura para que pase la broca
      en_cara(cara)
        for (i = [0 : len(perforaciones(cara)) - 1]) {
          p = perforaciones(cara)[i];
          holgura = (cara == "xlr" && i == 0) ? 0 : 2 * PLANTILLA_AGUJERO_TOLERANCIA;
          translate([p[0], p[1], W_EXTERIOR - 1])
            cylinder(h = PLANTILLA_ESPESOR + 2, d = p[2] + holgura, $fn = 50);
        }

      // agujeros de la pcb en la falda de la plantilla del jack que
      // cubre el fondo (la cara de arriba del pedal), con la misma
      // holgura que los tornillos del xlr
      if (cara == "jack")
        cilindros_cara("fondo", W_EXTERIOR - 1, PLANTILLA_ESPESOR + 2,
                       TORNILLO_DIAMETRO_PASO + 2 * PLANTILLA_AGUJERO_TOLERANCIA);
    }

    // version y modo, en una zona libre de perforaciones: en el extremo
    // del jack sobre la franja de la tapa trasera, en el costado del xlr
    // cerca del extremo izquierdo
    if (cara == "jack")
      grabado_cara(cara, CAJA_ANCHO/2, CUERPO_ALTO + TAPA_ALTO/2, W_EXTERIOR - 0.01,
                   str(VERSION, " ", modo));
    else
      grabado_cara(cara, 20, CONECTOR_ALTURA, W_EXTERIOR - 0.01,
                   str(VERSION, " ", modo));
  }
}

// la misma plantilla girada para imprimir: cara exterior sobre la cama
// (z = 0) y la falda hacia arriba
module tacto48_plantilla(cara, modo = "perforar") {
  if (cara == "xlr")
    translate([0, 0, TOLERANCIA + PLANTILLA_ESPESOR])
      rotate([90, 0, 0])
        plantilla_en_caja(cara, modo);
  if (cara == "jack")
    translate([0, 0, TOLERANCIA + PLANTILLA_ESPESOR])
      rotate([0, -90, 0])
        plantilla_en_caja(cara, modo);
}

// discos: calzan dentro de la perforacion abierta de cada plantilla,
// con DISCO_TOLERANCIA por lado, y marcan su centro con un agujero
// para el punzon. se imprimen con la cara exterior sobre la cama
// el del xlr va en el circulo grande, que no lleva holgura
DISCO_XLR_DIAMETRO = XLR_DIAMETRO + XLR_TOLERANCIA - 2 * DISCO_TOLERANCIA;
// el del jack va en su agujero, que lleva PLANTILLA_AGUJERO_TOLERANCIA
DISCO_JACK_DIAMETRO = 2 * RADIO_AGUJERO_JACK + 2 * PLANTILLA_AGUJERO_TOLERANCIA
  - 2 * DISCO_TOLERANCIA;

function disco_diametro(cara) =
  cara == "jack" ? DISCO_JACK_DIAMETRO : DISCO_XLR_DIAMETRO;

// cara: "jack" o "xlr"
module tacto48_disco(cara) {
  d = disco_diametro(cara);
  difference() {
    cylinder(h = PLANTILLA_ESPESOR, d = d, $fn = 100);

    // agujero de marca en el centro
    translate([0, 0, -1])
      cylinder(h = PLANTILLA_ESPESOR + 2, d = MARCA_DIAMETRO, $fn = 50);

    // version en la cara exterior, bajo la marca, solo en el disco del
    // xlr: en el del jack no cabe. espejo en x para que se lea mirando
    // desde afuera (desde -z)
    if (cara == "xlr")
      translate([0, -d/4, -0.01])
        mirror([1, 0, 0])
          linear_extrude(height = GRABADO_HONDO + 0.01)
            text(
              VERSION,
              size   = GRABADO_TAMANO,
              font   = GRABADO_FUENTE,
              halign = "center",
              valign = "center"
            );
  }
}

// el disco puesto en su plantilla, para el ensamble. la perforacion
// principal de cada cara es la primera de la lista
module disco_en_caja(cara) {
  p = perforaciones(cara)[0];
  en_cara(cara)
    translate([p[0], p[1], W_EXTERIOR])
      cylinder(h = PLANTILLA_ESPESOR, d = disco_diametro(cara), $fn = 100);
}
