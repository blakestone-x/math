# Critical dynamical percolation on hierarchical lattices

A negative instance and a general upper bound for Question 2 in Alves–Baldasso–Moreira–Teixeira, *Percolation on hierarchical lattices*, [arXiv:2606.11503v1](https://arxiv.org/abs/2606.11503), Section 12.

- If the source's annealed percolation exponent `β = log(m/d_f)/log ζ` is at least 1, almost surely no infinite open component occurs at any time anywhere in the critical dynamical percolation on the limiting graph.
- For every admissible seed, the Hausdorff dimension of the exceptional-time set is at most `max(0, 1−β)`.
- A diamond with a seven-edge pendant path attached to an internal vertex is an explicit eleven-edge admissible seed with no exceptional times. Longer paths give an unbounded family of exponents.

The source asks for existence and dimension, not a formal universal conjecture. This result shows that existence cannot hold universally within its hypothesis (H). The ordinary diamond and the general `β<1` lower-bound problem remain unresolved here.

## Files
- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Technical proof and literature provenance](freeze.md)

## Mathematical inputs and reproduction

The proof uses the source's exact annealed estimate, Theorem 8.1 and Eqs. (8.1)–(8.3), together with its definitions of the boundary count matrix, Eq. (7.8), and edge-rooted local limit, Propositions 5.7–5.8. Classical ever-open covering and zero-or-infinite cardinality are credited to Häggström, Peres and Steif, *Dynamical Percolation*, Ann. IHP 33 (1997), 497–528, [Lemmas 3.1 and 3.4](https://www.numdam.org/item/AIHPB_1997__33_4_497_0.pdf). The new application is the explicit hierarchical criterion, global-root argument, and negative family, rather than a new general dynamical percolation technique.

No numerical certificate is required. Rebuild the manuscript using `pdflatex manuscript.tex` twice.
