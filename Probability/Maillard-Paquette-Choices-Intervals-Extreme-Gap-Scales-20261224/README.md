# Largest gaps in interval splitting with choice: sharp scales

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Max-k largest gap satisfies nL_n/log n→1/k almost surely; min-k k>1 has tight rescaled gap bounded away from zero in probability, all positive moment orders and almost sure exponent −1/k. Extends the latter to comparable power upper tails. **Credit:** original Lemma 5.2 already proves the one-sided min-k almost-sure upper exponent under its derivative assumption, and source empirical distribution convergence is used for max-k. Distinct contribution is the exact max constant, matching min lower exponent, sharp tail/moment orders and derivative-free extension; no min limiting distribution.

- [PDF manuscript](paper.pdf) · [exact LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)

The two independent audits reconstruct the stopped empty-arc argument and fragmentation potential. Verify packet integrity with `sha256sum -c SHA256SUMS`. No external acceptance is claimed.

PDF source: `paper-layout.tex` adds geometry and line breaking only, with any explicit attribution correction noted below. Compile `pdflatex -jobname=paper paper-layout.tex` twice.

PDF source carries the explicit prior attribution clarification before the theorem; proof text is unchanged.
