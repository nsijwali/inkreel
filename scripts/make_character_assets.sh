#!/bin/zsh
# Regenerates assets/characters/<girl|boy>/: sheet.png (labelled) and one transparent PNG per pose.
# Needs the same tools as the kit (node, ffmpeg, Chrome). Deterministic: same code -> same images.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
W=$(mktemp -d); cp -r "$ROOT/kit/." "$W/"; cd "$W"
./render.sh examples/character_sheets.py still 2.5 5.5 8.5 11.5 >/dev/null
POSES=(sitting smile laugh walk run back)
i=0
for who in girl boy; do
  out="$ROOT/assets/characters/$who"; mkdir -p "$out"
  sheet=$([ $who = girl ] && echo 2.5 || echo 5.5); cut=$([ $who = girl ] && echo 8.5 || echo 11.5)
  cp "stills/s_$sheet.png" "$out/sheet.png"
  for k in 1 2 3 4 5 6; do
    p=${POSES[$k]}; x=$(( ((k-1) % 2) * 540 )); y=$(( ((k-1) / 2) * 640 ))
    # key out the green, then trim to the figure
    ffmpeg -v error -y -i "stills/s_$cut.png" -vf "crop=540:640:$x:$y,colorkey=0x00ff00:0.30:0.06" "$out/$p.png"
  done
done
rm -rf "$W"
echo "assets/characters updated"
