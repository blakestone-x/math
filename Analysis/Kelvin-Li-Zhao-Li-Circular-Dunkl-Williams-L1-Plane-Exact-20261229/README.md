# Exact circular Dunkl–Williams constant of complex ℓ1²

**Status:** Complete scoped resolution of the first explicit open problem in [Li–Zhao–Li, arXiv:2612.38658v1, Section 7](https://arxiv.org/abs/2612.38658), independently audited twice, exact supplementary algebra checks passed. No external peer review or absolute priority claim.

**Theorem.** Their proposed lower bound is sharp:
`DW_C(ℓ1²(C)) = (1+d*)√(2−d*²) = √((71+17√17)/32)`,
where `d*=(√17−1)/4`. The exact maximizing radius is `1−d*²`. The paper also determines the sharp fixed-radius quotient for every interior radius and all maximizing unit pairs up to coordinate permutations and phases. In particular the source's lower-bound witness family is the unique interior optimizing family, with the specified imbalance.

**Mechanism.** Represent the circular maximum by a real Minkowski sum of two ellipses. Replace the second ellipse by a support segment while preserving the outer maximum and reducing the inner radius, then normalize by log-scale convexity. A two-parameter trust-region expression has incompatible derivative ratios at any interior stationary point, forcing a perpendicular-axis boundary configuration. Its exact scalar optimization yields the formula.

**Verification.** Two independent analytic nonauthor reconstructions passed, including all fixed-radius and equality cases. Author exact BigInt diagnostics: 14,641 rational squared-quotient bounds, 5,445 branch joins and 1,280 derivative-ratio monotonicity identities, all passed. These corroborate the algebra; the upper bound is analytic.

**Attribution and limits:** Source definition, dual support formula, general universal bound, exact lower witness and lower value are credited explicitly. The result concerns complex two-coordinate ℓ1 and circle maxima only, not general complex L1, higher dimensions, finite circular means, classical or phase-orbit Dunkl–Williams constants, or the other source questions.

[Manuscript](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact checker](checker.js)
