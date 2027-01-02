#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
NUMERICAL_ROOT="$(realpath "${NUMERICAL_ROOT:-../LeanExactNumerical}")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
test "$(sha256sum "$NUMERICAL_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 298ac54b5369c167f14d1289fe45dd886b17297a4f69f2828c18e751d76528fe
(cd "$NUMERICAL_ROOT"; sha256sum -c SOURCE-SHA256.txt)
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
(cd "$NUMERICAL_ROOT"; "$LEAN_BIN" -j1 -o "$build/Numerical.olean" Numerical.lean) | tee "$build/deps.log"
(cd "$NUMERICAL_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/deps-check.log"
diff -u "$build/deps.log" "$build/deps-check.log"
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/"*.log; then exit 1; fi
python3 - "$build/deps.log" "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],34),(sys.argv[2],19)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 34 dependency + 19 new source/fresh-import matching reports; standard axioms only.')
PY
