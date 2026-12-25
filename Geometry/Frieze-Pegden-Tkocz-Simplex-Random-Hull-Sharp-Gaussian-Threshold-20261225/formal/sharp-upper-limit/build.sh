#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export FPT_LIMIT_SRC="$PWD"
export FPT_LIMIT_OBJ="$PWD/.fpt-object"
mkdir -p "$FPT_LIMIT_OBJ"
export FPT_DEPTH_SRC="$(cd ../pointwise-depth && pwd)"
export FPT_DEPTH_OBJ="$FPT_DEPTH_SRC/.fpt-object"
export FPT_CAP_SRC="$(cd ../hull-capture && pwd)"
export FPT_CAP_OBJ="$FPT_CAP_SRC/.fpt-object"
cd "$FPT_CAP_SRC"
bash build.sh
cd "$FPT_DEPTH_SRC"
lake env bash -c '
set -euo pipefail
export LEAN_PATH="$FPT_LIMIT_OBJ:$FPT_CAP_OBJ:$FPT_DEPTH_OBJ:${LEAN_PATH:-}"
lean --version
for f in FPTExpLogMoment FPTBarrierConcentration FPTJointCapture FPTSharpUpperFinite FPTSharpUpperLimit; do
  lean --root="$FPT_LIMIT_SRC" -o "$FPT_LIMIT_OBJ/$f.olean" -i "$FPT_LIMIT_OBJ/$f.ilean" "$FPT_LIMIT_SRC/$f.lean" | tee "$FPT_LIMIT_OBJ/$f.log"
  test -s "$FPT_LIMIT_OBJ/$f.olean"
done
lean --root="$FPT_LIMIT_SRC" "$FPT_LIMIT_SRC/ColdCheck.lean" | tee "$FPT_LIMIT_OBJ/ColdCheck.log"
'
