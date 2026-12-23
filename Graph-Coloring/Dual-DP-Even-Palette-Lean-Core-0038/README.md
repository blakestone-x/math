# Lean 4 formalization of the dual-DP even-palette proof's analytic core

This is a **checked core-lemma formalization**, not a full formal proof of the graph-coloring conclusion. It verifies the potential recurrence, nonnegativity, monotonicity, signed extension bound, local update bound, pairwise and total correction cancellation, and integer-scaled averaging. These are the analytic steps of the [all-even-palette theorem](../Dual-DP-Complete-All-Even-Palettes-0025/README.md). The finite cover/coloring count induction, antipodal completion count, and final Stirling-number identity still require formalization.

Lean version is pinned to 4.19.0; the file imports Std only, with no Mathlib dependency. Build from this directory using `lean DualDP-EvenPalette-PotentialCore-Formal-0038.lean` (or `elan run leanprover/lean4:v4.19.0 lean DualDP-EvenPalette-PotentialCore-Formal-0038.lean`). The included independent compile transcript reports the axiom dependencies of all eight target lemmas.

- [Lean source](DualDP-EvenPalette-PotentialCore-Formal-0038.lean)
- [Pinned toolchain](lean-toolchain)
- [Compiler and axiom replay](lean-verification.txt)
