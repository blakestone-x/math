#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
here=$PWD
sha=fc4f59e577feb1a4956671bc04ac18aaaf8cd842
mathlib=${1:-"$here/.replay/mathlib4"}
mkdir -p .replay
if [[ ! -d "$mathlib" ]]; then
    git clone --depth 1 --branch v4.36.0 https://github.com/leanprover-community/mathlib4.git "$mathlib"
fi
test "$(git -C "$mathlib" rev-parse HEAD)" = "$sha"
git -C "$mathlib" diff --exit-code HEAD -- Mathlib Mathlib.lean lake-manifest.json lakefile.lean lean-toolchain
cmp lean-toolchain "$mathlib/lean-toolchain"
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-2}
(
    cd "$mathlib"
    if [[ ! -f .lake/build/lib/lean/Mathlib/NumberTheory/SumPrimeReciprocals.olean || ! -f .lake/packages/batteries/.lake/build/lib/lean/Batteries.olean ]]; then
        lake exe cache get
    fi
    lake env printenv LEAN_PATH > "$here/.replay/path"
)
out=$(mktemp -d "$here/.replay/build.XXXXXXXX")
export LEAN_PATH="$out:$(cat .replay/path)"
lean --version
echo "Mathlib $sha"
compile () {
    local src="$1"
    shift
    for unit in "$@"; do
        echo "Checking $src/$unit.lean"
        lean --root="$src" -o "$out/$unit.olean" "$src/$unit.lean"
    done
}
case "${2:-all}" in
    all|cosets)
        compile cosets/lean Groups Blocks Counterexample Coverage Family
        ;;
    circulants) ;;
    *) echo "Second argument must be all, cosets or circulants" >&2; exit 1 ;;
esac
if [[ "${2:-all}" != cosets ]]; then
    compile ../2026-12-23/circulants Pad
    compile ../2026-12-23-frontiers/circulants/lean OrdPair Special Cluster Cyclic Comparison Graph Radix Rows Assemble MixedPair Pairs Fibers
    compile circulants/lean Increments Fill Lines Repair Bundle Scale SharpBound SharpEstimate SharpSeed AllDegrees Criterion
fi
