# Verification

Status: **two independent analytic PASS reviews** of the nonbinary theorem and its integer-alphabet generic parameter corollary, December 31, 2026. This is an analytic proof, not a numerical or machine-formalized result.

Reviewer 1 (root independent): reconstructed compact return geometry, telescoping counts, count–mass sandwich, positivity of density, two-word return, Feller stationary smoothing and compact entropy contradiction, dimension and local dimension conclusions.

Reviewer 2 (independent stitching reviewer): separately reconstructed all these steps, and directly checked the primary hypotheses of Shmerkin Theorems 6.2 and 9.2, analytic nondegeneracy of the digit family, the block exponential-separation reduction, and the projection entropy identities of Feng–Hu and Jordan–Rapaport.

## Primary-source checks
- Li–Zhao, [arXiv:2612.48200v1](https://arxiv.org/abs/2612.48200v1), Dec 30 2026, source binary base 3/2 and source Markov mechanism credited.
- [Feng–Hu](https://arxiv.org/abs/1002.2036), Definition 2.1/Theorem 2.8; [Jordan–Rapaport](https://arxiv.org/abs/1908.00271v2), Theorem 1.1; [Shmerkin](https://arxiv.org/abs/1609.07802), Theorems 6.2 and 9.2; [Hochman](https://arxiv.org/abs/1212.1873); [Baker](https://arxiv.org/abs/1210.8397), Theorem 1.1. These are direct mathematical dependencies, not new claims.
- [Feng–Sidorov](https://arxiv.org/abs/0902.0488), [Kempton](https://arxiv.org/abs/1307.2091): earlier growth and typical-fiber literature, credited.
- Canonical binary predecessor was directly read at [immutable commit 1622e0f6](https://github.com/blakestone-x/math/tree/1622e0f6ee01779aa895f4befa7ba6d56408ffaf/Fractal-Geometry/Kelvin-Li-Zhao-All-Beta-Expansion-Fibers-Sharp-Dimension-Uniform-Prefix-Rates-20261231). The present theorem requires M≥3; binary results are explicitly excluded from the novelty statement. Relevant live repository categories were recursively searched without truncation, both index/archive metadata checked, and focused rolling recent and older literature/registry searches found no exact nonbinary result. These are not exhaustive priority certification.

## Reproduce analytically
Read Sections 2–4 of the manuscript. Critical identities to check: telescoping `L_n≤1+(M−1)nD_n`, conditional uniform word entropy at least one, `h−a=mχ`, relative entropy of the smoothing law uniformly bounded despite positive mass in sets of vanishing Lebesgue measure, and uniform all-length prefix growth after concatenation. Boundary values use the first positive digit contribution, not uniform interior estimates.

No Lean status or external peer review is claimed.
