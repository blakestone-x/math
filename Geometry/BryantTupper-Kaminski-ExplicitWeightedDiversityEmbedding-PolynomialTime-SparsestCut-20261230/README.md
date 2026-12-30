# Polynomial-time sublinear distortion for weighted hypergraph diversities and sparsest cut

[Read the paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex)

Given an explicitly listed connected weighted hypergraph on $n$ vertices, the algorithm computes an $L_1$ embedding of its Steiner pseudodiversity in randomized polynomial time with distortion $O(n^{3/4}\log^{1/4}(2n))$, simultaneously on every terminal set. It requires no diversity-value queries.

The application to arbitrary explicit supply and demand hypergraphs gives a sparsest-cut approximation factor $O(n^{3/4}\log^{1/4}(2n)\log(2r_H))$, where $r_H$ is the demand rank. The exact diversity-LP gap has no additional $\log r_H$ factor.

The construction uses the [unweighted companion](https://github.com/blakestone-x/math/tree/b38e7689741d51be577381b3803edd7510a15dd5/Geometry/BryantTupper-Kaminski-DiversityEmbedding-SquareRootLower-UnweightedNearMatchingUpper-MetricOnlyLinearObstruction-20261230) and [weighted theorem](https://github.com/blakestone-x/math/tree/6d09ec569ab7db6bd2a5e50e395410d83d2eef87/Geometry/BryantTupper-Kaminski-AllWeightedDiversityEmbedding-SublinearNThreeQuartersLogQuarterUpper-20261230). Classical FRT and the exact Jozefiak–Shepherd LP/rounding framework are credited. No optimality or small-set oracle embedding is asserted.
