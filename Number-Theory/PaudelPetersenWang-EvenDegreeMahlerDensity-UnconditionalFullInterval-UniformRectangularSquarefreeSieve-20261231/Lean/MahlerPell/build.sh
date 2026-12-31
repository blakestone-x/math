#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum MahlerPell.lean | cut -d' ' -f1)" = 5990f5b29672c5b327d97317e8346d3af7c35ddc3e517c18dfb1a3b802cc7011
test "$(sha256sum CheckMahlerPell.lean | cut -d' ' -f1)" = 22cda531934e2a37ecce0f97942f5fbeeb1a5d654e5728463d65b428060ea1d0
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
"$LEAN_BIN" -j1 -o "$build/MahlerPell.olean" MahlerPell.lean | tee "$build/source.log"
"$LEAN_BIN" -j1 CheckMahlerPell.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 30
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 30
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 30 source reports and 30 matching fresh-import reports; standard axioms only.')
PY
