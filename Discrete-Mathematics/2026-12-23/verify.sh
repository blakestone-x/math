#!/usr/bin/env bash
# Run inside this package. An existing pinned clone can be given as argument 1.
set -euo pipefail
cd "$(dirname "$0")"
root=$PWD
mkdir -p .replay
upstream=${1:-"$root/.replay/erdos-36-lower-bound"}
rev=f6e6945ff01d8a3170f05c0c16c5d9737f861df8
if [[ ! -d "$upstream" ]]; then
    git clone --no-checkout https://github.com/hhmm-umr/erdos-36-lower-bound.git "$upstream"
    git -C "$upstream" checkout --detach "$rev"
fi
upstream=$(cd "$upstream" && pwd)
test "$(git -C "$upstream" rev-parse HEAD)" = "$rev"
git -C "$upstream" diff --exit-code HEAD -- Erdos36LowerBound Erdos36LowerBound.lean lake-manifest.json lakefile.toml lean-toolchain
cmp lean-toolchain "$upstream/lean-toolchain"
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-2}
(
    cd "$upstream"
    if [[ ! -f .lake/packages/mathlib/.lake/build/lib/lean/Mathlib/Data/ZMod/Basic.olean ]]; then
        lake exe cache get
    fi
    if [[ ${QUICK:-0} == 1 ]]; then
        lake build Erdos36LowerBound.Defs
    else
        lake build Erdos36LowerBound
    fi
    lake env printenv LEAN_PATH > "$root/.replay/path"
)
export LEAN_PATH="$root/.replay:$(cat .replay/path)"
lean --version
echo "Minimum overlap definitions from $rev"
echo "Mathlib $(git -C "$upstream/.lake/packages/mathlib" rev-parse HEAD)"
files=(circulants/{Lift,Pad,Exact,Mixed,Comparison}.lean overlap/Band.lean)
if [[ ${QUICK:-0} != 1 ]]; then files+=(overlap/TwoSided.lean); fi
for src in "${files[@]}"; do
    file=$(basename "$src" .lean)
    echo "Checking $src"
    (cd "$(dirname "$src")" && lean -o "$root/.replay/$file.olean" "$file.lean")
done
