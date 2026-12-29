# All-dimensional curved copulas: maximum law and minimum singular mass

**Status:** Complete proof in the arbitrary unequal atomless marginal class, two independent internal mathematical audits. Not externally peer-reviewed or fully Lean-formalized. Novelty provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Audit](AUDIT.md)

Given arbitrary atomless marginal laws μ_i with CDFs F_i and a desired max law ν with CDF F, feasibility holds exactly when F≤min F_i and ν≤Σμ_i as measures. Among all couplings with these marginals and maximum law, both the minimum probability of a tie at the maximum and the minimum singular mass relative to the product measure equal ν({t: at least two F_i(t)=F(t)}). A single coupling attains both. The paper includes the curved copula form under homeomorphic transformations.

The proof uses equality-set signed measure identities, a measurable winner allocation and strictly ordered residual quantiles, followed by countable product patchwork on unique-max boxes. Ouyang–Zhang arXiv:2612.42511v1's bivariate result, equality-set lemma and curve-mass formula, earlier equal-margin all-dimensional copula work and patchwork methods are prior. No bivariate-first novelty, general nonmonotone curve, arbitrary atoms or other order statistic claim.

Historical/24-month/90-day equivalent-term, current primary, own repo and live WRS checks on December 29, 2026 found no exact theorem in the stated all-dimensional unequal atomless class. Novelty remains provisional.

Compile twice with pdfLaTeX. Source SHA-256 b76cffb22a82015554569e241667215c57ac3f992ce98372d411b4e5cfc15088; PDF SHA-256 e1bad115e22e51e10c9567c94189b9e014ee164287a833914da1c84be0e02ea7. Five pages individually visually checked.
