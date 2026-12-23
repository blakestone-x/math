# Convex list point-set embeddability parameterized by connected components

**Status:** complete internally audited proof of fixed-parameter tractability; no external peer review or Lean verification. Priority remains provisional.

We answer the first future-work question in Section 6 of [Depian et al., arXiv:2607.24182v1](https://arxiv.org/abs/2607.24182v1): convex geometric list point-set embeddability with a prescribed combinatorial embedding is solvable constructively in time (3^{O(c)}(n+s)^{O(1)}), where (c) is the number of components, (n) graph vertices and (s) available convex points. Arbitrary lists and unused host points are permitted.

The proof gives a context-free grammar for the circular vertex orders of a connected outerplane embedding, then uses subset-tagged grammar rules to interleave whole components into nonalternating gaps. A standard interval parser enforces each vertex's list and reconstructs an assignment.

The result does not claim fixed-parameter tractability by components without a prescribed embedding, on nonconvex host sets, or for edge-deletion optimization.

- [Paper PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Prior-art gate](PRIOR-ART.md)
- Independent internal audit receipts and SHA-256 manifest included.

Reproduce the PDF with standard TeX Live: run `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice. Verify the packet with `sha256sum -c SHA256SUMS`. The result is theoretical, not a software benchmark.
