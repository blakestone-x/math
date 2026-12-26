#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
: "${MATHLIB_DIR:?Set MATHLIB_DIR to a mathlib4 v4.19.0 checkout with the dependencies built}"
cd "$MATHLIB_DIR"
pin=c44e0c8ee63ca166450922a373c7409c5d26b00b
[[ "$(git rev-parse HEAD)" == "$pin" ]] || { echo "Expected mathlib4 $pin" >&2; exit 1; }
echo "mathlib4 $pin"
lake env lean --version
for file in Oscillation Distances; do
  echo "== $file.lean =="
  out="$(lake env lean "$here/$file.lean")" || { echo "$out"; exit 1; }
  echo "$out"
  if grep -E 'sorryAx|warning:|error:' <<<"$out"; then exit 1; fi
done
