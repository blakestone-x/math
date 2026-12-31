# Lean formalization: negative answer to Megrelishvili Question 15.66 (embedding sufficiency)

This is the actual bounded, countable, uniformly discrete complete metric counterexample of the parent manuscript, not an abstract finite test or a proxy. The source freeze is included unchanged (`source-freeze.md`, SHA256 ee7aa68c30be18c6bcc1eaf154ea0ee8226cece9a80fa5421c54234e18060411), from the published parent commit 4d2a73dcae23b6dfe69ab9d3f8be9d38b3aebdd9. The target is Megrelishvili, arXiv:2612.48855v1, Question 15.66, p. 328.

The point space is literally `Option (FreeGroup Bool)`, with `none` the fixed basepoint and the rank-two free discrete group acting by left multiplication on `some g`. The real metric is the reduced-word endpoint-type distance of the manuscript, with distances 2 to `none`. The horomap is literally `horo x y = dist x y - dist x none`. Its target is the function type `M → ℝ` with Mathlib's pointwise (product) topology. The closed convex hull is `C := closure (convexHull ℝ (Set.range horo))`. The induced action is precomposition by the inverse group action, and `Fixed v := ∀ g, g • v = v`.

**Source-facing theorem:** `MegreCounterexample.q1566_counterexample` constructs and proves all required properties: countable, complete, uniformly discrete, bounded and nontrivial space; continuous isometric action with fixed basepoint; actual topological embedding of the horomap; equivariance and continuity of the induced function-space action; invariance of the actual closed convex hull; exact fixed locus `{horo none}`; and no fixed point in `C \ range horo`. No abstract hypothesis about a finite signed test or about closure is assumed.

Proof modules:

- `MetricCore.lean`: real endpoint metric, inversion symmetry, triangle inequality from nonzero distances in [1,2], and left-multiplication isometry.
- `WordReduction.lean`: exact Mathlib free-group normal-form/cancellation identities, including zero, one and two cancellation cases.
- `SignedSeparation.lean`: explicitly enumerated 6+6 reduced length-two words; exact finite case proof of `signedDist_positive : ∀ g, 1 ≤ signedDist g`. No native computation axioms.
- `HoroEmbedding.lean`: discrete uniformity and completeness, countability, boundedness, continuous action, coordinate separation and actual `Topology.IsEmbedding`.
- `FixedLocus.lean`: continuous signed functional `L`, positive uniform gap, closed convex set containing the actual horomap range and hence `C`, and exact fixed locus. The pointwise closed convex argument uses coordinate inequalities preserved under convex hull and closure, avoiding an unformalized appeal to nets.
- `Counterexample.lean`: horomap equivariance, actual continuous induced action, closed convex hull invariance and the bundled theorem.

Scope: this settles the negative embedding-sufficiency question on p. 328. It does not formalize the amenable-group positive comparison (Day fixed-point theorem), HNS positive result, or the separate extreme-point questions in Q15.66.

## Reproduce

Pinned Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2` and Lean 4.30.0-rc1. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. The script checks source hashes, independently builds the pinned Mathlib `FreeGroup.Reduce` module into a fresh private dependency overlay (all prebuilt prerequisite imports supplied by the pinned Mathlib checkout), builds six proof modules into a fresh directory, runs a separate fresh import checker, compares all 41 source/41 import axiom reports byte-for-byte, and rejects warnings/errors or any nonstandard axioms. Only `propext`, `Classical.choice`, `Quot.sound` are permitted.
