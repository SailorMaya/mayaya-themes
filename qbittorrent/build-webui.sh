#!/usr/bin/env bash
# Builds a mayaya-themed qBittorrent WebUI (for qBittorrent's "alternative WebUI"
# setting) from the stock WebUI of the qBittorrent version you run.
#
#   ./build-webui.sh <qbittorrent-version> [output-dir]
#   ./build-webui.sh 5.3.1 ./mayaya-webui
#
# It downloads that version's source from GitHub, copies src/webui/www
# (public + private), appends mayaya-style.css / mayaya-login.css, colours the
# pieces bar pink and recolours the blue SVG icons. Nothing else is changed.
# Rebuild it after every qBittorrent upgrade: an alternative WebUI from an older
# version can break the WebUI of a newer qBittorrent.
set -euo pipefail

VER="${1:-}"
OUT="${2:-./mayaya-webui}"
[ -n "$VER" ] || { echo "usage: $0 <qbittorrent-version> [output-dir]   (see qBittorrent > Help > About)"; exit 1; }
HERE="$(cd "$(dirname "$0")" && pwd)"
PINK="#EEC1EB"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
echo "Downloading qBittorrent $VER source..."
curl -fsSL "https://github.com/qbittorrent/qBittorrent/archive/refs/tags/release-$VER.tar.gz" -o "$TMP/src.tgz" \
    || { echo "Could not download release-$VER. Is the version right?"; exit 1; }
tar xzf "$TMP/src.tgz" -C "$TMP" "qBittorrent-release-$VER/src/webui/www/public" "qBittorrent-release-$VER/src/webui/www/private"
WWW="$TMP/qBittorrent-release-$VER/src/webui/www"

if [ -e "$OUT" ]; then
    echo "$OUT already exists; remove it first (or pick another output dir)."
    exit 1
fi
mkdir -p "$OUT"
cp -r "$WWW/public" "$WWW/private" "$OUT/"

# theme CSS, appended so it wins over the stock rules
cat "$HERE/mayaya-style.css" >> "$OUT/private/css/style.css"
cat "$HERE/mayaya-login.css" >> "$OUT/public/css/login.css"

# pieces bar ("have" pieces) in pink
if [ -f "$OUT/private/scripts/piecesbar.js" ]; then
    sed -i -E "s/(haveColor: )\"[^\"]*\"/\1\"$PINK\"/" "$OUT/private/scripts/piecesbar.js"
fi

# blue icons -> pink (status icons keep their green/red/orange)
find "$OUT" -name '*.svg' -exec sed -i -E "s/#(1e90ff|4169e1|6495ed)/$PINK/gI" {} +

echo "Done: $OUT"
echo "Copy it to where qBittorrent can read it, then in qBittorrent:"
echo "  Tools > Options > WebUI > Use alternative WebUI > Files location: <that folder>"
