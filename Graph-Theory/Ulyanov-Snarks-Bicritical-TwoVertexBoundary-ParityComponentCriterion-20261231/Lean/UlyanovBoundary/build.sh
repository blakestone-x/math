#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum UlyanovIncidence.lean | cut -d' ' -f1)" = 08e5139eea144d5cb100a96ee91df4d4167475afba003fcb2af9358888034066
test "$(sha256sum CheckUlyanovIncidence.lean | cut -d' ' -f1)" = 978ff3da31ff1eced3054e66ed24b1441f7d79f930e8abe4239658c308f02eee
test "$(sha256sum UlyanovParity.lean | cut -d' ' -f1)" = ae911822eb0f6c0080fbcae4895e16b657d222a6e14101d6c26adca64f97ee35
test "$(sha256sum CheckUlyanovParity.lean | cut -d' ' -f1)" = b4b580c5026b2698b5f15f655779cfe43d658d9552b54969349436f33be950fe
test "$(sha256sum UlyanovColor.lean | cut -d' ' -f1)" = 60b91be09ec33b4a411e7a979a5975bdb5143b8bc3dd174170c1e724ba61b2d1
test "$(sha256sum CheckUlyanovColor.lean | cut -d' ' -f1)" = ae842e346cb98387e2c7e33a9e28f203c65fa57ced62a27ac272786710cd9cec
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in UlyanovIncidence UlyanovParity UlyanovColor; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
    "$LEAN_BIN" -j1 "Check$module.lean" | tee -a "$build/check.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 104
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 104
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 104 source reports and 104 matching fresh-import reports; standard axioms only.')
PY
