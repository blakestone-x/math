# Complete-graph cycle systems: full uniqueness theorem

**Result:** Corry–Dochtermann–McClain–Perkinson–Yi Question 6.3, answered affirmatively. Every cycle system of a labeled complete graph K_n, for n≥4, is the family of all triangles through one vertex. There are exactly n such families, and they form a single symmetry orbit; for n=3 there is one triangle.

This is the source's matroid unique-union notion, not a graph edge decomposition into cycles. The original authors already construct the cone families; the contribution is the rigidity theorem excluding every other cycle system.

**Proof:** entirely mathematical, using the unique perfect matching of triangle incidence against any spanning-tree complement, pendant bridge rigidity in link graphs, a binary one-hot path projection classification, and induction. No computational assumptions.

- [Paper (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Independent internal mathematical audit](audit.md)
- [Primary-source and prior-art comparison](prior-art.md)
- [Checksums](SHA256SUMS)

The proof passed an independent claim-first reconstruction and an exact subsequent internal AI cold audit. This is not external peer review, a formal Lean proof, or an exhaustive priority guarantee. A targeted conventional literature and direct public archive search found no matching prior answer as of December 23, 2026.

Original source: [arXiv:2509.11460v1](https://arxiv.org/abs/2509.11460v1), Section 6.1, Question 6.3, printed page 22. Existing cone construction, contraction, and connected-matroid circuit theorems are credited explicitly. The result does not classify cycle systems of arbitrary graphs or generalized/fibre systems.

Reproduce PDF: run `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice from this directory. Verify packet integrity with `sha256sum -c SHA256SUMS`.