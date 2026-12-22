#!/bin/sh
# Sets one chapter as PNG pages: ./ver-cap.sh 02-orcamento <output folder> [ppi]
set -e
cd "$(dirname "$0")"
typst compile --root . --font-path assets/fonts/crimson --ignore-system-fonts \
  --ppi "${3:-110}" --input cap="$1" notas/_cap.typ "${2:?output folder}/$1-{p}.png"
