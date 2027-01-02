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
TABLEAU_DIR="$(realpath "${TABLEAU_DIR:-../LeanShiftedTableau}")"
test "$(sha256sum "$TABLEAU_DIR/SOURCE-SHA256.txt" | cut -d\  -f1)" = 3877e0f88681582cb67515a966916d0a91ca455c679ac423017f7bdc5e760a95
(cd "$TABLEAU_DIR" && sha256sum -c SOURCE-SHA256.txt)
STABLE_DIR="$(realpath "${STABLE_DIR:-../LeanStableAlternant}")"
test "$(sha256sum "$STABLE_DIR/SOURCE-SHA256.txt" | cut -d\  -f1)" = 39b3066fd8c7873877b7e8fa1f649a01be3b384d8a019f49f3dd7d7c825419d7
(cd "$STABLE_DIR" && sha256sum -c SOURCE-SHA256.txt)
SCHUR_DIR="$(realpath "${SCHUR_DIR:-../LeanShiftedSchur}")"
test "$(sha256sum "$SCHUR_DIR/SOURCE-SHA256.txt" | cut -d\  -f1)" = d3e4d0022c23376202cb2e073a40771627d2c01a1393600ccc3fb27a5335df64
(cd "$SCHUR_DIR" && sha256sum -c SOURCE-SHA256.txt)
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in $(cat "$TABLEAU_DIR/modules.txt"); do
  (cd "$TABLEAU_DIR" && "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/tableau.log"
done
(cd "$TABLEAU_DIR" && "$LEAN_BIN" -j1 Check.lean) | tee "$build/tableau-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/tableau.log")" = 17
diff -u "$build/tableau.log" "$build/tableau-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/tableau.log" "$build/tableau-check.log"; then exit 1; fi
for module in $(cat "$STABLE_DIR/modules.txt"); do
  (cd "$STABLE_DIR" && "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/stable.log"
done
(cd "$STABLE_DIR" && "$LEAN_BIN" -j1 Check.lean) | tee "$build/stable-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/stable.log")" = 26
diff -u "$build/stable.log" "$build/stable-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/stable.log" "$build/stable-check.log"; then exit 1; fi
for module in $(cat "$SCHUR_DIR/modules.txt"); do
  (cd "$SCHUR_DIR" && "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/schur.log"
done
(cd "$SCHUR_DIR" && "$LEAN_BIN" -j1 Check.lean) | tee "$build/schur-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/schur.log")" = 14
diff -u "$build/schur.log" "$build/schur-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/schur.log" "$build/schur-check.log"; then exit 1; fi
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 27
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 27
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" "$build/tableau.log" "$build/stable.log" "$build/schur.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],27),(sys.argv[2],17),(sys.argv[3],26),(sys.argv[4],14)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 17 tableau, 26 stable alternant, 14 Schur bridge and 27 new source/fresh-import matching reports; standard axioms only.')
PY
