#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout with built import dependencies}"
: "${LEAN_BIN:?Set pinned Lean binary}"
: "${INTERLACE_ROOT:?Set exact pinned Interlace LeanAffineEvaluationAndProxyRank folder}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
INTERLACE_ROOT="$(realpath "$INTERLACE_ROOT")"
test "$(sha256sum "$INTERLACE_ROOT/SOURCE-SHA256.txt" | cut -d" " -f1)" = 3bfc29906ad9cedd86a5161514d29066e90f2a3972b58d2303ce936906f5d093
(cd "$INTERLACE_ROOT" && sha256sum -c SOURCE-SHA256.txt)
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in $(cat "$INTERLACE_ROOT/modules.txt"); do
  (cd "$INTERLACE_ROOT" && "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dependency.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/dependency.log")" = 57
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/dependency.log"; then exit 1; fi
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 57
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 57
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==57
assert len({x for x,_ in reports}.union(none))==57
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 57 source reports and 57 matching fresh-import reports; standard axioms only.')
PY
