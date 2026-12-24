# Simultaneously critical limited-service polling: zero switch times

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Answers the two-queue zero-switch-over Poisson-input part of Boon–Winands 2022 Problem 2: full stationary path limit, Brownian workload and moving-interval composition, unique stationary law and explicit exponential approximation rate. Fixed service limits, class-specific strictly positive finite-second-moment service. Positive switching is addressed separately in the companion; general renewal input remains open. GPS/extended Skorokhod theory credited.

- [PDF manuscript](paper.pdf) · [exact LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry/line-breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex`.
