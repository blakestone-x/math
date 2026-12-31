#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum UniformTriple.lean | cut -d' ' -f1)" = 30225cc536158db51518fbc579068e0b038620acf97602561d953c3e86f79efa
test "$(sha256sum CheckUniformTriple.lean | cut -d' ' -f1)" = e1636129fa9ec7df56a3dc1c472b5452794325e4a1b9edcacd805111d394494e
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
"$LEAN_BIN" -j1 -o "$build/UniformTriple.olean" UniformTriple.lean | tee "$build/source.log"
"$LEAN_BIN" -j1 CheckUniformTriple.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 69
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 69
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 69 source reports and 69 matching fresh-import reports; standard axioms only.')
PY
