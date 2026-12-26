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
    for file in "$work/Block.lean" "$work/Block.olean" "$work/audit"; do
        if test -f "$file"; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap clean_path_check EXIT
cp "$source_dir/Block.lean" "$work/Block.lean"
(cd "$work"; sha256sum Block.lean)
lake env lean -DwarningAsError=true --root="$work" \
    -o "$work/Block.olean" "$work/Block.lean" | tee "$work/audit"
test -s "$work/Block.olean"
test "$(grep -c '^theorem ' "$work/Block.lean")" -eq 9
test "$(grep -c '^#print axioms ' "$work/Block.lean")" -eq 9
for name in inverseFactor inverseProduct dimensionBound rankDrop mixedVanishing \
            arithmeticGap circleOfGap chartCount blockRigidity; do
    grep -Fxq "'LocalRigidity.$name' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/audit"
done
if grep -En 'sorry|admit|^axiom |^opaque |^unsafe ' "$work/Block.lean" "$work/audit"; then
    exit 1
fi
