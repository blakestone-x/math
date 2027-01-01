# No mixed lower-face charge and global absolute continuity

Companion to the exact dimension theorem and nonmaximal-skeleton counterexamples ([immutable predecessor](https://github.com/blakestone-x/math/tree/9b650dceff2f04eb56e501df2e71a1758dd078bc/Analysis/Kelvin-Kryvonos-Matzke-Conjecture14-Exact-Dimension-Nonmaximal-Skeleton-Counterexamples-20270101)).

For 0<s<d, a finite-energy Riesz equilibrium on a compact constraint set cannot charge the relative interior of a j-dimensional convex polytope lying in a full-dimensional convex subset of the constraint, provided j<d and j<s+1.

Applied to the exact finite-union polytope convention of Kryvonos–Matzke [arXiv:2612.49974v1](https://arxiv.org/abs/2612.49974v1), this gives a new conclusion beyond exact support dimension: for 0<s≤d−2 the equilibrium gives zero mass to every lower-dimensional cell in the refined skeleton and is absolutely continuous with respect to H^k on the entire k-skeleton, k=ceil(s)+1. Density locally bounded on relative-open top cells follows from the predecessor.

Key method: small random inward shifts are feasible on compact affine patches; the expected tangent kernel decreases while off-plane mass is controlled by projecting a thin tube and differentiating relative to the plane measure. Record-scale pair-mass control handles arbitrary non-doubling measures and yields a strict energy improvement if a forbidden lower stratum carries charge.

No claim about s=0, global bounded density at corners, full-skeleton support or arbitrary rectifiable strata. Classical Fourier positivity, Besicovitch differentiation and local-density obstacle theory are credited.

Build: pdflatex twice or latexmk -pdf.

