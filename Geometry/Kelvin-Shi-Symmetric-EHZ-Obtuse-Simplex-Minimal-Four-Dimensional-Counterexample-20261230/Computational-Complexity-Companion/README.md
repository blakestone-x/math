# Symmetric EHZ capacity is computationally hard on obtuse-simplex products

**Result.** Exact symmetric Ekeland–Hofer–Zehnder capacity computation is NP-hard, and its rational-threshold decision problem is NP-complete, even for real-invariant polytopes described by rational normals with *strictly negative* pairwise inner products. On the same inputs the ordinary EHZ capacity is a simple rational expression in the total graph weight.

For a connected weighted graph on m vertices, let B be the total edge weight, d_i the weighted degree, and M the maximum over orientations of the sum of squared weighted indegrees divided by weighted degrees. Factor its Laplacian as the Gram matrix of vectors a_i, and form K = {(q,p): a_i·q ± a_i·p ≤ 1}. Then:

- Classical capacity = m²/(2B).
- Symmetric capacity = m²/(2M).

The proof gives three routes:
- A weighted heavy-leaf reduction from MaxCut, with an unweighted simple graph variant.
- A direct formula for cubic graphs, M = B − (2/3)(B − MaxCut(G)), transferring the known maximum-source-sink identity into symmetric capacity.
- A polynomial-size rational-normal construction preserving strict obtuseness and the decision gap, without assuming exact rational factorization of arbitrary graph Laplacians.

**Prior work.** [Shi, arXiv:2612.46715v1](https://arxiv.org/html/2612.46715v1) supplies the symmetric capacity polytope formula and the dimension-six cut example. [Leipold and Vallentin, 2024](https://doi.org/10.1090/bproc/250) already proved ordinary EHZ capacity hardness for rational simplices. [Kelk et al., 2019](https://doi.org/10.1007/s00285-018-1282-2), Appendix Lemma 1 and Corollary 1, already proved the cubic source-sink identity and graph hardness, crediting an earlier sketch. This is a companion on the **symmetric** capacity and its contrast with the ordinary capacity in the specified family, not a new claim about the prior graph or ordinary-capacity problem.

Read the [compiled proof](manuscript.pdf), [TeX source](manuscript.tex), [verification record](VERIFICATION.md) and [exact checker](checker.py). Variable dimension only; no arbitrary convex-body membership or approximation hardness claim. External specialist review and priority remain provisional.
