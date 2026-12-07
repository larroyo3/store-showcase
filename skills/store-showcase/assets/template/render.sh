#!/usr/bin/env bash
# Renders the store screenshots from index.html with headless Chrome. Works on macOS and Linux.
#   ./render.sh           out/strip.png (every screenshot side by side) and out/01.png … out/NN.png (upload these)
#   ./render.sh strip     out/strip.png only, for quick iterations
#   ./render.sh check     out/check/: reduced strip, each screenshot reduced, headlines at full size, 300 px thumbnails
#   ./render.sh grid [N]  out/grid.png (or out/grid-0N.png): 10 % grid on each screen + anchor points
# The number and size of screenshots come from <body data-panels data-w data-h> in the page.
# Another page (a language): HTML=index.fr.html OUT=out-fr ./render.sh
# App Store: data-out-w / data-out-h (e.g. 1320 × 2868) scale the render up from data-w / data-h, then each
# image is cropped to the exact size Apple requires (a second Chrome pass: no image tool needed).
# Chrome not found? export CHROME=/path/to/chrome
set -eo pipefail
cd "$(dirname "$0")"

if [ -z "${CHROME:-}" ] || [ ! -x "$CHROME" ]; then
  CHROME=""
  for c in "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
           "/Applications/Chromium.app/Contents/MacOS/Chromium" \
           "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge" \
           "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" \
           "$(command -v google-chrome 2>/dev/null)" "$(command -v google-chrome-stable 2>/dev/null)" \
           "$(command -v chromium 2>/dev/null)" "$(command -v chromium-browser 2>/dev/null)" \
           "$(command -v microsoft-edge 2>/dev/null)" "$(command -v brave-browser 2>/dev/null)"; do
    if [ -n "$c" ] && [ -x "$c" ]; then CHROME="$c"; break; fi
  done
fi
[ -n "$CHROME" ] || { echo "Chrome not found: export CHROME=/path/to/chrome" >&2; exit 1; }
EXTRA=""
[ "$(id -u)" = 0 ] && EXTRA="--no-sandbox"   # Chrome refuses to run as root otherwise (containers)

HTML=${HTML:-index.html}; OUT=${OUT:-out}
[ -f "$HTML" ] || { echo "$HTML not found" >&2; exit 1; }
BODY=$(grep -m1 -E '^<body' "$HTML" || true)   # the real tag, not the examples in comments
attr() { printf '%s\n' "$BODY" | sed -nE "s/.*[[:space:]]data-$1=\"([0-9]+)\".*/\1/p"; }
N=$(attr panels); W=$(attr w); H=$(attr h)
[ -n "$N" ] && [ -n "$W" ] && [ -n "$H" ] || { echo "<body> needs data-panels, data-w and data-h" >&2; exit 1; }
OW=$(attr out-w); OH=$(attr out-h); OW=${OW:-$W}; OH=${OH:-$H}
DSF=$(awk -v a="$OW" -v b="$W" 'BEGIN { printf "%.7f", a / b }')   # output scale (1 for Play)
PAGE="file://$PWD/$HTML"

shot() { # file scale width height url (width and height in CSS px, before scaling)
  # shellcheck disable=SC2086
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files $EXTRA \
    --force-device-scale-factor="$2" --window-size="$3,$4" --virtual-time-budget=5000 \
    --screenshot="$PWD/$1" "$5" >/dev/null 2>&1
  [ -s "$1" ] || { echo "Chrome produced no image for $1" >&2; exit 1; }
}

fit() { # file width height (output px): crop from the top left when the scaled render rounded up
  [ "$DSF" = "1.0000000" ] && return 0
  local dir name
  dir=$(dirname "$1"); name=$(basename "$1")
  printf '<!doctype html><style>html,body{margin:0;overflow:hidden;background:#fff}img{display:block}</style><img src="%s">' \
    ".fit-$name" > "$dir/.fit.html"
  mv "$1" "$dir/.fit-$name"
  shot "$1" 1 "$2" "$3" "file://$PWD/$dir/.fit.html"
  rm -f "$dir/.fit.html" "$dir/.fit-$name"
}

reduce() { # source destination width height: a downscaled copy (Chrome won't scale below 0.5 itself)
  local dir
  dir=$(dirname "$1")
  printf '<!doctype html><style>html,body{margin:0;overflow:hidden}img{display:block;width:%spx;height:%spx}</style><img src="%s">' \
    "$3" "$4" "$(basename "$1")" > "$dir/.reduce.html"
  shot "$2" 1 "$3" "$4" "file://$PWD/$dir/.reduce.html"
  rm -f "$dir/.reduce.html"
}

# The scaled height must reach the required height, or the bottom rows would be blank.
awk -v h="$H" -v ow="$OW" -v w="$W" -v oh="$OH" 'BEGIN { exit !(h * ow / w < oh - 0.01) }' \
  && echo "Warning: data-h=$H scales to less than $OH px; raise data-h (and --H) by one." >&2

pad() { printf '%02d' "$1"; }

mkdir -p "$OUT"
case "${1:-}" in
  "")
    shot "$OUT/strip.png" "$DSF" $((N * W)) "$H" "$PAGE#0"; fit "$OUT/strip.png" $((N * OW)) "$OH"
    for i in $(seq 1 "$N"); do
      f="$OUT/$(pad "$i").png"; shot "$f" "$DSF" "$W" "$H" "$PAGE#$i"; fit "$f" "$OW" "$OH"
    done
    echo "$OUT/strip.png  +  $N screenshots of ${OW} × ${OH} in $OUT/" ;;
  strip)
    shot "$OUT/strip.png" "$DSF" $((N * W)) "$H" "$PAGE#0"; fit "$OUT/strip.png" $((N * OW)) "$OH"
    echo "$OUT/strip.png" ;;
  check)
    C="$OUT/check"; mkdir -p "$C"
    shot "$C/.full.png" 1 $((N * W)) "$H" "$PAGE#0"
    reduce "$C/.full.png" "$C/strip.png" 2400 $((2400 * H / (N * W)))
    for i in $(seq 1 "$N"); do
      p=$(pad "$i")
      shot "$C/.full.png" 1 "$W" "$H" "$PAGE#$i"
      reduce "$C/.full.png" "$C/$p.png" $((1100 * W / H)) 1100
      reduce "$C/.full.png" "$C/$p-thumb.png" 300 $((300 * H / W))
      shot "$C/$p-headline.png" 1 "$W" 600 "$PAGE#$i"
    done
    rm -f "$C/.full.png"
    echo "$C/: strip.png, NN.png, NN-headline.png, NN-thumb.png" ;;
  grid)
    if [ -n "${2:-}" ]; then
      f="$OUT/grid-$(pad "$2").png"; shot "$f" 1 "$W" "$H" "$PAGE#${2}grid"
    else
      f="$OUT/grid.png"; shot "$f" 1 $((N * W)) "$H" "$PAGE#grid"
    fi
    echo "$f" ;;
  *) echo "Usage: ./render.sh [strip|check|grid [N]]" >&2; exit 1 ;;
esac
