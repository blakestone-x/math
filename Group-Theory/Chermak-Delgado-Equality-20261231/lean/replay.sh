#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build${LEAN_PATH:+:$LEAN_PATH}"
lean --version
for module in Deficit CyclicCase QuaternionCase SylowSplit PrimeCase Classification Lattice TwoPrimes QuestionOne Gap Chain ThinStep Restriction Outside CubeFree P2Q Refined Factors QRecognition SmallFactors SetProduct PrimeCube FourthFree CyclicIndex PrimeFourth ZBound ZGap ZSharp ZClass FifthFree SquareMax PowerRange FourthLevel LongFactors Weights NilWeights HallPart Lifts Soluble HallBound StrictCount Orbit Roots Average Universal CenterTransfer Envelope SmallCenter TransferStep BinaryDescent BinaryEnd PrimeComplete MixedWitness ExtensionCount Slice ExtraLifts Assembly Unrestricted; do
    echo "Checking $module"
    lean --trust=0 -DwarningAsError=true -o "$build/$module.olean" "$module.lean"
done
lean --trust=0 -DwarningAsError=true Audit.lean > "$build/axioms.txt"
diff -u axioms.txt "$build/axioms.txt"
echo 'Axiom report matches.'
lean --trust=0 -DwarningAsError=true Literal.lean > "$build/literal.txt"
diff -u literal.txt "$build/literal.txt"
echo "Literal statements checked. Dependencies match."
