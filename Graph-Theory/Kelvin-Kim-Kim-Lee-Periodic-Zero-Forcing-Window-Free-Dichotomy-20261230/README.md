# Zero forcing on periodic graph strips

**Window-free stabilization, finite forts and rational linear growth**

For a connected locally finite undirected graph partitioned into finite columns indexed by the integers, with a translation taking each column to the next, the paper proves:

- Every finite seed closure is finite or the entire infinite graph.
- The infinite zero-forcing number is finite exactly when no nonempty finite fort exists. In that case a full collar of 2h columns forces the graph, where h is the edge span.
- All sufficiently long cyclic quotients, including twisted shifts, stabilize to the infinite zero-forcing number in the finite regime. A conservative explicit threshold uses the column width of a minimum seed and a local path-connectivity radius, not a window hypothesis.
- In the infinite regime every quotient has positive linear lower growth. For untwisted quotients the exact sequence is eventually αn + b_(n mod p) with a common computable rational slope α > 0 and periodic intercept.
- A finite directed state graph decides whether a finite fort exists. A deterministic mask automaton also gives a rational bivariate generating series counting all labelled zero-forcing sets in the untwisted quotients.

The primary source is [Kim–Kim–Lee, arXiv:2611.13244v2](https://arxiv.org/abs/2611.13244v2), whose Theorem 4.8 assumes a window property. Its covering, boundary and merging mechanisms are credited. The more recent [Krishnan–Ma–Zhang, arXiv:2610.24059v2](https://arxiv.org/abs/2610.24059v2) already improves the numerical generalized Petersen threshold; no further numerical improvement is claimed here. Classical fort hitting, finite forcing-chain reversal, finite automata and transfer matrices are prior.

The scope is connected one-dimensional periodic strips, not multidimensional quotients or arbitrary infinite graphs. For arbitrary possibly varying twists, the constant/linear comparison is uniform, but a periodic intercept is not asserted.

[Proof PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact diagnostic checker](checker.py)
