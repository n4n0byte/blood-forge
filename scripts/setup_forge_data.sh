#!/usr/bin/env bash
set -euo pipefail

# Downloads MTG Forge 2.0.16 card scripts, token scripts, and Commander banlist into .tools/forge/
FORGE_VER="2.0.16"
DEST_DIR="${1:-.tools/forge}"

if [ -f "$DEST_DIR/res/cardsfolder/cardsfolder.zip" ]; then
    echo "Forge $FORGE_VER data already present at $DEST_DIR"
    exit 0
fi

mkdir -p "$DEST_DIR"
TAR_URL="https://github.com/Card-Forge/forge/releases/download/forge-${FORGE_VER}/forge-installer-${FORGE_VER}.tar.bz2"
TMP_TAR="$(mktemp /tmp/forge-${FORGE_VER}.XXXXXX.tar.bz2)"
trap 'rm -f "$TMP_TAR"' EXIT

echo "Downloading Forge ${FORGE_VER}..."
curl -fL "$TAR_URL" -o "$TMP_TAR"
echo "Extracting res/ into $DEST_DIR..."
tar -xjf "$TMP_TAR" -C "$DEST_DIR" res/cardsfolder/cardsfolder.zip res/tokenscripts res/formats/Casual/Commander.txt
echo "Done: $DEST_DIR/res/cardsfolder/cardsfolder.zip ready."
