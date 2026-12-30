# Stable coloring on interval and bounded-pathwidth graphs, and an optimal treewidth exponent

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

Koana, Oh and Yoneda introduced graph coloring with color preferences and require the envy digraph of a proper coloring to be acyclic. Their [September 2026 source](https://arxiv.org/html/2609.00569v1) suggests extending the theory to interval graphs.

Two results:

- Every interval graph with clique number ω admits an acyclic orientation with at most 16ω² vertices reachable from any vertex. Hence its stable chromatic number is at most 16ω². Every graph of pathwidth p similarly has stable chromatic number at most 16(p+1)², providing an n-independent bound unlike fixed treewidth. Circular-arc and supplied bounded-leafage subtree representations give bounds 16ω²+ω and 16ω²+ω(ℓ−2), respectively.
- Minimum stable coloring for a given preference profile admits a deterministic 2^{O(t log(t+2))} polynomial-input-time algorithm for treewidth t, improving the source 2^{O(t²)} dependence. The exponent is optimal under ETH: identical preferences reduce to ordinary Chromatic Number, using Lokshtanov–Marx–Saurabh's classical supplied-vertex-cover lower bound. The same tightness holds for pathwidth; the lower bound is for minimization or variable-k decision, not fixed k.

The interval mechanism combines containment ranks, alternating clique-block orientations, and an extremal reach-set interval cover charging each reached interval to a selected endpoint. The algorithmic improvement uses total-order bag states for topological-order feasibility, with exact gapwise merging at joins.

The source's reachability-to-stability theorem and treewidth color cap are credited. Exact asymptotics for the interval clique bound and the planar problem remain outside these claims.
