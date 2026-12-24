# Subcritical random graph susceptibility: covariance-polynomial conjecture

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Proves Janson–Łuczak Conjecture 5.11 (2008) that the asymptotic covariance polynomials coincide for every pair of powers. Elementary Doob moment recursion gives fourth and all fixed even centered moments for polynomial-growth component-additive statistics with independent heterogeneous probabilities ≤c/n, c<1, yielding fixed-density mixed Gaussian moment convergence. Source anticipated fourth moment sufficiency, explicitly credited; no near-critical all-moment result.

- [PDF manuscript](paper.pdf) · [exact LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry/line-breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex`.
