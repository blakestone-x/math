#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
FREYER_SCALAR_ROOT="$(realpath "${FREYER_SCALAR_ROOT:-../LeanScalarUpper}")"
FREYER_INTEGER_ROOT="$(realpath "${FREYER_INTEGER_ROOT:-../LeanIntegerMapUpper}")"
test "$(sha256sum "$FREYER_SCALAR_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 6ff189107ddf43045f0d859510218e65a63a9e99c9bf3e455d266d9453edff8e
test "$(sha256sum "$FREYER_INTEGER_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = ea933571aee0014a8865953cc6c27b05b293042471f1e6667c2e990931a28a67
(cd "$FREYER_SCALAR_ROOT" && sha256sum -c SOURCE-SHA256.txt)
(cd "$FREYER_INTEGER_ROOT" && sha256sum -c SOURCE-SHA256.txt)
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
(cd "$FREYER_SCALAR_ROOT" && "$LEAN_BIN" -j1 -o "$build/Upper.olean" Upper.lean) | tee -a "$build/source.log"
for module in General Index Compact; do
  (cd "$FREYER_INTEGER_ROOT" && "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/source.log"
done
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 106
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 106
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==106
assert len({x for x,_ in reports}.union(none))==106
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 106 source reports and 106 matching fresh-import reports; standard axioms only.')
PY
