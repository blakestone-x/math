# Complete finite reversible-chain stationary boost in Lean

The actual theorem `HSSPotential.all_finite_stationary_boost` constructs a positive max-potential from a finite row-stochastic reversible irreducible kernel, a supported admissible stochastic controller, and a positive normalized stationary distribution. With α = 1−ε it proves exactly
`α * (1 - α ^ (1 / (1 - α))) ^ (1 - α) * π(o) ^ α ≤ π'(o)`,
and for α<1/2 the strong phase bound
`(1 - 2 * α) / (2 * (1 - α)) ≤ π'(o)`.
Thus the finite inequality answering the amended conjecture is formally checked. Specialization to the ordinary walk on a connected simple undirected graph uses π proportional to degree, a standard fact stated in the manuscript. The exact sharper power-flux inequality and conditional norm estimate are also encoded. The extremal exponent optimization, matching layered examples, boundary logarithmic order and deterministic policy improvement remain prose mathematical proofs, not formally checked here.

Independent fresh object replay compiled the exact source and the standalone importer, with 39 declaration axiom reports all exactly [propext, Classical.choice, Quot.sound]. Harmless linter warnings only; no sorry, admit or additional axioms. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; built Mathlib and other Git revisions pinned in build.sh.

Run bash build.sh with LEAN_BIN and HSS_POTENTIAL_DEPS pointing to the specified Lean and built dependency checkout. Exact frozen SHA256 source af8e53c649ab47e58e11997482a72272925f13944067d323e506da4eacebbb5a; checker bf14dbf27f960f73fa36f63c8d1818adaf631eae9d4c5f51d038ac50ab51999b; script 3c1c9a3ac5d8e011b09ae026d14b61e25afcb14ecd602590af1f0d2ed27b49fe. This is an independent local rebuild with exact inputs, not independent public CI.
