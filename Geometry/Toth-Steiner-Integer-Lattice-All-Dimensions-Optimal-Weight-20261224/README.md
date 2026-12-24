# Tóth's Steiner integer-lattice spanner question in all dimensions

**Status:** candidate research, two independent internal mathematical audits passed. Not peer-reviewed or Lean-formalized; research priority provisional.

Candidate complete answer to Tóth 2024 §7 lattice Steiner problem: Θ_d(n^d min(n^{d+1}, ε^{-(d²−1)/(2d)})) for n per side, fixed d≥2. Lower via many primitive directions with transverse separation and disjoint angular corridor charges; upper from the geometric grid construction. Ordinary graph higher dimensions remain open.

- [Manuscript PDF](paper.pdf)
- [Exact audited source](paper.tex)
- [Audit 1](AUDIT-1.md)
- [Audit 2](AUDIT-2.md)
- [Audited all-dimensional unit-cube upper companion](https://github.com/blakestone-x/math/tree/b0105b90b10106639ebc68537c427de3bd5af3d3/Geometry/Toth-All-Dimensional-Minimum-Weight-Steiner-Spanners-Unit-Cube-20261224)

Reproduction: compile paper-layout.tex twice with pdfLaTeX; it differs from paper.tex only in layout. Verify file identities using SHA256SUMS.

- [Third independent audit and alternative Minkowski argument](AUDIT-3.md)
