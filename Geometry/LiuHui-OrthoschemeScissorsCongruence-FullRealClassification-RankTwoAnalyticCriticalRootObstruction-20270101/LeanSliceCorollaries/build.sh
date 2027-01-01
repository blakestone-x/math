#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout with built import dependencies}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
base="${LEAN_BASE:-../LeanCriticalTrigonometricObstruction}"
base="$(realpath "$base")"
test "$(sha256sum "$base/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 6e7d50d0688bbeae0a4554edf4e6859ad79492f3232705b9b3ccb735fcf4f515
(cd "$base" && sha256sum -c SOURCE-SHA256.txt)
ranktwo="${LEAN_RANKTWO:-../LeanRankTwoLaurentKronecker}"
ranktwo="$(realpath "$ranktwo")"
test "$(sha256sum "$ranktwo/SOURCE-SHA256.txt" | cut -d' ' -f1)" = cbcfd16074ef0ca05a250301c922ab9d7deb1d4ae42d4e63d0a707747f34898e
(cd "$ranktwo" && sha256sum -c SOURCE-SHA256.txt)
dehn="${LEAN_DEHN:-../LeanDehnTensorAndIntegerReduction}"
dehn="$(realpath "$dehn")"
test "$(sha256sum "$dehn/SOURCE-SHA256.txt" | cut -d' ' -f1)" = b7d625331e55a6bbfcf0aea147a7fb57029824d0cea2c1f4336ff96fa846258e
(cd "$dehn" && sha256sum -c SOURCE-SHA256.txt)
odd="${LEAN_ODDPLACE:-../LeanNormalizedOddPlaceObstruction}"
odd="$(realpath "$odd")"
test "$(sha256sum "$odd/SOURCE-SHA256.txt" | cut -d' ' -f1)" = e318f24362cd69732b050946ee443667317159debaf59652126c06e98a4b73e6
(cd "$odd" && sha256sum -c SOURCE-SHA256.txt)
shared="${LEAN_SHARED:-../LeanSharedPrime}"
shared="$(realpath "$shared")"
test "$(sha256sum "$shared/SOURCE-SHA256.txt" | cut -d' ' -f1)" = f3e45931493bfa91a961335edef165bf81c5d18193ff08147dd5ba88b024c92b
(cd "$shared" && sha256sum -c SOURCE-SHA256.txt)
rankone="${LEAN_RANKONE:-../LeanRankOneComplete}"
rankone="$(realpath "$rankone")"
test "$(sha256sum "$rankone/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 41ca7c33403d5e54baa1a6f2a20dc39578a8136f3f78f42a2665d841195f369f
(cd "$rankone" && sha256sum -c SOURCE-SHA256.txt)
diag="${LEAN_DIAG:-../LeanDiagonalAngle}"
diag="$(realpath "$diag")"
test "$(sha256sum "$diag/SOURCE-SHA256.txt" | cut -d' ' -f1)" = 841947ef328d387831e2b4b487a827ed989028f4164d4de2dd1206c40726025d
(cd "$diag" && sha256sum -c SOURCE-SHA256.txt)
edge="${LEAN_EDGE:-../LeanEdgeLocalRigidity}"
edge="$(realpath "$edge")"
test "$(sha256sum "$edge/SOURCE-SHA256.txt" | cut -d' ' -f1)" = ad6085aa83fbb3332eb8019053ed54c23c1be54eb4986a68a4bc66211e0801e9
(cd "$edge" && sha256sum -c SOURCE-SHA256.txt)
places="${LEAN_PLACES:-../LeanNormalizedPlaces}"
places="$(realpath "$places")"
test "$(sha256sum "$places/SOURCE-SHA256.txt" | cut -d' ' -f1)" = faf3c683d4e5148968cb33a60ea5e1a75eb4e8ac148b1768696c2e7f53f27e5f
(cd "$places" && sha256sum -c SOURCE-SHA256.txt)
final="${LEAN_FINAL:-../LeanUnconditionalClassification}"
final="$(realpath "$final")"
test "$(sha256sum "$final/SOURCE-SHA256.txt" | cut -d' ' -f1)" = f861852a3b649d8ec3f9c2e4b28131ad9a6521ad13afaf9ed2ffec7dd26fed0c
(cd "$final" && sha256sum -c SOURCE-SHA256.txt)
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in $(cat "$base/modules.txt"); do
  (cd "$base"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/base.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/base.log")" = 43
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/base.log"; then exit 1; fi
for module in $(cat "$ranktwo/modules.txt"); do
  (cd "$ranktwo"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/ranktwo.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/ranktwo.log")" = 36
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/ranktwo.log"; then exit 1; fi
for module in $(cat "$dehn/modules.txt"); do
  (cd "$dehn"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dehn.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/dehn.log")" = 22
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/dehn.log"; then exit 1; fi
for module in $(cat "$odd/modules.txt"); do
  (cd "$odd"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/odd.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/odd.log")" = 36
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/odd.log"; then exit 1; fi
for module in $(cat "$shared/modules.txt"); do
  (cd "$shared"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/shared.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/shared.log")" = 10
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/shared.log"; then exit 1; fi
for module in $(cat "$rankone/modules.txt"); do
  (cd "$rankone"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/rankone.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/rankone.log")" = 61
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/rankone.log"; then exit 1; fi
for module in $(cat "$diag/modules.txt"); do
  (cd "$diag"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/diag.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/diag.log")" = 9
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/diag.log"; then exit 1; fi
for module in $(cat "$edge/modules.txt"); do
  (cd "$edge"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/edge.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/edge.log")" = 26
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/edge.log"; then exit 1; fi
for module in $(cat "$places/modules.txt"); do
  (cd "$places"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/places.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/places.log")" = 8
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/places.log"; then exit 1; fi
for module in $(cat "$final/modules.txt"); do
  (cd "$final"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/final.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/final.log")" = 23
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/final.log"; then exit 1; fi
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 3
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 3
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read()
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==3
assert len({x for x,_ in reports}.union(none))==3
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 3 source reports and 3 matching fresh-import reports; standard axioms only.')
PY
