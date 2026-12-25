# High-dimensional random-walk increasing-subsequence and Brownian monotone restriction: sharp reciprocal-dimension order

**Status:** candidate full answer to the high-dimensional vanishing-exponent clause of Angel–Balka–Peres Question 5.2, two independent mathematical reviews passed. Priority provisional; no external peer review or Lean verification.

All d≥2, centered iid increments with finite positive diagonal covariance: almost surely c/d ≤ liminf log L(n)/log n ≤ limsup ≤ C/d for universal positive constants. Also, almost surely every coordinatewise monotone time restriction of d-dimensional Brownian motion has upper box dimension ≤C/d, and there exists a compact restriction of Hausdorff dimension ≥c/d. Thus sharp dimensional order Θ(1/d), not exact fixed-dimensional exponent or Brownian dimension. Prior one-dimensional upper, planar lower and multiscale viewpoint are credited.

The proof's external witness construction ensures comparison events are independent of each internal block whose LIS is counted. Lower construction uses independent triples and separated Cantor recursion. Direct prior gate for both random walk and Brownian scope completed after source freeze, with no exact match found (provisional).

- [Exact audited LaTeX v2](paper.tex) · [Typeset PDF](paper.pdf)
- [Upper-only earlier source](v1-upper-only.tex), superseded by v2.
- [Independent mathematical audit](audit-worker.md) · [Director proof audit](audit-director.md)
