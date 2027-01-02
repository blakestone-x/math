#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
DEPS="$(realpath "${DEPS:-../LeanExteriorGaussian}")"
test "$(sha256sum "$DEPS/SOURCE-SHA256.txt" | cut -d" " -f1)" = 23ab815af92305b04813d86836c4d00f96b385a7a0df27ed84691a8f560725bd
(cd "$DEPS" && sha256sum -c SOURCE-SHA256.txt)
TOP="$(realpath "${TOP:-../LeanExactTopDet}")"
test "$(sha256sum "$TOP/SOURCE-SHA256.txt" | cut -d" " -f1)" = 2d2cd86f6a138be5d80998ddcb0e96730bd388376fab34d5e01d64ee675c8df7
(cd "$TOP" && sha256sum -c SOURCE-SHA256.txt)
MAND="$(realpath "${MAND:-../LeanFullFactorDeterminants}")"
test "$(sha256sum "$MAND/SOURCE-SHA256.txt" | cut -d" " -f1)" = 6b95de4a6ab98d212e96c32d7d288fe853f3a956b75fa103f5fa4d06285ec3d8
(cd "$MAND" && sha256sum -c SOURCE-SHA256.txt)
INC="$(realpath "${INC:-../LeanActualGraphIncidence}")"
test "$(sha256sum "$INC/SOURCE-SHA256.txt" | cut -d" " -f1)" = a19d762b9c6749d441f4b32dbf5059c8f34cfa51e7c9fd14eb36cf42de3054b2
(cd "$INC" && sha256sum -c SOURCE-SHA256.txt)
MULTI="$(realpath "${MULTI:-../LeanSimultaneousStarElimination}")"
test "$(sha256sum "$MULTI/SOURCE-SHA256.txt" | cut -d" " -f1)" = 0f9cae3cccbcd6838740b6b2e7dcc9f759d1b7df505f919d9e26e3e8dd3248df
(cd "$MULTI" && sha256sum -c SOURCE-SHA256.txt)
COMP="$(realpath "${COMP:-../LeanCompleteGraphDeterminants}")"
test "$(sha256sum "$COMP/SOURCE-SHA256.txt" | cut -d" " -f1)" = 6a656185a48cc7e22d29e90a755ba5612ef51b4ec9c95babb881e1feca142891
(cd "$COMP" && sha256sum -c SOURCE-SHA256.txt)
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for d in "$DEPS" "$TOP" "$MAND" "$INC" "$MULTI" "$COMP"; do
  for module in $(cat "$d/modules.txt"); do
    (cd "$d" && "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/source.log"
  done
done
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 196
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 196
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],196)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 196 source/fresh-import matching reports; standard axioms only.')
PY
