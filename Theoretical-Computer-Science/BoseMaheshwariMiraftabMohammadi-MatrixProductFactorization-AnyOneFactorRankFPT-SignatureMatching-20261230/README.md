# Matrix-product factorization by one factor's rank or edge count

Bose, Maheshwari, Miraftab and Mohammadi Mohammadi, [arXiv:2612.22408v1](https://arxiv.org/abs/2612.22408v1), Open Problem 6 asks about the complexity of graph matrix-product factorization by factor rank and edge counts.

We give constructive fixed-parameter algorithms for both quantities, even when only one factor is bounded. The bounded-rank factor has at most \(2^r\) equal-row classes; binary neighbor-count signatures and a fixed-dimensional integer program reconstruct the second factor from interclass matchings and internal matching parity. A separate simultaneous-rank formulation gives a parameterized optimization algorithm for minimum maximum rank (Open Problem 9).

[Paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Exact diagnostic](verify.py) · [Diagnostic log](checker.log) · [Verification notes](VERIFICATION.md)

[Companion: target vertex cover FPT](TargetVertexCover/README.md).
