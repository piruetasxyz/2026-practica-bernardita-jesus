// formas.scad

include <./constantes.scad>

// rectangulo 2d con esquinas redondeadas
module rectangulo_redondeado(ancho, alto, radio) {
  translate([radio, radio])
    minkowski() {
      square([ancho - 2*radio, alto - 2*radio]);
      circle(r=radio);
    }
}

// lamina delgada con el contorno de la caja achicado en "achique" por
// lado y agrandado en "holgura", a la altura z
module contorno(z, achique, holgura) {
  translate([achique - holgura, achique - holgura, z])
    linear_extrude(height = 0.01)
      rectangulo_redondeado(
        CAJA_LARGO - 2 * achique + 2 * holgura,
        CAJA_ANCHO - 2 * achique + 2 * holgura,
        RADIO_ESQUINA + holgura
      );
}

// volumen exterior de la caja cerrada, con el angulo de desmoldeo del
// cuerpo, agrandado en "holgura" por cada lado. lo usan la caja y las
// plantillas
module envolvente(holgura = 0) {
  hull() {
    contorno(-holgura, DESMOLDEO, holgura);
    contorno(CUERPO_ALTO, 0, holgura);
  }
  // tapa trasera, recta
  translate([-holgura, -holgura, CUERPO_ALTO])
    linear_extrude(height = TAPA_ALTO + holgura)
      rectangulo_redondeado(
        CAJA_LARGO + 2 * holgura,
        CAJA_ANCHO + 2 * holgura,
        RADIO_ESQUINA + holgura
      );
}

// el mismo volumen pero recto, con las medidas del borde de la tapa.
// la cara exterior de las plantillas queda plana con esto
module envolvente_recta(holgura = 0) {
  translate([-holgura, -holgura, -holgura])
    linear_extrude(height = CAJA_ALTO + 2 * holgura)
      rectangulo_redondeado(
        CAJA_LARGO + 2 * holgura,
        CAJA_ANCHO + 2 * holgura,
        RADIO_ESQUINA + holgura
      );
}

// caras de la caja donde van perforaciones. mirando el pedal desde la
// cara cerrada (el fondo, z = 0) con el largo en vertical, el extremo
// de arriba es x = CAJA_LARGO: "xlr" es el costado izquierdo (y = 0),
// "jack" el extremo de abajo (x = 0) y "fondo" la cara cerrada.
// cada cara tiene coordenadas propias [u, v, w] vistas desde afuera: u
// hacia la derecha, v hacia arriba (hacia la tapa trasera en los
// costados) y w hacia adentro de la caja, con w = 0 en la cara
// exterior. asi cada perforacion se define tal como se ve al mirar la
// caja de frente
module en_cara(cara) {
  if (cara == "xlr")
    multmatrix([
      [1, 0, 0, 0],
      [0, 0, 1, 0],
      [0, 1, 0, 0],
    ]) children();
  if (cara == "jack")
    multmatrix([
      [ 0, 0, 1, 0],
      [-1, 0, 0, CAJA_ANCHO],
      [ 0, 1, 0, 0],
    ]) children();
  if (cara == "fondo")
    multmatrix([
      [-1, 0, 0, CAJA_LARGO],
      [ 0, 1, 0, 0],
      [ 0, 0, 1, 0],
    ]) children();
}

// agujeros de la pcb respecto de su centro, vistos desde adentro de la
// caja como en kicad (por eso el eje y se invierte) y girados en
// PCB_ROTACION
function agujeros_pcb_centrados() = [
  for (a = PCB_AGUJEROS)
    let (
      x = a[0] - PCB_LADO/2,
      y = PCB_LADO/2 - a[1]
    )
    [x * cos(PCB_ROTACION) - y * sin(PCB_ROTACION),
     x * sin(PCB_ROTACION) + y * cos(PCB_ROTACION)]
];

// centro de la placa en x: el agujero mas cercano al extremo de abajo
// queda a PCB_AGUJERO_DESDE_ABAJO
function pcb_centro_x() =
  PCB_AGUJERO_DESDE_ABAJO - min([for (p = agujeros_pcb_centrados()) p[0]]);

// agujeros de la pcb en coordenadas de la caja [x, y]
function posiciones_pcb() = [
  for (p = agujeros_pcb_centrados())
    [pcb_centro_x() + p[0], CAJA_ANCHO/2 + p[1]]
];

// perforaciones de cada cara, como [u, v, diametro]. la primera de cada
// costado es la del conector
function perforaciones(cara) =
  cara == "jack" ? [
    // al centro del extremo de abajo
    [CAJA_ANCHO/2, CONECTOR_ALTURA, 2 * RADIO_AGUJERO_JACK],
  ] :
  cara == "xlr" ? [
    // en el costado izquierdo, cerca del extremo de arriba (u = x)
    [XLR_U, CONECTOR_ALTURA, XLR_DIAMETRO + XLR_TOLERANCIA],
    // tornillos en diagonal: arriba a la derecha y abajo a la izquierda
    [XLR_U + XLR_TORNILLO_DISTANCIA_U/2,
     CONECTOR_ALTURA + XLR_TORNILLO_DISTANCIA_V/2,
     XLR_TORNILLO_DIAMETRO + XLR_TOLERANCIA],
    [XLR_U - XLR_TORNILLO_DISTANCIA_U/2,
     CONECTOR_ALTURA - XLR_TORNILLO_DISTANCIA_V/2,
     XLR_TORNILLO_DIAMETRO + XLR_TOLERANCIA],
  ] :
  cara == "fondo" ? [
    // desde afuera del fondo la placa queda en espejo, por eso u = largo - x
    for (p = posiciones_pcb())
      [CAJA_LARGO - p[0], p[1], TORNILLO_DIAMETRO_PASO]
  ] :
  [];

// cilindros a lo largo de w, uno por perforacion de la cara, desde
// w_inicio con largo "largo". sin diametro usa el de cada perforacion
module cilindros_cara(cara, w_inicio, largo, diametro = undef) {
  en_cara(cara)
    for (p = perforaciones(cara))
      translate([p[0], p[1], w_inicio])
        cylinder(h = largo, d = diametro == undef ? p[2] : diametro, $fn = 50);
}

// texto en una cara (por defecto la version), desde w_inicio hacia
// adentro
module grabado_cara(cara, u, v, w_inicio, texto = VERSION) {
  en_cara(cara)
    translate([u, v, w_inicio])
      linear_extrude(height = GRABADO_HONDO + 0.01)
        text(
          texto,
          size   = GRABADO_TAMANO,
          font   = GRABADO_FUENTE,
          halign = "center",
          valign = "center"
        );
}
