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
    for file in "$work/Odell.lean" "$work/Odell.olean" "$work/audit"; do
        if test -f "$file"; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap clean_path_check EXIT
cp "$source_dir/Odell.lean" "$work/Odell.lean"
(cd "$work"; sha256sum Odell.lean)
lake env lean -DwarningAsError=true --root="$work" \
    -o "$work/Odell.olean" "$work/Odell.lean" | tee "$work/audit"
test -s "$work/Odell.olean"
test "$(grep -c '^theorem ' "$work/Odell.lean")" -eq 28
test "$(grep -c '^#print axioms ' "$work/Odell.lean")" -eq 28
for name in Pairing.graphClosed Pairing.graphMem Pairing.graphEqual \
    Pairing.graphBound Pairing.graphNorm Pairing.graphContraction \
    Pairing.graphLifts Pairing.firstClosed Pairing.approximateLift \
    Pairing.residualSeries Pairing.liftTwo Pairing.exactLift \
    Pairing.onto Pairing.openBallImage Pairing.quotientIsometry \
    Pairing.subquotient Clipping.unitClip Clipping.oneStep \
    Clipping.stepSize Clipping.noiseSmall Clipping.marginBound \
    Clipping.uniformSmall Clipping.uniformVanishing Clipping.weightSum \
    Clipping.weightPos Clipping.recovers Clipping.average \
    Clipping.subquotient; do
    grep -Fxq "'$name' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/audit"
done
if grep -En 'sorry|admit|^axiom |^opaque |^unsafe |native_decide' "$work/Odell.lean" "$work/audit"; then
    exit 1
fi
