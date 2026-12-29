# A common Gaussian minimizer for weighted families of general Gaussian measurement entropies

**Priority correction (29 December 2026).** [Gao–Adesso, arXiv:2611.22915v1 (17 November 2026), §IV.1 Eq. (69) and Theorem 6](https://arxiv.org/abs/2611.22915v1) already imply single-measurement Gaussian optimality, Holevo's HGM and the threshold-free classical measurement-channel capacity formula. Blake Stone identified the coherent-state measure-and-prepare reduction with vanishing readout noise. The corrected manuscript includes that reduction and a Berezin–Lieb entropy-limit variant for arbitrary finite-energy average states. [Gao–Adesso, arXiv:2611.33955v1 (25 November 2026), Corollary 2](https://arxiv.org/abs/2611.33955v1) further addresses single-channel minimum output Rényi entropy. We retain the independent stochastic proof, but do not claim a first HGM solution, a first capacity formula, or independent priority for the single-measurement minimization.

## Remaining candidate distinction

For finitely many Gaussian observables with matrices L_j, physical noise covariances Y_j, positive weights w_j, and a positive semidefinite quadratic Hamiltonian penalty B, the exact infimum of their weighted joint output differential entropies plus energy equals its centered pure-Gaussian covariance infimum. The measurements may be mutually incompatible and require a **single shared optimizing seed**. This includes arbitrary multimode noisy or exact nonredundant measurements, arbitrary finite positive weights, and unattained or unbounded unconstrained infima. A positive-definite energy budget admits a sharp Gaussian minimum.

For a physical covariance α, let F(α) be the weighted Gaussian joint entropy and g(α)=min F(Γ) over pure Γ≤α. The weighted average entropy of any ensemble with average second moment α is at least g(α); a centered Gaussian average is attained by modulating one pure optimizing Gaussian seed with a Gaussian of covariance α−Γ, including singular modulation.

The preceding single-channel theorem alone does not give the common-seed result for incompatible measurements: separate optimal seeds may differ, and random revealed selection of a measurement is not generally a Gaussian channel. Gao–Adesso's relative-entropy proposition concerns one Gaussian output, not a general weighted sum. This describes the limit of the direct inference, not impossibility of adapting their methods. A direct World Research State screen on 29 December (13,749 works through 28 December; weighted quadrature 21, Gaussian maximizer 19, Holevo 32 results) and recent indexed literature did not identify an exact weighted common-seed theorem. This is not exhaustive or external review. Weighted priority remains provisional; no first claim.

## Independent stochastic proof and prior-implied consequences

Each observable is extended by vacuum ancillas to a commuting joint quadrature block. Isotropic Gisin–Percival amplitude damping preserves system–vacuum products. Joint entropy drift and Gaussian covariance stationarity produce a system-only symplectic cancellation; PSD penalties are controlled by canonical variance uncertainty. Pure covariance geodesics and matrix support give the weighted fixed-covariance bound.

For a single measurement, the Gaussian displacement ensemble realizes C(M;α)=F(α)−g(α), and maximizing this under a positive-definite quadratic energy budget gives the prior-implied single-letter information optimum. Existing Kuznetsova–Holevo hybrid coding identifies this with operational unassisted memoryless classical measurement-channel capacity. The coherent-state reduction proves this implication without assuming nonsingular measurement noise. It also explains why the accessible-information dual is not a first resolution.

## Attribution and verification

Lian (Hexagon 2612.01035v1, December 10) established single-mode scalar quadrature stochastic entropy dissipation; Qingyun Qian's [Physics Commons issue #6569](https://github.com/OpenRSI-Foundation/physics-commons/issues/6569) (December 24, revised December 25) supplies the close scalar multimode drift and Gaussian-reduction antecedent. Holevo's Gaussian observable structure, earlier gauge-covariant and threshold cases, Holevo 2022 noisy homodyne and Holevo–Filippov 2022 noisy heterodyne are explicitly credited. De Palma–Trevisan's generalized quantum Brascamp–Lieb theorem is adjacent but optimizes an entropy-deficit objective, not the sharp common-seed weighted pure entropy objective here. Zixuan He, [WRS-P011761-v1 (20 December 2026)](https://worldresearchstate.com/research/papers/WRS-P011761/v/1/), covers equally spaced one-mode quadratures without moment assumptions, not arbitrary nonuniform angles or multimode noisy joint blocks. The Gaussian measurement coding theorem is due to Kuznetsova–Holevo. See the manuscript for precise source comparisons.

The original stochastic proof was internally adversarially reconstructed, with explicit fixed-cutoff entropy lemmas, oscillator form-norm truncation, measurable ensembles and source hypotheses. The new priority reduction is recorded separately from that historical audit. No external peer review or Lean proof is implied. Numerical one-mode checks reproduce established formulas; the below-threshold coupled two-mode feasible example is **not** a certified global numerical optimum. No experimental, hardware, quantum-output capacity or equality-classification claim.

**Priority-corrected revision, 29 December 2026:** [23-page manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex) · [One-page expert cover note](cover-note.pdf) · [Claim ledger](CLAIM-LEDGER.md) · [Historical adversarial referee report](referee-lean-independent.md) · [Reproducibility](REPRODUCIBILITY.md). Manuscript PDF SHA-256 `e27fd058d348eee2df6342d2ff1d706f3d752220fb979993dbcfb596ccb6b3a4`.

Related: [noiseless commuting quadrature entropy and rank test](../Lian-Multimode-Quadratures-Sharp-Gaussian-Entropy-and-Rank-Criterion-20261229/README.md).

[Accessible-information companion](../Holevo-General-Gaussian-Ensemble-Threshold-Free-Accessible-Information-20261229/README.md) (prior-implied dual; independent proof and explicit POVM construction).

[Optics-reader guide and known noisy-homodyne one-bit normalization check](Optics-Worked-Example.md) (known formulas and numerical interpretation, not device validation or new theorem).



**Lean-checked finite algebraic core.** [Reproducible formal proof](lean/README.md) of literal finite stationary combined-drift inequality from the complex physical covariance, symplectic stationarity and PSD penalty, with 28 declarations/56 reports and two fresh pinned replays. The exact corrected manuscript Section 5 is byte-identical to the previously audited Section 5. The stochastic entropy derivation, Gaussian infimum, convex roof and capacity are not formally verified.


[Positive penalty uniqueness/stability corollary](../Holevo-WeightedGaussianMeasurements-PositiveDefinitePenalty-QuantitativeVacuumStability-20261229/README.md) (weighted theorem prerequisite, not independent novelty). [Lean quantitative finite drift](lean/STABILITY.md), 36 combined declarations, no full all-state stability formalization.

[Conditional finite-compound Gaussian receiver capacity and common encoding corollary](../Holevo-Weighted-Gaussian-Measurements-Conditional-Finite-Compound-Receiver-Capacity-20261229/README.md): conditional on the weighted common-seed theorem and its geodesic lemma, a common Gaussian modulation dominates even block ensembles for finitely many fixed receiver settings with receiver-side setting information and expected positive-definite quadratic energy. Both independent internal audits passed for the implication. This does not independently validate the weighted theorem, claim new HGM priority, or make an infinite/adversarial compound or spectral-support energy claim. The Q/P illustration is prior-derived.
