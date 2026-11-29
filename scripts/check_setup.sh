#!/bin/sh
# Reports what webtoon-story-video needs and whether it is installed. Installs nothing.
ok=0
v=$(node -v 2>/dev/null | sed 's/v//'); maj=${v%%.*}; min=$(echo "$v" | cut -d. -f2)
if [ -n "$v" ] && { [ "$maj" -gt 22 ] || { [ "$maj" -eq 22 ] && [ "$min" -ge 18 ]; }; }; then echo "ok   node $v"; else echo "MISSING node >= 22.18 (found: ${v:-none})"; ok=1; fi
command -v ffmpeg >/dev/null && echo "ok   ffmpeg" || { echo "MISSING ffmpeg"; ok=1; }
chrome=""
for c in "$CHROME" "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" "/Applications/Chromium.app/Contents/MacOS/Chromium" "$(command -v google-chrome)" "$(command -v chromium)" "$(command -v chromium-browser)"; do [ -n "$c" ] && [ -x "$c" ] && chrome="$c" && break; done
[ -n "$chrome" ] && echo "ok   chrome ($chrome)" || { echo "MISSING Chrome/Chromium (or set CHROME=/path)"; ok=1; }
PY=${PYTHON:-python3}
$PY -c "import numpy" 2>/dev/null && echo "ok   numpy ($PY)" || { echo "MISSING numpy for $PY (pip install numpy)"; ok=1; }
$PY -c "import PIL" 2>/dev/null && echo "ok   Pillow ($PY)" || echo "note Pillow missing: only tools/qa_video.py needs it (pip install pillow)"
exit $ok
