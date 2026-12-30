# Verification

## Analytic review

Three independent internal mathematical reconstructions passed the principal model, expansion, covariance formulas, joint limiting laws, and covariance rank. Two independently reconstructed the homogeneous threshold phase, including the non-Gaussian exceptional-area case and exact antipodal limit.

The analytic checks covered:

- The exact normalized spherical-coordinate density and gamma-ratio expansion; integrable second-order correction with $O(d^{-2})$ density error.
- Finite-dimensional quantile error, invariance of the density approximation under the Gram square-root transformation, and uniform Gaussian derivative bounds.
- Correct symmetric off-diagonal derivative normalization (no extra factor of two); Hermite tail integrals and repeated-edge Hessian coefficients.
- Retaining the deterministic finite-dimensional correction before exact centering; the $O(d^{-3/2})$ global $L^2$ remainder, including the exceptional Gram event.
- Exact Gram cross moments, joint Gram CLT and higher-moment uniform integrability; covariance of the projected Gaussian quadratic form and its joint limit with the first Gaussian law.
- The rational partial-fraction rank argument, with both repeated and distinct area classes.
- The homogeneous threshold phase: unique simple exceptional-area zero, nonvanishing adjacent-edge coefficient except at hemispherical majority, the exact quadratic variance and non-Gaussianity, plus exact deterministic coverage at the antipodal threshold.

These are internal analytic checks, not external referee acceptance or formal proof-assistant verification.

## Reproducible exact diagnostic

Run `python3 checker.py` (standard library only). It uses exact rational polynomial multiplication, Gaussian elimination and finite differences of binomial probabilities; no floating-point comparison or simulation.

Expected output:

```
exact rank cases 490
threshold degeneracies 741 antipodal 19
PASS
```

The rank fixtures are all area multisets of size $T=2,\ldots,8$ from $\{1/5,1/3,1/2,3/4\}$. The threshold diagnostic uses all internal thresholds at their exceptional rational areas for $T=3,\ldots,40$, verifying zero second finite difference, nonzero third finite difference, and the count of antipodal cases. These finite tests supplement the proofs; they do not establish convergence of the random occupancy variables.

## Scope and sources

The source paper [arXiv:2612.46365v1](https://arxiv.org/abs/2612.46365) supplies the finite-dimensional occupancy representation and covariance framework. Its Section 8 discusses dimension-dependent variance and distributional approximation. Classical spherical coordinates (Stam, Diaconis–Freedman, Khokhlov) and Gaussian covariance differentiation (Price, Voigtlaender) are credited. The rare-area $N\to\infty$ union results of Hoehner–Thäle and the repository's related ordinary/antipodal cap studies are distinct, with no duplication of their claims here.

The present theorem fixes $T$ and every $p_i\in(0,1)$. It does not provide growing-number asymptotics, a rare-cap uniformity result, a nonzero quadratic law for every heterogeneous null direction, or a hierarchy beyond the second-order scale. Priority research was focused rather than exhaustive.