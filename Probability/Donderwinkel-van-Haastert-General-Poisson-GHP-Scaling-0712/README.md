# A general measured-tree limit for monotone Poisson aggregation intensities

**Status:** internally independently audited theorem, not external peer review.

For every deterministic locally integrable intensity f(t) that is eventually nondecreasing, bounded below by a positive constant eventually, and has finite compactness integral ∫ dt/(t f(t)), there is a natural family of finite random trees converging to the compact random continuum aggregation tree.

Specifically, start from vertex 1. At integer i, begin a new branch at a uniformly chosen existing vertex with probability 1−exp(−∫_[i/r,(i+1)/r) f(t)dt), and otherwise extend the current branch by attaching vertex i+1 to i. Give each edge length 1/r and each vertex equal probability mass. If n/r→∞ and r/log n→∞, these rooted measured trees converge in distribution in Gromov–Hausdorff–Prokhorov topology to the compact Poisson aggregation tree with its limiting length-derived mass measure.

This generalizes the two special intensity families studied in Donderwinkel–van Haastert, [arXiv:2609.13066v1](https://arxiv.org/abs/2609.13066v1), for the precise integrated Bernoulli discretization above. It does not assume smoothness or regular variation. The proof introduces a uniform lattice-error bound and a projected mass-martingale variance estimate. The original paper's proof strategy and special-family results are credited. No assertion about all arbitrary discretizations or necessity of these scale conditions is made in this packet.

The [companion integral compactness criterion](https://github.com/blakestone-x/math/tree/934084bb8e376fbbfe6c435e15ee9891565e20b9/Probability/Donderwinkel-van-Haastert-Monotone-Poisson-Compactness-0705) is the continuum foundation.

- [Proof PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Independent cold audit](AUDIT.md)
- [Prior-art comparison](PRIOR-ART.md)
- SHA256SUMS: exact file hashes
