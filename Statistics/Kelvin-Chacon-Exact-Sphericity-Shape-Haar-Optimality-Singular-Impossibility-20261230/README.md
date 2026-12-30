# Exact shape-Haar optimality for sphericity and an obstruction below full sample rank

Research addressing the sphericity question posed in [Chacón, arXiv:2612.47163v1, Section 7](https://arxiv.org/html/2612.47163v1). Independently checked by two mathematical reviewers, not externally refereed.

## Main results

- **Nonsingular covariance shape:** the classical Mauchly test uniquely minimizes the type-II error integrated against the determinant-one shape-Haar measure among randomized scale-invariant covariance tests. Its inversion is a constant finite-volume, pointwise minimum-volume equivariant shape region. This gives a direct geometric interpretation of the classical test and its strict power.
- **Singular covariance data:** the adapted nonzero-eigenvalue test has exact finite-sample size and power strictly exceeding its size at every nonspherical positive definite covariance. The proof uses an independent Gaussian polar frame and a conditional nonsingular dual Wishart spectrum. There is no dimension-ratio asymptotic assumption. Its Haar optimality is for the dual model only.
- **True-dimensional Haar impossibility:** below full sample rank, every residual-data test with positive null acceptance has infinite type-II error integrated over the actual population shape at every fixed covariance scale, whether or not the test is scale invariant. Any exactly congruence-equivariant confidence region with positive coverage for every shape has infinite true-shape Haar volume at every full-rank residual frame. This explains why the dual criterion cannot be interpreted as a finite optimality criterion over actual population shape.

The manuscript credits Mauchly's test and classical null law, Carter–Srivastava's nonsingular monotonicity/unbiasedness, Hooper's invariant confidence-set theory, and Srivastava's adapted singular statistic. Strict finite-sample singular power priority remains provisional because the complete earlier paper was not independently readable. The impossibility theorem concerns unregularized Haar loss and exact equivariance; it does not rule out useful confidence sets with other metrics or proper priors, or claim anything about arbitrary mean-dependent or multiple-sample procedures.

## Files

- `manuscript.tex`: standalone paper.
- `manuscript.pdf`: compiled manuscript.
- `VERIFICATION.md`: independent checks, prior references and scope.
