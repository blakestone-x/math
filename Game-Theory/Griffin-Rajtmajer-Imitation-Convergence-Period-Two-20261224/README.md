# Proportional-success imitation dynamics: period two for every learning rate

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Refutes Griffin–Rajtmajer–Squicciarini–Belmonte 2019 Conjecture 2 outright, and the initialization-uniform learning-rate threshold interpretation of Conjecture 1. A fixed symmetric negative-semidefinite integer 3×3 payoff matrix on a fixed three-vertex path has a strictly interior exact period-two orbit for every α∈(0,1). The orbit depends on α; no refutation of an initialization-dependent rate or the separate unbiased RPS question.

- [PDF manuscript](paper.pdf) · [final LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry and line breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex`.
