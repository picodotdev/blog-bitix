#!/usr/bin/env bash

magick -background none -fill '#ffffff90' -font 'Adwaita-Sans-Bold' -pointsize 24 label:'Empresa 2026-01' -rotate -30 +repage -bordercolor none -border 20 miff:- | magick composite -tile - dni.webp dni-watermark.webp