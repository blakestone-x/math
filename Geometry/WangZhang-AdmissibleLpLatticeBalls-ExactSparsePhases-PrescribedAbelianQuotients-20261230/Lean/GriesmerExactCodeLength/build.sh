#!/usr/bin/env bash
set -euo pipefail
# Run beside GriesmerAttain.lean, GriesmerLower.lean, CheckAttain.lean, CheckLower.lean.
# Set HONG_ZHAO_SOURCE to exact public HongZhao.lean (see receipt).
HONG_ZHAO_SOURCE="${HONG_ZHAO_SOURCE:?Set HONG_ZHAO_SOURCE to pinned HongZhao.lean}"
test "$(sha256sum "$HONG_ZHAO_SOURCE" | cut -d ' ' -f 1)" = d96957e5ab5d8362c990b9eec49074b1018e7ea54609c64cce7452d91f66f21b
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
for spec in 'GriesmerAttain CheckAttain 22' 'GriesmerLower CheckLower 21'; do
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
printf 'PASS: 43 declarations, 86 matching source/import reports\n'
