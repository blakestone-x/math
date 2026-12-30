# Exact mixed-word counterexample in Lean

The 36 checked declarations construct the actual six-coordinate unitriangular group over a field, the regular wreath group, and the literal mixed word [xgx⁻¹,g]. They prove the exact noncommutation condition and cardinality formula.

For every prime p and positive integer m, the constructed finite p-group has actual derived series reaching the identity at step three but not at step two, cardinality p^(6p^m+m), and failure fraction (1−1/p)/p^m. The theorem `MixedWord.no_real_uniform_gap` gives for every prime p and real ε>0 a finite p-group in this family with positive failure fraction below ε and derived length exactly three. This is the finite-group counterexample to the arbitrary-constant question in [the paper](../../README.md); it is not a constant-free counterexample. The four-generator, bounded-exponent, simple-group and profinite extensions are separate prose results.

Reproduce with `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`.
