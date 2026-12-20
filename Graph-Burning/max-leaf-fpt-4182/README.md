# Maximum-leaf Graph Burning: review packet

- [Proof and exact scope](theorem.md)
- [Six-page review manuscript](manuscript.pdf)
- [Standalone LaTeX source](manuscript.tex) and [BibTeX records](references.bib)
- [Finite geometry checker](check.cjs)

The manuscript includes the deleted-capacity gap lemma and its proof in an appendix. To rebuild with a standard TeX Live installation, run `latexmk -pdf manuscript.tex` (or compile twice with pdfLaTeX). The diagram is native TikZ, and the reference list is included in the standalone source. Run `node check.cjs` to replay the small-case comparisons; that script checks the reductions, not the running time of an ILP implementation.

The PDF was typeset and all six pages were reviewed. SHA-256: `30f3d9c5a60fde07a54802aeaa99bdb9f80560d0cc322f22ddeef1694c794603`. Internally audited research manuscript; not submitted or externally peer reviewed. Ordinary burning only; disconnected graphs with unbounded zero-count isolates are outside the claimed parameterization.
