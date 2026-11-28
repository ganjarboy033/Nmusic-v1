#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CPP_DIR="$ROOT/app/src/main/cpp"
DEST="$CPP_DIR/lame"
TMP="$CPP_DIR/.lame-download"

if [[ -s "$DEST/include/lame.h" ]] && compgen -G "$DEST/libmp3lame/*.c" >/dev/null; then
  echo "LAME source already present."
  exit 0
fi

mkdir -p "$CPP_DIR"
rm -rf "$TMP"
mkdir -p "$TMP"

URL="https://downloads.sourceforge.net/project/lame/lame/3.100/lame-3.100.tar.gz"
ARCHIVE="$TMP/lame-3.100.tar.gz"

echo "Downloading LAME 3.100 source..."
curl --fail --location --retry 4 --retry-delay 2 --connect-timeout 30 "$URL" -o "$ARCHIVE"

tar -xzf "$ARCHIVE" -C "$TMP"
SRC="$TMP/lame-3.100"

if [[ ! -f "$SRC/include/lame.h" ]] || [[ ! -d "$SRC/libmp3lame" ]]; then
  echo "ERROR: archive LAME tidak memiliki header/source yang diharapkan."
  exit 1
fi

rm -rf "$DEST"
mkdir -p "$DEST"
cp -a "$SRC/include" "$DEST/"
cp -a "$SRC/libmp3lame" "$DEST/"

if [[ ! -s "$DEST/include/lame.h" ]] || ! compgen -G "$DEST/libmp3lame/*.c" >/dev/null; then
  echo "ERROR: persiapan source LAME tidak lengkap."
  exit 1
fi

rm -rf "$TMP"
echo "LAME source prepared successfully."
