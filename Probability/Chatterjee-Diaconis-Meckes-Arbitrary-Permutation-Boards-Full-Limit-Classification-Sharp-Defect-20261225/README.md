# Arbitrary permutation boards: all bounded-mean limiting laws and sharp Poisson error

**Status:** candidate mathematical theorem passed internal cold audit and a separate director reconstruction; not externally peer-reviewed or Lean-verified. Priority provisional.

Counting the marked cells hit by a uniform random permutation, every bounded-mean limit is an independent Poisson plus countably many Bernoulli variables. Their Bernoulli parameters are the limiting ranked normalized row/column degrees. Every such distribution is realizable, and the finite-degree approximation is uniform at order n^(-1/3). The signed Poisson error has a sharp relative expansion in the actual variance defect even near matching boards.

- [Paper PDF](proof.pdf) · [Typeset source](proof.tex) · [Exact citation-corrected manuscript](v2-citation-corrected.tex) · [Exact originally audited manuscript](v1-audited.tex)
- [Independent cold audit](audit-taranenko.md)
- [Chatterjee–Diaconis–Meckes, Section 11.1](https://arxiv.org/abs/math/0411525)
- [Roos 2024](https://arxiv.org/abs/2409.01845v1) and Barbour–Holst–Janson (1992) already give the Poisson convergence criterion and signed correction. No new resolution of the 2005 Poisson criterion is claimed.

The distinct candidate contributions are full non-Poisson classification and relative-variance-defect control through cancellation. The original v1 was cold-audited; v2 corrects three citation lines only (published journal numbering). The typeset source adds margin and line-wrap settings only. The Stark multiset result is a special case, not a separate original solution.
