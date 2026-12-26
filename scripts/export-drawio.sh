#!/usr/bin/env bash
# static/jobnets/*.drawio を SVG に書き出す。
#   CI   : xvfb-run -a scripts/export-drawio.sh
#   macOS: scripts/export-drawio.sh   （draw.io Desktop がインストール済みの場合）
# 書き出し先 static/jobnets/svg/ に SVG があると、ページは SVG 画像で図を表示する。
set -euo pipefail

cd "$(dirname "$0")/.."
SRC_DIR="static/jobnets"
OUT_DIR="static/jobnets/svg"

if [[ -n "${DRAWIO_BIN:-}" ]]; then
  DRAWIO="$DRAWIO_BIN"
elif command -v drawio >/dev/null 2>&1; then
  DRAWIO="drawio"
elif [[ -x "/Applications/draw.io.app/Contents/MacOS/draw.io" ]]; then
  DRAWIO="/Applications/draw.io.app/Contents/MacOS/draw.io"
else
  echo "draw.io Desktop が見つかりません（DRAWIO_BIN でパスを指定できます）" >&2
  exit 1
fi

# Linux（CI）では Electron のサンドボックスと GPU を無効にする
EXTRA_ARGS=()
if [[ "$(uname -s)" == "Linux" ]]; then
  EXTRA_ARGS+=(--no-sandbox --disable-gpu)
fi

mkdir -p "$OUT_DIR"
shopt -s nullglob
count=0
for src in "$SRC_DIR"/*.drawio; do
  name="$(basename "$src" .drawio)"
  out="$OUT_DIR/$name.svg"
  "$DRAWIO" --export --format svg --theme light --border 10 --output "$out" "$src" ${EXTRA_ARGS[@]+"${EXTRA_ARGS[@]}"}
  if [[ ! -s "$out" ]]; then
    echo "書き出しに失敗しました: $src" >&2
    exit 1
  fi
  count=$((count + 1))
done
echo "SVG を ${count} 件書き出しました → $OUT_DIR"
