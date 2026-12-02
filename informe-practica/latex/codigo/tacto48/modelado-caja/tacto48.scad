// tacto48
// archivo principal: cambiar "pieza" para ver cada parte por separado
// o la caja con las plantillas puestas

$fn = 32;

include <./tacto48_caja.scad>
include <./tacto48_plantilla.scad>

// "caja", "plantilla_jack_marcar", "plantilla_jack_perforar",
// "plantilla_xlr_marcar", "plantilla_xlr_perforar", "disco_jack",
// "disco_xlr" o "ensamble"
pieza = "ensamble";

module tacto48_ensamble() {
  tacto48_caja();
  for (cara = ["jack", "xlr"])
    color("plum", 0.6) plantilla_en_caja(cara);
  for (cara = ["jack", "xlr"])
    color("orchid", 0.8) disco_en_caja(cara);
}

if (pieza == "caja") tacto48_caja();
if (pieza == "plantilla_jack_marcar") tacto48_plantilla("jack", "marcar");
if (pieza == "plantilla_jack_perforar") tacto48_plantilla("jack", "perforar");
if (pieza == "plantilla_xlr_marcar") tacto48_plantilla("xlr", "marcar");
if (pieza == "plantilla_xlr_perforar") tacto48_plantilla("xlr", "perforar");
if (pieza == "disco_jack") tacto48_disco("jack");
if (pieza == "disco_xlr") tacto48_disco("xlr");
if (pieza == "ensamble") tacto48_ensamble();
