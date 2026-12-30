#!/usr/bin/env bash
# Makes the "Mayaya" GTK theme by recolouring an installed Rosé Pine GTK theme
# (the one HyDE's "Rosé Pine" theme installs as ~/.local/share/themes/Rose-Pine).
# Only colours are swapped; the theme itself stays Rosé Pine's work, which is
# why it isn't copied into this repo.
#
#   ./make-gtk-theme.sh [rose-pine-dir] [output-dir]
#   ./make-gtk-theme.sh ~/.local/share/themes/Rose-Pine ~/.local/share/themes/Mayaya
set -euo pipefail

SRC="${1:-$HOME/.local/share/themes/Rose-Pine}"
OUT="${2:-$HOME/.local/share/themes/Mayaya}"
[ -f "$SRC/index.theme" ] || { echo "No GTK theme at $SRC (install HyDE's Rosé Pine theme first, or pass its path)"; exit 1; }
[ -e "$OUT" ] && { echo "$OUT already exists; remove it first"; exit 1; }

cp -r "$SRC" "$OUT"

# Rosé Pine -> mayaya palette (#121212 / #1e1e1e / pink #EEC1EB)
MAP=(
    191724:121212   # base
    1f1d2e:1e1e1e   # surface
    21202e:1a1a1a
    26233a:2a2a2a   # overlay
    403d52:3a3a3a   # highlight med
    524f67:4a4a4a   # highlight high
    6e6a86:777777   # muted
    908caa:a8a8a8   # subtle
    e0def4:eeeeee   # text
    eb6f92:eec1eb   # love
    ebbcba:eec1eb   # rose
    c4a7e7:eec1eb   # iris
    9ccfd8:eec1eb   # foam
    31748f:d9a6d5   # pine
)
EXPR=()
for m in "${MAP[@]}"; do EXPR+=(-e "s/#${m%%:*}\\b/#${m##*:}/gI"); done
find "$OUT" -type f \( -name '*.css' -o -name '*.svg' -o -name '*.xml' -o -name 'gtkrc*' -o -name 'themerc' \) \
    -exec sed -i "${EXPR[@]}" {} +

sed -i -e "s/^Name=.*/Name=Mayaya/" -e "s/^Comment=.*/Comment=mayaya.moe look (recoloured Rose-Pine)/" \
       -e "s/^GtkTheme=.*/GtkTheme=Mayaya/" -e "s/^MetacityTheme=.*/MetacityTheme=Mayaya/" "$OUT/index.theme"

echo "Made $OUT. (PNG assets in gtk-2.0/gtk-3.0 keep Rosé Pine's colours.)"
