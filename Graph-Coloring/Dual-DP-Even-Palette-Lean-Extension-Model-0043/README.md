# Lean 4: abstract extension-model induction for even-palette dual DP

Subsumes the earlier analytic and matching-update core and proves the full abstract extension-model upper-bound induction, including initial all-zero state, under explicit model hypotheses of finite counting decomposition and matching updates. It checks the matching-hit estimate and integer-scaled averaging. **This is not yet a complete Lean formalization of the original graph theorem**: instantiation with the concrete full-cover combinatorial counting model and the extremal antipodal count and Stirling formula remain to be checked.

Build using pinned Lean 4.19.0: `lean DualDP-EvenPalette-ExtensionModel-Formal-0043.lean`. Std only; no Mathlib dependency or proof placeholders. The independent compiler replay includes ten target-proposition axiom dependency reports (standard Lean axioms only).

- [Lean source](DualDP-EvenPalette-ExtensionModel-Formal-0043.lean)
- [Pinned toolchain](lean-toolchain)
- [Independent compile and axiom replay](lean-verification.txt)
