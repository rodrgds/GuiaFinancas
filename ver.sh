#!/bin/sh
# Compiles the book and writes PNG previews: ./ver.sh <output folder> [pages] [ppi]
set -e
cd "$(dirname "$0")"
typst compile --font-path assets/fonts/crimson --ignore-system-fonts \
  --ppi "${3:-110}" ${2:+--pages "$2"} main.typ "${1:?output folder}/p{0p}.png"
