# Tóth's unit-cube Steiner spanner problem in every dimension

**Status:** candidate research, two independent internal mathematical audits passed. Not peer-reviewed or Lean-formalized; research priority provisional.

Complete ambient total-weight candidate for every fixed d≥2: worst and expected optimum Θ_d(min(n², ε^{-(d²−1)/(2d)} n^{(d−1)/d})); addresses Tóth 2024 §7 and Aldous–Lando planar Steiner exponent questions. Bhore et al directional transform and Tóth no-Steiner worst bound credited. v3 typo-only delta, no mathematical change.

- [Manuscript PDF](paper.pdf)
- [Exact audited source](paper.tex)
- [Audit 1](AUDIT-1.md)
- [Audit 2](AUDIT-2.md)

The second audit reviewed mathematical v2; the first audit includes a v3 delta confirming the sole removal of a stray display closer. The mathematical text is unchanged.

Reproduction: compile paper-layout.tex twice with pdfLaTeX; it differs from paper.tex only in layout. Verify file identities using SHA256SUMS.
