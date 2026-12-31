#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout with built import dependencies}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum "$MATHLIB_ROOT/Mathlib/Algebra/RingQuot.lean" | cut -d' ' -f1)" = aff2277f7d31794ca477a8f7d67188e62fb5703b204354d6981c19e206e61ba0
test "$(sha256sum "$MATHLIB_ROOT/Mathlib/RingTheory/Congruence/Hom.lean" | cut -d' ' -f1)" = 4de9ffb3db31cc797f3fbdc90c3e56a906f4bfb3e077dc5cbba3f666926e1bdc
sha256sum -c SOURCE-SHA256.txt
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
mkdir -p "$build/deps/Mathlib" "$build/oleans"
cp -as "$MATHLIB_ROOT/.lake/build/lib/lean/Mathlib/." "$build/deps/Mathlib/"
rm -f "$build/deps/Mathlib/Algebra/RingQuot."* "$build/deps/Mathlib/RingTheory/Congruence/Hom."*
export LEAN_PATH="$build/deps:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for dep in Mathlib/Algebra/RingQuot Mathlib/RingTheory/Congruence/Hom; do
  "$LEAN_BIN" -j1 --root="$MATHLIB_ROOT" -o "$build/deps/$dep.olean" "$MATHLIB_ROOT/$dep.lean" >"$build/dependency.log" 2>&1
  if test -s "$build/dependency.log"; then cat "$build/dependency.log"; exit 1; fi
done
export LEAN_PATH="$build/oleans:$LEAN_PATH"
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/oleans/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 62
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 62
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
assert len(reports)==62, len(reports)
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, (decl,names)
print('PASS: 62 source reports and 62 matching fresh-import reports; standard axioms only.')
PY
