# Gaussian minimizers for general measurement entropies and the Gaussian ensemble hypothesis

**Central result.** A candidate affirmative resolution of the Hypothesis of Gaussian Maximizers for arbitrary finite-mode Gaussian measurement channels, explicitly posed by A. S. Holevo in [Entropy 23 (2021), 377, §3](https://www.mdpi.com/1099-4300/23/3/377). This is about measurement channels with classical outcomes, not arbitrary Gaussian channels with quantum outputs.

For a collection of Gaussian observables with matrices L_j, physical noise covariances Y_j, positive weights w_j, and a positive semidefinite quadratic Hamiltonian penalty B, the exact infimum of the weighted output differential entropy plus energy equals its centered pure Gaussian covariance infimum. This includes multimode noisy heterodyne/homodyne and mixed-type nonredundant measurements, arbitrary finite weights, and unattained or unbounded unconstrained infima. A positive-definite energy budget admits a sharp Gaussian minimum.

**The named conjecture.** Define F(α) as the Gaussian measurement entropy objective evaluated at physical covariance α, and g(α)=min F(Γ) over pure Gaussian covariances Γ≤α. Every arbitrary ensemble with average second moment α has average measured entropy at least g(α). The centered Gaussian state of covariance α attains that convex-roof value by displacing a single pure squeezed Gaussian state of an optimizing covariance Γ with a classical Gaussian of covariance α−Γ. The result includes boundary/singular Gaussian displacement distributions.

**Classical capacity.** For a single Gaussian measurement and positive-definite quadratic average energy budget tr Bα≤E, the exact single-letter capacity is max over physical α in that budget of F(α)−g(α). Classical measurement-channel coding theory identifies this with the operational unassisted memoryless classical capacity; the Gaussian-displacement ensemble achieves the single-letter optimum and finite ensembles approximate it at exactly the same average cost. There is no threshold condition. No entanglement-assisted, private, or quantum capacity claim.

**Proof mechanism.** Extend each Gaussian observable to a commuting joint quadrature block by a finite vacuum ancilla. The isotropic Gisin–Percival amplitude-damping diffusion preserves system–vacuum products. The joint entropy drift inequality and Gaussian covariance stationarity yield a system-only symplectic frame cancellation. Positive-semidefinite quadratic penalties are absorbed using canonical variance uncertainty. Pure Gaussian covariance geodesics then give a convex fixed-matrix frontier whose PSD support penalties certify all ensembles. Vacuum dilation and classical coding are established tools; the threshold-free ensemble optimization is the new proposed contribution.

**Prior and verification.** Lian (Hexagon 2612.01035v1) established single-mode quadrature stochastic entropy dissipation; the proof explicitly builds on it. Holevo’s 2021 theorem established Gaussianity of the average state, not the full ensemble. Holevo’s 2020 gauge-symmetric work, Holevo–Kuznetsova 2020 threshold formula, Holevo 2022 noisy homodyne, and Holevo–Filippov 2022 noisy heterodyne one-mode threshold-free results are mandatory precedents. Holevo’s Gaussian observable structure theorem, De Palma–Trevisan–Giovannetti Wehrl, Hertz–Vanbever–Cerf quadratures, generalized quantum Brascamp–Lieb and Kuznetsova–Holevo hybrid measurement coding are credited. Two independent hard internal mathematical audits passed each major proof packet; no external peer review or Lean formal verification is implied. Direct prior searches found no identical full arbitrary-multimode HGM solution; priority is provisional.

**Scope.** No experimental or hardware claim. Finite oscillator energy, full nonredundant measurement outcome space and positive-definite energy constraint for finite attained capacity. Redundant fixed linear combinations can be removed from the outcome space; they carry no extra information. No statement about every equality case or quantum-output Gaussian-channel capacities.


[Consolidated eleven-page manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex). Two independent hard cold audits of each part, director primary-source and proof review. PDF SHA-256 `820ed4e1704bfd777ba3ecf5b71424a185e2c6e6dfe791cef1bcd615df2a52e3`.

Related verified packet: [noiseless commuting quadrature entropy infimum and isotropic rank test](../Lian-Multimode-Quadratures-Sharp-Gaussian-Entropy-and-Rank-Criterion-20261229/README.md).


Follow-up: [threshold-free accessible information for arbitrary Gaussian displacement ensembles, including singular modulation](../Holevo-General-Gaussian-Ensemble-Threshold-Free-Accessible-Information-20261229/README.md). Exact Gaussian optimal single-copy POVM via purification duality.


[Optics-reader guide and known noisy-homodyne one-bit normalization check](Optics-Worked-Example.md): fixed-receiver coherent versus optimized squeezed seed, exact prior formulas, not a device validation or new theorem.
