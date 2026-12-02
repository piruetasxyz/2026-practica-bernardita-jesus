// tacto48_caja.scad
// caja de aluminio 1590A como referencia, con sus perforaciones: jack
// en un extremo, xlr en el otro y los tornillos de la pcb en el fondo.
// no se imprime, sirve para revisar que todo calce (ver tacto48.scad)

include <./constantes.scad>
include <./formas.scad>

// hueco interior, con el mismo angulo de desmoldeo que el exterior
module interior() {
  hull() {
    contorno(PARED_FONDO, PARED + DESMOLDEO, 0);
    contorno(CUERPO_ALTO + 1, PARED, 0);
  }
}

// cuerpo abierto hacia la tapa trasera, con el fondo en z = 0
module cuerpo() {
  difference() {
    intersection() {
      envolvente();
      translate([-1, -1, -1])
        cube([CAJA_LARGO + 2, CAJA_ANCHO + 2, CUERPO_ALTO + 1]);
    }
    interior();

    for (cara = ["jack", "xlr", "fondo"])
      cilindros_cara(cara, -1, PARED + DESMOLDEO + 2);
  }
}

module tapa_trasera() {
  translate([0, 0, CUERPO_ALTO])
    linear_extrude(height = TAPA_ALTO)
      rectangulo_redondeado(CAJA_LARGO, CAJA_ANCHO, RADIO_ESQUINA);
}

module tacto48_caja() {
  color("silver") cuerpo();
  color("silver", 0.4) tapa_trasera();
}
