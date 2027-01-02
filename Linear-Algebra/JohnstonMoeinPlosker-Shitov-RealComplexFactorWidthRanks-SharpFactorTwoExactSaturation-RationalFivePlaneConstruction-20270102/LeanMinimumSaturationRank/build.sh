#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
CERT_ROOT="$(realpath "${CERT_ROOT:-../LeanExactCertificate}")"
test "$(sha256sum "$CERT_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = c23ab01655a252dae549c1e2d1aa5b9eccf95062f8aeb4672137b9ae638c0367
(cd "$CERT_ROOT"; sha256sum -c SOURCE-SHA256.txt)
WITNESS_ROOT="$(realpath "${WITNESS_ROOT:-../LeanCompleteSharpWitness}")"
test "$(sha256sum "$WITNESS_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 9c88ffd4ddbd8f1bf99dcf724523cd064878bd86c6bffc002b234e7e5a692d15
(cd "$WITNESS_ROOT"; sha256sum -c SOURCE-SHA256.txt)
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
(cd "$CERT_ROOT"; for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean"
done) | tee "$build/certificate.log"
(cd "$CERT_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/certificate-check.log"
diff -u "$build/certificate.log" "$build/certificate-check.log"
(cd "$WITNESS_ROOT"; for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean"
done) | tee "$build/witness.log"
(cd "$WITNESS_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/witness-check.log"
diff -u "$build/witness.log" "$build/witness-check.log"
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 45
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 45
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/"*.log; then exit 1; fi
python3 - "$build/certificate.log" "$build/witness.log" "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],39),(sys.argv[2],53),(sys.argv[3],45)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 39 certificate + 53 witness + 45 new source/fresh-import matching reports; standard axioms only.')
PY
