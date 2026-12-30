# Verification

**Status: PASS, two independent nonauthor analytic reviews.** The root reviewer independently reconstructed the core multiplier and elliptic example, the all-affine companion, and the polynomial multiplier dichotomy. A second independent mathematical referee passed all three scopes, including the general continuous multiplier lemma, the C² radial existence argument and the constant-coefficient differential-operator deduction. No external review, computation, or Lean formalization is claimed.

## Mathematical checks
- Slice-space bases chosen from actual continuous slices; C^k factors reconstructed from fixed nonsingular evaluation matrices when the input is C^k.
- Evaluation points for two complementary nonzero minors independently perturbed; subset sums of the highest varying coefficient made distinct by avoiding finitely many proper hyperplanes, using continuity and locally nonconstant coefficient functions.
- Laplace expansion of the rectangular blocks into a square evaluation determinant, at least one nonzero coefficient; nonzero analytic determinant verified by asymptotic dominance of the largest exponent polynomial.
- Common nonzero slice forces singularity throughout an open interval, contradiction.
- In any affine splitting, a cubic or quadratic coefficient of the radial quartic exponent varies in the second block, so the polynomial remains nonadditive. Pullback Laplacian has constant coefficients and preserves finite rank of a C² input.
- Positive global radial solution uses an explicitly convergent Volterra iteration, with derivative limits at the origin ensuring C² extension.

## Source and prior
Exact [MO521076](https://mathoverflow.net/questions/521076/an-elliptic-pde-which-does-not-admit-any-separated-solution) page accessed twice Dec30 22:54–22:56 UTC; the displayed question and comments ask for rank-one nonseparability for a linear homogeneous elliptic equation on the full Euclidean space. The exact page showed no answers; aggregate snippets can associate the next question's answer count. No first-answer claim is made. Rank-one nonseparability by nonadditive potential is classical.

Related primary source [Alekseyev–Khomovsky arXiv2611.40011v1](https://arxiv.org/html/2611.40011v1), latest v1 submitted Nov29 2026, Examples 6.6 and 6.8 give rank-infinite bare exponential and specified two-term multiplier examples; Theorem 6.14 covers analytic mixed-minor finite rank classification and supplies the standard bordered-minor representation. Fully credited. This candidate's stronger claim is uniform over all nonzero continuous finite-rank multipliers, not that selected exponential kernels have infinite rank. 

Canonical exact ID search at main 67437181280c2416bfb19bb5cfe0905856ed205a returned only unrelated numeric witness; surname/exp query no results. Targeted current and older literature searches found classical rank and separability/approximation literature, not the exact universal multiplier result. Priority remains provisional.

The proof is entirely analytic, and no experimental counts or formal proof claims are made. External expert review and definitive priority assessment remain pending.


Root compiled the final five-page manuscript twice with pdfLaTeX, visually inspected every page. Two bibliography underfull warnings, no overflows.
