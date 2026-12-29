# Claim and proof-status ledger — HGM manuscript hardening

Revision: December 29, 2026. Line references are to the revised LaTeX source, SHA-256 **4da61682cf10d069124a2e6049116d7c879b6dc04957fbd0ed3f0c9667f8a740**. This is an internally audited candidate, not external mathematical acceptance or a Lean/formal proof.

## What was expanded from abbreviated arguments

| Source lines | Claim | Treatment in the revision |
|---|---|---|
| 56–63 | Commuting realization of arbitrary Gaussian observable, including singular noise | Direct complex PSD factorization and full augmented row rank; deterministic redundant outcomes addressed at lines 506–507. |
| 67–132 | Entropy continuity under normalized Fock truncation of the system vector tensored with ancillary vacuum | Standalone Lemma 3.1; separate local positive/negative entropy uniform integrability, tail estimates, spectral form norm, passive and fixed metaplectic domains, Jacobian. |
| 133–143 | Countable mixed-state extension | Hilbert-valued Sobolev bound, absolute entropy density estimate and integrated Jensen. |
| 145–162 | Norm preservation, global fixed-cutoff SDE, expected oscillator energy | Explicit scalar norm SDE, invariant sphere; finite-dimensional Lindblad expectation and exact energy decay. |
| 172–227 | Pointwise marginal semimartingale | Lemma 4.1; diagonal Lindblad computation, Gaussian majorants, marginalization and quadratic variation. |
| 237–294 | Regularized Itô entropy identity, stochastic Fubini and zero-mean integrated martingale | Lemma 4.2; fixed-epsilon integrability, true L² martingale, ordinary Fubini alternative; spatial cutoff and integration by parts. |
| 296–336 | Every epsilon-to-zero passage | Lemma 4.3; domination of Fisher and noise ratios, transport by p, endpoint by square root of polynomial-Gaussian envelope. No stochastic infinite-cutoff limit invoked. |
| 338–392 | Joint-frame entropy drift | Lemma 4.4; exact sigma expansion and conditional Cauchy–Schwarz; variance bound, passive covariance. |
| 394–446 | Stationarity, ancilla cancellation, PSD quadratic cost drift, ground-state limit | Explicit derivative, trace-involution eigenspaces, full-observable cutoff compression, ordinary uncertainty, vacuum convergence, deterministic form-norm limit. |
| 447–460 | Nonattained covariance infimum | Explicit full-spark construction and coercive perturbation; includes minus infinity. |
| 461–493 | Positive-definite budget theorem | SPD symplectic geodesic, log-sum-exp determinant, compactness, convex supporting slope and endpoint. |
| 494–506 | Exact source question map | Published Holevo Section 3 Remark 2, Eq. (19), clause-to-Theorems 1, 3, 4; permutation convention, centering, redundant outputs. |
| 515–543 | Matrix support and physical-boundary limit | Feasible pure covariances, convexity, lower semicontinuity, interior PSD subgradient, boundary via epsilon I. |
| 544–737 | Measurable ensemble energy and entropy, singular-noise densities, exact convex closure | Bochner/trace and bounded spectral truncations, L¹ contraction and joint density, Borel map and absolute integral estimate, interior/boundary integration and Weyl characteristic functions. |
| 738–773 | Mutual-information identity, attained capacity, operational coding and finite approximation | Explicit absolute cross entropy, compactness, primary coding hypotheses and equations (11)–(13), finite ensemble partition preserving exact average energy. |
| 774–953 | Known one-mode checks and below-threshold coupled two-mode example | Direct one-mode formulas, analytic proof of unique unconstrained Gaussian seed for the example, feasible numerical covariance optimization only. |

## Standard results invoked rather than reproved

The manuscript is not a from-first-principles textbook proof of the following standard dependencies. These are not claimed as our contributions:

- Lines 18–30: canonical oscillator/Weyl representation and Gaussian-observable positivity characterization (Holevo Gaussian observable structure). The actual dilation matrix identity is proved at 56–63.
- Lines 76–129, 133–143, 621–671: closed oscillator forms, Hilbert-valued Sobolev difference quotients, Gagliardo–Nirenberg/Sobolev embedding, Vitali, integrated Jensen, spectral decompositions. The entropy tail and approximation argument itself is explicit.
- Lines 113–130, 162, 338–393, 394–446: orthogonal symplectic frame extension, passive and metaplectic implementation of canonical transformations, preserving the stated form domains. Their needed finite-dimensional algebra and bounds are supplied, not the full general metaplectic representation theorem.
- Lines 145–162 and 237–294: finite-dimensional Itô existence/local uniqueness and Itô formula, classical square-integrable Brownian martingale/stochastic Fubini theorem. All hypotheses used for the fixed-cutoff equation are checked; the stochastic calculus theorems themselves are invoked.
- Lines 461–493 and 515–543: Williamson diagonalization and basic finite-dimensional convex subgradient/compactness facts. The pure geodesic determinant and supporting penalty argument are developed in the paper.
- Lines 544–737: Bochner integration in separable Banach spaces, monotone convergence, trace-class spectral decomposition, elementary POVM trace pairing, Weyl characteristic-function uniqueness and strong continuity. Explicit integrability/measurability statements are proved.
- Lines 738–773: Gaussian maximizes differential entropy at fixed covariance; standard relative-entropy characterization by finite partitions. Operational coding uses Kuznetsova–Holevo, *Coding theorems for hybrid channels II*, Sec. 3, Theorem 1 and equations (11)–(13), (18); the theorem is not independently reproved.
- Lines 858–953: Hadamard determinant inequality, scalar water filling, spectral calculus and the published numerical target formulas.

## Remaining limitations, not proof sketches promoted to theorems

- This revision claims no independent external expert or formal acceptance; the adversarial report is separate.
- Priority relative to related work, including Qian issue #6569, and current literature remains provisional. The full wording of the Holevo and Kuznetsova–Holevo source is linked, with short verbatim excerpts and exact mathematical hypotheses rather than wholesale quotation.
- No optimal numerical two-mode value, absence of better multistart minima, strict product-seed gap, experimental device validation, or finite-shot performance is certified. Numeric rates are feasible to checked precision from the executable Gaussian parameterization.
- No theorem for arbitrary quantum-output Gaussian channels, quantum or private capacities, strong converses, or classification of every equality case. The capacity claim is unassisted classical information for actual Gaussian measurement outcomes with positive-definite quadratic budget.

The companion adversarial referee report identifies any remaining unreconstructed arguments by line number. If its report identifies an open logical gap, this ledger must not be used to claim a complete solution.

## Final hostile-referee disposition

The independent referee reconstructed all substantive claims on the final source checksum above, independently checked the source hypotheses and the numerical example, and identified **no unreconstructed mathematical step or unresolved blocker**. Earlier editorial objections (stray merge fragment, exact permutation convention, deterministic zero-rank case, threshold equality wording, and diagnostic precision) are recorded with their historical line numbers and final dispositions in the report. The still-invoked standard results and deliberately noncertified numerical claims are listed above; they are not additional original results or proof gaps. The optional rank-zero entropy convention (singleton with unit mass has entropy zero) is standard and the nonredundant theorem is unaffected.
