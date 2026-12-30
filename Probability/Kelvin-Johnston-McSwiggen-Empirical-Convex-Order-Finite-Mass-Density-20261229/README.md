# Finite-mass empirical convex-order density

For probability laws of finite first moment in a fixed finite-dimensional normed space and any nonempty convex Borel set K of n-tuples, we prove a finite-sample estimate for the directed W1 distance from a convex-order contraction to the set of empirical measures of K.

For scalar laws supported on an interval of length one and μ^n(K) ≥ exp(−L), uniform error is at most (1/2+sqrt(L/2))/sqrt(n). This gives the exact minimax leading coefficient 1/sqrt(2) when L→∞ and L=o(n), witnessed by an unbiased two-point law and a halfspace. Multivariate bounds use the known Fournier–Guillin empirical rates; an explicit clipping bound works under only a finite first moment. Convex K need not be closed or symmetric. No minimizer attainment is claimed.

## Prior and scope

[Johnston–McSwiggen, Empirical limits, arXiv:2612.38830v1](https://arxiv.org/abs/2612.38830v1), Thm2.14, already establishes scalar pointwise fixed-positive-mass asymptotic density. Its scalar uniform qualitative version follows by W1 compactness and finite target nets, and is also not claimed new. The authors' Thms2.15–2.16 are credited. The distinct results here are finite quantitative estimates, multivariate scope, and the sharp scalar small-mass coefficient. Convex distance, product convex order, bounded differences, empirical sampling rates and Chernoff tilting are classical ingredients, not new theories.

The existing repository [Gaussian-convolution and Gaussian-minorization creating-convexity manuscript](https://github.com/blakestone-x/math/tree/main/Probability/Johnston-McSwiggen-GaussianConvolution-CreatingConvexity-20261228) treats the separate sufficiency question in §2.6. This is a same-source companion, not a repetition of that theorem; the present sharp finite-mass coefficient and multivariate quantitative density estimates concern Theorem 2.14 instead. We make no full creating-convexity claim, no d=2 sharp logarithm claim, and no bounded/linear L exact minimax claim. No exhaustive priority or external acceptance is asserted.

## Verification

Two independent analytic reviews passed the exact theorem, including clipping constants and inclusive Rademacher tail thresholds. No numerical testing or formal proof certification is claimed. The source manuscript includes all details and precise references.
