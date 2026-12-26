#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 1 ]]; then
    echo 'usage: bash check.sh /path/to/mathlib4' >&2
    exit 2
fi
source_dir="$(cd "$(dirname "$0")"; pwd)"
cd "$1"
revision=58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf
test "$(git rev-parse HEAD)" = "$revision"
git rev-parse HEAD
lake env lean --version
work="$(mktemp -d)"
clean_path_check() {
    local file
    for file in "$work/Convex.lean" "$work/Convex.olean" "$work/audit"; do
        if test -f "$file"; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap clean_path_check EXIT
cp "$source_dir/Convex.lean" "$work/Convex.lean"
(cd "$work"; sha256sum Convex.lean)
lake env lean -DwarningAsError=true --root="$work" \
    -o "$work/Convex.olean" "$work/Convex.lean" | tee "$work/audit"
test -s "$work/Convex.olean"
test "$(grep -c '^theorem ' "$work/Convex.lean")" -eq 34
test "$(grep -c '^#print axioms ' "$work/Convex.lean")" -eq 34
for name in zeroPos posAdd posScale axisPos axisNorm innerPos smallAxis gain \
    valuesNonempty innerBound leF fLe atOrigin monotoneLeft normOnCone fSub \
    lipschitz convex maximal oddPeano oddDiff oddC2 supportFormula increments \
    minorantMono minorantLip closedPos flat barrier peanoBarrier noMinorant \
    noUniform problem15 problem14; do
    grep -Fxq "'Quadrant.$name' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/audit"
done
if grep -En 'sorry|admit|^axiom |^opaque |^unsafe |native_decide' "$work/Convex.lean" "$work/audit"; then
    exit 1
fi
