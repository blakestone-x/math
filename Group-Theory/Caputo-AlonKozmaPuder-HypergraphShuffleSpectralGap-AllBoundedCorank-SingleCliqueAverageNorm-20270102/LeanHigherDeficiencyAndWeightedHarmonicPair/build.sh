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
BASE="$(realpath "${CAPUTO_BASE:-../../Caputo-AlonKozmaPuder-Eriksson-HypergraphShuffleSpectralGap-AllWeightedCorankTwo-DeepestSectorDomination-20270102/LeanExactWeightedDeepestTuple}")"
test "$(sha256sum "$BASE/SOURCE-SHA256.txt" | cut -d" " -f1)" = e76c1b6e166fc613705f2ee4f3768e7db77d68e2811fc9a145929c74860e13b9
(cd "$BASE"; sha256sum -c SOURCE-SHA256.txt)
for module in $(cat "$BASE/modules.txt"); do
  (cd "$BASE"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/base-source.log"
done
(cd "$BASE"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/base-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/base-source.log")" = 70
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/base-check.log")" = 70
diff -u "$build/base-source.log" "$build/base-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/base-source.log" "$build/base-check.log"; then exit 1; fi
python3 - "$build/base-source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==70
assert len({x for x,_ in reports}.union(none))==70
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 70 source reports and 70 matching fresh-import reports; standard axioms only.')
PY
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 46
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 46
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==46
assert len({x for x,_ in reports}.union(none))==46
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 46 source reports and 46 matching fresh-import reports; standard axioms only.')
PY
