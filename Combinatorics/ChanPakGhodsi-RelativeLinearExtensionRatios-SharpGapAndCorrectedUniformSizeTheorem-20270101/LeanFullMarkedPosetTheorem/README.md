# Lean: full sharp insertion law for arbitrary marked finite posets

This companion completes the arbitrary-poset averaging and equality classifications beyond the prior fixed-order fiber core. It depends on the immutable [88-theorem baseline](https://github.com/blakestone-x/math/tree/7e076df35ccfb2eb82a8737d7b8c6c1057f86eab/Combinatorics/ChanPakGhodsi-RelativeLinearExtensionRatios-SharpGapAndCorrectedUniformSizeTheorem-20270101/LeanInsertionFiberAndBoundaryInverse), source manifest SHA256 `94698c5045edf3a50522acc8a51a6d499b9b010138289cb9a78fd68bac461aa3`. Parent paper immutable commit `8c3aed9fe04a8eae80195dfbe6aa291f5d32a1bb`, blob `a46a280a104b60e934fd243e55a2ba6ccbba12e9`, SHA256 `9ad0d981d6dfe7abe35d8343807bb6d704927ecc0274c533c4d50f8a729b632a`.

## Complete theorem scope

For actual arbitrary [PartialOrder P] [Fintype P] and a marked x:P, `Others x` is the subtype of vertices distinct from x; `Near x` and `Far x` are the comparable/incomparable subtypes of Others. The proof transports the poset through the literal partition equivalence and re-inserts the mark through the option equivalence. Full and deleted counts are actual finite sets of bijections from the original carrier to its cardinality-sized Fin type, satisfying every strict order relation.

* `ChanPakOriginal.originalJ_actual_gap_count` proves the exact insertion count 1+J for every original deleted extension, as an actual finite admissible-rank subtype. `original_count_decomposition` sums this identity.
* `ChanPakOriginal.original_stochastic_tail` proves Theorem 1 equation (1) by cross multiplication, with binomial coefficients in complementary-index form, for every threshold j≤k. The uniform composition baseline count and exact mean were formalized in the core. The arbitrary-order averaging is not assumed: `internalOrdersEquiv` gives the literal restriction/renormalization/recovery bijection; `global_moment_sum` expands any finite moment as a sum over actual internal orders and normalized fibers.
* `exact_marked_ratio_bounds` and `actual_ratio_bounds` prove equation (2), both integer cross multiplication and rational inequalities.
* `original_lower_ratio_equality` proves lower equality iff every Near/Far pair is incomparable; `original_tail_eq_no_cross` proves equality of all the stochastic tails in that case. The strictness is obtained from actual prohibited extremal compositions and strict finite reweighting, then summed over the actual internal-order fibres.
* `original_upper_ratio_equality` proves upper equality iff every predecessor of x is below every incomparable element and every successor above every incomparable element. The reverse direction uses an actual finite rank extension with a specified incomparable pair reversed, proved here by extending the partial order.
* `global_stochastic_tail_all`, `global_insertion_bounds_all` and `global_lower_equality_all` include empty comparable or incomparable blocks.
* `sharp_size_obstruction` proves d≤c n and d≤(d−c)n whenever the relative extension ratio is d/c>1. Thus the two singular lower size terms of Theorem 2 follow. Continued-fraction analytic inputs, construction of all rational ratios, and the uniform upper asymptotic are not claimed formalized.

The previously published core already formalizes Lemma 3's exact boundary-marked insertion count, poset and width preservation.

## Replay

Use the pinned Lean 4.30.0-rc1 binary and built Mathlib checkout a090f46da78e9af11fee348cd7ee47bf8dd219d2. Baseline root defaults to the adjacent public LeanInsertionFiberAndBoundaryInverse directory; provide CORE_ROOT to override this path. `bash build.sh` first checks exact baseline source hashes, creates fresh baseline oleans, checks all 88 matching baseline reports, and then builds the 72 new theorem declarations and fresh-import replay. No binary cache is needed or included.
