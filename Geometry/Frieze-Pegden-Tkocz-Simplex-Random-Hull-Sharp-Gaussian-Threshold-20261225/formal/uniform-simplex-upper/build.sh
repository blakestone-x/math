#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export FPT_UNIFORM_SRC="$PWD"
export FPT_UNIFORM_OBJ="$PWD/.fpt-object"
mkdir -p "$FPT_UNIFORM_OBJ"
export FPT_DEPTH_SRC="$(cd ../pointwise-depth && pwd)"
export FPT_DEPTH_OBJ="$FPT_DEPTH_SRC/.fpt-object"
export FPT_CAP_SRC="$(cd ../hull-capture && pwd)"
export FPT_CAP_OBJ="$FPT_CAP_SRC/.fpt-object"
export FPT_LIMIT_SRC="$(cd ../sharp-upper-limit && pwd)"
export FPT_LIMIT_OBJ="$FPT_LIMIT_SRC/.fpt-object"
(cd "$FPT_LIMIT_SRC" && bash build.sh)
cd "$FPT_DEPTH_SRC"
lake env bash -c '
set -euo pipefail
export LEAN_PATH="$FPT_UNIFORM_OBJ:$FPT_LIMIT_OBJ:$FPT_CAP_OBJ:$FPT_DEPTH_OBJ:${LEAN_PATH:-}"
lean --version
for f in FPTProductLebesgueDensity FPTIntrinsicUniform FPTUniformHullTransfer; do
  lean --root="$FPT_UNIFORM_SRC" -o "$FPT_UNIFORM_OBJ/$f.olean" -i "$FPT_UNIFORM_OBJ/$f.ilean" "$FPT_UNIFORM_SRC/$f.lean" | tee "$FPT_UNIFORM_OBJ/$f.log"
  test -s "$FPT_UNIFORM_OBJ/$f.olean"
done
lean --root="$FPT_UNIFORM_SRC" "$FPT_UNIFORM_SRC/ColdCheck.lean" | tee "$FPT_UNIFORM_OBJ/ColdCheck.log"
'
