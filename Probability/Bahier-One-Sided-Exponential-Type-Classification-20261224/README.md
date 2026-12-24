# Bahier mesoscopic corrections: exact one-sided exponential approximation criterion

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Determines exactly when the original unrestricted fixed-irrational formulas and deterministic log-scale CLT hold for every width: finite upper-sided exponential approximation exponent, equivalent to an odd-convergent growth criterion. Gives sharp A=1+log⁺(1/(δQ))/Q+o(1), liminf 1 and limsup 1+β₊, with monotone counterexamples for every excluded angle. Actual-variance CLT remains valid. [Companion correction](../Bahier-Unmodified-Mesoscopic-Diophantine-Correction-20261224/README.md). Classical Legendre and prior two-sided exponential type theory credited. No Haar-modified claim.

- [PDF manuscript](paper.pdf) · [exact final LaTeX](paper.tex)
- [Independent mathematical audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Exact finite identity checker](checker.py), run with Python.

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry and line breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex`.
