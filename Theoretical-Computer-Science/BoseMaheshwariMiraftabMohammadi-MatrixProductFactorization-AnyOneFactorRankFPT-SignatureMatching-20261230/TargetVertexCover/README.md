# Graph matrix-product factorization by target vertex cover

Exact graph matrix-product factorization is fixed-parameter tractable in the vertex cover number of the target, regardless of the ranks and edge counts of its two factors. The proof uses the independent complement of a vertex cover to force a two-orientation decomposition, then uses binary signatures and integer feasibility to reconstruct both factor graphs.

This is a structural companion to the one-factor rank and edge-count algorithms and addresses a narrower structural direction of [Open Problem 6](https://arxiv.org/html/2612.22408v1) of Bose, Maheshwari, Miraftab and Mohammadi Mohammadi. It does not claim fixed-parameter tractability by treewidth, rankwidth, clique-width or maximum degree.

[Paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Exact diagnostic](verify.py) · [Diagnostic log](checker.log) · [Verification notes](VERIFICATION.md)
