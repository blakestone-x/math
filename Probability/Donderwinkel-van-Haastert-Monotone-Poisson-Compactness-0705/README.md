# An exact compactness criterion for monotone Poisson aggregation trees

**Status:** internally independently audited proof, not external peer review.

Take a Poisson process of cuts on the positive real line with intensity f(t). Build a random metric tree by attaching each successive stick at a point chosen uniformly along the tree built so far. For every locally integrable nonnegative deterministic f that is eventually nondecreasing and eventually bounded below by a positive constant, the completed tree is almost surely compact **if and only if** the integral of 1/(t f(t)) over the tail is finite. If the integral diverges, the tree is almost surely unbounded.

This gives a sharp analytic criterion for the entire monotone-intensity Poisson family, including irregular step functions without slow or regular variation. For example, for f(t) = log(t) (log log(t))^b eventually, the tree is compact exactly when b>1.

The theorem strengthens both directions of [Donderwinkel–van Haastert, arXiv:2609.13066v1](https://arxiv.org/abs/2609.13066v1): their Theorem 1.5 gave a one-sided divergent-integral criterion under slow variation, and Theorem 1.2 gave compactness for the logarithmic-power family. We use their ancestral-distance approach with doubly exponential observation times, and an independent-empty-interval argument to obtain necessity.

The general deterministic ordered-stick compactness question (Curien–Haas Open Question 2.12) is distinct; we do not claim to solve it. Amini et al.'s decreasing deterministic-stick criterion, He's earlier computational criterion for arbitrary bounded deterministic sticks, and Blanc-Renaudie's analogous integral for weighted-attachment inhomogeneous continuum random trees are explicitly credited. The theorem concerns *uniform length attachment* and *monotone Poisson intensity* only. No discrete GHP scaling extension is claimed here.

- [Complete mathematical proof (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Independent cold audit](AUDIT.md)
- [Prior-art comparison](PRIOR-ART.md)
- SHA256SUMS: exact artifact checksums

Novelty is provisional after targeted primary-source and public archive review, not a claim of exhaustive priority.
