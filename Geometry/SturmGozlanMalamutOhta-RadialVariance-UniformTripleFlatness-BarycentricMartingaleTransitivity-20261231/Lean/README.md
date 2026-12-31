# Uniform triple flatness and finite Euclidean stability (Lean)

This module formalizes the metric and finite-Hilbert conclusions of the uniform triple and quantitative finite Hilbert embedding results. The ambient object is an actual Mathlib metric space. The supplied midpoint map satisfies the explicitly defined CN midpoint property, and the supplied segment map satisfies the exact constant-speed metric-segment identities.

- `three_defect_sum`: three radial CN deficits are nonnegative and their sum is at most (12ε+9ε²)L² if the three median 1/3-centers are pairwise within εL. `three_defect_linear` gives 21εL² for 0≤ε≤1. Equal centers force exact CN.
- `radial_two_time`, `radial_monotonicity`, and `radial_variance_deviation`: abstract two-time radial variational bounds, with their explicit minimizing-object premises.
- `pair_gap_bound_local` and `pair_gap_exact`: the weighted-pair variance deficit is at most twice a uniform midpoint deficit. Exact midpoint equality gives exact weighted-pair equality without a global boundedness assumption.
- `balanced_variance` and `finite_variance_from_midpoints`: actual finite probability support splitting and recursive metric averaging, giving a variance approximation for all finite nonnegative unit-mass weights, with depth at most ceil(log₂ n).
- `corrected_CND`: signed quadratic energy and off-diagonal correction prove conditional negative type. `gram_realization` gives actual finite PSD Gram factorization by induction (zero-pivot and positive Schur-complement cases). `finite_Hilbert_realization` constructs an actual Mathlib Euclidean-space realization.
- `finite_uniform_triple_Hilbert`: for every n>0 and sequence x:Fin n→X in an ambient space of diameter ≤D, with all cyclic uniform centers at distance ≤εD, there exists u:Fin n→EuclideanSpace ℝ (Fin n) with distances between d(x_i,x_j) and d(x_i,x_j)+D√(2(12ε+9ε²)n ceil(log₂ n)).
- `finite_uniform_triple_Hilbert_linear` gives the simplified additive D√(42ε n ceil(log₂ n)) bound when ε≤1.
- `exact_finite_Hilbert_from_uniform_centers`: for arbitrary metric diameter, exact cyclic median-center agreement under the CN-midpoint and segment hypotheses yields an isometric Euclidean realization of every finite sample. This theorem is exact, including repeated points.

These are finite metric/Hilbert theorems, not a formalization of the full infinite-dimensional global Hilbert embedding, barycentric martingale transitivity, or measure-valued proximal argument. The infinite embedding and stochastic interpretations belong to the mathematical paper.

## Reproduction

Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a), Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Use a built checkout including Mathlib.Tactic. Set MATHLIB_ROOT and LEAN_BIN, then run `bash build.sh`. The script uses named module compilation in a fresh temporary directory and an independent import-only checker, compares all 69 axiom reports, and rejects warnings/errors or any nonstandard axiom. Author source pass: all 69 declarations, exactly propext, Classical.choice, Quot.sound. No admitted proposition or native_decide.
