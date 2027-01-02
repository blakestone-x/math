#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
BASELINE_DIR="$(realpath "${BASELINE_DIR:-../LeanExactRegularCounterexample}")"
test "$(sha256sum "$BASELINE_DIR/SOURCE-SHA256.txt" | cut -d\  -f1)" = 67bcc26d8b7e8e953ad26b4e6b5e7af24b100b5a5e4b4957f0ac72c304c46b7e
(cd "$BASELINE_DIR" && sha256sum -c SOURCE-SHA256.txt)
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in $(cat "$BASELINE_DIR/modules.txt"); do
  (cd "$BASELINE_DIR" && "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/baseline.log"
done
(cd "$BASELINE_DIR" && "$LEAN_BIN" -j1 Check.lean) | tee "$build/baseline-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/baseline.log")" = 59
diff -u "$build/baseline.log" "$build/baseline-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/baseline.log" "$build/baseline-check.log"; then exit 1; fi
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 8
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 8
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" "$build/baseline.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],8),(sys.argv[2],59)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 59 baseline and 8 new source/fresh-import matching reports; standard axioms only.')
PY
