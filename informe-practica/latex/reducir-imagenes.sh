#!/bin/sh
# crea copias livianas de las imagenes que usa el informe en
# figuras/reducidas/, con la misma ruta que en el repositorio, para que
# el pdf no supere los 24 mb que pide la pauta. las originales no cambian.
# uso: ./reducir-imagenes.sh (desde la carpeta informe-practica/latex)

cd "$(dirname "$0")" || exit 1
RAIZ=../..
grep -ho "semana-[0-9]*/imagenes/[^}]*" main.tex portada.tex cuerpo.tex | sort -u | while read -r ruta; do
  destino="figuras/reducidas/$ruta"
  mkdir -p "$(dirname "$destino")"
  if command -v sips >/dev/null 2>&1; then
    # macos
    case "$ruta" in
      *.png) sips -Z 1600 "$RAIZ/$ruta" --out "$destino" >/dev/null ;;
      *) sips -Z 1600 -s formatOptions 75 "$RAIZ/$ruta" --out "$destino" >/dev/null ;;
    esac
  else
    # linux (github actions), con imagemagick
    case "$ruta" in
      *.png) convert "$RAIZ/$ruta" -resize '1600x1600>' "$destino" ;;
      *) convert "$RAIZ/$ruta" -resize '1600x1600>' -quality 75 "$destino" ;;
    esac
  fi
done
