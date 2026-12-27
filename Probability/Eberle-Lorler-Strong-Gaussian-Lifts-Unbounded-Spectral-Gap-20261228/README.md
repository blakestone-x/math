# A fixed Gaussian diffusion has lifts with arbitrarily large spectral gaps

For the same scalar reversible diffusion with gap 1/2, an explicit n-dimensional strong second-order Gaussian lift has spectral gap cot(π/(2n)), diverging with n. The actual full-space semigroup decay exponent is exactly that value; finite-delay contractivity holds for every strictly smaller rate. Genuine relaxation time remains bounded away from zero, so this refutes the rate-only universal question of Eberle–Lörler Remark 12(ii) without contradicting their nonasymptotic relaxation bound.

The construction uses a Cayley transform of a finite unilateral shift, rank-one noise, an exact projection and Gaussian chaos domain identities. Finite-dimensional examples n=2,3 and standard OU spectrum/propagator theory are credited. A dimension-dependent linear upper bound also holds for the strong Gaussian projection class.

[Complete proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Original question](https://arxiv.org/abs/2402.05041). Two independent internal audits; priority provisional. No sampler speed, hardware or empirical claim.

**Sharp theorem:** [exact cotangent dimension-dependent ceiling and equality rigidity](Exact-Cotangent-Dimensional-Optimum/README.md). The former O(n) upper bound is now improved to exact optimum cot(π/(2n)), attained at each n; extremal drift classified, scalar projection unique up to sign. Two cold mathematical audits passed.

**Structured chain companion:** [serial generalized Langevin all-order coalesced poles](Serial-GLE-Coalesced-Poles/README.md) has increasing asymptotic rate and worsening actual relaxation simultaneously, both of order √n. Classical inverse Jacobi theory explicitly credited.

**New exact spectral connection:** [finite Laguerre–Wishart singular spectrum and Airy relaxation cutoff](Laguerre-Wishart-Airy-Relaxation/README.md). Full deterministic matrix singular spectrum equals random-matrix tail compression, yielding exact genuine relaxation center π and n^(−2/3) window for the cotangent-optimal family. Classical Laguerre/soft-edge theory credited; two cold mathematical audits passed.

**Every feasible dimension pair:** [exact cotangent attainment for all n≥2m](All-Feasible-Base-Dimensions/README.md) and necessary feasibility, with full multivariate strong domain equality. Induced base only, not arbitrary prescribed matrix.
