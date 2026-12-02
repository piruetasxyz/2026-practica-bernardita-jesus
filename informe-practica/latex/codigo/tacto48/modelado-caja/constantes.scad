// constantes.scad
// medidas en mm

// version grabada en cada plantilla, ver "versiones" en README.md
VERSION = "v0.0.4";
// grabado: fuente incluida con openscad y profundidad
GRABADO_FUENTE = "Liberation Sans:style=Bold";
GRABADO_HONDO = 0.6;
GRABADO_TAMANO = 3.0;

// caja de aluminio 1590A (katode), medidas del plano hammond 1590A.
// el fondo queda en z = 0 y la tapa trasera arriba
// exterior en el borde de la tapa
CAJA_LARGO = 92.6;
CAJA_ANCHO = 38.5;
// cuerpo sin la tapa trasera, y tapa trasera
CUERPO_ALTO = 27.0;
TAPA_ALTO = 4.0;
CAJA_ALTO = CUERPO_ALTO + TAPA_ALTO;
// paredes laterales y piso
PARED = 1.75;
PARED_FONDO = 1.6;
// angulo de desmoldeo: cuanto se achica la caja por lado desde el borde
// de la tapa hasta el fondo. interior de 89.1 x 35.0 mm en el borde y
// 87.8 x 33.7 mm en el piso
DESMOLDEO = 0.65;
RADIO_ESQUINA = 2.0;

// altura del centro de los conectores en los costados, desde el fondo:
// al medio del espacio interior, entre el piso y el borde del cuerpo
CONECTOR_ALTURA = (PARED_FONDO + CUERPO_ALTO) / 2;

// jack mono ts, igual que en popusintes-cajas-paneles
// (comun/constantes.scad)
RADIO_AGUJERO_JACK = 3.1; // jack ts, agujero 6.2mm (holgura sobre 5.8mm medido)

// xlr hembra rean rc3fdl. recorte estandar de conectores serie d:
// agujero redondo y dos tornillos M3 en diagonal. la brida es de 31 x
// 26 mm y va horizontal: 24 mm a lo ancho y 19 mm a lo alto entre tornillos
XLR_DIAMETRO = 24.0;
XLR_TORNILLO_DIAMETRO = 3.2;
XLR_TORNILLO_DISTANCIA_U = 24.0;
XLR_TORNILLO_DISTANCIA_V = 19.0;
// XLR_TOLERANCIA: se suma al diametro de todos los agujeros del xlr
XLR_TOLERANCIA = 0.2;
// XLR_DESDE_ARRIBA: distancia del extremo de arriba de la caja al
// centro del xlr: un tercio del largo del costado, corrido 4 mm hacia
// el extremo
XLR_DESDE_ARRIBA = CAJA_LARGO / 3 - 4;
XLR_U = CAJA_LARGO - XLR_DESDE_ARRIBA;

// pcb tacto48 rev-b, atornillada al fondo de la caja, centrada a lo
// ancho, con los componentes hacia adentro. medidas de
// ../tacto48-rev-b/tacto48-rev-b.kicad_pcb
PCB_LADO = 33.0;
// agujeros de montaje M3 (H1, H2), en coordenadas de kicad relativas a
// la esquina superior izquierda de la placa (eje y hacia abajo)
PCB_AGUJEROS = [
  [4, 4],   // H1
  [29, 29], // H2
];
// giro de la placa en grados, vista desde adentro de la caja
PCB_ROTACION = 90;
// PCB_AGUJERO_DESDE_ABAJO: distancia del extremo de abajo de la caja
// (x = 0) al agujero de la placa mas cercano a ese extremo
PCB_AGUJERO_DESDE_ABAJO = 10.0;
// agujero pasante M3 en el fondo, igual que M3_DIAMETRO_ en
// popusintes-cajas-paneles
TORNILLO_DIAMETRO_PASO = 3.4;

// plantillas para perforar la caja de aluminio: tapas que calzan sobre
// cada extremo, con todas las perforaciones abiertas
// TOLERANCIA: juego entre la plantilla y la caja, por cada lado.
// subir si no entra, bajar si queda suelta
TOLERANCIA = 0.4;
PLANTILLA_ESPESOR = 2.4;
// largo de la falda de la plantilla del xlr, que abraza los cuatro
// lados del costado izquierdo: casi la mitad del ancho de la caja
PLANTILLA_FALDA = (CAJA_ANCHO - 1) / 2;
// la falda de la plantilla del jack se alarga desde el extremo de abajo
// hasta pasar PLANTILLA_FALDA_MARGEN mas alla del agujero de la pcb mas
// lejano, para marcar tambien los agujeros de la pcb en el fondo
PLANTILLA_FALDA_MARGEN = 6.0;
// agujero del disco del xlr para marcar el centro con punzon
MARCA_DIAMETRO = 2.5;
// PLANTILLA_AGUJERO_TOLERANCIA: se suma por cada lado a los agujeros
// abiertos de la plantilla (jack y tornillos del xlr), porque los
// agujeros impresos salen mas chicos. con 0.3 el del jack queda de
// 6.8 mm y los de los tornillos de 4 mm, para que pasen las brocas.
// subir si la broca no entra. el circulo del xlr no la lleva, porque
// ahi calza el disco
PLANTILLA_AGUJERO_TOLERANCIA = 0.3;

// disco del xlr: pieza aparte que calza dentro del circulo abierto de
// la plantilla del xlr, con la marca del centro
// DISCO_TOLERANCIA: juego entre el disco y el circulo, por cada lado.
// subir si no entra, bajar si queda suelto
DISCO_TOLERANCIA = 0.1;
