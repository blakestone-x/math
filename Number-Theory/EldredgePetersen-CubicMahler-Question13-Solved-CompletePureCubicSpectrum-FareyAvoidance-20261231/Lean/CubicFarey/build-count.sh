#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
: "${QUARTIC_STRIP_LEAN:?Path to exact prior QuarticStrip.lean source}"
QUARTIC_STRIP_LEAN="$(realpath "$QUARTIC_STRIP_LEAN")"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum CubicFarey.lean | cut -d' ' -f1)" = fe8342f44f35fac1898e6f261a3b2fb055c32624adcb399f9cf7dbb42dd06a94
test "$(sha256sum CheckCubicFarey.lean | cut -d' ' -f1)" = 9f56a46a5b1d2444fd7d0df0e54e117267d367e783c94c40d03712d7cbfa5801
test "$(sha256sum "$QUARTIC_STRIP_LEAN" | cut -d' ' -f1)" = b1d6aa9335bf95e17fab1402aa27d9947d74fc8c916c3a0db90d7e7e0be0a3be
test "$(sha256sum CubicCount.lean | cut -d' ' -f1)" = fdc6feda401b03667537d53a3b3c2e18810c21ba3609fe7b7619dff718e1fe59
test "$(sha256sum CheckCubicCount.lean | cut -d' ' -f1)" = b75b26d9c1ba18fa5ecc20538d07d29882820b85d2ed762ed787db2971349826
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
(cd "$(dirname "$QUARTIC_STRIP_LEAN")"; "$LEAN_BIN" -j1 -o "$build/QuarticStrip.olean" "$(basename "$QUARTIC_STRIP_LEAN")") | tee "$build/dependency.log"
"$LEAN_BIN" -j1 -o "$build/CubicFarey.olean" CubicFarey.lean | tee "$build/source.log"
"$LEAN_BIN" -j1 CheckCubicFarey.lean | tee "$build/check.log"
"$LEAN_BIN" -j1 -o "$build/CubicCount.olean" CubicCount.lean | tee "$build/count.log"
"$LEAN_BIN" -j1 CheckCubicCount.lean | tee "$build/countcheck.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/count.log")" = 4
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/countcheck.log")" = 4
diff -u "$build/count.log" "$build/countcheck.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 14
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 14
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log" "$build/count.log" "$build/countcheck.log" "$build/dependency.log"; then exit 1; fi
python3 - "$build/source.log" "$build/count.log" "$build/dependency.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in (line for file in sys.argv[1:] for line in open(file)):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 18 source reports and 18 matching fresh-import reports; standard axioms only.')
PY
