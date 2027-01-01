# Exact shifted acyclic path-polynomial complexity in every characteristic

Let $G$ be any finite directed acyclic multigraph with distinct source and sink, every vertex and edge on a source-to-sink path, and an independent variable $x_e$ on every edge. Define its universal path polynomial $P_G=\sum_\pi\prod_{e\in\pi}x_e$. For every field, every nonzero scalar $\gamma$ and $c$ independent distinct new variables,

$$\underline{\mathrm{dc}}\left((\prod_{j=1}^c z_j)(P_G+\gamma)\right)
=\mathrm{dc}\left((\prod_{j=1}^c z_j)(P_G+\gamma)\right)
=|V(G)|-1+c.$$

This is exact for **arbitrary useful DAG topology**, including merges, parallel edges, and dense layered iterated matrix products. The support affine span is the unit-flow affine space; the nonzero constant shift makes the multiaffine positively weighted-homogeneous polynomial absolutely irreducible, and the full-translation nonhomogeneous packing theorem recovers the lower bound. The standard ABP determinant gives the matching upper. Arbitrary nonzero path coefficients preserve the lower bound, while the upper is guaranteed for standard and edge-factorable weights. The same size is the sharp maximum on the geometric closure of affine-labeled programs of a fixed graph topology, provided the ambient variable count can realize all independent edge variables.

As a special case, for any constant-free read-once variable formula tree $T$ with $P$ multiplication nodes, optional nonzero scalar edge factors, and arbitrary ordinary degrees, the exact ordinary and geometric border size of $(\prod z_j)(f_T+\gamma)$ is $P+1+c$. An invertible affine change of each distinct leaf variable also preserves equality. Consequences include all heterogeneous disjoint monomial lengths, the exact increase from adding a constant to two products, and exact shifted grouped and depth-four formulas even when unshifted sufficient criteria fail.

The independent finite diagnostics are `python shifted_checker.py` (Python/SymPy) and `python dag_checker.py` (Python/SymPy). They check exact support ranks, symbolic ABP determinant identities, and small-characteristic matrix evaluations; they supplement, but do not replace, the analytic proofs.

The nonhomogeneous support-rank extension builds on our [characteristic-free principal result](https://github.com/blakestone-x/math/tree/8b746fb2af41eb3b545340503ad8f3ad544538af/Complexity-Theory/Kelvin-Lempers-Characteristic-Free-Border-Determinantal-Complexity-Weighted-Matching-Cubics-20270101) and Lempers's original characteristic-zero method. Standard Valiant-style ABP upper constructions and adjacent determinant/ABP literature are credited. No complete unshifted DAG classification, arbitrary internal additive constants or variable reuse in read-once formulas, exact lower for every affine substitution, general multiplication additivity, or complexity-class separation is claimed.

[Manuscript](paper.tex) · [Verification](VERIFICATION.md)

