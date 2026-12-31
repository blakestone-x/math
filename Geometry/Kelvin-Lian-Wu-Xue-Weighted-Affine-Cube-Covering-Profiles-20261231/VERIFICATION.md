# Verification

## Independent mathematical audit

Two independent nonauthor analytic reviews passed the stated weighted affine finite sign-count bounds, shifted-Gaussian asymptotic and inverse quantile. The audits independently reconstructed:

- Relative-affine normalization and the exact homothet-membership test.
- Weighted patch capacities when any selected coordinate is fixed at its original sign value, including zero weights.
- Separation within the two sign-deviation classes, exclusive covering when a homothet contains a complete patch, and the exact incidence count.
- Weighted forced-sign completion, including discrete jumps, zero weights, endpoint cases and ties.
- The affine translation correction and explicit parameter choice ensuring actual coverage.
- The uniform Berry–Esseen comparison for open and closed sign intervals; the difference between the maximum-coordinate error and the sharper Lyapunov error away from radius zero.
- Uniform inverse-quantile inversion for bounded offsets and covering fractions away from zero and one.

The proof requires no numerical approximation or unproved compactness of varying-dimensional configurations.

## Dominant-coordinate companion

Root analytic verification and a separate independent review passed the non-Gaussian transfer: both finite radii converge to the prescribed positive radius at and above the dominant-coordinate threshold; moving interval probabilities converge at continuous endpoints. The independent review additionally recorded the elementary realization construction, attenuating a finite coefficient prefix and appending equal tiny coefficients with divergent total weight. This does not claim originality of the classical triangular-array weak-law characterization. No proof at atoms or below threshold is asserted.

## Supplementary exact diagnostic

The supplied JavaScript program is a finite diagnostic only. Run with Node:

```sh
node sign_completion_checker.js
```

It enumerates six different weight/offset profiles (including zero weights), three rational values of the sign-completion parameter, and every point of a finite relative rational grid. All sign-count comparisons are integer arithmetic on these small cases. The actual terminal result was:

```json
{"cases":18,"gridChecks":113268,"status":"PASS"}
```

This is not a proof by grid sampling. The uniform mathematical inequality is established in the manuscript.

## Prior and scope

Primary source: Yanlu Lian, Senlin Wu and Fei Xue, [arXiv:2612.48645v1](https://arxiv.org/abs/2612.48645), direct [HTML](https://arxiv.org/html/2612.48645v1). Theorem 1.3 and Corollary 1.4 give the equal-weight central Gaussian profile; Proposition 3.1 and its proofs (including the noncentral equal-weight lower bound) supply the earlier patch-incidence and projected-center mechanisms. Those are explicitly credited. Classical Berry–Esseen is likewise prior.

Focused recent and older queries for weighted/noncentral cube-section homothetic covering profiles, weighted sign counts and the source authors found related illumination results, arbitrary-polytope covering estimates, and separate weighted face-spectrum or lp-ball results, not an equivalent weighted affine Gaussian profile. This is not exhaustive priority certification.

The theorem concerns arbitrary diffuse normal weights in affine hyperplane sections, with bounded normalized offset, at the stated scale. It does not settle unrestricted Hadwiger, arbitrary higher codimension, or the small-radius profile for dominant coordinates. Not formally machine verified or externally peer reviewed.