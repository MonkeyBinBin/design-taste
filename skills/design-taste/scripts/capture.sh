#!/usr/bin/env bash
# Capture a reference web page as a JPEG for the design library.
# Usage: capture.sh <url> <out.jpg> [WIDTHxHEIGHT]   (default 1440x2400: first ~2.5 screens of a desktop page)
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "usage: $(basename "$0") <url> <out.jpg> [WIDTHxHEIGHT]" >&2
  exit 2
fi
url=$1
out=$2
size=${3:-1440x2400}
[[ "$url" =~ ^https?:// ]] || { echo "FAIL not an http(s) URL: $url" >&2; exit 2; }

here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

"$here/render.sh" "$url" "$tmp/shot.png" "$size" >/dev/null
mkdir -p "$(dirname "$out")"
# Keep the library light: longest side at most 2400px, JPEG quality 80.
# Uses macOS sips, else ImageMagick, else Python Pillow.
if command -v sips >/dev/null; then
  sips -Z 2400 -s format jpeg -s formatOptions 80 "$tmp/shot.png" --out "$out" >/dev/null 2>&1
elif command -v magick >/dev/null; then
  magick "$tmp/shot.png" -resize '2400x2400>' -quality 80 "$out"
else
  python3 - "$tmp/shot.png" "$out" 2>/dev/null <<'PY'
import sys
from PIL import Image
im = Image.open(sys.argv[1]).convert("RGB")
im.thumbnail((2400, 2400))
im.save(sys.argv[2], "JPEG", quality=80)
PY
fi || { echo "FAIL could not convert to JPEG (needs sips, ImageMagick or Python Pillow)" >&2; exit 1; }
echo "OK $out $size"
