#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version
sha256sum Extrema.lean
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
lean -DwarningAsError=true -o "$work/Extrema.olean" Extrema.lean | tee "$work/audit"
test "$(grep -c 'depends on axioms:' "$work/audit")" -eq 4
test "$(grep -Fc 'depends on axioms: [propext, Classical.choice, Quot.sound]' "$work/audit")" -eq 4
echo 'All four axiom checks passed.'
