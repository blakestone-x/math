# Dense regularity-radius center: Lean-checked reduction

This standalone Lean module formalizes the finite real-matrix construction used in the bandwidth-two caterpillar-center theorem (Hartman–Hladík, Question 2.2 companion). It does not formalize complexity classes or claim to resolve the original tridiagonal question.

## Exact statements

For every integer weight vector `a : Fin m → ℤ` with nonnegative entries and `m ≥ 2`, `DenseRadius.output_exact_perturbation` proves the equivalence between the existence of a real sign vector with weighted sum zero and the existence of an entrywise strictly less than one (in absolute value) real perturbation of the explicitly constructed scaled center with a nonzero kernel vector. In the no-partition case, `output_no` proves every perturbation with absolute entries at most one has trivial kernel. `output_inverse` gives an actual two-sided inverse.

The center is a literal square matrix on `Fin m ⊕ Fin m`: its spine support is exactly path adjacency (`output_spine_support`), its spine-leaf support exactly matched indices for positive weights (`output_leaf_support`), and distinct leaf indices have zero entries (`output_leaf_independent`). `output_symmetric` proves symmetry. `output_nonnegative_hyperplane` and `output_negative_vector` prove the quadratic-form certificates corresponding to exactly one negative direction; spectral inertia translation is not a separate Lean theorem here.

The proof uses the exact finite sign-box perturbation argument, signed-integer partition gap, incidence path Laplacian and discrete Poincaré inequality, invertibility of the shifted Laplacian, explicit block inverse, and an error bound strictly below 1/8. The norm estimate is proved directly by finite sums and Cauchy–Schwarz, without assuming a spectral estimate.

The rational-entry/bit-cost argument, bandwidth ordering and complexity-theoretic reduction, spectral inertia translation, and compactness argument for strict radius >1 remain in the mathematical manuscript. No symmetric-perturbation restriction is claimed.

## Reproduction

- Lean 4.30.0-rc1, commit `714601baf118066cbf3f282361339c6d06665b2a`
- Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`
- source `DenseRadius.lean`; separate fresh importer `CheckDenseRadius.lean`

Use the pinned Lean executable and an already built Mathlib checkout (including Lake dependencies), and run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`.

Author verification: source compilation EXIT0; 77 printed theorem axiom reports, all contained in {propext, Classical.choice, Quot.sound}, no admissions, no new axioms or native-decide trust. The builder additionally verifies a fresh independently importing module, matching all 77 reports; it does not invoke network or modify the dependency checkout.

SHA256:
- DenseRadius.lean: 09ab5860f0bc1539f942710e55d5cfc2906a8ee1192141029988bee138cdb5a9
- CheckDenseRadius.lean: 5777ba7600cf8f2835a9cb8663c918f6ba35c56405cd4e81f9c0b0e6ea6d16f9
