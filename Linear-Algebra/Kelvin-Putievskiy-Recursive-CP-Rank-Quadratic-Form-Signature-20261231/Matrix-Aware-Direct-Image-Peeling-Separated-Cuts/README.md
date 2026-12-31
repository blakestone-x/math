# Matrix-aware exact CP rank of pair-interaction tensors

For arbitrary fixed pair matrices over every field, two recursive operations certify the complete CP-rank formula:

1. Delete a vertex whose remaining incident edge-image spaces form a direct sum.
2. Separate two already exact induced families by a cut whose crossing image spaces form direct sums at every endpoint. The cut edges need not form a graph matching.

This allows arbitrary dense graphs with independent coordinate ports, bipartite graphs with independent incident images on only one side, and cuts whose graph itself contains triangles. The certificate strictly enlarges the earlier graph-only matching-cut class.

For pair-only tensors with a certified pair family, b is the sum of edge matrix ranks, d counts singleton vectors outside their incident image sum, and C is the attainable scalar set formed from endpoint shares and canonical edge bilinear pairings. The exact ordinary CP rank is b+d if d>0, otherwise b+[c0∉C]. The set C is a singleton or the whole field. At recursive level r, b scales by r, d is unchanged, and a singleton C={κ} gives a scalar correction exactly when σ_r(c0−κ)≠0.

Examples include complete graphs with disjoint ports, complete bipartite graphs with independent ports on just one side, and two four-cycles joined by all 16 cross edges with independent crossing ports but overlapping internal ports. The last graph contains triangles and has no eligible initial vertex for peeling, yet its separated cut certifies exact rank 24 for every scalar and singleton in its five-dimensional active spaces.

The condition is genuinely on the pair matrices: the scalar K3,3 tensor with every edge equal to one and zero other entries is the known W3⊗W3 counterexample of rank eight rather than nine (Christandl–Jensen–Zuiddam; Chen–Friedland). No general graph exactness or arbitrary higher-interaction claim.

- `paper.tex`, `paper.pdf`: analytic proof.
- `checker.py`, `checker.out`: modular exact sparse constructions and certificate checks.
- `rank-triangle.js`, `rank-triangle.out`: independent actual binary rank checks on the three-mode rank-one independent-port triangle (all 128 singleton/scalar profiles).
- `VERIFICATION.md`: audit and replay evidence.

Previous exact results: [forest formula](https://github.com/blakestone-x/math/commit/cb995a3f6daccc665c5e0e1034bae33b0bdcf302), [recursive matching-cut graphs](https://github.com/blakestone-x/math/commit/a29b667fdd043af2c8ab6cfde4530d8757a9a943). Source: [Putievskiy arXiv:2612.48704v1](https://arxiv.org/abs/2612.48704).

[Proof PDF](paper.pdf) · [Verification](VERIFICATION.md)
