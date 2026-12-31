# Uniform-support occupancy mixtures: actual four-atom counterexample for every n≥8

Source: [Immutable occupancy manuscript](https://github.com/blakestone-x/math/blob/082c45b98dd5f3082c7fa808afb5e966cb269808/Probability/ZhuYakubovich-ExchangeableOccupancy-AllSampleSizesBeyondSeven-NegativeUniformMixtureConjecture-20261231/paper.md), exact 12,299 bytes, Git blob `a473346f24925499757ef885b493b59d51726fa1`, SHA-256 `f5f73c102780198a4c5c7746c4580a2ed4f6f2c2c9b58f574520c477aee7617b`.

## Actual formal result

`Zhu.actual_four_atom_counterexample` proves for every integer n≥8 that there exists a strictly positive, normalized rational weight function on `Option (Fin 3)` (four labels) whose literal n-draw independent-sample occupancy probabilities are all nonnegative, sum to one, and whose real n-component probability vector does **not** belong to the real convex hull of all uniform-support occupancy laws on any positive finite support size, together with the point mass at n for a nonatomic law. `finite_not_hull` proves this for every rational epsilon with 0<epsilon≤epsilon_n and the exact specified four-atom family; `epsilon` is the explicit rational choice in equation (9).

The formal occupancy law is the finite sum of products of the one-draw weights, over all actual functions from `Fin n` into the label set, with the occupancy defined by the cardinality of the image. The finite convex hull is explicitly Mathlib's real `convexHull`, with no assumption that its mixture weights are rational. `FiniteHull` pads/projections between ℕ-indexed probability laws and the actual finite-dimensional `Fin n` probability simplex, proving the support identities required for equivalence. This is a full finite statement of the all-n negative theorem, not a computational test of a proposed inequality.

## Proof mechanism

* `count_formula` proves the literal occupancy count S(n,r)*(m)_r by decomposing every word into its head and tail, for arbitrary finite support. S is defined by the actual second-kind Stirling recurrence, not a supplied table. `S_two`, `S_three`, `S_four` establish the closed formulas. `B_negative` proves the signed expression for every n≥8, with exact rational computation for n=8–11 and a slightly simpler induction for n≥12 using the ≥9 growth of the S3 product against the factor-8 upper bound for the denominator product. No native decision oracle is used.
* `uniformStat` verifies the separating statistic on every uniform generator with support size 1–4. `hull_face_stat` proves nonnegativity on the corresponding face of the actual real convex hull; generators with larger support have positive mass at occupancy 5, and the nonatomic generator has mass at n.
* `conditional_no_rare`, `conditional_one_rare`, and `shifted_sum` give the actual conditional separator values for zero or one rare draw. `push_expectation`, `push_atomWeight`, and `actual_stat_conditional` prove the exact iid-law identity from independent rare flags and three-label background draws, mapping to the literal four-atom distribution.
* `rare_one_mass` and `rare_two_mass_sharp` give the exact one-rare mass and the sharp pair union bound. The latter counts both orders of each distinct pair and divides by two. `statistic_bound`, `bernoulli_lower`, and `actual_negative` prove the rigorous negative bound over the entire stated rational perturbation interval, using the exact epsilon from the paper, without a derivative or numerical argument.

The earlier n=6 and n=7 results are credited to their original sources, not re-proved by this package. Neither the conjectural positive n=4,5 cases nor the manuscript's additional assertion about arbitrary infinite probability mixtures/closure are claimed as separate formal theorems here. The finite real convex-hull statement is formalized as above.

## Reproduction

Lean 4.30.0-rc1; Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, with imported modules built. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh`. It checks source hashes, builds every module into a fresh temporary directory, independently imports the compiled modules, compares all axiom reports byte-for-byte, and accepts only standard Lean axioms. No compiled binaries or copied parent manuscript are included.
