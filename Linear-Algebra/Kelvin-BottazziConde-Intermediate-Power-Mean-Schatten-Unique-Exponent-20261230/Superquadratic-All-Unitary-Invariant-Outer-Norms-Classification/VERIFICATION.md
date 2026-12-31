# Verification and scope

## Analytic checks

- The full theorem for arbitrary unitarily invariant outer norms is supported by separate independent nonauthor analytical reviews from the coordinator and flagship reviewer. Both checked the nonsmooth support-functional proof, rank-one (p)-flat perturbation, the sharp exponent comparison (p/(p-1)<2), and pair concentration with an arbitrary fixed diagonal complement. A separately developed Alexandrov proof was also independently reviewed and cross-checked by both authors; cross-audits are not counted as sole nonauthor certification.
- The direct real (2×2) Schatten Hessian argument passed independent reviews by the coordinator and prior-recovery referee, including the (C^2) decomposition at a rank-one matrix for every (p>2), simple positive eigenvalues, the (q=∞) case, and strict midpoint witnesses.
- The separate (3×3) large-entry proof passed independent coordinator and prior-recovery reviews, including exact block matrices and both finite-exponent asymptotics. Strict weighted AM–GM supplies its row witness without an asymptotic Hessian assumption.
- All proofs are analytic for arbitrary real (p>2); no numerical experiment, exhaustive search, or Lean formalization is needed or claimed.

## Primary and earlier scope

The current primary source is [Bottazzi–Conde arXiv:2612.45539v1](https://arxiv.org/html/2612.45539v1), especially Theorem 2.1, Proposition 4.2, Equation (4.6), and Problem 4.18. The source establishes prior obstructions and interval structure, but does not give the individual arbitrary-outer-norm classification for (p>2). Earlier [Eriksson AIRR v1, 14 December 2026](https://airr.science/papers/ARR-2026-3SF00MJFXJ81ZA83/) describes operator-norm and (p>2q) Schatten obstructions, not the exact individual gauge theorem; its directly available record and extracted source results were checked. The linked full PDF was inaccessible to the web opener on the final pass, so no full-PDF review is claimed. The source also credits a November 26 Lean repository. The standard quadratic theorem of Zhang and the arithmetic source result are prior.

The previous intermediate result is pinned to [3c9d8cb](https://github.com/blakestone-x/math/tree/3c9d8cb26019c47fd4c9186fccaf1df3a6714185/Linear-Algebra/Kelvin-BottazziConde-Intermediate-Power-Mean-Schatten-Unique-Exponent-20261230), whose manuscript explicitly excludes (p>2). Direct current repository scope and recursive research archives were checked, together with recent and older exact-term searches and relevant proof registries. No stronger exact same-scope result was located; this is not an absolute priority guarantee.

The new theorem covers every fixed (n≥2,p>2), all symmetric gauges, and gives real rational (then integer by common scaling) strict witnesses for excluded norms. The arbitrary-gauge theorem is not asserted for (1≤ p<2); in dimension two the exact intermediate Schatten endpoints remain open in this manuscript. No optimal subadditivity constants or external acceptance claimed.

## Build

Standalone LaTeX compiled twice successfully, six pages, with no final compiler warnings or overfull boxes; all six rendered pages inspected. The PDF and TeX hashes are recorded in the internal build receipt.


Publisher independently compiled the manuscript twice and inspected all pages; this is typesetting verification, not formal mathematical proof.
