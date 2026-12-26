# Actual finite paired Hawkes matrix in Lean 4

**Scope:** finite algebra only: exact symmetric, loopless, nonnegative stochastic paired weights; invariant plus/minus decomposition and weighted Laplacian identity; relative Loewner inequalities from deterministic degree and centered quadratic-form hypotheses. The random convergence, Bernstein estimates, spectrum/point process and Hawkes covariance arguments are NOT formalized here.

- [Lean theorem](MBMPairs.lean)
- [Standalone importer and axiom reports](Check.lean)
- [Reproduction script with exact pins](build.sh)
- [Independent fresh object replay](replay.txt)

Lean 4.30.0-rc1 at commit 714601baf118066cbf3f282361339c6d06665b2a; pinned direct dependencies listed in build.sh. Local fresh object replay succeeded and 27 declarations report standard axioms only; no claim of public CI or full random theorem formalization. Install matching Lean and built package checkouts, then set MBM_PAIRS_DEPS to package directory and LEAN_BIN to Lean executable and run bash build.sh.
