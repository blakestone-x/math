#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum RationalFilter.lean | cut -d' ' -f1)" = 51e43d6588c6ea5d1a369fbe003fe244f2edeee88b02cdc3ca7bf5356114bbb5
test "$(sha256sum CheckRationalFilter.lean | cut -d' ' -f1)" = 2015c4fe9345066136bdc2e96306071f3eecb27e5da2676647e9a9a417d3eaf0
test "$(sha256sum RationalTrace.lean | cut -d' ' -f1)" = cea964fc0eb0568caff4ca625664a10b369b8ed0d9311fc0386af1439b2f7a76
test "$(sha256sum CheckRationalTrace.lean | cut -d' ' -f1)" = a741f4afe8691516f70841b48f848882dc12bfbd8b12a8223a5424345984a1d5
test "$(sha256sum RationalRep.lean | cut -d' ' -f1)" = 857161794901139c9e52568d819c1c83df9dcfad70daa3bfd1063bd3f86605b1
test "$(sha256sum CheckRationalRep.lean | cut -d' ' -f1)" = 5f63ea088909604c4701ed910c898f9b26413cb247b2ae9575fb26ca3ea5b545
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
"$LEAN_BIN" -j1 -o "$build/RationalFilter.olean" RationalFilter.lean | tee "$build/source.log"
"$LEAN_BIN" -j1 CheckRationalFilter.lean | tee "$build/check.log"
"$LEAN_BIN" -j1 -o "$build/RationalTrace.olean" RationalTrace.lean | tee "$build/trace.log"
"$LEAN_BIN" -j1 CheckRationalTrace.lean | tee "$build/tracecheck.log"
"$LEAN_BIN" -j1 -o "$build/RationalRep.olean" RationalRep.lean | tee "$build/rep.log"
"$LEAN_BIN" -j1 CheckRationalRep.lean | tee "$build/repcheck.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/rep.log")" = 20
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/repcheck.log")" = 20
diff -u "$build/rep.log" "$build/repcheck.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/trace.log")" = 27
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/tracecheck.log")" = 27
diff -u "$build/trace.log" "$build/tracecheck.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 62
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 62
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log" "$build/trace.log" "$build/tracecheck.log" "$build/rep.log" "$build/repcheck.log"; then exit 1; fi
python3 - "$build/source.log" "$build/trace.log" "$build/rep.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in (line for file in sys.argv[1:] for line in open(file)):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 109 source reports and 109 matching fresh-import reports; standard axioms only.')
PY
