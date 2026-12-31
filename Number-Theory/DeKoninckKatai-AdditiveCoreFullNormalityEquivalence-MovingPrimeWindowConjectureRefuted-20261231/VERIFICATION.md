# Verification

The full proofs, including the natural/logarithmic distinctions and exact hypotheses, are in the manuscript. Independent reconstruction checked:

- Shift translation error and Cauchy–Schwarz modulation, including the logarithmic boundary.
- Prime-square tail bound, finite valuation congruences and affine rescaling.
- Same-order universal affine cancellation on residue cells, with harmonic weights.
- Independent p-adic correction law and conditional uniformity.
- Constant-window piece decomposition, prime number theorem primorial bound, exact CRT factors, logarithmic partial summation, and both directions of harmonic-mass criterion.
- The explicit counterexample, all endpoint/ratio monotonicity requirements, and density-one zero digits.

Reproduce the finite, exact checks with `python3 verify.py`. These verify complete-period CRT digit laws and capped correction models; the asymptotic conclusions are proved analytically, not inferred from numerics.

The earlier normality-under-progressions theorem of Wall and the Bernoulli/ergodicity approach of Frantzikinakis are background, as are the correlation results of Tao and Teräväinen. The paper does not assert a new general ergodic theorem or a new Chowla correlation bound.

Original source §3, both conjecture statements checked against the published paper and author PDF. Focused primary/current literature and live World Research State index (14,045 entries) screening found no exact matching combined theorem. No first-claim about classical CRT, periodic approximation, or arithmetic-subsequence normality.

Related repository predecessors:
- [Prime-square positive word occurrence (Dec. 29)](https://github.com/blakestone-x/math/tree/ee63ce8d160ba1a2c896a9827bde3ce6de3b6353/Number-Theory/Caolin-PrimePowerAdditiveFunctions-AllFiniteAbelianPatterns-PositiveNaturalLowerDensity-20261229), which does not claim equidistribution.
- [Exact affine covariance correction (Dec. 30)](https://github.com/blakestone-x/math/tree/ee63ce8d160ba1a2c896a9827bde3ce6de3b6353/Number-Theory/PrimeFactorCovariances-ExactAffineOmegaMinusOmegaDistinctCorrection-ShiftInterval-20261230), which treats empirical covariances rather than full normality.
- [Conditional mixed prime-factor residue frequencies (Dec. 30)](https://github.com/blakestone-x/math/tree/ee63ce8d160ba1a2c896a9827bde3ce6de3b6353/Number-Theory/ConditionalCorollaries/Pouly-WangYi-MixedPrimeFactorResidues-SquareDefectLaw-20261230): the specific joint Ω/ω correction law was already derived conditionally on an upstream corrected Elliott theorem. The current paper does not rely on that proposed theorem and credits the overlapping special case; its distinct claims are arbitrary finite-abelian additive-core equivalence, same-order affine transfer and the moving-window refutation and criterion.
