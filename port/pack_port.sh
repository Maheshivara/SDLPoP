#!/bin/sh
set -eu

cd "$(dirname "$0")"

OUT=../out/SDLPoP

rm -rf "$OUT"
mkdir -p "$OUT"

cp boxart.png config.json run.sh SDLPoP.ini "$OUT/"
cp -R ../data "$OUT/"
cp ../out/prince "$OUT/"

chmod +x "$OUT/run.sh" "$OUT/prince"
echo "Port packed in $(cd "$OUT" && pwd)"
