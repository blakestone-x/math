#!/usr/bin/env bash
set -euo pipefail
# Use exact Lean and Mathlib revisions in lean-toolchain and lake-manifest.json.
# Set MATHLIB_ROOT to a checkout whose Lake dependencies have been built.
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned Mathlib checkout}"
: "${LEAN_BIN:=lean}"
expected=a090f46da78e9af11fee348cd7ee47bf8dd219d2
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = "$expected"
"$LEAN_BIN" --version | grep -F '4.30.0-rc1'
SRC="$(cd "$(dirname "$0")" && pwd)"
BUILD="$(mktemp -d)"
cp "$SRC"/FPT*.lean "$BUILD/"
(cd "$SRC" && sha256sum -c SOURCE-SHA256SUMS)
lp="$BUILD:$MATHLIB_ROOT/.lake/build/lib/lean"
for p in "$MATHLIB_ROOT"/.lake/packages/*/.lake/build/lib/lean; do
  test -d "$p" && lp="$lp:$p"
done
# Some pinned installations keep inherited packages as siblings.
for p in "$MATHLIB_ROOT"/../*/.lake/build/lib/lean; do
  test -d "$p" && lp="$lp:$p"
done
export LEAN_PATH="$lp"
cd "$BUILD"
while IFS= read -r f; do
  [ -z "$f" ] && continue
  "$LEAN_BIN" -j1 --root="$BUILD" -o "${f%.lean}.olean" "$f"
  test -s "${f%.lean}.olean"
done < "$SRC/compile-order.txt"
"$LEAN_BIN" -j1 --root="$BUILD" FPTIndependentFinalImport.lean
printf 'Fresh proof objects: %s\n' "$BUILD"
