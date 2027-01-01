#!/usr/bin/env bash
# Run in the Lean 4.19.0 / Mathlib v4.19.0 environment of ../lean.
set -euo pipefail
export here="$(cd "$(dirname "$0")" && pwd)"
cd "$here/../lean"
bash -s <<'LEAN'
source ./replay.sh
for i in Statement More; do
  echo Checking "$i"
  lean --trust=0 -DwarningAsError=true "../submission/$i.lean" > "$build/${i,,}.txt"
  diff -u "../submission/${i,,}.txt" "$build/${i,,}.txt"
done
cd "$here"
for module in OddFamily Fibres BaseRing Twisted Census Vector4 Vector9 Vector27 EvenFamily Example10 Example58 Example122 Example250 Example60 Lines SmallCube FourthCenter FourthLow Exclusions Translate Residue26 Realize Spectrum SimpleCounts SylowCounts Sieve Six SimpleBound SimpleSection QuestionFour Controls SolvabilityAudit Statements; do
  echo "Checking $module"
  lean --trust=0 -DwarningAsError=true -o "$build/$module.olean" "$module.lean" >> "$build/answers.txt"
done
diff -u axioms.txt "$build/answers.txt"
echo 'All five answers and the fixed-prime theorem checked. Axiom report matches.'
LEAN
