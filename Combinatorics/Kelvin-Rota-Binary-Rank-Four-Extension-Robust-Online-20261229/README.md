# Online binary rank-four Rota prefixes robust to arbitrary matroid extensions

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For sequentially revealed bases of a rank-four binary-representable matroid prefix, an irrevocable placement of the second basis (before seeing the third) allows placement of every third basis such that the fourth can be **any** basis of **any** rank-preserving matroid extension. The certificate uses triangular exchange witnesses already present in the original revealed prefix, not new elements of the extension.

A square-block flag transfer combines the rank-four primitive with existing rank-one, rank-two and rank-three mechanisms; in particular the specified block schedules yield online strategies at arbitrarily high ranks under the stated grade representability hypotheses.

Earlier ordinary rank-four Rota, prior rank-five online binary result, [Ercan](https://arxiv.org/abs/2612.11136), Farhat rank-three flags and Davis transfer are credited. Correia's fixed-binary rank-five full text could not be retrieved, so no absolute priority claim over its extension scope. No general Rota conjecture or arbitrary-field rank-four strategy claimed.

Two independent audits passed. Run `node checker.js` for the complete exact finite certificate and 51-row strategy table.

**Reviewed extension:** [Adaptive five-column completion](Adaptive-Five-Column/README.md), including paired rank-four/singleton grades and a single rank-four grade in every rank n>=20. No fixed omission schedule claim.
