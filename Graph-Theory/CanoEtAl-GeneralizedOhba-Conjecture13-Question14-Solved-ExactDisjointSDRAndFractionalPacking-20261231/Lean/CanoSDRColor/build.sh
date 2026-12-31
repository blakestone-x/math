#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum CanoSDR.lean | cut -d' ' -f1)" = 986a2f4517ad220424ad005e61ec9977fc5eb203fffdac168da44dce25c0ef86
test "$(sha256sum CheckCanoSDR.lean | cut -d' ' -f1)" = 11f500bb27543f38e2a772a7e587b09f30dd257d313958f7b87c0740cf32ee9e
test "$(sha256sum CanoColor.lean | cut -d' ' -f1)" = 5e89ef78f2c9987786c6b029f60b264417b274ccccda385395ab8fa17f6b4a45
test "$(sha256sum CheckCanoColor.lean | cut -d' ' -f1)" = ea725e76eef19a286de020f2df9792c738bc45ffcdb333efaed379523974d1d2
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
"$LEAN_BIN" -j1 -o "$build/CanoSDR.olean" CanoSDR.lean | tee "$build/source.log"
"$LEAN_BIN" -j1 CheckCanoSDR.lean | tee "$build/check.log"
"$LEAN_BIN" -j1 -o "$build/CanoColor.olean" CanoColor.lean | tee "$build/color.log"
"$LEAN_BIN" -j1 CheckCanoColor.lean | tee "$build/colorcheck.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/color.log")" = 28
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/colorcheck.log")" = 28
diff -u "$build/color.log" "$build/colorcheck.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 41
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 41
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log" "$build/color.log" "$build/colorcheck.log"; then exit 1; fi
python3 - "$build/source.log" "$build/color.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in (line for file in sys.argv[1:] for line in open(file)):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 69 source reports and 69 matching fresh-import reports; standard axioms only.')
PY
