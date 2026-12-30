# Lean-verified signed switching-walk dynamics

102 actual declarations in two modules in pinned Lean/Mathlib; root independently replayed both modules and both standalone importers, 204 standard-or-fewer axiom reports with no admissions, warnings or native reductions. Run `build.sh` with pinned `LEAN_DEPS` and `LEAN_BIN`.

**Exact all-length residual theorem.** `all_residual_exact r` proves the positive period, the return at the stated transient plus period, and that every repeat forces the stated transient bound and divides the period. `all_residual_preperiod` and `all_residual_period` are the literal least transient and period results; `all_residual_half` proves the half-period last-step flip for every residual length with period greater than one. This includes all generic peak transitions, not finite-case extrapolation. The Graph supplement below now proves the even graph-specific reduction and initial graph phases. Odd-order and exact graph isomorphism periods remain audited prose.

[Base source](Full.lean) | [Base importer](Check.lean) | [Peak source](Peak.lean) | [Peak importer](CheckPeak.lean) | [Independent pinned build receipt](peak-verification.txt)


**Actual even labelled graph dynamics, end to end.** Graph.lean proves literal canonical Fin(2m) threshold antiregular graph, the actual degree sum and repeated-degree vertex subset, Seidel switching step and all W_k entry/early-phase and residual evolution. `actual_even_labelled_classification` gives a return and excludes every earlier recurrence or nonmultiple period at all even orders. Additional 103 declarations; total 205 in three pinned modules plus three independent importers (410 standard-or-fewer axiom reports, no admissions). Odd-order dynamics and exact isomorphism periods remain audited prose. [Actual graph source](Graph.lean) · [Standalone importer](CheckGraph.lean) · [Root clean build](graph-verification.txt).
