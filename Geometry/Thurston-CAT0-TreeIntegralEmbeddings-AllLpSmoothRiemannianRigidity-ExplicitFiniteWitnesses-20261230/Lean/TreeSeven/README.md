# Explicit hyperboloid tree-integral obstruction in Lean

The four modules establish the concrete p=2 seven-point obstruction from the [parent paper](../../README.md) on an actual metric space.

- TreeSeven.lean (12 declarations): exact finite weighted tree-pseudometric obstruction from seven moments and certified rational length ranges.
- TreeHyperbolic.lean (12): rational exponential, cosh and sinh enclosures, removing numerical assumptions.
- TreeIntegral.lean (6): arbitrary measure and actual Bochner squared-distance integrals, without a finiteness or sigma-finiteness assumption.
- TreeModel.lean (46): actual future unit Lorentz hyperboloid with a Mathlib MetricSpace; nonnegativity, separation and triangle inequality; seven injective explicit points; all geometric distance identities.

Endpoint theorem `TreeSeven.explicit_hyperboloid_seven_no_tree_integral`: the squared distances of the seven actual hyperboloid points are not the integrals of squares of almost-everywhere tree pseudometrics satisfying the four-point inequality, assuming the squares are integrable. No numerical or cosine-law distance hypotheses remain. The theorem applies to real-tree coordinates via their standard four-point property. It is the concrete p=2 result, not the general all-p or smooth Riemannian rigidity classification in the parent paper.

Reproduce with `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`.
