# Linear stabilization of the finite graph subgraph poset
A partial structural answer to Wade Hann-Caruthers' [MathOverflow question 153208](https://mathoverflow.net/questions/153208/is-the-poset-of-graphs-automorphism-free).

For every n ≥ 5, all automorphisms of the poset of isomorphism types of simple graphs on n vertices ordered by subgraph containment fix every graph with at most n/2 nonisolated vertices, and every graph whose complement has at most this many. In particular the fixed-support stabilization threshold is bounded by max(5, 2k). Every graph composed entirely of components at or below this support bound is fixed as well.

The proof introduces a clique anchor and intrinsic threshold marker families. Core vertices receive labels given by anchor-neighbor counts, and invariant full-label witnesses recover all core edges. The final construction uses two zero-labeled vertices; invariant tests detect their edge, numbers of zero neighbors, and the equivalence relation of sharing a unique zero neighbor. This recovers the core up to their simultaneous swap. The finite disjoint-union recognition adapts R. S. Thinniyam's earlier definability machinery; see the manuscript for citations and exact dependency distinctions.

This is not a full resolution of the fixed-n rigidity conjecture. The threshold is not claimed optimal. Exact analytical proof with independent internal review, not formal Lean or external acceptance. See `manuscript.pdf`, `manuscript.tex`, and `VERIFICATION.md`.
