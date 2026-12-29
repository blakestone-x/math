# All-dimensional curved copulas: maximum law and minimum singular mass

**Status:** Complete proof in the arbitrary unequal atomless marginal class, two independent internal mathematical audits. Not externally peer-reviewed or fully Lean-formalized. Novelty provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Audit](AUDIT.md)

**Priority correction (29 December 2026):** Jonathan Ansari, [arXiv:2610.30642v1](https://arxiv.org/abs/2610.30642), Theorem 1 and Corollary 2 (22 October 2026), already established the exact max-law feasibility condition F≤min F_i and ν≤Σμ_i for arbitrary distributions, even with atoms. The source also gives the basic measurable decomposition and quantile construction. We do not claim novelty for feasibility or curved-section existence. Given atomless marginal laws, our distinct candidate is the exact attained minimum singular and maximal-tie mass. Among all couplings with these marginals and maximum law, both the minimum probability of a tie at the maximum and the minimum singular mass relative to the product measure equal ν({t: at least two F_i(t)=F(t)}). A single coupling attains both. The paper includes the curved copula form under homeomorphic transformations.

The proof uses equality-set signed measure identities, a measurable winner allocation and strictly ordered residual quantiles, followed by countable product patchwork on unique-max boxes. Ouyang–Zhang arXiv:2612.42511v1's bivariate result, equality-set lemma and curve-mass formula, earlier equal-margin all-dimensional copula work and patchwork methods are prior. No bivariate-first novelty, general nonmonotone curve, arbitrary atoms or other order statistic claim.

Historical/24-month/90-day equivalent-term, current primary, own repo and live WRS checks on December 29, 2026 after the additional Ansari correction, no exact minimum singular/max-tie mass theorem was identified in the stated all-dimensional unequal atomless class. Novelty of that scoped minimum remains provisional. The manuscript and source have been corrected; see [explicit priority update](PRIORITY-UPDATE.md).

Compile twice with pdfLaTeX. Source SHA-256 7fefc4fdbee6cdae735616034a60b3eee011e68ae841824d7e97edca57c471b4; PDF SHA-256 eceaae23194fb8ec18b1112127c20fe40700813f6a5f7a4c785976c103f57cc8. Five pages individually visually checked.

## Formal verification (scoped)

[Lean proof and reproduction](Lean/WinnerAllocation/README.md). Twelve literal finite winner-allocation and tie/saturation identities checked in two clean runs. The continuous measure identity, disintegration and patchwork remain prose.

## Arbitrary atomic marginals

[General minimum-singular-mass companion](Arbitrary-Atomic-Marginals/README.md). Exact singular and diffuse maximal-tie minimum for arbitrary distributions and CDF-track copulas; basic feasibility and allocation already prior Ansari, no ordinary atomic-tie minimum.
