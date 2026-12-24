# Fault-Tolerant Path: W[1]-hardness on directed acyclic graphs

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Answers Bentert–Fomin–Golovach–Morelle exact DAG parameter-k question: W[1]-hard with positive integer weights and even unweighted DAGs; ETH excludes f(k)|I|^{o(k)} matching known XP exponent order. Scope as in the source: actual positive integer FTP weights, not its broader general graph-weight preliminaries. No fixed-k arbitrary cyclic digraph claim.

- [PDF manuscript](paper.pdf) · [exact final LaTeX](paper.tex)
- [Independent mathematical audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Frozen source](frozen-audited.tex) · [source wording delta audit](DELTA-AUDIT-1.md).

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry and line breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex`.
