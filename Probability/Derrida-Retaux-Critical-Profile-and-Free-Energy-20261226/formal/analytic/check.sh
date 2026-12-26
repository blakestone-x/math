#!/usr/bin/env bash
set -euo pipefail
source_file="$(cd "$(dirname "$0")"; pwd)/SurvivalLimits.lean"
cd "$1"
test "$(git rev-parse HEAD)" = 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf
git rev-parse HEAD
lake env lean --version
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cp "$source_file" "$work/SurvivalLimits.lean"
(cd "$work"; sha256sum SurvivalLimits.lean)
lake env lean -DwarningAsError=true --root="$work" -o "$work/SurvivalLimits.olean" "$work/SurvivalLimits.lean" | tee "$work/audit"
test "$(grep -c '^#print axioms ' "$source_file")" -eq 2
test "$(grep -cF 'depends on axioms: [propext, Classical.choice, Quot.sound]' "$work/audit")" -eq 2
if grep -E 'sorryAx|admit|sorry|^axiom ' "$source_file" "$work/audit"; then
    exit 1
fi
