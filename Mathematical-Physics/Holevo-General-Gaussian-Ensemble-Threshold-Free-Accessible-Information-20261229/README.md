# Gaussian ensemble accessible information without a threshold condition

**Priority correction (29 December 2026):** [Gao–Adesso, arXiv:2611.22915v1 (17 November 2026), §IV](https://arxiv.org/abs/2611.22915) gives Gaussian optimal ensembles for quantum-output Gaussian channels, including fixed-covariance bounds. Blake Stone identified a direct reduction from Gaussian measurements using a coherent-state measure-and-prepare channel and vanishing readout noise. HGM and its accessible-information dual should therefore not be advertised as first resolutions; this proof is an independent stochastic proof. The remaining candidate research contribution is the weighted multi-measurement theorem, subject to renewed prior-work and proof review. The manuscript and cover note are being corrected.

**Candidate resolution of the threshold-free Gaussian measurement optimality question.** For every finite-mode ensemble formed by Gaussian-distributed displacements of a fixed Gaussian quantum state, there is a Gaussian measurement which attains the accessible Shannon information (the maximum single-copy information over all measurements). The result includes singular displacement modulation, pure modes of the average state, and arbitrary physical Gaussian covariances.

**Exact result.** An explicit Gaussian purification constructs a dual Gaussian observable. Its outcome covariance is G and its noise and linear matrices are Y,L. The accessible information is
`1/2 [log det G − min_{Γ pure, Γ ≤ D} log det(L Γ Lᵀ + Y)]`,
where D is the active Williamson covariance of the average state. A second explicit purification construction turns the minimizing Γ into an optimal Gaussian measurement on the original system. All determinants and inverse matrices are taken on nonredundant support coordinates.

**What changes.** Previously known general multimode accessible-information formulas assumed a threshold condition (Holevo arXiv:2102.01981v3) or gauge symmetry. Rosati–Barbieri arXiv:2612.24142v1, December 15, 2026, p. 23, state the Gaussian measurement optimality question and single out rank-deficient modulation as an obstacle. The present mathematical proof removes these restrictions.

**How.** The established ensemble–observable duality is implemented through finite Gaussian purification and a Schur-complement covariance calculation. The exact fixed-covariance convex-roof theorem from the companion HGM paper gives the optimum in the dual problem; a second purification calculation realizes the optimal Gaussian receiver, including singular optimizer support. Any arbitrary competing POVM induces a conditional ensemble on the purifier and is included in the upper bound.

**Verification and scope.** Two independent hard internal mathematical audits passed and direct current prior searches did not identify an identical full threshold-free theorem. The earlier gauge/threshold results, one-mode models and Gaussian observable structure are explicitly credited. No external peer review or formal Lean verification is implied; priority remains provisional. No experimental sensing, security, hardware, or quantum-output channel capacity claims. This theorem concerns accessible Shannon information of the stated Gaussian displacement ensembles only.

Prerequisite: [Gaussian measurement HGM and threshold-free classical measurement capacity, immutable manuscript](https://github.com/blakestone-x/math/blob/66fc45190437fd810cecfbc9c7bfda26932e9394/Mathematical-Physics/Holevo-General-Gaussian-Measurement-HGM-Threshold-Free-Capacity-20261229/manuscript.pdf).


[Five-page manuscript](manuscript.pdf) · [LaTeX](manuscript.tex). Two independent hard cold proof reconstructions, director review, exact direct prior search, priority provisional. PDF SHA-256 `ca9e5d3f37032d828a2691dec4051549c980d8b9daefa0814a5bac9770fa676c`.
