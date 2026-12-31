# Half-order tree partitions with sublinear maximum degree in all sparse graphs

**Main theorem:** Every connected simple graph with n vertices and m edges admits an edge partition into at most ⌈n/2⌉ nonempty trees, each of maximum degree at most

15⌈√(m′/2)⌉ + 18⌈√m′⌉ + 9,

where m′=m for even n and m′=m+1 for odd n. The degree is therefore O(√m), hence o(n) along every sequence of connected graphs with m=o(n²). No triangle, four-cycle, perfect-matching, or codegree restriction is needed.

**Triangle-free theorem:** If n=|V|, the graph is triangle-free and any pair of vertices has at most c common neighbors, c≥1, then with N=2⌈n/2⌉ the degree bound is

⌈(1+√(1+4c(N−1)))/4⌉ + 13c + 9.

Thus fixed c yields O(√n), and c=o(n) yields o(n). The repair also yields the sharper sparse bound 14⌈√(m′/2)⌉+9 for triangle-free graphs with no codegree assumption.

The result is a contribution to Problem 3 and the explicit proposed extensions in Section 4 of Botler–Hoffmann–de Paula–dos Santos–de Souza [arXiv:2612.45471v1](https://arxiv.org/abs/2612.45471). Source Lemma 5 and Theorem 6 supply the paired-endpoint skeleton and interface matching allocations; classical Hall orientations are credited. The new steps remove high-degree donors, eliminate small center groups without losing large groups, and transfer conflict edges via compatible group matchings to attach previously absent distinct leaves.

The earlier [C4-free and girth-five paper](https://github.com/blakestone-x/math/tree/ccc9560ca50975ca9bebd013e4a709517b87bb92/Graph-Theory/Kelvin-Botler-Gallai-C4-Free-Girth-Five-Square-Root-Tree-Degree-20261231) gives sharper bounds in these narrower classes.

**Limitations:** The universal sparse regime does not prove a uniform sublinear bound for density-bounded-below sequences. No full Gallai path conjecture, optimal constant or dense general claim is made.

## Files

- manuscript.tex: analytical proof.
- manuscript.pdf: compiled proof.
- graph-checker.js: finite diagnostic for the all-graph construction.
- group-checker.js: separate incidence-level diagnostic for small-group elimination and conflict transfer matching.
- VERIFICATION.md: review record and exact terminal outputs.

The proof is analytical and does not depend on the tests. Both main theorem scopes passed two independent nonauthor proof reviews. No external peer review or formal verification is claimed.