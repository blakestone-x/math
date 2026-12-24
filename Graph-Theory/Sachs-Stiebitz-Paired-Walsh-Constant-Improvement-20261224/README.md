# Sachs–Stiebitz threshold: improved even-exponent construction

**Status:** independently internally audited mathematical theorem; priority provisional; not externally peer reviewed or Lean-verified.

The independent square-root-order result improves to an even-exponent upper coefficient of 3/2 rather than 2 via a signed 16-point seed and an exact two-bit quadratic Walsh lift; the odd-exponent upper coefficient stays √2. Highest-bit shifts reduce the degree while preserving injectivity. He’s earlier disproofs, max-six nonnegative base seed, linear amplification and odd-cyclic parity lift are credited. This does not claim exact leading optima or a stronger base nonnegative seed.

- [PDF manuscript](paper.pdf) · [LaTeX](paper.tex)
- [Independent mathematical audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Frozen audited source](frozen-audited.tex) · [Attribution audit](ATTRIBUTION-AUDIT.md) · [Final scope audit](FINAL-SCOPE-AUDIT.md)

The two mathematical audits and attribution/scope diff audits verify the frozen proof and exact final wording. The underlying matched-order theorem is in [the companion](../Sachs-Stiebitz-Optimal-Order-Threshold-20261224/README.md). Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance is claimed.

PDF typesetting: `paper-layout.tex` differs from the exact source only by geometry and line-breaking settings; compile `pdflatex -jobname=paper paper-layout.tex` twice.
