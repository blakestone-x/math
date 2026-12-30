# Exact mixed-word counterexample in Lean

Three modules construct actual group instances and establish the finite p-group portion of the arbitrary-constant counterexample.

- MixedWord.lean (36 declarations): the six-coordinate unitriangular group over a field, the actual regular wreath group, the literal mixed word [xgx⁻¹,g], exact noncommutation and cardinality formula, and derived length exactly three.
- MixedExponent.lean (15): exact UT4 binomial power coordinates and actual wreath exponent bounds with elementary abelian shift group.
- MixedGeneration.lean (17): elementary generation, finite-support lamp factorization, and a four-element generating set for cyclic shifts.

For every prime p and positive integer m the cyclic-shift construction is an actual finite p-group of order p^(6p^m+m), derived length exactly three, exact failure fraction (1−1/p)/p^m, and at most four generators. The theorem `MixedWord.no_real_uniform_gap_four_generated` gives arbitrarily small positive failure for every p while retaining these restrictions. The separate theorem `MixedWord.no_real_uniform_gap_bounded_exponent` proves arbitrarily small positive failure at derived length exactly three and exponent dividing p² for p≥5, 8 for p=2, and 27 for p=3. These are precisely the finite p-group results of [the parent paper](../../README.md); simple-group and profinite extensions remain prose. No constant-free counterexample is asserted here.

Reproduce with `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`.
