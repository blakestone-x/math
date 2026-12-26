# Least-squares coresets: sharp metric bounds under universal constraint independence

**Status:** Independently mathematically audited twice, priority provisional; no external review or Lean claim.

In the source algorithm setting where the row selection is independent of the constraint set D and must work simultaneously for every attained minimizer over the allowed D, exact metric loss is the condition-number bound for arbitrary constraints and the sharp Kantorovich ratio for convex constraints. Explicit complete-graph spectral lower and BSS/Carathéodory upper give support complexity Θ(min(k²,k/ε²)) and Θ(min(k²,k/ε)), respectively. The known-optimizer D-dependent convex construction yields a different exact 2k guarantee. Classical BSS, spectral sparsification and unconstrained sketch lower results are credited. This is not a lower bound for ordinary constraint-aware or unconstrained weak regression in general.

[Proof](manuscript.md) · [PDF](paper.pdf) · [Independent audit 1](energy-audit.md) · [Independent audit 2](geometry-audit.md) · [Priority screen](priority-screen.md) · [Checksums](SHA256SUMS)
