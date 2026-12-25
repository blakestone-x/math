# Full complex-root density: checked Lean theorem

`CoxDuffyDensity.complex_density : Dense rootSet` proves the complete complex-density assertion for the actual graph-coloring polynomials, not a numerical surrogate. The base file checks the finite coloring counts and the explicit interval root; the second file additionally checks the full complex-density argument by strict inverse-function openness and exact integer rounding. Lean 4.19.0, Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Fresh local compilation passed; see the receipt. A separate real-density manuscript and treewidth certificate are outside this formal package. Priority and expert review remain separate.

Build both modules from a clean checkout using the pinned environment in the receipt; compile `CoxDuffyOrientedColoring.lean` first, then `CoxDuffyComplexDensity.lean`, adding the former's output directory to `LEAN_PATH`. No new axioms or placeholders.
