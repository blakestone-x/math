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
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
FINITE_CORE_ROOT="$(realpath "${FINITE_CORE_ROOT:-../LeanExactFiniteCore}")"
GRADED_ROOT="$(realpath "${GRADED_ROOT:-../LeanGradedCancellation}")"
ALLOCATION_ROOT="$(realpath "${ALLOCATION_ROOT:-../LeanLabelledAllocation}")"
TWO_LEVEL_ROOT="$(realpath "${TWO_LEVEL_ROOT:-../LeanTwoLevelComplete}")"
printf '%s  %s\n' 'd74572d32f813b37be9db4a2fd0829001a71581a11b33a2d1e70075df59b6fa1' "$FINITE_CORE_ROOT/SOURCE-SHA256.txt" '7639fe668e6f1e7b5918af5cabd5b42d6a67b6f56215d4b0ff98a00b6253881c' "$GRADED_ROOT/SOURCE-SHA256.txt" '2b459d820c648f50990ce61a261f65a0f37bd24cbeed6288e3ea1f8e7de8e5d2' "$ALLOCATION_ROOT/SOURCE-SHA256.txt" '3f6ea4a059785cba6464c4ad744c22f05ebfe9d7a12f7e265082bd4b86ec0d71' "$TWO_LEVEL_ROOT/SOURCE-SHA256.txt" | sha256sum -c
for dep in "$FINITE_CORE_ROOT" "$GRADED_ROOT" "$ALLOCATION_ROOT" "$TWO_LEVEL_ROOT"; do (cd "$dep"; sha256sum -c SOURCE-SHA256.txt); done
for module in TreeBase BranchProfile Cancellation; do
  (cd "$FINITE_CORE_ROOT"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dependency.log"
done
(cd "$GRADED_ROOT"; "$LEAN_BIN" -j1 -o "$build/GradedSeries.olean" GradedSeries.lean) | tee -a "$build/dependency.log"
for module in Allocation ProfileCancellation; do
  (cd "$ALLOCATION_ROOT"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dependency.log"
done
(cd "$TWO_LEVEL_ROOT"; "$LEAN_BIN" -j1 -o "$build/FirstLevel.olean" FirstLevel.lean) | tee -a "$build/dependency.log"
ACTUAL_ROOT="$(realpath "${ACTUAL_ROOT:-../LeanActualDeterminantReadout}")"
printf '%s  %s\n' '3feb7e9eec0205931f221796a642484402e14435d0bedc634d9a5e55e5129c62' "$ACTUAL_ROOT/SOURCE-SHA256.txt" | sha256sum -c
(cd "$ACTUAL_ROOT"; sha256sum -c SOURCE-SHA256.txt)
for module in Normalized DeletedBase Regular Assembly Instantiation MarkedAssembly ActualCounts; do
  (cd "$ACTUAL_ROOT"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dependency.log"
done
GRAPH_LOCAL_ROOT="$(realpath "${GRAPH_LOCAL_ROOT:-../LeanGraphLocalReindex}")"
printf '%s  %s\n' '6d714cd5f7bd4551b09bd22259efb16a4dbacd4be6be453b1ce0bbd718a4801c' "$GRAPH_LOCAL_ROOT/SOURCE-SHA256.txt" | sha256sum -c
(cd "$GRAPH_LOCAL_ROOT"; sha256sum -c SOURCE-SHA256.txt)
for module in GraphPencil ForestReindex; do
  (cd "$GRAPH_LOCAL_ROOT"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dependency.log"
done
GLOBAL_GRAPH_ROOT="$(realpath "${GLOBAL_GRAPH_ROOT:-../LeanActualGlobalGraph}")"
printf '%s  %s\n' 'a4ae2e760d121bf531d709e56c5174c519eda00bae8300b8c9823c0453b9fcb9' "$GLOBAL_GRAPH_ROOT/SOURCE-SHA256.txt" | sha256sum -c
(cd "$GLOBAL_GRAPH_ROOT"; sha256sum -c SOURCE-SHA256.txt)
for module in RootRep ForestRep AssemblyRep ParityRep GraphOutput; do
  (cd "$GLOBAL_GRAPH_ROOT"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dependency.log"
done
POLY_ROOT="$(realpath "${POLY_ROOT:-../LeanLiteralPolynomialHistogram}")"
printf '%s  %s\n' 'e958972b9d1d18e5b9b3b36acd5ce93e2437c7fb92588054f75e05e1ac3a5c57' "$POLY_ROOT/SOURCE-SHA256.txt" | sha256sum -c
(cd "$POLY_ROOT"; sha256sum -c SOURCE-SHA256.txt)
(cd "$POLY_ROOT"; "$LEAN_BIN" -j1 -o "$build/PolyOutput.olean" PolyOutput.lean) | tee -a "$build/dependency.log"
AMBIENT_ROOT="$(realpath "${AMBIENT_ROOT:-../LeanAmbientReplacement}")"
TREES_ROOT="$(realpath "${TREES_ROOT:-../LeanActualTrees}")"
ROOTED_NONISO_ROOT="$(realpath "${ROOTED_NONISO_ROOT:-../LeanRootedNonisomorphism}")"
printf '%s  %s\n' '5f6c8857ee13e086a8b35eaa6e3e7a64a5ac02d24633f980029fdfcf5473c2df' "$AMBIENT_ROOT/SOURCE-SHA256.txt" 'ed7388f30e1c8c5723410e6562d521535d5398c5a118b31dfd6d0714d8497186' "$TREES_ROOT/SOURCE-SHA256.txt" 'df3db849c05507c9750695662e56ae38b646b5ad89a4444c94b7935b783e46c5' "$ROOTED_NONISO_ROOT/SOURCE-SHA256.txt" | sha256sum -c
for dep in "$AMBIENT_ROOT" "$TREES_ROOT" "$ROOTED_NONISO_ROOT"; do (cd "$dep"; sha256sum -c SOURCE-SHA256.txt); done
for module in GenericValid Preserve Context; do
  (cd "$AMBIENT_ROOT"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dependency.log"
done
for module in Simple Connected Tree; do
  (cd "$TREES_ROOT"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dependency.log"
done
for module in Iso Component TypeCount RootNoniso; do
  (cd "$ROOTED_NONISO_ROOT"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dependency.log"
done
TREE_CONTEXT_ROOT="$(realpath "${TREE_CONTEXT_ROOT:-../LeanTreeContextReplacement}")"
SETS_ROOT="$(realpath "${SETS_ROOT:-../LeanOrdinaryDeletionSets}")"
printf '%s  %s\n' '36b37a8fe2697ab2297eb151fee08d8c1167a71e460024a222c65e307cb572b9' "$TREE_CONTEXT_ROOT/SOURCE-SHA256.txt" 'fe68dbb3fafb49f52a0e6247277871e7e259b49d78d61ad8ed582818680aff16' "$SETS_ROOT/SOURCE-SHA256.txt" | sha256sum -c
(cd "$TREE_CONTEXT_ROOT"; sha256sum -c SOURCE-SHA256.txt)
(cd "$SETS_ROOT"; sha256sum -c SOURCE-SHA256.txt)
(cd "$TREE_CONTEXT_ROOT"; "$LEAN_BIN" -j1 -o "$build/TreeContext.olean" TreeContext.lean) | tee -a "$build/dependency.log"
for module in SetDelete SetCount; do
  (cd "$SETS_ROOT"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dependency.log"
done
FINITE_EXCHANGE_ROOT="$(realpath "${FINITE_EXCHANGE_ROOT:-../LeanFiniteRootedExchange}")"
printf '%s  %s\n' '14e64ada1bf8c3560396adeb8c87171c19b7035c9158a194fff0802e1525e03c' "$FINITE_EXCHANGE_ROOT/SOURCE-SHA256.txt" | sha256sum -c
(cd "$FINITE_EXCHANGE_ROOT"; sha256sum -c SOURCE-SHA256.txt)
for module in SetFlags FiniteExchange; do
  (cd "$FINITE_EXCHANGE_ROOT"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dependency.log"
done
EXPLICIT_FAMILY_ROOT="$(realpath "${EXPLICIT_FAMILY_ROOT:-../LeanExplicitExponentialFamily}")"
printf '%s  %s\n' 'a5d8575d64413d243e33d6f4573dd07bbc452d4e276c853397f30b5d9f96c8cf' "$EXPLICIT_FAMILY_ROOT/SOURCE-SHA256.txt" | sha256sum -c
(cd "$EXPLICIT_FAMILY_ROOT"; sha256sum -c SOURCE-SHA256.txt)
for module in IsoHistogram ExplicitFamily FamilyFlags; do
  (cd "$EXPLICIT_FAMILY_ROOT"; "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/dependency.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/dependency.log")" = 481
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/dependency.log"; then exit 1; fi
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 6
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 6
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],6)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 6 source/fresh-import matching reports; standard axioms only.')
PY
