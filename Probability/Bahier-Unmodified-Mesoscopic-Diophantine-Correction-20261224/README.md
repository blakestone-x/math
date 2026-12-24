# Unmodified Ewens permutation matrices: correction to mesoscopic mean and variance

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

For every fixed irrational angle and every mesoscopic width, the missing one-sided Diophantine term gives corrected asymptotics for mean and variance, with explicit globally nonincreasing Liouville widths showing the previously claimed logarithmic variance scale fails by an unbounded factor. The variance clause of Bahier 2019 Theorem 3(2) is false as stated in the latest arXiv; the actual-standard-deviation CLT in that theorem is valid. The explicit deterministic logarithmic-scale CLT in Theorem 26 is false. The published Bahier 2020 ALEA Proposition 1.2 repeats unrestricted mean and variance and both fail in the example. The actual-variance CLT remains valid, also for moving angles; a joint covariance criterion is supplied. This is an internally audited candidate correction, not an external erratum or claim that the author has accepted it. Haar-modified ensemble separate.

- [PDF manuscript](paper.pdf) · [final exact LaTeX](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Frozen originally audited source](frozen-audited.tex) · [independent derivation](INDEPENDENT-DERIVATION.md) · [source-scope delta audit 1](DELTA-AUDIT-1.md) · [delta audit 2](DELTA-AUDIT-2.md)

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry and paragraph line breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex` (explicit additional source credit if noted).
