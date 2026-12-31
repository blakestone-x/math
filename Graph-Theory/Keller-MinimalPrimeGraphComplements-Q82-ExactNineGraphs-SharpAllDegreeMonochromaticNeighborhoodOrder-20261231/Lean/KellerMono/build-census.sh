#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum KellerMono.lean | cut -d' ' -f1)" = 3eef00c3420ec80949bc465a555d5f8fb99ac4ee2bfc670a4528cf20c8a3895a
test "$(sha256sum CheckKellerMono.lean | cut -d' ' -f1)" = d4f67d407733c308778cc4153ee141100e9a084e3b909b766eaf38b1c4e19978
test "$(sha256sum KellerCensus.lean | cut -d' ' -f1)" = 859cebe5f36a3ba26ea273c332fa869fc9cbc4700e07bce460bc18a511c5cd74
test "$(sha256sum CheckKellerCensus.lean | cut -d' ' -f1)" = f6aaec0ca09c0cb2416fa4ddfab4df3cbbb7510c64e4d3365329a3b02234c83d
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
"$LEAN_BIN" -j1 -o "$build/KellerMono.olean" KellerMono.lean | tee "$build/source.log"
"$LEAN_BIN" -j1 CheckKellerMono.lean | tee "$build/check.log"
"$LEAN_BIN" -j1 -o "$build/KellerCensus.olean" KellerCensus.lean | tee -a "$build/source.log"
"$LEAN_BIN" -j1 CheckKellerCensus.lean | tee -a "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 90
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 90
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 90 source reports and 90 matching fresh-import reports; standard axioms only.')
PY
