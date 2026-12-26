#!/bin/sh
set -eu

cd "$(dirname "$0")"

OUT=../out/sdlpop

rm -rf "$OUT"
mkdir -p "$OUT"
mkdir "$OUT/licenses"

cp boxart.png config.json run.sh SDLPoP.ini "$OUT/"
cp -R ../data "$OUT/"
cp ../out/prince "$OUT/"

cp ../COPYING "$OUT/licenses/COPYING.SDLPoP"
cp  ../vendored/SDL2/LICENSE.txt "$OUT/licenses/LICENSE.SDL2"
cp  ../vendored/SDL2_image/LICENSE.txt "$OUT/licenses/LICENSE.SDL2_image"

chmod +x "$OUT/run.sh" "$OUT/prince"
echo "Port packed in $(cd "$OUT" && pwd)"
