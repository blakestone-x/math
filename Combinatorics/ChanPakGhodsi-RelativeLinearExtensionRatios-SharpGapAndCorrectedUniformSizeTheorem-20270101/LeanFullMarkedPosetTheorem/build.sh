#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout with built import dependencies}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
CORE_ROOT="$(realpath "${CORE_ROOT:-../LeanInsertionFiberAndBoundaryInverse}")"
test "$(sha256sum "$CORE_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 94698c5045edf3a50522acc8a51a6d499b9b010138289cb9a78fd68bac461aa3
(cd "$CORE_ROOT" && sha256sum -c SOURCE-SHA256.txt)
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in $(cat "$CORE_ROOT/modules.txt"); do
  (cd "$CORE_ROOT" && "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/core-source.log"
done
(cd "$CORE_ROOT" && "$LEAN_BIN" -j1 Check.lean) | tee "$build/core-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/core-source.log")" = 88
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/core-check.log")" = 88
diff -u "$build/core-source.log" "$build/core-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/core-source.log" "$build/core-check.log"; then exit 1; fi
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 72
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 72
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" "$build/core-source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path,count in ((sys.argv[1],72),(sys.argv[2],88)):
 log=open(path).read()
 reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
 none=re.findall(r"'([^']+)' does not depend on any axioms",log)
 assert len(reports)+len(none)==count
 assert len({x for x,_ in reports}.union(none))==count
 for decl,names in reports:
  assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 72 source reports and 72 matching fresh-import reports; standard axioms only.')
PY
