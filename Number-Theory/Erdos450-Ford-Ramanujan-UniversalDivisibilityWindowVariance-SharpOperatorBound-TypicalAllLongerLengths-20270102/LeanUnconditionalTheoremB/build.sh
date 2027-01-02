#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
FOURIER_ROOT="$(realpath "${FOURIER_ROOT:-../LeanFiniteFourierOrbit}")"
RAMANUJAN_ROOT="$(realpath "${RAMANUJAN_ROOT:-../LeanRamanujanEnvelope}")"
SHARP_ROOT="$(realpath "${SHARP_ROOT:-../LeanSharpWitnessAndMertensInterface}")"
LOWER_ROOT="$(realpath "${LOWER_ROOT:-../LeanElementarySharpLower}")"
UPPER_ROOT="$(realpath "${UPPER_ROOT:-../LeanUnconditionalTheoremA}")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
test "$(sha256sum "$FOURIER_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 21c7c796604a641313d839243f51d563b9cc56660b29ccb1af4840c9c6558312
test "$(sha256sum "$RAMANUJAN_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = ae25d0291519e163e57b2f3da19a8d4988e8d7df528f12af1db2d96a7a1ab4da
test "$(sha256sum "$SHARP_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 7aba0b8a3c81bc79ccce5f16373638f6474698f9cf95d0414cd1a504afe3c0c8
test "$(sha256sum "$LOWER_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 7aa077583c553c3a79763d15c4ee42a31379b2d587e08d91a44023365a315892
test "$(sha256sum "$UPPER_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = d6b0b23f4867f277e264fb53b43c92c2f6a138893a9dff59a7715335f0f4e293
(cd "$UPPER_ROOT"; sha256sum -c SOURCE-SHA256.txt)
(cd "$LOWER_ROOT"; sha256sum -c SOURCE-SHA256.txt)
(cd "$SHARP_ROOT"; sha256sum -c SOURCE-SHA256.txt)
(cd "$FOURIER_ROOT"; sha256sum -c SOURCE-SHA256.txt)
(cd "$RAMANUJAN_ROOT"; sha256sum -c SOURCE-SHA256.txt)
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
(cd "$FOURIER_ROOT"; "$LEAN_BIN" -j1 -o "$build/FourierOrbit.olean" FourierOrbit.lean) | tee "$build/fourier.log"
(cd "$FOURIER_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/fourier-check.log"
diff -u "$build/fourier.log" "$build/fourier-check.log"
(cd "$RAMANUJAN_ROOT"; "$LEAN_BIN" -j1 -o "$build/RamanujanBound.olean" RamanujanBound.lean) | tee "$build/ramanujan.log"
(cd "$RAMANUJAN_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/ramanujan-check.log"
diff -u "$build/ramanujan.log" "$build/ramanujan-check.log"
(cd "$SHARP_ROOT"; "$LEAN_BIN" -j1 -o "$build/SharpWitness.olean" SharpWitness.lean) | tee "$build/sharp.log"
(cd "$SHARP_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/sharp-check.log"
diff -u "$build/sharp.log" "$build/sharp-check.log"
(cd "$LOWER_ROOT"; "$LEAN_BIN" -j1 -o "$build/ElementaryLower.olean" ElementaryLower.lean) | tee "$build/lower.log"
(cd "$LOWER_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/lower-check.log"
diff -u "$build/lower.log" "$build/lower-check.log"
(cd "$UPPER_ROOT"; "$LEAN_BIN" -j1 -o "$build/UnconditionalUpper.olean" UnconditionalUpper.lean) | tee "$build/upper.log"
(cd "$UPPER_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/upper-check.log"
diff -u "$build/upper.log" "$build/upper-check.log"
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/"*.log; then exit 1; fi
python3 - "$build/fourier.log" "$build/ramanujan.log" "$build/sharp.log" "$build/lower.log" "$build/upper.log" "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],51),(sys.argv[2],22),(sys.argv[3],26),(sys.argv[4],9),(sys.argv[5],15),(sys.argv[6],23)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 51 Fourier + 22 Ramanujan + 26 sharp + 9 lower + 15 upper + 23 new source/fresh-import matching reports; standard axioms only.')
PY
