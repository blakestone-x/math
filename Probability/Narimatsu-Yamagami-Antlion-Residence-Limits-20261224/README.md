# Antlion random walk: residence-time limits and memory crossover

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

For every fixed memory parameter below one and nondegenerate sign bias, asymptotic residence mean and variance plus a CLT; fair near-one asymptotic variance (1−α)σ²→log(2)/2, and local-to-unity OU occupation limit including Brownian arcsine. The source's exact early/binomial cases and He’s prior stationary Gaussian discrepancy work are credited. No all-parameter finite-time occupation distribution claimed.

- [PDF manuscript](paper.pdf) · [exact LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)

The independent audits reconstruct the lacunary small-ball, mixing, covariance and functional limit arguments. Verify packet integrity with `sha256sum -c SHA256SUMS`. No external acceptance is claimed.

PDF source: `paper-layout.tex` adds geometry and line breaking only, with any explicit attribution correction noted below. Compile `pdflatex -jobname=paper paper-layout.tex` twice.
