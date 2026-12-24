# Shared-phase characteristic polynomial of Ewens permutation matrices

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Answers the 2014 Dang–Zeindler common-Haar-phase multivariate CLT using their cycle-by-cycle log convention. Fixed-angle correlations are zero for irrational angular differences and 1/q² for rational denominator q; moving rational resonances interpolate by polynomial scale. Prior marked-cycle/Feller theory and Bahier's fixed-arc imaginary-increment and single shrinking-arc counts are explicitly credited. Not principal log of the full polynomial, non-Haar phases, or all mesoscopic multi-arcs.

- [PDF manuscript](paper.pdf) · [exact LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)
- [Frozen audited source](frozen-audited.tex) · [Attribution delta audit 1](DELTA-AUDIT-1.md) · [delta audit 2](DELTA-AUDIT-2.md)

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance is claimed.

PDF source `paper-layout.tex` adds only geometry and line breaking. Compile twice with `pdflatex -jobname=paper paper-layout.tex`.
