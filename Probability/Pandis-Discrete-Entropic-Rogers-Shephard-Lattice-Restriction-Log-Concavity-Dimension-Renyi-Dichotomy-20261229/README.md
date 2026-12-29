# Dimension and Rényi-order thresholds for lattice-restricted log-concave laws

[Manuscript (PDF)](manuscript.pdf) | [LaTeX source](manuscript.tex) | [Verification and priority](VERIFICATION.md)

This manuscript proves exactly when a dimension-and-order-only additive bound on H_p(X−X′)−H_p(X) can hold for normalized lattice restrictions of a convex potential on ℝ^d:

- d=1: all Rényi orders, by Pandis's established one-dimensional bound and its majorization proof.
- d=2: precisely 0≤p<1. An explicit bound follows from planar lattice-convex doubling and dyadic mass decomposition. Weighted lattice triangles show unbounded increments for every p≥1, including infinity.
- d≥3: no Rényi order has a dimension-only additive bound. The fractional-order obstruction uses the known skew-layer tetrahedron of Freyer–Henk.

In each negative range, the general factor-two entropy ratio is asymptotically sharp; at positive orders it remains sharp for lattice samples of smooth strongly convex potentials. For Hartley and fractional orders below one in d≥3, uniform lattice-polytope laws already suffice.

This is a scoped structural characterization motivated by [Pandis, arXiv:2612.43022v1, Thm 2.11](https://arxiv.org/abs/2612.43022v1). The source does not explicitly conjecture the multivariate discrete result. The geometric skew-layer construction and cardinality obstruction are prior ([Freyer–Henk, 2022](https://doi.org/10.1007/s00454-021-00310-7)). No claim is made for stronger rounded-midpoint notions of discrete log-concavity or optimal planar constants. Internally independently audited; not externally peer reviewed or fully Lean-formalized.
