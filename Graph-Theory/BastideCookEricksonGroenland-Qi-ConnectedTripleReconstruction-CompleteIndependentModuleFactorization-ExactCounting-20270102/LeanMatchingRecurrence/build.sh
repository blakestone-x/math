#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
COMPONENT_ROOT="$(realpath "${COMPONENT_ROOT:-../LeanComponentStructure}")"
test "$(sha256sum "$COMPONENT_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 78f3635c978ed70fe4f1b2a2016060fdc6e11d67131d4d17d9a9668d6ba2c0e5
(cd "$COMPONENT_ROOT"; sha256sum -c SOURCE-SHA256.txt)
FIBER_ROOT="$(realpath "${FIBER_ROOT:-../LeanCompleteFiber}")"
test "$(sha256sum "$FIBER_ROOT/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 95fefad622f4bca9e531015c3578f57e1ad7a44b117def4ae2b087eb02bd2fd6
(cd "$FIBER_ROOT"; sha256sum -c SOURCE-SHA256.txt)
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
(cd "$COMPONENT_ROOT"; for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean"
done) | tee "$build/component.log"
(cd "$COMPONENT_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/component-check.log"
diff -u "$build/component.log" "$build/component-check.log"
(cd "$FIBER_ROOT"; for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean"
done) | tee "$build/fiber.log"
(cd "$FIBER_ROOT"; "$LEAN_BIN" -j1 Check.lean) | tee "$build/fiber-check.log"
diff -u "$build/fiber.log" "$build/fiber-check.log"
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 20
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 20
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/"*.log; then exit 1; fi
python3 - "$build/component.log" "$build/fiber.log" "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],49),(sys.argv[2],49),(sys.argv[3],20)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 49 component + 49 fiber + 20 new source/fresh-import matching reports; standard axioms only.')
PY
