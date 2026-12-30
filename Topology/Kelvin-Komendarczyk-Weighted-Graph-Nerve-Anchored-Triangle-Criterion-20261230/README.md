# Weighted triangle-filtered nerves and sharp intrinsic metric graph sampling

For a finite connected metric graph with shortest cycle length s, consider finitely many intrinsic closed balls of radii r_i<s/2, and assume r_i+r_j<s/2 only for pairs with d(a_i,a_j)≤r_i+r_j.

- Their nerve is exactly the simplicial complex defined by the pair inequalities and acyclicity of each triangle's three unique ambient geodesics. Within a candidate simplex it suffices to test triangles through one anchor. The nerve recovers the homotopy type of the covered subset.
- At ordinary closed Rips scale β<s/3, common-radius balls of radius β/2 require no triangle filtering; arbitrary finite intrinsic samples have Rips complex homotopy equivalent to their union of balls. The sharp universal density criterion is η≤β/2. Triangle filtering extends the offset conclusion to β<s/2.
- The exact center scale is s/3 for every λ in [1/2,1) on a cyclic finite metric graph.

The primary source is [Komendarczyk, arXiv:2612.46767v1](https://arxiv.org/abs/2612.46767v1), Example 2.3, Theorem 9.1, Remark 9.2. The ordinary small-scale identity and sampling improvement are direct consequences of the earlier geodesic-hull result of [Virk, arXiv:1906.04028v2](https://arxiv.org/abs/1906.04028v2), Proposition 4.11(4), and the nerve theorem; Virk's Theorem 4.13 already gives the exact ambient Rips scale. The principal refinement is the weighted overlap-dependent anchored-triangle criterion. The method requires ambient shortest-path traces, not only the sample distance matrix. No noisy-sample/Gromov–Hausdorff theorem or first ambient threshold is claimed.

- [Manuscript PDF](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Exact diagnostic](checker.py)
- [Verification record](VERIFICATION.md)

External priority and peer review are provisional.
