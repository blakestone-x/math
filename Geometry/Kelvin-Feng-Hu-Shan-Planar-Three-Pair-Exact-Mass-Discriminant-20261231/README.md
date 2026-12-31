# Exact mass discriminant for the planar three-pair even negative-Lp Minkowski problem

For three distinct antipodal pairs of normal directions and *arbitrary positive masses*, we classify the number of origin-symmetric polygon solutions at every fixed negative exponent \(p\). This extends Feng–Hu–Shan, [arXiv:2612.49016v1](https://arxiv.org/abs/2612.49016), Theorem 7.2, which establishes a two-to-four bound for all masses and a two-fold bifurcation for near-equal masses.

Set \(r=-p\), \(\beta_i=\alpha_i a_i^r\), where \(a_i\) are the triangle side lengths determined by the normals. An explicit Jordan curve in the two-dimensional projected log-mass plane separates the solution counts:

| Mass location (for \(r\ne1\)) | Solutions |
| --- | ---: |
| Interior | 4 regular |
| Exterior | 2 regular |
| Ordinary boundary | 3 (one fold) |
| Three exceptional boundary points | 2 (one cusp) |

The cusp mass ratios are the permutations of \((1,1,r(2/(1+r))^{1+r})\), up to common scaling. Their cubic local degree is \(-1\). At \(p=-1\) the source already gives one solution for equal \(\beta_i\), two otherwise.

**A sharp near-zero threshold:** for all \(p<0\) sufficiently close to zero, there are four regular solutions exactly when all three original masses satisfy the strict triangle inequalities \(\alpha_i<\sum_{j\ne i}\alpha_j\). Otherwise, including exact equality, there are two regular solutions.

The source's shape reduction, determinant, degree, positive-determinant-region injection and ordinary fold derivative are explicitly credited. The present contribution is the exact arbitrary-mass discriminant and local degrees, including the exceptional cubic points, and the sharp near-zero threshold. Two independent analytic audits passed. Supplementary exact coefficient checks passed for 1,540 positive rational exponent parameters, and an independent review verified seven symbolic identities.

This does not classify general mass-path crossings as the exponent varies, higher-dimensional supports or additional normal pairs. No external peer review or formal Lean verification is claimed.

[Manuscript PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
