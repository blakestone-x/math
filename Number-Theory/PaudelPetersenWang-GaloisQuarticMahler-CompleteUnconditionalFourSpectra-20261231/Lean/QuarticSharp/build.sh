#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum QuarticSharp.lean | cut -d' ' -f1)" = 363f72241b524e63ba43592c13001903afbe8f5ef6ecfebb485fea1802acc90b
test "$(sha256sum CheckQuarticSharp.lean | cut -d' ' -f1)" = 49fead5edf3870011fef14dd14609a085100e87b91764f02d4ab76f4323580ad
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
"$LEAN_BIN" -j1 -o "$build/QuarticSharp.olean" QuarticSharp.lean | tee "$build/source.log"
"$LEAN_BIN" -j1 CheckQuarticSharp.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 31
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 31
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 31 source reports and 31 matching fresh-import reports; standard axioms only.')
PY
