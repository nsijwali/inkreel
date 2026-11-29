#!/usr/bin/env bash
# Assembles the GitHub Pages site into _site/ from site/ plus the repo's preview media.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/_site"
rm -rf "$out"
mkdir -p "$out/media"
cp "$root/site/index.html" "$out/"
cp "$root/site/media/"* "$out/media/"
cp "$root/assets/day88-preview.mp4" "$root/assets/rain-check-preview.mp4" "$root/assets/sakura-park-preview.mp4" "$root/assets/hana-preview.mp4" "$out/media/"
cp "$root/assets/rain-check-preview.png" "$out/media/rain-check-strip.png"
touch "$out/.nojekyll"
echo "built $out"
