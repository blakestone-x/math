#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
BASE_ROOT="$(realpath "${BASE_ROOT:-../LeanFiniteExactClassification}")"
test "$(sha256sum "$BASE_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 633d1583dd0f596944d7ce74476b7eacb81606ee899c1a015dba9da41bac6a4f
(cd "$BASE_ROOT"; sha256sum -c SOURCE-SHA256.txt)
PROJ_ROOT="$(realpath "${PROJ_ROOT:-../LeanActualProjectionClassification}")"
test "$(sha256sum "$PROJ_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 80964dc99202b16916ab6ed665796f829011af5217506c240ea7f7f5b7b4a60d
(cd "$PROJ_ROOT"; sha256sum -c SOURCE-SHA256.txt)
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
(cd "$BASE_ROOT"; for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean"
done) | tee "$build/base.log"
(cd "$BASE_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/base-check.log"
diff -u "$build/base.log" "$build/base-check.log"
(cd "$PROJ_ROOT"; for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean"
done) | tee "$build/proj.log"
(cd "$PROJ_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/proj-check.log"
diff -u "$build/proj.log" "$build/proj-check.log"
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 29
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 29
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/"*.log; then exit 1; fi
python3 - "$build/base.log" "$build/proj.log" "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],73),(sys.argv[2],15),(sys.argv[3],29)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 73 finite algebra + 15 projected classification + 29 new source/fresh-import matching reports; standard axioms only.')
PY
