# Lean 4 proof: exact literal source-map fixed-point classification

**Kernel-checked theorem:** `Ising.full_fixed_phase (k : ℕ) (a b : ℝ) (ha : 0 < a) (hb : 0 < b)` proves

```lean
(initialSlope k a b ≤ 0 → ∀ z : ℝ, 0 < z → (f k a b z = z ↔ z = 1)) ∧
(0 < initialSlope k a b → ∃ u, 1 < u ∧ ∀ z : ℝ, 0 < z → (f k a b z = z ↔ z = 1 ∨ z = u ∨ z = u⁻¹))
```

Here f=P/Q is exactly the source binomial polynomials and initialSlope is the literal signed frequency sum. Positive denominator, polynomial-to-sinh identity and reciprocity are proved, not assumed. Exact sign comparisons, existence/uniqueness, derivative and balanced third moment, general eta coefficient ratios, monotonic map period-two lemmas and strict cooling-reweighting mechanism are checked. The physical Gibbs identification, general eta Descartes, full thermal path/critical curve, stability and cubic conversion remain prose.

**Reproduction:** Use Lean v4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and the nine exact dependency revisions in `build.sh`, with built libraries. Run `CLONECHAIN_DEPS=/path/to/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`. Fresh object directory and separate importer. Both author and independent director ran the pinned build from same source hashes: 78 theorem declarations, 156 standard axiom reports (154 propext/Classical.choice/Quot.sound and two propext/Quot.sound), exit zero, no warning/error/admission/new axioms. This is an actual fresh object replay with pinned dependencies, not a claim of GitHub Actions from blank dependency caches. External peer review not performed.

[Source proposition](Reciprocal.lean) · [Independent replay summary](verification.txt).
