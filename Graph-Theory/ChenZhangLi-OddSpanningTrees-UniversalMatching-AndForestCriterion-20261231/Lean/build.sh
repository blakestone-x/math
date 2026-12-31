#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum OddCliqueTree.lean | cut -d' ' -f1)" = f93b965a53604945a9cb098087c82845f4361fdbcfef73877df441ca835ecb2b
test "$(sha256sum CheckOddCliqueTree.lean | cut -d' ' -f1)" = 2110a6902464a007581fb6c0b262924c2aef9b29651911720a74c82a2372ef81
test "$(sha256sum OddCliqueLift.lean | cut -d' ' -f1)" = fbd9dcc3ced6a47c340733d4ddd8d0dffc3b3503e894f62a26027698bf03ae12
test "$(sha256sum CheckOddCliqueLift.lean | cut -d' ' -f1)" = 0dc2bb8b90264442c3d113e106981561efb4c81371eede730f5e92292a8b3fe3
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in OddCliqueTree OddCliqueLift; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
    "$LEAN_BIN" -j1 "Check$module.lean" | tee -a "$build/check.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 65
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 65
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 65 source reports and 65 matching fresh-import reports; standard axioms only.')
PY
