# Mobile Cartesian span one: complement connectivity characterization

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Answers Cartesian clause of Taranenko Problem 7.4: connected graphs of at least two vertices have mobile Cartesian span one exactly when their complement is disconnected, with linear-time test. Direct (active) version characterized only on nontrivial joins and connected bipartite graphs. Unrestricted direct clause remains open. Gallai graph and modular decomposition prior credited.

- [PDF manuscript](paper.pdf) · [exact LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Exact finite checker](checker.js), run with Node.js.

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance is claimed.

PDF source `paper-layout.tex` adds only geometry and line breaking. Compile twice with `pdflatex -jobname=paper paper-layout.tex`.
