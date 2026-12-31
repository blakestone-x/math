# Verification

## Primary-source checks

- Bermanis–Averbuch–Coifman, *Multiscale data sampling and function extension*, ACHA 34 (2013), 15–29, DOI [10.1016/j.acha.2012.03.002](https://doi.org/10.1016/j.acha.2012.03.002). Published author copy [MSE1.pdf](https://www.cs.tau.ac.il/~amir1/PS/MSE1.pdf), printed p.20, equation (3.13) and Proposition 3.6: interval-side estimate for the ordinary Euclidean Gaussian with no additional stated restrictions on sample size or interval length. Proposition 3.7 extends to boxes.
- Bermanis–Wolf–Averbuch, *Cover-based bounds on the numerical rank of Gaussian kernels*, ACHA 36 (2014), 302–315, DOI [10.1016/j.acha.2013.05.004](https://doi.org/10.1016/j.acha.2013.05.004). Author copy [cover_nr1.pdf](https://www.cs.tau.ac.il/~amir1/PS/cover_nr1.pdf): Definition 2.1 (relative singular-value rank); equations (2.1)–(2.2) (floor product and scale); Definitions 3.1–3.2 (boxes and covers); Theorem 3.2, Corollary 3.3 (finite samples); Theorem 3.5, Definition 3.3 (continuous operator and relative eigenvalue rank). The journal publisher confirms publication year, volume and pagination. Both reviewers checked the exact source statements; one additionally inspected both formula pages visually.

## Independent review (31 December 2026)

Two separate nonauthor reviewers independently reconstructed the counterexamples and compared them with the primary articles. Both returned full analytic PASS.

1. First reviewer: verified the exact 2×2 spectrum and strict threshold, validated the open-box-safe circle cover with sides π/6 and 1/3, the 3×3 equicorrelation eigenspaces, continuous real trigonometric eigenspaces within the original operator domain, and the standard Taylor bound. Verified source and priority scope.
2. Second reviewer: independently verified the same finite and continuous comparisons, direct equation/definition numbering and published metadata; checked Fourier expansion and normalization, strict inequalities, and the same open-box-safe refinement. Confirmed no reliance on geodesic-Gaussian nonpositivity.

The main manuscript uses the stricter rectangle (both dimensions strictly greater than circle diameter, long/short inequalities strict); consequently thresholds, open/closed conventions and multiplicities are unambiguous. No principal-submatrix monotonicity claim is included.

## Reproducibility and scope

No numerical experiment, optimizer, computer-assisted inequality, or Lean proof is needed. Every numerical-rank counterexample follows from closed-form eigenvalues, elementary exponential inequalities, and, for the continuous circle, the absolutely convergent exponential-product Fourier expansion. The full proofs are in the manuscript.

A two-pass LaTeX build of the manuscript completed; all four rendered pages were inspected. Only minor underfull bibliography line warnings appeared. No mathematical computation is reported as an independent proof.

The earlier geodesic-kernel nonpositivity literature (Feragen–Lauze–Hauberg, 2015) and classical polynomial-feature Gaussian approximation are explicitly credited. Targeted prior-art searches for these exact numerical-rank corrections and source errata found the original articles and earlier broader geodesic nonpositivity results, but no exact published correction; absence of a search hit is not proof of priority. This work corrects the indicated numerical-rank inequalities as stated, not the entirety of either article or its numerical methods.

Status: independent internal mathematical verification, provisional priority, no external peer review or author correspondence.