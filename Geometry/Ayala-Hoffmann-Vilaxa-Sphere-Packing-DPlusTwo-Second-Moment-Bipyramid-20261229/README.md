# Minimum second moment of d+2 equal spheres: exact analytic bipyramid theorem

**Status:** Complete sharp theorem and equality classification; two independent internal mathematical audits. Not externally peer-reviewed or fully Lean-formalized. Novelty provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Audit](AUDIT.md)

For d+2 unit spheres with centers in R^d and mutual distances at least two, the source-normalized minimum second moment is d+1+2/d. For d≥3 equality uniquely gives a regular (d−1)-dimensional simplex equator with two opposite poles (up to Euclidean isometry). In d=2 the minimizers are feasible side-two rhombi with both diagonals at least two, not a unique square. The proof is an elementary affine dependence inequality and exact equality reconstruction.

Ayala Hoffmann–Vilaxa arXiv:2612.45060v1 Theorem 9.5 already establishes the d=3 five-sphere value 14/3 and uniqueness by verified computer-assisted methods; our d=3 part is a short analytic alternative, not first resolution. The planar packing literature and known sphere-cluster geometry are prior. The additional proposed scope is the general d≥4 sharp theorem. No general optimal n or fixed-radius spherical code claim.

Historical, 24-month/90-day, direct source, own and live WRS checks on December 29, 2026 found no exact d+2 theorem for all d≥4; priority remains provisional. Compile twice with pdfLaTeX. Source SHA-256 a904944de2c6294651c7ad097d9ea7ae714ed8b7dd8eec6a15ed8e42e4f4a31a; PDF SHA-256 b2d5107ab7d16d2da6174528d982f397fb7bcb89453af49fca700a36c0eafe06. Three pages individually visually inspected.

**Formal verification:** [actual sharp lower bound and explicit attainment in Lean](Lean/SharpMoment/README.md), 17 declarations and separate importer. Full uniqueness classification remains prose.
