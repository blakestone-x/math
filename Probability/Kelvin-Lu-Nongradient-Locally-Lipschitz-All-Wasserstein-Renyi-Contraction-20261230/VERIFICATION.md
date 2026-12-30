# Verification and limitations

## Analytical verification

Two independent mathematical reviews passed the locally Lipschitz orthogonal-lift construction and source transfer. They reconstructed:

- The additive monotonicity defect, orthogonal lift, Hilbert-space Kirszbraun extension, Minty maximality and exact cross-bound factor 1/2.
- Full domain and local boundedness of the reference monotone graph, its Borel minimum-norm selection through Yosida limits, and preservation of the cross bound under simultaneous mollification.
- Uniform synchronous displacement and reference PI/LS by drift-only local derivative estimates; nonexplosion and Girsanov control under locally Lipschitz drift.
- Lu's mixture PI, defective transport and LSI constants, backward hypercontractivity, linear-order Rényi and all-p contraction, and refined W₂/relative entropy.
- Stopped local convergence of target diffusions, weak lower semicontinuity of transport and divergence, and recovery of isoperimetry/local gradient without a perimeter-continuity assumption.

The simpler globally Lipschitz alternative net repair was also independently reviewed twice. It is included as an alternative, not a separate source count. No numerical experiments or Lean formalization are asserted.

## Primary literature and priority

[Lu, arXiv:2612.47142v1](https://arxiv.org/html/2612.47142v1), 29 December 2026, checked directly. Assumption 2.1 is gradient-specific; Lemmas 3.1–3.2 build the strongly convex potential reference. Lemmas 3.4, 3.6, 4.1–4.6 and Sections 5–7 provide the subsequent drift-independent arguments, credited explicitly. Source optimization appendices not claimed as new.

[Wang, arXiv:1603.05749v3](https://arxiv.org/html/1603.05749v3), introduction (1.4) asks whether the far-pair condition implies all-order contraction (1.3). Theorem 2.6(1) yields W₁ under a corresponding condition; part (2) assumes an invariant LSI and gives Eq. (2.3), W₂ convergence to invariant measure rather than pairwise contraction. Part (3) yields finite-order estimates with ultracontractivity; Theorem 2.3 gives stronger results under ultracontractivity. The contribution here does not rely on an assumed invariant LSI or ultracontractivity.

[Lu–Mattingly–Wang, arXiv:2512.18598v3](https://arxiv.org/html/2512.18598v3) already proves nongradient quadratic initial-distance estimates for fixed finite Rényi order, and notes that its short-time coupling requires no gradient structure. Earlier Eberle/Monmarché contraction and classical Kirszbraun–Minty extension theory are also prior. Targeted rolling-90-day and older searches for the nongradient all-order theorem and approximate monotone cross-reference construction found no matching result; these checks are bounded and do not prove exhaustive external novelty. Exact source-ID and semantic canonical repository checks found no matching scope before assembly.

Scope: locally Lipschitz drift with exact global one-sided bound and far-pair condition, nondegenerate constant isotropic additive noise, arbitrary fixed positive temperature. No claims for general nonconstant noise, arbitrary time-dependent drifts, invariant Gibbs forms, reversibility, or uniform zero-temperature limits. No external peer review or certification claim.
