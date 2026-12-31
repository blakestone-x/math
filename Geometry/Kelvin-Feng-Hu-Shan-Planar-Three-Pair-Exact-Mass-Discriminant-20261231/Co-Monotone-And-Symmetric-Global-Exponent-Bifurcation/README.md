# Global exponent bifurcation for co-monotone and symmetric planar three-pair Minkowski data

This continues the [exact fixed-exponent mass discriminant](https://github.com/blakestone-x/math/tree/7ce386903ab4cfc6177c33e2195d9ef481465d27/Geometry/Kelvin-Feng-Hu-Shan-Planar-Three-Pair-Exact-Mass-Discriminant-20261231) for the even negative-\(L_p\) Minkowski problem with three antipodal normal pairs in the plane, extending the near-equal mass continuation in Feng–Hu–Shan ([arXiv:2612.49016v1](https://arxiv.org/abs/2612.49016), Theorem 7.2).

## Global co-monotone classification

Write \(\alpha_i\) for the three positive masses, \(a_i\) for the associated triangle side lengths, and \(r=-p>0\). If \((a_i-a_j)(\alpha_i-\alpha_j)\ge0\) for all pairs, then the full exponent path is classified:

- **Unique largest joint pair:** two ordinary exponent folds (one on each side of \(r=1\)) if all masses satisfy the strict triangle inequalities, or just one fold above \(r=1\) otherwise, including equality.
- **Two persistent largest ties:** two cusp exponents, one on each side of \(r=1\), with four solutions in the outer regions and two in the middle and at either cusp.
- **Three persistent ties:** four regular solutions for all \(r\ne1\); the source's one-solution singular case at \(r=1\).

## Explicit arbitrary symmetric path

If the transformed weights satisfy \(\beta_1=\beta_2\), let \(k=\beta_3/\beta_1\). For \(r\ne1\) there are four solutions exactly between the two explicit boundaries
\[
 R(r)=r(2/(1+r))^{1+r},\quad
 S(r)=r^{-1}(2r/(1+r))^{1+r}.
\]
There are two solutions outside this interval, two at \(R(r)\) (one cusp), and three at \(S(r)\) (one ordinary fold). When two original masses and their associated side lengths are equal, the entire exponent path can be analyzed by two strictly convex scalar functions. The manuscript gives exact root-count thresholds, including double tangencies and the common \(r=1\) case.

Two independent analytic reviews passed. This work does not assert the general nonco-monotone nonsymmetric path classification, connected-component counts or higher-dimensional results; cusp/fold designations for the symmetric discriminant refer to the fixed-exponent mass map, not necessarily nondegenerate critical points of the exponent projection at tangencies.


[Manuscript PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
