#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout with built import dependencies}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum "$MATHLIB_ROOT/Mathlib/GroupTheory/FreeGroup/Reduce.lean" | cut -d' ' -f1)" = f282a5989835bc98a347ce8a2629c2f30ecec996a7bf0d3842531db27935d644
sha256sum -c SOURCE-SHA256.txt
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
mkdir -p "$build/deps/Mathlib" "$build/oleans"
cp -as "$MATHLIB_ROOT/.lake/build/lib/lean/Mathlib/." "$build/deps/Mathlib/"
rm -f "$build/deps/Mathlib/GroupTheory/FreeGroup/Reduce."*
export LEAN_PATH="$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
"$LEAN_BIN" -j1 --root="$MATHLIB_ROOT" -o "$build/deps/Mathlib/GroupTheory/FreeGroup/Reduce.olean" "$MATHLIB_ROOT/Mathlib/GroupTheory/FreeGroup/Reduce.lean" >"$build/dependency.log" 2>&1
if test -s "$build/dependency.log"; then cat "$build/dependency.log"; exit 1; fi
export LEAN_PATH="$build/oleans:$build/deps:$LEAN_PATH"
for module in MetricCore WordReduction SignedSeparation HoroEmbedding FixedLocus Counterexample; do
  "$LEAN_BIN" -j1 -o "$build/oleans/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 41
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 41
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 41 source reports and 41 matching fresh-import reports; standard axioms only.')
PY
