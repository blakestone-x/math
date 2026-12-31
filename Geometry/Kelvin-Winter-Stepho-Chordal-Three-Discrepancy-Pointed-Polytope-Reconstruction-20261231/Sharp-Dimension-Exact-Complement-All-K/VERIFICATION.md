# Verification

## Outcome and scope

Two separate nonauthor reviewers independently reconstructed the entire odd-cycle virtual-polygon proof, both orientations, all singleton/pair exposures and the generic unpointed nonisometry, and both independently reconstructed the two-odd-cycle common-circle extension. Both reviews passed all scopes without outstanding defects. These are analytic reviews, not a numerical or proof-assistant certificate. No newly counted numerical experiments underpin this theorem.

Critical checks:

- Positivity of the circulant symmetric form for every odd block length and every (β≥ℓ^2), exact affine crossings and Gram discrepancy.
- Invertibility and positivity of the virtual polygon, precise one/two linear constraints under small perturbation, all mixed edge cases (including formerly missing adjacent cases), rational row-coefficient bounds, and paired-anchor exposure via balanced midpoint recursion.
- Exact weighted virtual-to-actual midpoint identity, virtual radius strictly larger than the unit midpoint circle, adjacent virtual support normals converging to the radial midpoint direction. All off-block inequalities are strict and hold simultaneously for both reflected orientations with sufficiently large parameters.
- Independent unused-block first slopes, cross-block singleton witnesses at the common intercept, strict interior origin, preservation of every intended actual graph edge and exclusion of exactly the own spokes.
- Generic tail metric and first-block scale-square arguments for unpointed nonisometry, including permutations mixing different blocks.
- Exact-complement dimension lower bound from the independently reviewed preceding theorem; both dimensions are at least (k+2) when (k≥4). No claim for arbitrary additional nonedges or optimal dimension when (k=3).

The (k=4) exact example is not a new computation: it is imported from the published rational six-dimensional compression, whose original and independent exact checkers and verification records remain in its pinned folder. The (k=5) exact example is also already known, and the present analytic odd proof recovers it.

## Immutable prerequisites

- [All-k cyclic exact-complement construction in dimension (2k-1)](https://github.com/blakestone-x/math/tree/22eae37eabfa1e08117c836aeda9b76c86b41b29/Geometry/Kelvin-Winter-Stepho-Chordal-Three-Discrepancy-Pointed-Polytope-Reconstruction-20261231/All-K-Disjoint-Star-Cyclic-Counterexamples).
- [Four-star dimension-six exact rational compression](https://github.com/blakestone-x/math/tree/c9d649f0e0dce41de48e4ce9e1e62295328f4bff/Geometry/Kelvin-Winter-Stepho-Chordal-Three-Discrepancy-Pointed-Polytope-Reconstruction-20261231/Four-Disjoint-Stars-Dimension-Six-Exact-Compression).
- [Earlier all-k linear-dimension efficient construction](https://github.com/blakestone-x/math/tree/aa1639e1073b15ebf7ac197904df18be4f70616c/Geometry/Kelvin-Winter-Stepho-Chordal-Three-Discrepancy-Pointed-Polytope-Reconstruction-20261231/All-K-Linear-Dimension-Efficient-Disjoint-Star-Collisions).
- [Exact dimension–nonedge tradeoff](https://github.com/blakestone-x/math/tree/7b257c6c01c2b9a393d9f9f119e70727d2c2698c/Geometry/Kelvin-Winter-Stepho-Chordal-Three-Discrepancy-Pointed-Polytope-Reconstruction-20261231/Sharp-Star-Discrepancy-Dimension-Nonedge-Tradeoff).

## Prior-art check

The direct primary sources were inspected: [Winter, arXiv:2302.14194](https://arxiv.org/abs/2302.14194), Conjecture 1.1, and [Stepho, Hexagon:2612.12886v1](https://hexagonmath.org/pdf/2612.12886v1), Theorem 1, Fig. 1 and the pyramid extension (31 December 2026). Stepho's original example has nine vertices in dimension five and is expressly credited. His current primary paper reports Lean checking for its explicit instance, not the arbitrary-cycle theorem here. Focused rolling-90-day and older searches for Winter/Stepho reconstruction, disjoint-star complements, odd-cycle regular polygons, common midpoint circles and sharp dimension did not locate the same all-(k) construction outside the stated predecessor work. This is a bounded search, not an absolute priority claim. No external peer review or formalized proof is asserted.

Coordinator independently reconstructed the common-circle virtual midpoint and finite strict support argument, including off-block slope choice and independent scale support. The final 7-page PDF was compiled and rendered after formatting-only edits. The prior result on four-star compression and exact lower bound are immutable prerequisites; no new computational checker is necessary for the odd/even analytic extension.
