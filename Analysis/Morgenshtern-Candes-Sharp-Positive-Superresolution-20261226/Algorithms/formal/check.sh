#!/usr/bin/env bash
set -euo pipefail
source_file="$(cd "$(dirname "$0")"; pwd)/Factor.lean"
cd "$1"
test "$(git rev-parse HEAD)" = 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf
git rev-parse HEAD
lake env lean --version
work="$(mktemp -d)"
clean_path_check() {
    local file
    for file in "$work/Factor.lean" "$work/Factor.olean" "$work/audit"; do
        if test -f "$file"; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap clean_path_check EXIT
cp "$source_file" "$work/Factor.lean"
(cd "$work"; sha256sum Factor.lean)
lake env lean -DwarningAsError=true --root="$work" -o "$work/Factor.olean" "$work/Factor.lean" | tee "$work/audit"
test "$(grep -c '^#print axioms ' "$source_file")" -eq 5
test "$(grep -cF 'depends on axioms: [propext, Classical.choice, Quot.sound]' "$work/audit")" -eq 5
if grep -E 'sorryAx|admit|sorry|^axiom ' "$source_file" "$work/audit"; then
    exit 1
fi
