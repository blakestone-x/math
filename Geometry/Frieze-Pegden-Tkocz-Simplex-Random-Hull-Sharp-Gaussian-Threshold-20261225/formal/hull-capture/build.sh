#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export FPT_CAPTURE_SRC="$PWD"
export FPT_CAPTURE_OBJ="$PWD/.fpt-object"
mkdir -p "$FPT_CAPTURE_OBJ"
export FPT_DEPTH_SRC="$(cd ../pointwise-depth && pwd)"
export FPT_DEPTH_OBJ="$FPT_DEPTH_SRC/.fpt-object"
cd "$FPT_DEPTH_SRC"
bash build.sh
lake env bash -c '
set -euo pipefail
export LEAN_PATH="$FPT_CAPTURE_OBJ:$FPT_DEPTH_OBJ:${LEAN_PATH:-}"
lean --version
for f in FPTStripAndMargin FPTGridCapture FPTCaptureProbability FPTCaptureExponential; do
  lean --root="$FPT_CAPTURE_SRC" -o "$FPT_CAPTURE_OBJ/$f.olean" -i "$FPT_CAPTURE_OBJ/$f.ilean" "$FPT_CAPTURE_SRC/$f.lean" | tee "$FPT_CAPTURE_OBJ/$f.log"
  test -s "$FPT_CAPTURE_OBJ/$f.olean"
done
'
