# First-column selection restores the single-frequency Lévy rank test

**Theorem.** One law-independent Borel selection from the first sample column gives exact null level for every independent law and consistency for every dependent bivariate Lévy law if the first marginal has finite second moment **or** is nonatomic. There is no moment restriction on the second marginal. The nonatomic branch needs no moments at all. Fixed finite B, nominal level 1/(B+1) ≤ α < 1.

- Finite first variance: extract two slowly growing midpoint-grid parameters using independent fair bits obtained by comparing first-column pairs, discarding ties. Shrink only the first frequency. Uniform one-sided second-order Lévy expansion, positive real quadratic coefficient for generic second frequency, complex affine anti-concentration, full-sample grid error and exact conditional permutation variance prove consistency.
- Nonatomic first marginal: for almost every second frequency the conditional characteristic discrepancy is nontrivial, by the positive real sign-pair Lévy integral. Apply the bounded injective arctangent transform, so the first characteristic parameter is analytic. Independently extracted grids avoid its zero set asymptotically. Kronecker density then permits one genuine original first frequency to match the bounded-transform phases on the observed first sample, uniformly to error 1/m. This transfers the actual rank score and all permutations.
- Combined rule uses interpolation on Q-linearly independent samples, finite-variance branch otherwise. Nonatomic samples are independent over Q almost surely; any atom gives repeated values with probability tending to one.

The source's first-column question asks for no moment conditions; this is only a partial resolution because atomic infinite-variance first marginals are not covered. No computational or finite-precision guarantee for the Borel interpolation is claimed.

Immutable deterministic-negative companion: https://github.com/blakestone-x/math/tree/2de7a1b2aec86661447bc7fabbddac05f23d86fb/Probability/Kelvin-Boguslavskaya-Vector-Block-Levy-Independence-Exact-Fourier-Budgets-Convex-Quotient-20270101/All-Deterministic-Moving-Single-Frequencies-Fourth-Moment-Inconsistency

Source supplement: https://github.com/colena/testing-path-independence/blob/d65894432366a292329d1e0a1dde9ffe0d987e61/supplement/testing_path_independence_supplement.tex
