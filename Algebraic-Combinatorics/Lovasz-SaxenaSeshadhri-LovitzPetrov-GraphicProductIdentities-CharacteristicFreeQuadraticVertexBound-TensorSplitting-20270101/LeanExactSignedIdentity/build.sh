#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
BASE_DIR="$(realpath "${BASE_DIR:-../LeanExactFiniteLinearCarry}")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
cmp BASE-SHA256.txt "$BASE_DIR/SOURCE-SHA256.txt"
test "$(sha256sum BASE-SHA256.txt | cut -d' ' -f1)" = 924fdcfb17c119bf273a3b16d7daeb6b0b2219cabd81da1f724a4032bba57a86
(cd "$BASE_DIR"; sha256sum -c SOURCE-SHA256.txt)
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in $(cat "$BASE_DIR/modules.txt"); do
  "$LEAN_BIN" -j1 --root="$BASE_DIR" -o "$build/$module.olean" "$BASE_DIR/$module.lean" | tee -a "$build/base.log"
done
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/base.log")" = 77
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 12
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 12
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/base.log" "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/base.log" "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path,count in zip(sys.argv[1:],[77,12]):
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==count
    assert len({x for x,_ in reports}.union(none))==count
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 77 pinned baseline and 12 new source declarations and 12 matching fresh-import reports; standard axioms only.')
PY
