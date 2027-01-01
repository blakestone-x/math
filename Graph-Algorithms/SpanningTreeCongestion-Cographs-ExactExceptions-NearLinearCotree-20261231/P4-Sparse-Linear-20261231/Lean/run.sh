#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp ./*.lean lean-toolchain "$work/"
cd "$work"
export LEAN_PATH="$work"
lean --version
lean --version | grep -q 'version 4\.19\.0,'
for module in Structure Cuts Centroid Cotree Trees Witness Lower Hubs Classify Main Classification Rooted Examples; do
    echo "Checking $module"
    lean -DwarningAsError=true -o "$module.olean" "$module.lean" | tee "$module.log"
    if grep -E 'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler' "$module.log"; then exit 1; fi
done
grep -Fx "'Congestion.classification' depends on axioms: [propext, Classical.choice, Quot.sound]" Classification.log
grep -Fx "'Congestion.concrete_classification' depends on axioms: [propext, Classical.choice, Quot.sound]" Rooted.log
grep -Fx "'Congestion.Examples.counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]" Examples.log
echo 'PASS'
