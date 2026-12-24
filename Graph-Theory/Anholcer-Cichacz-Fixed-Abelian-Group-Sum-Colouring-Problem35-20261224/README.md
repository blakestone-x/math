# Fixed finite abelian group-sum colouring: exact admissible groups

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Answers Anholcer–Cichacz 2016 Problem 3.5: for χ=2^q and group-sum chromatic χ+1, exactly all non-elementary abelian groups of order χ permit the coloring, while the elementary group does not. More generally, exact parity-color criterion via quotient by doubles and fibre size for arbitrary finite abelian order; bipartite components explicit. Source's universal group chromatic theorem and zero-sum lemma and He’s independent infinite-palette result for Problem3.4 credited. No other source problem claim.

- [PDF manuscript](paper.pdf) · [final LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry and line breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex`.
