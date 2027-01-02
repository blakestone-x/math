#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
BASE_ROOT="$(realpath "${BASE_ROOT:-../LeanAllLengthStateCertificate}")"
test "$(sha256sum "$BASE_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 2baeaeb653a4478c7c456e36ce8c2bc207cd2a025c43707352c9a49e0ed9f732
(cd "$BASE_ROOT"; sha256sum -c SOURCE-SHA256.txt)
RAW_ROOT="$(realpath "${RAW_ROOT:-../LeanRawOccupancy}")"
test "$(sha256sum "$RAW_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 441958165dddee50f7ce59435d5a93ff83112520abf90073d981e3cee65c51a6
(cd "$RAW_ROOT"; sha256sum -c SOURCE-SHA256.txt)
LOWER_ROOT="$(realpath "${LOWER_ROOT:-../LeanChainLowerBound}")"
test "$(sha256sum "$LOWER_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 86e35b706f748410aca7ad569c4ef6b55daa5a03dc1ff25f178e313f6e506d2c
(cd "$LOWER_ROOT"; sha256sum -c SOURCE-SHA256.txt)
SEM_ROOT="$(realpath "${SEM_ROOT:-../LeanActualChronologicalSemantics}")"
test "$(sha256sum "$SEM_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 4b8307320cf3146c71455e28454daaa3f5575ac4548119d1aaa8168e0bbd7352
(cd "$SEM_ROOT"; sha256sum -c SOURCE-SHA256.txt)
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
(cd "$BASE_ROOT"; for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean"
done) | tee "$build/certificate.log"
(cd "$BASE_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/certificate-check.log"
diff -u "$build/certificate.log" "$build/certificate-check.log"
for dep in RAW LOWER SEM; do
  root="${dep}_ROOT"
  (cd "${!root}"; for module in $(cat modules.txt); do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean"
  done) | tee "$build/$dep.log"
  (cd "${!root}"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/$dep-check.log"
  diff -u "$build/$dep.log" "$build/$dep-check.log"
done
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 58
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 58
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/"*.log; then exit 1; fi
python3 - "$build/certificate.log" "$build/RAW.log" "$build/LOWER.log" "$build/SEM.log" "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],38),(sys.argv[2],40),(sys.argv[3],35),(sys.argv[4],56),(sys.argv[5],58)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 38 certificate + 40 raw + 35 lower + 56 chronologic + 58 new source/fresh-import matching reports; standard axioms only.')
PY
