#!/usr/bin/env bash
set -euo pipefail
source_file="$(cd "$(dirname "$0")"; pwd)/Contrast.lean"
cd "$1"
test "$(git rev-parse HEAD)" = 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf
git rev-parse HEAD
lake env lean --version
work="$(mktemp -d)"
clean_path_check() {
    local file
    for file in "$work/Contrast.lean" "$work/Contrast.olean" "$work/audit"; do
        if test -f "$file"; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap clean_path_check EXIT
cp "$source_file" "$work/Contrast.lean"
(cd "$work"; sha256sum Contrast.lean)
lake env lean -DwarningAsError=true --root="$work" -o "$work/Contrast.olean" "$work/Contrast.lean" | tee "$work/audit"
test "$(grep -c '^#print axioms ' "$source_file")" -eq 2
test "$(grep -cF 'depends on axioms: [propext, Classical.choice, Quot.sound]' "$work/audit")" -eq 2
if grep -E 'sorryAx|admit|sorry|^axiom ' "$source_file" "$work/audit"; then
    exit 1
fi
