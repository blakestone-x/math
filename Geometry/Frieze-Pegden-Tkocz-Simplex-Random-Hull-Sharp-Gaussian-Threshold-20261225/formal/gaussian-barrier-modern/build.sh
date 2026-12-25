#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p .fpt-object
export FPT_SRC="$PWD"
export FPT_OBJ="$PWD/.fpt-object"
git -C .lake/packages/mathlib rev-parse HEAD
lake env bash -c '
set -euo pipefail
export LEAN_PATH="$FPT_OBJ:${LEAN_PATH:-}"
lean --version
for f in FPTGaussianBarrier430V3 FPTGaussianUnitExp430V3 FPTGaussianFinite430V3 FPTGaussianNormalized430V3; do
  lean -j1 --root="$FPT_SRC" -o "$FPT_OBJ/$f.olean" "$FPT_SRC/$f.lean" 2>&1 | tee "$FPT_OBJ/$f.log"
  test -s "$FPT_OBJ/$f.olean"
done
lean -j1 --root="$FPT_SRC" "$FPT_SRC/IndependentCheck.lean" | tee "$FPT_OBJ/IndependentCheck.log"
'
