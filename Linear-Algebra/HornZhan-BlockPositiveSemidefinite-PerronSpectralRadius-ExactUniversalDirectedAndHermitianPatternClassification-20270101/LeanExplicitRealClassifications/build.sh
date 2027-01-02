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
BASE="$(realpath "${HORN_BASE:-../LeanDirectedObstructionsAndBipartite}")"
test "$(sha256sum "$BASE/SOURCE-SHA256.txt" | cut -d" " -f1)" = 61a80ef599e02ac34419cfbb593f5972edadf7ac75117bdec7787bc461891ea9
(cd "$BASE"; sha256sum -c SOURCE-SHA256.txt)
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in $(cat "$BASE/modules.txt"); do
  (cd "$BASE"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/base-source.log"
done
(cd "$BASE"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/base-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/base-source.log")" = 72
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/base-check.log")" = 72
diff -u "$build/base-source.log" "$build/base-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/base-source.log" "$build/base-check.log"; then exit 1; fi
python3 - "$build/base-source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==72
assert len({x for x,_ in reports}.union(none))==72
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 72 base source reports and 72 matching fresh-import reports; standard axioms only.')
PY
COMP="$(realpath "${HORN_COMP:-../LeanOddSafeSCCEmbedding}")"
test "$(sha256sum "$COMP/SOURCE-SHA256.txt" | cut -d" " -f1)" = 5213cb3620cafac390a0c7c2ddae1912defba90da15928b443bb4f4314ba5b64
(cd "$COMP"; sha256sum -c SOURCE-SHA256.txt)
for module in $(cat "$COMP/modules.txt"); do
  (cd "$COMP"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/comp-source.log"
done
(cd "$COMP"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/comp-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/comp-source.log")" = 86
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/comp-check.log")" = 86
diff -u "$build/comp-source.log" "$build/comp-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/comp-source.log" "$build/comp-check.log"; then exit 1; fi
python3 - "$build/comp-source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==86
assert len({x for x,_ in reports}.union(none))==86
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 86 source reports and 86 matching fresh-import reports; standard axioms only.')
PY
ASSEMBLY="$(realpath "${HORN_ASSEMBLY:-../LeanFullRelaxedClassifications}")"
test "$(sha256sum "$ASSEMBLY/SOURCE-SHA256.txt" | cut -d" " -f1)" = afffee5dfb3ee7633f45e39583cee60a0f0ec8c1c0a56e1128ef336f85551801
(cd "$ASSEMBLY"; sha256sum -c SOURCE-SHA256.txt)
for module in $(cat "$ASSEMBLY/modules.txt"); do
  (cd "$ASSEMBLY"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/assembly-source.log"
done
(cd "$ASSEMBLY"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/assembly-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/assembly-source.log")" = 37
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/assembly-check.log")" = 37
diff -u "$build/assembly-source.log" "$build/assembly-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/assembly-source.log" "$build/assembly-check.log"; then exit 1; fi
python3 - "$build/assembly-source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==37
assert len({x for x,_ in reports}.union(none))==37
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 37 source reports and 37 matching fresh-import reports; standard axioms only.')
PY
STRICT="$(realpath "${HORN_STRICT:-../LeanFullExactPDClassifications}")"
test "$(sha256sum "$STRICT/SOURCE-SHA256.txt" | cut -d" " -f1)" = 432fed3c921ae7f47a2d185f8f294044f312df820afcf577989d082c815580a6
(cd "$STRICT"; sha256sum -c SOURCE-SHA256.txt)
for module in $(cat "$STRICT/modules.txt"); do
  (cd "$STRICT"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/strict-source.log"
done
(cd "$STRICT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/strict-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/strict-source.log")" = 22
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/strict-check.log")" = 22
diff -u "$build/strict-source.log" "$build/strict-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/strict-source.log" "$build/strict-check.log"; then exit 1; fi
python3 - "$build/strict-source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==22
assert len({x for x,_ in reports}.union(none))==22
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 22 source reports and 22 matching fresh-import reports; standard axioms only.')
PY
RATIONAL="$(realpath "${HORN_RATIONAL:-../LeanFullRationalWitnessClassifications}")"
test "$(sha256sum "$RATIONAL/SOURCE-SHA256.txt" | cut -d" " -f1)" = 7c3eb192b353f297d309c285c7018648ad7176bfceffe8fa6ef3108bfffa8858
(cd "$RATIONAL"; sha256sum -c SOURCE-SHA256.txt)
for module in $(cat "$RATIONAL/modules.txt"); do
  (cd "$RATIONAL"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/rational-source.log"
done
(cd "$RATIONAL"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/rational-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/rational-source.log")" = 31
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/rational-check.log")" = 31
diff -u "$build/rational-source.log" "$build/rational-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/rational-source.log" "$build/rational-check.log"; then exit 1; fi
python3 - "$build/rational-source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==31
assert len({x for x,_ in reports}.union(none))==31
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 31 source reports and 31 matching fresh-import reports; standard axioms only.')
PY
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 14
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 14
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==14
assert len({x for x,_ in reports}.union(none))==14
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 14 source reports and 14 matching fresh-import reports; standard axioms only.')
PY
