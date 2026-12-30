# Exact minimax gain of Haar quadratic block minimization and inversion of mean subspace projections

The paper gives four mathematical results.

1. The exact fixed-law one-step minimax fractional gain for rank-r affine-block minimization of a positive definite quadratic is q(d,r,κ) = E[T/(T+κ(1−T))], where T ~ Beta(r/2,(d−r)/2) for r<d. Haar law attains it and a rank-one spectral spike is a worst case.
2. The exact leading high-condition-number rates separate codimensions at least three, two, and one: respectively order κ⁻¹, κ⁻¹ log κ, and κ⁻¹ᐟ².
3. For 1 ≤ r < d, the mean projector onto a transformed Haar r-plane, as a function of the positive definite transform shape modulo scale, is a bijection onto the strict symmetric positive contractions of trace r. The inverse is a strictly convex log-eigenvalue minimization.
4. For the same rank range, in trace-zero log-shape coordinates with condition number at most κ, the map is bi-Lipschitz in Frobenius norm with explicit lower constant c/κ and upper constant min(κc,1/2), c = r(d−r)/((d−1)(d+2)), including noncommuting shapes. The lower constant's order is optimal if the larger of rank and codimension is at least three.

**Source and scope:** [Omiya–Poirion–Takeda, arXiv:2612.46709v1](https://arxiv.org/abs/2612.46709), Section 4.1, studies a line search along a projected gradient. Our oracle coincides in rank one; for larger rank, exact minimization of the entire affine subspace is stronger. This is not an acceleration result, an adaptive-query lower bound, or a sharp multistep minimax theorem.

The paper credits earlier random pursuit, sketch-and-project, the expected-projector Newton analysis, Chikuse's matrix angular central Gaussian distribution, Ciobotaru–Mazza's Grassmann scatter differential identities, and Dürre–Tyler–Vogel's rank-one shape-eigenvalue injectivity/order. The planar formula is known, and complementary rank follows by inversion. The contribution is the exact fixed-law gain, codimension phases, full intermediate-rank inverse range, and quantitative global two-sided stability; no priority or external peer-review assertion is made.

[Compiled proof](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md). Standard LaTeX compilation: run `pdflatex manuscript.tex` twice.
