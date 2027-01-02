#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
DET_ROOT="$(realpath "${DET_ROOT:-../LeanDeterministicSpectralTransfer}")"
test "$(sha256sum "$DET_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = aa9b68d0264bad1b475be41c12d72c8177cdeefb8cfece4a99ea34f3d1a23340
(cd "$DET_ROOT"; sha256sum -c SOURCE-SHA256.txt)
REVERSE_ROOT="$(realpath "${REVERSE_ROOT:-../LeanReverseProbability}")"
test "$(sha256sum "$REVERSE_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 2f46afb3efe8ea5983175f25a4b9c57100d1d4e7a53b2a49e3787d9841a8b3a0
(cd "$REVERSE_ROOT"; sha256sum -c SOURCE-SHA256.txt)
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
(cd "$DET_ROOT"; for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean"
done) | tee "$build/certificate.log"
(cd "$DET_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/certificate-check.log"
diff -u "$build/certificate.log" "$build/certificate-check.log"
(cd "$REVERSE_ROOT"; for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean"
done) | tee "$build/reverse.log"
(cd "$REVERSE_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/reverse-check.log"
diff -u "$build/reverse.log" "$build/reverse-check.log"
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 20
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 20
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/"*.log; then exit 1; fi
python3 - "$build/certificate.log" "$build/reverse.log" "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],63),(sys.argv[2],25),(sys.argv[3],20)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 63 deterministic + 25 reverse + 20 new source/fresh-import matching reports; standard axioms only.')
PY
