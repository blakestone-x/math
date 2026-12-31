#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum ArslanTwo.lean | cut -d' ' -f1)" = cbb2be0894563522e78803b050517090c517740979f7a594cd06acec6a84fedb
test "$(sha256sum CheckArslanTwo.lean | cut -d' ' -f1)" = 3b307e58168f99789ff483fd53ae452c00bf542756ad83894c0481432d5eaff4
test "$(sha256sum ArslanDualRows.lean | cut -d' ' -f1)" = 3cad7f2ba88dbbaa6c32f0be85b6c7c6913cccbd0170afa722feb457f07c32a6
test "$(sha256sum CheckArslanDualRows.lean | cut -d' ' -f1)" = c6ef5a555ca774c38a41b0916fe46d5222fd6d4c373371d4f2a19ad0de5199e9
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in ArslanTwo ArslanDualRows; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
    "$LEAN_BIN" -j1 "Check$module.lean" | tee -a "$build/check.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 90
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 90
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 90 source reports and 90 matching fresh-import reports; standard axioms only.')
PY
