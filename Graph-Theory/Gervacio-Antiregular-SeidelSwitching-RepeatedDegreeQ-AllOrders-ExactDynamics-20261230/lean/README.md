# Lean-verified signed switching-walk dynamics

102 actual declarations in two modules in pinned Lean/Mathlib; root independently replayed both modules and both standalone importers, 204 standard-or-fewer axiom reports with no admissions, warnings or native reductions. Run `build.sh` with pinned `LEAN_DEPS` and `LEAN_BIN`.

**Exact all-length residual theorem.** `all_residual_exact r` proves the positive period, the return at the stated transient plus period, and that every repeat forces the stated transient bound and divides the period. `all_residual_preperiod` and `all_residual_period` are the literal least transient and period results; `all_residual_half` proves the half-period last-step flip for every residual length with period greater than one. This includes all generic peak transitions, not finite-case extrapolation. Graph-specific Q-to-residual reduction, initial graph phases, odd-order graph and isomorphism proof remain audited prose, not full formal graph theorem.

[Base source](Full.lean) | [Base importer](Check.lean) | [Peak source](Peak.lean) | [Peak importer](CheckPeak.lean) | [Independent pinned build receipt](peak-verification.txt)
