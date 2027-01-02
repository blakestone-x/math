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
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
BASE="$(realpath "${PEBBLE_BASE:-../../LewisCusackDion-Appozai-PlanarPebblingFixedDiameter-ExactFPTBoundedFlowCertificates-20270101/LeanBoundedFlowComplete}")"
test "$(sha256sum "$BASE/SOURCE-SHA256.txt" | cut -d" " -f1)" = 9a6fda81c0f4c00fd55ae300682a91bb44fd17e1d258f8860ce25c6e2ee58a6d
(cd "$BASE"; sha256sum -c SOURCE-SHA256.txt)
for module in $(cat "$BASE/modules.txt"); do
  (cd "$BASE"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/base-source.log"
done
(cd "$BASE"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/base-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/base-source.log")" = 85
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/base-check.log")" = 85
diff -u "$build/base-source.log" "$build/base-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/base-source.log" "$build/base-check.log"; then exit 1; fi
python3 - "$build/base-source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==85
assert len({x for x,_ in reports}.union(none))==85
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 85 source reports and 85 matching fresh-import reports; standard axioms only.')
PY
MIXED="$(realpath "${PEBBLE_MIXED:-../LeanExactMixedTwinAggregate}")"
test "$(sha256sum "$MIXED/SOURCE-SHA256.txt" | cut -d" " -f1)" = 38f2c3d81a498958fc52ca66cb64d8c0c2f567565e6ebcfe9e2d7e98dd134e35
(cd "$MIXED"; sha256sum -c SOURCE-SHA256.txt)
for module in $(cat "$MIXED/modules.txt"); do
  (cd "$MIXED"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/mixed-source.log"
done
(cd "$MIXED"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/mixed-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/mixed-source.log")" = 76
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/mixed-check.log")" = 76
diff -u "$build/mixed-source.log" "$build/mixed-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/mixed-source.log" "$build/mixed-check.log"; then exit 1; fi
python3 - "$build/mixed-source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==76
assert len({x for x,_ in reports}.union(none))==76
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 76 source reports and 76 matching fresh-import reports; standard axioms only.')
PY
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 20
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 20
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==20
assert len({x for x,_ in reports}.union(none))==20
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 20 source reports and 20 matching fresh-import reports; standard axioms only.')
PY
