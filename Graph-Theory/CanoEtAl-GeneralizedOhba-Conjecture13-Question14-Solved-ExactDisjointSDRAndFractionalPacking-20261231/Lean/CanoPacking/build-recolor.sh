#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum CanoPacking.lean | cut -d' ' -f1)" = 212d18692358071882a1b741c3535e25a19b33f23a48bd56540b368dc473cb01
test "$(sha256sum CheckCanoPacking.lean | cut -d' ' -f1)" = 39e2ee9fcdbc776464b04cc352d819390b9d33914182a786ecc82fcc2c96ddbc
test "$(sha256sum CanoRecolor.lean | cut -d' ' -f1)" = 2993069db74cfc7e43a53c777752e358fb2067922459b9fd8910539a110c6cc1
test "$(sha256sum CheckCanoRecolor.lean | cut -d' ' -f1)" = 1ce701142bf8a5d564b0558efd1cb335dd7de6f841e245c013e26ecccc546cf9
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
"$LEAN_BIN" -j1 -o "$build/CanoPacking.olean" CanoPacking.lean | tee "$build/source.log"
"$LEAN_BIN" -j1 CheckCanoPacking.lean | tee "$build/check.log"
"$LEAN_BIN" -j1 -o "$build/CanoRecolor.olean" CanoRecolor.lean | tee "$build/recolor.log"
"$LEAN_BIN" -j1 CheckCanoRecolor.lean | tee "$build/recolorcheck.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/recolor.log")" = 19
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/recolorcheck.log")" = 19
diff -u "$build/recolor.log" "$build/recolorcheck.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 23
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 23
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log" "$build/recolor.log" "$build/recolorcheck.log"; then exit 1; fi
python3 - "$build/source.log" "$build/recolor.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in (line for file in sys.argv[1:] for line in open(file)):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 42 source reports and 42 matching fresh-import reports; standard axioms only.')
PY
