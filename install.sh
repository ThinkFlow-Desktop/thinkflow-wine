#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOCAL_BIN="$HOME/.local/bin"
APPS_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"

for req in curl tar zstd python3 xdg-mime; do
  if ! command -v "$req" >/dev/null 2>&1; then
    echo "Error: prasyarat '$req' tidak ditemukan. Pasang terlebih dahulu lalu jalankan ulang install.sh." >&2
    exit 1
  fi
done

chmod +x "$ROOT_DIR/bin/thinkflow-wine" \
         "$ROOT_DIR/bin/thinkflow-wine-update" \
         "$ROOT_DIR/bin/thinkflow-wine-inspect" \
         "$ROOT_DIR/bin/thinkflow-wine-gpu" \
         "$ROOT_DIR/bin/thinkflow-wine-icon" \
         "$ROOT_DIR/bin/thinkflow-wine-menusync"

mkdir -p "$LOCAL_BIN" "$APPS_DIR"

ln -sf "$ROOT_DIR/bin/thinkflow-wine" "$LOCAL_BIN/thinkflow-wine"
ln -sf "$ROOT_DIR/bin/thinkflow-wine-update" "$LOCAL_BIN/thinkflow-wine-update"
ln -sf "$ROOT_DIR/bin/thinkflow-wine-inspect" "$LOCAL_BIN/thinkflow-wine-inspect"
ln -sf "$ROOT_DIR/bin/thinkflow-wine-gpu" "$LOCAL_BIN/thinkflow-wine-gpu"
ln -sf "$ROOT_DIR/bin/thinkflow-wine-icon" "$LOCAL_BIN/thinkflow-wine-icon"
ln -sf "$ROOT_DIR/bin/thinkflow-wine-menusync" "$LOCAL_BIN/thinkflow-wine-menusync"

sed "s|@LOCAL_BIN@|$LOCAL_BIN|g" "$ROOT_DIR/share/thinkflow-wine.desktop" > "$APPS_DIR/thinkflow-wine.desktop"
chmod 644 "$APPS_DIR/thinkflow-wine.desktop"

for mime in application/x-ms-dos-executable application/x-msi application/x-ms-shortcut application/x-bat application/x-mswinurl; do
  xdg-mime default thinkflow-wine.desktop "$mime" || true
done

if command -v kbuildsycoca6 >/dev/null 2>&1; then
  kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
fi

if [ "${1:-}" != "--no-download" ]; then
  "$LOCAL_BIN/thinkflow-wine-update"
fi

echo "ThinkFlow Wine selesai dipasang."
