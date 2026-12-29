# PT-symmetric perfect state transfer: all balanced phase words

**Status:** Complete proof of the stated generic Hankel profile and phase-word existence theorem. Two independent internal mathematical audits passed; not externally peer-reviewed or fully Lean-formalized. Novelty is provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Internal audit](AUDIT.md)

An ordered sign word is realizable by some scalar mirror-symmetric real tridiagonal perfect-state-transfer chain if and only if its signs are balanced. A generic Hankel-minor classification for all sign patterns gives an explicit polynomial-diameter integral spectrum in every feasible word, and non-Hermitian examples in every dimension n≥3, including even square sizes not covered by the source's particular construction. This is a finite-dimensional mathematical theorem, not a claim for hardware, arbitrary fixed spectra, or a new chain-reconstruction formula.

The exact fixed-spectrum criterion and reconstruction from Derevyagin et al. arXiv:2612.36223v1 Proposition I.5 and Theorem III.4 are credited, along with source special constructions. This is a classification/extension of the source, not a named conjecture resolution. Rolling 90-day and 24-month/historical equivalent-term searches, own repository and live WRS direct gate on December 29, 2026 found no equivalent stated classification; no absolute priority claim.

Compile twice with pdflatex. Source SHA-256 efd07ecaa26ce5114e4e590c304b492177da9abcf4d43a704ca26c1f745e5621; PDF SHA-256 3f7a077f3d2c531049cef275743054bfbcc58d4e810c35a5e0cd156a2b45effd; five pages visually inspected.

## Formal verification (scoped)

[Lean proof and reproduction](Lean/HankelAlgebra/README.md). Actual signed Hankel minor formula, general rectangular Cauchy–Binet, exact complement and forced-vanishing window. 24 declarations; generic nonvanishing and spectrum realization remain prose.
