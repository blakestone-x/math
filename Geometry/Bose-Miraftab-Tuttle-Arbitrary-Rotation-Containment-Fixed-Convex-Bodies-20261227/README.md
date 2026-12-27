# Arbitrary rotations and two-point containment

**Status:** four separately scoped, independently audited mathematical proofs, motivated by [Bose–Miraftab–Tuttle §8](https://arxiv.org/pdf/2611.08835). No external peer review or settled priority. The exact triangle answer and parabola idea were already proved in [TrueTuring's Dec 9 Lean dossier](https://the-omega-institute.github.io/trureturing-mdbook/Problems/bose-2026-triangle-containment-arbitrary-rotation.html). [Bárány–Larman 1990](https://www.renyi.hu/~barany/cikkek/37.pdf), Thm3 p376, already shows planar pair isolation for an infinite sample by ellipses of **unrestricted aspect ratio**. Our ellipse result holds for every fixed noncircular eccentricity, on every finite cocircular sample; it is not the earlier unrestricted-class result.

- [All convex bodies having a nontrivial flat face; a fixed strictly convex example](paper.md), [audit A](flat-smooth-audit-a.md), [audit B](flat-smooth-audit-b.md).
- [Smooth single-flat-point companion](smooth-one-flat.md), same two audits.
- [Every fixed noncircular ellipse](ellipse.md), [audit A](ellipse-rotation-audit-a.md), [audit B](ellipse-rotation-audit-b.md).
- [Rotation-only infinite VC dimension of one smooth centrally symmetric uniformly positively curved near-disk body](rotation-only.md), same two audits. All subsets are realized by closed-set membership, with selected points on the boundary; no analytic-body infinite-VC claim.

Exact pair isolation negates a universal positive additional-point guarantee for these shape classes. Disk homothets retain their known positive guarantee. Frozen proof text labels precede the linked audits. Generalizations are one research program, not separate triangle resolutions.

## Full analytic classification

[Analytic disk-only theorem](analytic-classification.md): for every nondisk planar convex body with regular real-analytic boundary, an arbitrarily large finite sample along a sufficiently short circular arc admits exact pair isolation by positive similarities. Includes zero-curvature points. Disks are the only analytic shapes retaining a known positive asymptotic guarantee. [Independent audit A](analytic-audit-a.md) and [audit B](analytic-audit-b.md) both passed global uniqueness, bifurcation, equality of distant maxima and angle coverage. Classical symmetry-set, medial-axis and tangent-circle bifurcation ideas are related prior; the claimed contribution is the global arbitrary-rotation containment classification, not those classical mechanisms. General smooth nonanalytic bodies are not fully classified. No settled priority.


[Actual ellipse pair-isolation Lean theorem](Formal-Ellipse/README.md) independently replayed: 25 standard-only checks, including exact contacts and actual topological boundary. This does not formalize the general analytic or infinite-VC results.


[Actual rotation-only coding/shattering Lean theorem](Formal-Rotation/README.md) independently replayed: 50 standard-only checks, including explicit smooth realization, frontier and signed-curvature bound; final geometric convexity bridge remains prose.
