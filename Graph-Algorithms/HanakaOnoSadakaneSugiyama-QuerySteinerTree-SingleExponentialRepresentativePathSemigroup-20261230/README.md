# Single-exponential treewidth dependence for Query Steiner Tree

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

The query Steiner tree problem preprocesses a fixed weighted graph and subsequently returns the minimum Steiner tree weight for a supplied terminal set. Hanaka et al.'s [ISAAC 2026 paper](https://doi.org/10.4230/LIPIcs.ISAAC.2026.36), Theorem 11, achieves excellent dependence on the query size but does not optimize the treewidth dependence.

We reduce **all treewidth-dependent factors to single exponential**. For graph treewidth `w`, `n` vertices and `k` query terminals:

- Preprocessing and space: `2^{O(w)} n`.
- Weight query: `2^{O(w)} k α(n) + O(k log log(k+2))` in the source arithmetic and integer sorting model.

The core is a true quotient semigroup of boundary connectivity summaries for ancestor paths. Rank-based families preserve compatibility against arbitrary exterior partitions; compatibility-value equality is a congruence under gluing. Unlike raw lists of chosen basis rows, the represented abstract elements are associative, permitting linear-preprocessing tree-product queries with the source's inverse-Ackermann dependence.

The manuscript credits the source virtual-tree structure, classical rank compression and general noncommutative tree-product algorithms. It computes the optimal weight, not an explicit sublinear-size tree output.
