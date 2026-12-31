# PPPT critical interval barrier and measure domination (Lean)

The formalization follows the critical-case size-bias argument for the Peled–Peres–Pitman–Tanaka random harmonic series conjecture. It proves a mathematical finite-measure theorem and the generalized critical barrier transfer. Probabilistic independence/Tonelli and regular-variation estimates are explicit inputs, not claimed to be formalized.

## Checked results

- `compact_barrier_max`: a compact upper-semicontinuous maximum argument works for arbitrary positive shifts, including arbitrarily small shifts. There is no regularity or discreteness requirement beyond the stated USC and recurrence conditions.
- `strict_contraction_scalar` and `window_mass_contraction`: the actual infinite sums and strict scalar exponential estimate implementing the active-weight/window-weight contraction.
- `barrier_window_ratio`, `positive_shift_medium`, `exponential_weight_tail`, `full_barrier_strict`: the explicit clipped exponential barrier for arbitrary positive exponent η, including the small window loss, uniform medium loss (using compactness and finite-prefix/tail splitting rather than an explicit derivative constant), and large-x summable weight bound. Thus the strict barrier coefficient is proved, not assumed in the final critical theorem.
- `harmonicB_hasSum`, `harmonic_active_exact`, `harmonic_window_bound`, `harmonic_small_active`: for the literal weights w_n=1/(n+2), b_n=1/((n+1)(n+2)), n≥0, the total b mass is 1, and for 0<z≤1/2 the active mass is exactly 1/(ceil(1/z)−1). The window [x/4,x/2] has mass at least x/5 for 0<x≤1/200. The exact active bound needed for K=200 is verified.
- `harmonic_zero_prefix` and `harmonic_endpoint_upper`: the finite product of (1−w_i) is 1/(N+1). Under the source zero-prefix upper-probability inequality, endpoint mass is ≤2z on 0<z≤1/2.
- `interval_mass_usc`: actual Mathlib finite measure μ on ℝ has USC closed-interval mass x↦μ([x,x+h]), proved by continuity from above.
- `small_interval_cdf_lipschitz` and `interval_bound_measure_dominance`: local O(h) bounds imply global CDF Lipschitz bounds and actual domination μ≤M·Lebesgue volume, by using the complementary monotone Stieltjes function Mx−F(x). No density or abstract measure-domination theorem is assumed.
- `literal_harmonic_domination`: for every finite measure μ on ℝ with μ((−∞,0))=0 and the literal zero-prefix and size-bias inequalities, there exists M≥0 such that μ≤ENNReal.ofReal M • volume.
- `critical_measure_domination`: analogous actual domination for arbitrary positive weights and summable nonnegative coefficients under explicitly stated normalized small active-mass bound, positive window-mass bound, linear endpoint bound and size-bias inequality. The paper derives these hypotheses for the perturbation class. The final Lean theorem does not assume the conclusion, any density, or existence of a strict barrier.

The series-specific probability identities, perturbation asymptotics, Dickman endpoint constant, supercritical reduction, and absence of a continuous density representative remain mathematical prose. The domination conclusion is the measure-theoretic bounded-density condition (via the classical Radon–Nikodym theorem); the actual derivative construction is not formalized here.

## Replay

Lean 4.30.0-rc1, commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Build imports Mathlib.Tactic, Mathlib.MeasureTheory.Measure.Typeclasses.Finite, and Mathlib.MeasureTheory.Measure.Lebesgue.Basic. With a built checkout, set MATHLIB_ROOT and LEAN_BIN and run `bash build.sh`. The builder compiles a named module and independently imports it, checks identical reports and exact source hashes, and rejects warnings/errors/nonstandard axioms. Author source pass: 45 declarations, each exactly propext, Classical.choice, Quot.sound. No sorry or native_decide.
