# Infinite Voronoi cells in transitive graphs: hyperbolicity and maximal-cell dichotomy

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

The 2013 Finucane Question 7 is answered: for an infinite, connected, locally finite vertex-transitive graph, unboundedly many weak Voronoi cells can simultaneously be infinite if and only if volume growth is not linear. In the nonlinear case arbitrarily separated sites can have an infinite common intersection of their cells. In the linear case the maximum is exactly two for sufficiently separated sites.

For hyperbolic graphs, the survival number is infinite precisely when the boundary is infinite; the elementary two-boundary case has survival number two. The original literal hyperbolicity implication has the elementary line counterexample. The corrected hyperbolicity branch of Question 3 is resolved, not the broader divergence-rate question. Ties belong to every minimizing cell as in the original definitions; no claim for arbitrary disjoint tie-breaking.

- [Final PDF](paper.pdf) · [Final LaTeX](paper.tex) · [Frozen audited source](frozen-audited.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Final finite-boundary delta audit 1](FINAL-DELTA-AUDIT-1.md) · [delta audit 2](FINAL-DELTA-AUDIT-2.md)

The finiteness/growth prerequisites and sphere-covering characterization are credited to the source. Prior searches included direct author/name/ID and alternate terminology across conventional literature, WRS, and APW; no exact matching result located. Verify packet integrity using `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF typesetting: `paper-layout.tex` differs only by geometry and line-breaking settings. Compile `pdflatex -jobname=paper paper-layout.tex` twice.
