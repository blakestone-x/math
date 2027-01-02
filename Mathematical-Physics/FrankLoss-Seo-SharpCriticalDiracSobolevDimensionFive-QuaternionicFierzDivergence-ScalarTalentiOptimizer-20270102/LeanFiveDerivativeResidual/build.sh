#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
BASE_ROOT="$(realpath "${BASE_ROOT:-../LeanFiveBernstein}")"
test "$(sha256sum "$BASE_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 10b0285c8e71d28984a1c59acdb50b0a281ceb0d929e2607f06b4eb70337ff27
(cd "$BASE_ROOT"; sha256sum -c SOURCE-SHA256.txt)
SIGN_ROOT="$(realpath "${SIGN_ROOT:-../LeanFiveQuadraticSigns}")"
test "$(sha256sum "$SIGN_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 3a75cbad07b6cd18237b90dc93c0e949c16bdb993777d7aa7f784b673a5a5515
(cd "$SIGN_ROOT"; sha256sum -c SOURCE-SHA256.txt)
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
(cd "$SIGN_ROOT"; for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean"
done) | tee "$build/sign.log"
(cd "$SIGN_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/sign-check.log"
diff -u "$build/sign.log" "$build/sign-check.log"
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 28
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 28
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/"*.log; then exit 1; fi
python3 - "$build/base.log" "$build/sign.log" "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],71),(sys.argv[2],42),(sys.argv[3],28)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 113 dependency + 28 new source/fresh-import matching reports; standard axioms only.')
PY
