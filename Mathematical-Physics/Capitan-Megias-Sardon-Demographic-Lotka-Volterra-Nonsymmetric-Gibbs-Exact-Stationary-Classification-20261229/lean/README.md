# Lean-verified exact radial and Gamma residual classification

20 actual theorem declarations, 40 standard-only axiom reports across a fresh module and standalone importer, no admissions/new axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2.

The finite real-coordinate algebra includes diagonal and weighted skew/quadratic equivalence, alpha transfer, exact polynomial homogeneous coefficient extraction by four evaluations, the full iff residual algebra classifications radial_iff (c>0) and gamma_iff (β>0, c=0), and exact weighted radial drift cancellation and upper bound. These are actual necessary and sufficient algebraic statements once the immigration discrepancy is removed and the residual polynomial vanishes for all real x.

The original positive-orthant polynomial extension, immigration pole limit, boundary integration, stochastic existence, Fokker–Planck superposition, positive recurrence, and stationary law semantics remain prose. This does not formally verify the full SDE theorem.

Build with prepared pinned dependency packages and compiled libraries: `LEAN_DEPS=/absolute/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Script checks package commits and compiles fresh proof/importer. Local pinned replay, not public CI.

[Full.lean](Full.lean) · [Check.lean](Check.lean) · [Build](build.sh) · [Replay](verification.txt).
Full SHA256 `5c5d0e0f6a4f305078637097f7091f6ab3863c9c5013ed904fec8ef8f773553d`.
