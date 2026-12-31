#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum EquistableBase.lean | cut -d' ' -f1)" = 16f1c76222ca21a8104913bc580bd396979e3ceab9e6fe9569dbd02abcdfea27
test "$(sha256sum CheckEquistableBase.lean | cut -d' ' -f1)" = 9a9b6b39cc93ef02fbc112fec647e9628a840618fd5b913062461dab63708ae5
test "$(sha256sum EquistableStrong.lean | cut -d' ' -f1)" = 237c4f6aa88402d767b6909147d2879f57c547d05e1cc5be8ec526c78ac3278b
test "$(sha256sum CheckEquistableStrong.lean | cut -d' ' -f1)" = e29d0b15f6a8d5e727f7a62de746264ff59230141b0cf5bb9890d5a67a31d055
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in EquistableBase EquistableStrong; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
    "$LEAN_BIN" -j1 "Check$module.lean" | tee -a "$build/check.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 75
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 75
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 75 source reports and 75 matching fresh-import reports; standard axioms only.')
PY
