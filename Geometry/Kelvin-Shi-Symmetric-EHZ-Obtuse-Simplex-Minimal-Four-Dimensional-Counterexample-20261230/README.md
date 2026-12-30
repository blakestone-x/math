# Exact symmetric EHZ capacities of obtuse-normal simplex products

For a connected weighted graph on m vertices, the graph Laplacian gives a simplex-normal Gram matrix. The corresponding real-invariant product of two identical simplices has ordinary capacity m²/(2B) and symmetric capacity m²/(2M), where B is total edge weight and M is the maximum of the sum of squared weighted indegrees divided by vertex weighted degrees over graph orientations. A total ordering suffices to achieve the maximum. The capacity ratio equals one precisely for bipartite graphs, and is at most 3(m−1)/(2m−1), sharply only for the uniformly weighted complete graph.

For the regular triangle in dimension four, capacities are exactly 3 and 18/5. An invariant cut gives symmetric capacities summing to at most 3. This strengthens [Shi's dimension-six counterexample](https://arxiv.org/html/2612.46715v1) to the least possible dimension. Smooth strongly convex approximation preserves strictness. Shi's source counterexample and symmetric formula, Haim-Kislev's ordinary formula, and older coisotropic/systolic results are credited in the manuscript.

The exact ratio bound is for obtuse-normal simplex products, not arbitrary convex bodies. The conjectural equality was already disproved by Shi. Priority remains provisional, and no external peer review is asserted.

Files: `manuscript.tex`, `VERIFICATION.md`, `regular-checker.js`, `weighted-graph-checker.js`. Both checkers can be run using Node.js without dependencies.

[Compiled proof](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md).

## Further result

[Computational complexity of the symmetric capacity](Computational-Complexity-Companion/README.md): independently audited same-source companion.
