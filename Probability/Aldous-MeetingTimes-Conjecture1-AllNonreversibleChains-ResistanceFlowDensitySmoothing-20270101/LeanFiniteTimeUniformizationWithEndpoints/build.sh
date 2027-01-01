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
CORE_ROOT="$(realpath "${CORE_ROOT:-../LeanFullFiniteSemigroup}")"
test "$(sha256sum "$CORE_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = ffde0bd08595c187d0153bb2c51032a287489b7fbac88ef619df97dbc3b2bd7c
(cd "$CORE_ROOT"; sha256sum -c SOURCE-SHA256.txt)
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
(cd "$CORE_ROOT"; for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/dependencies.log"
done)
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/dependencies.log")" = 162
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/dependencies.log"; then exit 1; fi
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 49
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 49
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==49
assert len({x for x,_ in reports}.union(none))==49
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 49 source reports and 49 matching fresh-import reports; standard axioms only.')
PY
