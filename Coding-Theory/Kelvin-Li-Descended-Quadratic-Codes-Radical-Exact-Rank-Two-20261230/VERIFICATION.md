# Verification summary

Two independent nonauthor analytic reviews passed the core index scaling, support averaging, weighted-column model, high-level bounds, radical transfer and anisotropic essential hierarchy. Two independent nonauthor analytic reviews also passed the split rank-two companion. The reviews checked characteristic two, the injective positive-rank restriction, endpoint dimensions, all allowable subgroup indices, exact quotient fiber counts, simultaneous coordinate-intersection minima, middle-range full-axis saturation, and the high-range three-coordinate inclusion-exclusion bound. The binary polar-zero case is treated only with its actual smaller code dimension, not the nominal positive-rank parametrization.

## Executable diagnostics

The original author checkers, retained without replacing them by reconstructed scripts, are included separately:

- `checker-core.py`: 13 finite-field fixtures, 1,322,873 exact additive subspaces and 1,379,745 per-index weighted-intersection comparisons. It includes nontrivial (p=3,e=3,N=2) scaling and both primed and unprimed models, together with anisotropic maxima and radical transfer where the base fixture is available. No mismatches reported.
- `checker-split.py`: six split fixtures over (q=2,3,4,9), including radical cases, 476,912 exact additive subspaces and 477,152 per-index weighted-intersection/scaling comparisons. No mismatches reported.

Both runs are author computational diagnostics; the analytic reviewers did not independently rerun these scripts. The test suites overlap, so their counts are not combined into a larger disjoint total. Reproduce using Python 3; no third-party library is required. Exhaustive enumeration is not the proof.

## Prior and boundaries

Direct primary source arXiv:2612.41638v1, dated December 25, 2026, was checked, including Section 2.2's effective rank, Section 4.1 subgroup conditions, the full-group master formula and Remark 4.4. Older Xie–Ouyang–Mao 2023 construction, classical generalized weights/repetition/averaging, and related Li–Sha–Sun bivariate results (arXiv:2512.14073v2) are credited. Targeted recent-90-day and older primary searches, exact canonical-source and semantic checks, and available registry searches found no matching full scoped univariate hierarchy; priority is provisional. No external expert review or formalized proof claim.