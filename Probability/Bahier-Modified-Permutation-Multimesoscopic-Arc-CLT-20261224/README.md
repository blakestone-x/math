# Modified Ewens permutation matrices: multimesoscopic arc CLT and covariance criterion

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Answers Bahier's 2019 Remark after Theorem 26 for Haar-modified permutation matrices. Gives bounded-error explicit logarithmic endpoint covariance, all Gaussian subsequential limits, a necessary and sufficient covariance convergence criterion, and a counterexample to unconditional joint convergence even for nested fixed-start arcs. Prior fixed and single shrinking arc results credited. Distinct unmodified ensemble not covered.

- [PDF manuscript](paper.pdf) · [final exact LaTeX](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds only geometry and paragraph line breaking; compile twice with `pdflatex -jobname=paper paper-layout.tex` (explicit additional source credit if noted).
