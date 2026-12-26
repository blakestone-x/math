#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d .lean-check.XXXXXXXX)
cleanup() {
    for file in "$work"/*.olean; do
        if [ -f "$file" ]; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap cleanup EXIT
export LEAN_PATH="$PWD/$work"
lean --version
for name in DifferenceWords Histograms CenteredWalk Separation Passage Occupation GoodSteps WeightedDigits RowMasks Witness WitnessMass ReadableRows; do
    lean -DwarningAsError=true -o "$work/$name.olean" "$name.lean"
done
lean -DwarningAsError=true Check.lean
