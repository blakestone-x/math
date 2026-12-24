# Fault-Tolerant Path: sharp path-length threshold in acyclic graphs

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Polynomial for path length ≤2 with arbitrary positive weights; W[1]-complete for unit-cost simple DAGs with path length ≤3, even each first internal vertex has outdegree two and unique endpoint pair, deterministic ETH lower exponent √k. Generic depth-three hardness is a direct corollary of the source's Biclique core, explicitly credited; the separate general-DAG proof has stronger k-linear exponent. The specific incidence restriction and threshold are the distinct candidate.

- [PDF manuscript](paper.pdf) · [final LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Frozen audited source](frozen-audited.tex) · [Attribution delta](DELTA-AUDIT-1.md) · [checker](checker.py).

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry and line breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex`.
