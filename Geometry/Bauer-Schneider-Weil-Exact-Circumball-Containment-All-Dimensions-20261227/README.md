# Exact circumball-containment probabilities and spherical simplex moments

Candidate resolution of the missing explicit geometric probabilities highlighted in Schneider's 2002 handbook and Schneider–Weil, *Stochastic and Integral Geometry* (2008), §8.6 p371. For every dimension and sample size, evaluate the probability that the smallest enclosing ball of uniform points in a convex container is entirely inside that container. In particular evaluate the maximum at the Euclidean ball (maximizer is prior Bauer–Schneider 1995), all positive integer moments of origin-containing spherical simplex volumes, and the higher-index diagonal Poisson–Delaunay Morse intensity constants. Existing edge all-d and small-dimensional constants are prior; no claim on off-diagonal constants.

[Proof](paper.md) · [Audit A](audit-a.md) · [Audit B](audit-b.md). Two independent internal mathematical and primary-source audits passed. Priority provisional; no external peer review yet.

Recent related prior: [Henze, arXiv:2611.23402 (November 2026), §5](https://arxiv.org/abs/2611.23402) proves the asymptotic scaled minimum-enclosing-ball center/radius and support laws using Poisson zero cells, including uniform ball sampling. No novelty is claimed for that asymptotic problem; the present coefficient and moment formulas are finite-n exact.

[Actual Lean coefficient inversion](Formal/README.md): 46 fresh independent replayed declarations, Gamma normalization, exact support-weight and moment coefficient identities and low-dimensional examples. Geometry/probability transformation remains prose.
