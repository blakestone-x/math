# Verification and prior scope

## Analytic reviews

Two independent nonauthor analytic reviews reconstructed and passed:
- explicit spectral enclosure of the source monotone fixed point;
- quantitative resolvent Bregman trace remainder, including the diagonal trace argument in place of illegally squaring a Loewner inequality;
- scalar trapezoid slack, nonnegative shifted hinge threshold, and all-threshold Ky Fan optimization with zero padding and top eigenvalue multiplicity;
- positive, negative and absolute singular-value majorization, with the transformed profile increasing on the full bounded spectral range;
- scalar sharpness of cubic order, and distinct-exponent crossed-Heinz applications under spectral localization.

The constants depend only on the fixed positive spectral interval and the derivative (or the fixed interval and exponents for the crossed-Heinz application). Optimality of the coefficient is not claimed. No general additive scalar norm estimate or infinite-dimensional extension is claimed.

## Exact diagnostic

Run `python3 verify_resolvent.py` using Python's standard library. The author executed the retained checker:
- 10,368 exact resolvent Bregman identities;
- 10,368 exact rational curvature lower bounds;
- 1,681 exact cubic splitting comparisons.

All passed. These 2-by-2 rational fixtures and scalar identities corroborate the algebraic steps, not the general matrix theorem. Neither independent reviewer claimed a separate numerical replay.

## Attribution and prior

Primary source: [Sababheh and Bourin, arXiv:2612.45833v1](https://arxiv.org/abs/2612.45833v1), Theorem 2.2 and its fixed-point and trace proof, Theorem 3.1 and Corollary 3.2. The signed trapezoid linear/strict statements, crossed-Heinz sharp linear constant, and source fixed-point mechanism are prior. The new scope is the dimension-free quantitative cubic defect for the general positive nonconstant operator-monotone decreasing derivative under spectral localization and its distinct-exponent crossed-Heinz difference consequence.

The logarithmic equal-exponent cubic bound is a direct prior-derived comparison: the source's exponential-metric-increasing proof yields a stronger absolute hyperbolic-sine profile, and classical Thompson log-majorization (recalled in [Bourin, arXiv:2307.03064v1](https://arxiv.org/abs/2307.03064), Equation (2.2.1) and Corollary 2.2.12) gives the signed profile too. We expressly exclude it from the novelty claim. Recent crossed-Heinz **sum** inequalities, including [arXiv:2610.04567](https://arxiv.org/abs/2610.04567), [arXiv:2611.40853](https://arxiv.org/abs/2611.40853), and [arXiv:2611.35532](https://arxiv.org/abs/2611.35532), are distinct.

Targeted rolling-recent and older literature searches did not locate an exact equivalent of the localized general-derivative cubic weak-majorization remainder. This is a provisional priority assessment, not exhaustive novelty or external peer review.
