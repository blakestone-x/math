#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
CORE_DIR="$(realpath "${CORE_DIR:-../LeanSharp119Complete}")"
BASE_DIR="$(realpath "${BASE_DIR:-$CORE_DIR/../LeanSharpMeasure}")"
UNIQUE_DIR="$(realpath "${UNIQUE_DIR:-$CORE_DIR/../LeanCompleteUniqueness}")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version 2>&1 | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
test "$(sha256sum "$CORE_DIR/SOURCE-SHA256.txt" | cut -d' ' -f1)" = b874550f5396627446c4508f2f2ffdd943f7432ef2f122fcd7f95c961927256f
(cd "$CORE_DIR"; sha256sum -c SOURCE-SHA256.txt)
test "$(sha256sum "$BASE_DIR/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 18824948e4eec8c092110a01dac59509db918c91a83ffdfc06b1e3b7183b2807
test "$(sha256sum "$UNIQUE_DIR/SOURCE-SHA256.txt" | cut -d' ' -f1)" = c82484e0e2d013293491e8edaadde8eba0b8a24a185e29feba2b34daec93b85b
(cd "$UNIQUE_DIR"; sha256sum -c SOURCE-SHA256.txt)
(cd "$BASE_DIR"; sha256sum -c SOURCE-SHA256.txt)
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in $(cat "$BASE_DIR/modules.txt"); do
  "$LEAN_BIN" -j1 --root="$BASE_DIR" -o "$build/$module.olean" "$BASE_DIR/$module.lean" 2>&1 | tee -a "$build/base.log"
done
for module in $(cat "$UNIQUE_DIR/modules.txt"); do
  "$LEAN_BIN" -j1 --root="$UNIQUE_DIR" -o "$build/$module.olean" "$UNIQUE_DIR/$module.lean" 2>&1 | tee -a "$build/unique.log"
done
for module in $(cat "$CORE_DIR/modules.txt"); do
  "$LEAN_BIN" -j1 --root="$CORE_DIR" -o "$build/$module.olean" "$CORE_DIR/$module.lean" 2>&1 | tee -a "$build/core.log"
done
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" 2>&1 | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean 2>&1 | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/base.log")" = 63
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/unique.log")" = 43
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/core.log")" = 142
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 6
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 6
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/base.log" "$build/unique.log" "$build/core.log" "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/base.log" "$build/unique.log" "$build/core.log" "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path,count in zip(sys.argv[1:],[63,43,142,6]):
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==count
    assert len({x for x,_ in reports}.union(none))==count
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 248 pinned baseline and 6 new source declarations and 6 matching fresh-import reports; standard axioms only.')
PY
