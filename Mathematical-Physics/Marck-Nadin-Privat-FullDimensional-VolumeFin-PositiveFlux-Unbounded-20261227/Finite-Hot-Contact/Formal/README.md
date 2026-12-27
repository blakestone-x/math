# Lean 4 check: actual one-dimensional finite-contact variational problem

Fresh independent pinned Lean 4.30.0-rc1 build passed for the proof module and standalone importing checker. 43 distinct theorem axiom reports; two passes, 86 total, only standard axioms. No warnings, errors, sorryAx or new axioms observed. The build script uses pinned dependency checkouts and a temporary clean object directory. See AXIOMS.txt.

Formal scope: absolutely continuous column energy lower bound via the Riccati identity and exact attaining cosh profile; affine base segment minimum; contact series composition and exact minimizer; explicit quantitative crossover and fixed-contact deficit inequalities under the stated comparison premises. The full spatial PDE comparison and geometry remain in the separate analytical manuscript, NOT formalized here.

Reproduce using Lean 4.30.0-rc1, the pinned dependency directories listed in build.sh, and precompiled Mathlib dependencies: set FIN_CONTACT_DEPS to their package directory and LEAN_BIN to the Lean executable, then run bash build.sh. The standalone checker prints the theorem statements and axiom dependencies.
