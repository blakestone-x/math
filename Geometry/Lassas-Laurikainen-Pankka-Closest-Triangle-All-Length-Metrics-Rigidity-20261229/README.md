# Exact similarity rigidity for all length metrics from shortest triangle comparisons

**Status:** Complete strongest theorem in stated length-space scope; independent internal mathematical audits of both the full equality argument and one-sided strict companion. Not externally peer-reviewed or fully Lean-formalized. Novelty provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Audit](AUDIT.md) · [Shorter direct geodesic proof](Geodesic-Alternate/manuscript.pdf)

If d and e are any two length metrics on the same set and every strictly shortest side of a d-triangle is a weakly shortest side for e, then e is a single positive scalar multiple of d. No completeness, properness, finite dimensionality, unique geodesics, or actual attainment of shortest paths is assumed. Thus ties and reverse comparisons need not be supplied.

This extends Lassas–Laurikainen–Pankka arXiv:2612.14901v1's Riemannian rigidity. The source semiballs, comparison relation and smooth reconstruction results are credited. Near-shortest first-exit chains, common metric topology and radial ratios from scalar distance-function derivatives allow passage from geodesic to all length metrics. No arbitrary non-length metric, noisy inverse bound, or reconstruction algorithm claim.

Current primary, historical/24-month/90-day equivalent-term, own repository and live WRS searches on December 29, 2026 found no exact theorem in this generality. Priority remains provisional. Compile twice with pdfLaTeX. Source SHA-256 f2562a382cb0660adb60391abd48c4ea09595c0f4431bf2e836244c415f9b1b2; PDF ee7eb91127b2f05d50ce8b3fd889e532aa8725c76e71228f9076fc5ee939538b. Six pages individually visually inspected.

## Formal verification (scoped)

[Lean proof and reproduction](Lean/FiniteMetricCore/README.md). Actual triangle comparison, finite chain/radial estimates, topology modulus and terminal speed inequality. Nine declarations checked independently. Full length-space similarity remains prose.

## Quantitative inverse stability

[Companion proof and audit](Quantitative-Inverse-Stability/README.md). Normalized geodesic metrics admit a universal one-sided Hölder inverse estimate without assumed common topology or bilipschitz comparison. Sharper known-K estimate; no optimal exponent claim.
