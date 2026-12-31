# Capacitated queue and stack layouts in FPT with unbounded pages

An affirmative answer to Depian–Liotta–Montecchiani–Nöllenburg's Section 5 question: fixed-order capacitated queue layout is FPT in the number of edge colors and maximum conflict-component size, without bounding page count. The method also handles stack layouts and arbitrary conflict graphs.

Unlabeled partitions of component types yield page-local block counts. König's bipartite edge coloring realizes those counts as actual component assignments. The resulting integer program has 4-block structure, so the recent independent FPT algorithms for 4-block IP apply.

- [Manuscript](manuscript.pdf) · [LaTeX](manuscript.tex)
- Open problem: [arXiv:2610.18071v1](https://arxiv.org/abs/2610.18071)
- Algorithmic antecedents: [Jansen–Ohnesorge–Wambsganz](https://arxiv.org/abs/2609.23711), [Koutecký–Lassota–Ligthart](https://arxiv.org/abs/2609.26746).
