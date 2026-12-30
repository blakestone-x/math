#!/usr/bin/env bash
set -euo pipefail
# Run beside BinaryLattice.lean, LatticeExclusion.lean, OddLattice.lean, LowLattice.lean, UniformLattice.lean and checks.
# Set HONG_ZHAO_SOURCE to exact public HongZhao.lean (see receipt).
HONG_ZHAO_SOURCE="${HONG_ZHAO_SOURCE:?Set HONG_ZHAO_SOURCE to pinned HongZhao.lean}"
test "$(sha256sum "$HONG_ZHAO_SOURCE" | cut -d ' ' -f 1)" = d96957e5ab5d8362c990b9eec49074b1018e7ea54609c64cce7452d91f66f21b
# Exact externally verified Griesmer dependency directory.
GRIESMER_DIR="${GRIESMER_DIR:?Set GRIESMER_DIR to prior exact Griesmer proof directory}"
test "$(sha256sum "$GRIESMER_DIR/GriesmerAttain.lean" | cut -d ' ' -f 1)" = 2243433864fbbe46cda33e258f24b311bdc9f4d1d7b3cb89e3e1fcc6664e8eee
test "$(sha256sum "$GRIESMER_DIR/GriesmerLower.lean" | cut -d ' ' -f 1)" = 9d56ecbca8564502e4967e12314e1cc0255ef1a2aa002620db14111de22f773a
# Exact pins; prebuild ordinary Mathlib from its pinned checkout.
LEAN_BIN="${LEAN_BIN:-lean}"
MATHLIB_ROOT="${MATHLIB_ROOT:?Set MATHLIB_ROOT to the Mathlib checkout a090f46da78e9af11fee348cd7ee47bf8dd219d2}"
"$LEAN_BIN" --version | grep -F '4.30.0-rc1'
if git -C "$MATHLIB_ROOT" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
fi
MATHLIB_LIB="$MATHLIB_ROOT/.lake/build/lib/lean"
test -d "$MATHLIB_LIB"
DEPS=""
for d in "$MATHLIB_ROOT"/.lake/packages/* "$MATHLIB_ROOT"/../*; do
  if test -d "$d/.lake/build/lib/lean"; then DEPS="$DEPS:$d/.lake/build/lib/lean"; fi
done
BUILD="$(mktemp -d)"
trap 'rm -rf "$BUILD"' EXIT
export LEAN_PATH="$BUILD:$MATHLIB_LIB$DEPS"
cp "$HONG_ZHAO_SOURCE" "$BUILD/HongZhao.lean"
(cd "$BUILD"; "$LEAN_BIN" -j1 -o HongZhao.olean HongZhao.lean > HongZhao.log 2>&1)
for mod in GriesmerAttain GriesmerLower; do
  cp "$GRIESMER_DIR/$mod.lean" "$BUILD/$mod.lean"
  (cd "$BUILD"; "$LEAN_BIN" -j1 -o "$mod.olean" "$mod.lean" > "$mod.log" 2>&1)
done
for spec in 'BinaryLattice Check 39' 'LatticeExclusion CheckExclusion 12' 'OddLattice CheckOdd 19' 'LowLattice CheckLow 14' 'UniformLattice CheckUniform 9'; do
  read -r module check count <<< "$spec"
  "$LEAN_BIN" -j1 -o "$BUILD/$module.olean" "$module.lean" > "$BUILD/$module.log" 2>&1
  "$LEAN_BIN" -j1 "$check.lean" > "$BUILD/$check.log" 2>&1
  cmp "$BUILD/$module.log" "$BUILD/$check.log"
  test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$BUILD/$module.log")" = "$count"
  python3 - "$BUILD/$module.log" <<'PY'
import re, sys
s=open(sys.argv[1]).read()
if re.search(r'warning:|error:|sorryAx|ofReduceBool|Lean\.ofReduceBool', s):
    raise SystemExit('warning/error or untrusted admission')
for block in re.findall(r'depends on axioms: \[(.*?)\]',s,re.S):
    allowed={'propext','Classical.choice','Quot.sound'}
    if set(x.strip() for x in block.split(',') if x.strip())-allowed:
        raise SystemExit('unexpected axiom: '+block)
PY
  printf '%s: %s checked source/import declarations\n' "$module" "$count"
done
printf 'PASS: 93 declarations, 186 matching source/import reports\n'
