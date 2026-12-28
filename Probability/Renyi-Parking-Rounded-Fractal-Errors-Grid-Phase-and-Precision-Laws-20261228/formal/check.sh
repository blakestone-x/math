#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d .lean-check.XXXXXXXX)
trap 'rm -rf -- "$work"' EXIT
export LEAN_PATH="$PWD/$work"
lean --version
for m in SharedPhase Triangle PhaseSums Coupling Dither PhaseOrbit DigitPhase Cycle Poincare Mixing Discrepancy Smoothing UniformCycle Laguerre Gram Thinning; do
    lean -DwarningAsError=true -o "$work/$m.olean" "$m.lean"
done
lean -DwarningAsError=true Check.lean
