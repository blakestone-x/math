#!/usr/bin/env bash
set -euo pipefail
# Run beside LiAutomaton.lean, LiShift.lean and independent checks.
SIGNED_RAY_DIR="${SIGNED_RAY_DIR:?Set SIGNED_RAY_DIR to the exact previously published Full/Nonzero source directory}"
test "$(sha256sum "$SIGNED_RAY_DIR/Full.lean" | cut -d ' ' -f 1)" = 287e3e3602f045491be99ce7ad277c4b1d0264fd2bbc51942bcd5e0689b5e70b
test "$(sha256sum "$SIGNED_RAY_DIR/Nonzero.lean" | cut -d ' ' -f 1)" = 4c0e4c000cb744ecab6674702caee597792d9359fe617c7cfc0241904a524f6e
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
test -f "$MATHLIB_LIB/Mathlib/Data/Nat/Choose/Lucas.olean"  # prebuild from pinned Mathlib
for mod in Full Nonzero; do
  cp "$SIGNED_RAY_DIR/$mod.lean" "$BUILD/$mod.lean"
  (cd "$BUILD"; "$LEAN_BIN" -j1 -o "$mod.olean" "$mod.lean" > "$mod.log" 2>&1)
done
for spec in 'LiAutomaton Check 20' 'LiShift CheckShift 18'; do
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
printf 'PASS: 38 declarations, 76 matching source/import reports\n'
