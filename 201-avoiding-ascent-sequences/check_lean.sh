#!/usr/bin/env bash
# Clean, dependency-ordered replay of the actual A202062 counting recurrence.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
lean_bin="${LEAN_BIN:-lean}"
"$lean_bin" --version
cache="$(mktemp -d "${TMPDIR:-/tmp}/a202062-lean.XXXXXX")"
trap 'rmdir -- "$cache" 2>/dev/null || true' EXIT
export LEAN_PATH="$cache${LEAN_PATH:+:$LEAN_PATH}"

modules=(
  CoefficientBridge ScalarDifferential CubicTransform OrdinarySeries
  CubicRecurrence AlgebraicBranch RegularTransform
  CountingTree CountingKernel KernelBoundary GenericSeries FormalSubstitution
  KernelRoots KernelRootBoundary InvariantPeeling CountingPoleAtZero
  CountingBoundaryAtOne MovingPoleDivision BoundaryJetIntegration PoleReduction
  CrossInvariant PolynomialFamily NormalizedInvariant
  LengthSquare NearCritical PolynomialJets FamilyHensel PolynomialDerivation
  CriticalRoots BivariateCert CriticalCubic BivariateJets CriticalImages
  ExceptionalImage ExceptionalScalar CountingTransform CountingRecurrence
)
for module in "${modules[@]}"; do
  printf '\n== %s ==\n' "$module"
  "$lean_bin" -j1 -o "$cache/$module.olean" "$module.lean"
done
printf '\nVerified actual_counting_recurrence and actual_counting_initials.\n'
printf 'Compiled cache: %s\n' "$cache"
