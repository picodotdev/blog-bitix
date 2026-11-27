#!/usr/bin/env bash

set -euo pipefail

FONT=${FONT:-Adwaita-Sans-Bold} 
PAD=${PAD:-20}                          # distancia en px al borde de la imagen
GAP=${GAP:-40}                          # separación en px entre textos del borde
TILE_COLOR=${TILE_COLOR:-'#ffffff80'}   # marca en mosaico (RRGGBBAA)
EDGE_COLOR=${EDGE_COLOR:-'#ffffff80'}   # marca de los bordes

TEXT=$1; shift
COMMAND=$(command -v magick || command -v convert)

for img in "$@"; do
  read -r W H < <("$COMMAND" "$img[0]" -auto-orient -format '%w %h\n' info:)
  size=$(( W / 40 > 12 ? W / 40 : 12 ))

  # Tamaño de una repetición del texto del borde (texto + separación)
  read -r tw th < <("$COMMAND" -pointsize "$size" -font "$FONT" label:"$TEXT" -bordercolor none -border "$((GAP / 2))x0" -format '%w %h\n' info:)

  # Longitud útil de cada borde, dejando libres las esquinas
  lw=$(( W - 2 * (PAD + th) ))
  lh=$(( H - 2 * (PAD + th) ))
  nw=$(( lw / tw )); nh=$(( lh / tw ))
  if (( nw < 1 || nh < 1 )); then
    echo "$img: el texto no cabe, reduce PAD o el texto" >&2
    continue
  fi

  "$COMMAND" "$img" -auto-orient -font "$FONT" \
    \( -background none -fill "$TILE_COLOR" -pointsize "$size" label:"$TEXT" \
       -rotate -30 +repage -bordercolor none -border "$size" \
       -write mpr:tile +delete \) \
    \( +clone -alpha set -fill mpr:tile -draw 'color 0,0 reset' \) -composite \
    \( -background none -fill "$EDGE_COLOR" -pointsize "$size" label:"$TEXT" \
       -bordercolor none -border "$((GAP / 2))x0" -write mpr:edge +delete \) \
    \( mpr:edge -duplicate "$((nw - 1))" +append +repage \) \
       -gravity north -geometry "+0+$PAD" -composite \
    \( mpr:edge -duplicate "$((nw - 1))" +append +repage \) \
       -gravity south -geometry "+0+$PAD" -composite \
    \( mpr:edge -duplicate "$((nh - 1))" +append -rotate -90 +repage \) \
       -gravity west -geometry "+$PAD+0" -composite \
    \( mpr:edge -duplicate "$((nh - 1))" +append -rotate 90 +repage \) \
       -gravity east -geometry "+$PAD+0" -composite \
    "${img%.*}-watermark.${img##*.}"
done