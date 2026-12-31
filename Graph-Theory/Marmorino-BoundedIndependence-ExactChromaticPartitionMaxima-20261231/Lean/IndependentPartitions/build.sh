#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum IndependentPartitions.lean | cut -d' ' -f1)" = 0e5c058bdbc3607bf1dade2e2fb8306567726a723b4cb50886959fe3607b86ca
test "$(sha256sum CheckIndependentPartitions.lean | cut -d' ' -f1)" = cc4a8e1775e0a69ca77c0046aec3f6f660b2316fd78e886854fb8c08d874dd5e
test "$(sha256sum PartitionGlobal.lean | cut -d' ' -f1)" = f0cd0b5ce02f1183e4511958b7213cfb9f57b6bc907d4e7b68b123f7028cdb4e
test "$(sha256sum CheckPartitionGlobal.lean | cut -d' ' -f1)" = 49acd5c6c08d4aa3fe6425585dbfddfdbff1582910fab17077e168d79a8efa8a
test "$(sha256sum PartitionColoring.lean | cut -d' ' -f1)" = f780ce47f59657f11b095a638db26d41de31118d45fe8b7f5b2b42b9d6b53762
test "$(sha256sum CheckPartitionColoring.lean | cut -d' ' -f1)" = 3bfb11ddb8670a56a70dc2c81c0826170526e6c4cfd7bc91132cc74fc8b88d6b
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in IndependentPartitions PartitionGlobal PartitionColoring; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
    "$LEAN_BIN" -j1 "Check$module.lean" | tee -a "$build/check.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 110
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 110
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 110 source reports and 110 matching fresh-import reports; standard axioms only.')
PY
