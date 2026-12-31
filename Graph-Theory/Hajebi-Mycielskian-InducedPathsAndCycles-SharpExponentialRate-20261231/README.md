# Sharp exponential growth of induced paths and cycles in Mycielski graphs

Hajebi's 2022 Barbados Graph Theory Workshop Problem 13 asks whether the longest induced path in the iterated Mycielskian has a superlinear lower bound. In fact its exponential rate is exactly **2**.

For every fixed graph G with at least one edge, both the longest induced path and the longest induced cycle in the k-fold Mycielskian have order between 2^k/(2^17 k^17) and (|V(G)|+1)2^k−1 for k ≥ 256. Their kth roots converge to 2.

The construction combines an exact descendant disjointness graph, a cyclic constant-weight Gray code, modular subset coloring and logarithmically many cover-free marker coordinates. A self-contained proof and deterministic marker construction are given. The exact finite maximum and sharp polynomial factor are not determined.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Exact computational diagnostic](check.py)
- [Source and validation notes](VERIFICATION.md)
- [Bibliography](references.bib)

Primary question: [2022 Barbados workshop, p. 3, Problem 13](https://web.math.princeton.edu/~tunghn/2022bbda.pdf#page=3). Classical Gray codes and superimposed codes are credited in the manuscript.
