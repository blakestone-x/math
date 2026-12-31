# Signed node-weighted connectivity under independence-leaf width

A deterministic exact algorithm in **2^{O(k)} poly(input)** for minimum signed-weight connected induced vertex sets with arbitrary mandatory vertices, where k is Marin's independence-leaf width. No decomposition is required.

Includes node-weighted Steiner tree, maximum-weight connected subgraph and node-cost prize-collecting Steiner tree. Improves Marin's unweighted 2^{O(k log(k+2))} algorithm. The proof combines a terminal-subset rank oracle with the known robust decomposition; signed exceptional components are charged exactly once.

- [Manuscript (PDF)](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Exact finite diagnostics](verify.py), [output](verification.log)
- [Verification and scope](VERIFICATION.md)

Main source: [Marin, arXiv:2612.28312v1](https://arxiv.org/abs/2612.28312). The classical rank-based method and Buchanan–Wang–Butenko node-weighted and global-independence algorithms are credited.
