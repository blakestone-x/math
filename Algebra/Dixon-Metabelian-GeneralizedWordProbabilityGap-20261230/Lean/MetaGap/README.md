# Full finite metabelian generalized-word gap in Lean

The module proves the uniform probability gap for all finite metabelian groups, including arbitrary nonsplit extensions, using the actual derived series condition and a literal list of variable, inverse and constant letters. It constructs the quotient by the commutator subgroup and the section-induced cocycle rather than assuming an embedding.

Endpoint theorem `MetaGap.metabelian_uniform_probability_gap`: for any finite group G with `derivedSeries G 2 = ⊥`, finite variable index type, and nonempty generalized word L, either every input assignment evaluates L to 1, or its normalized solution cardinality is at most 1−2^(-2·L.length). The cost-sensitive crossed-homomorphism support induction, word parser, quotient and translation cases, and finite counting are all checked. This is the finite-group theorem in [the parent paper](../../README.md), not an assumption on a specialized matrix group. The profinite extension is separate prose.

Together with the [68-declaration explicit finite p-group construction at derived length three](../../../Przezdziecki-MO229525-ExactNegative-GeneralizedWordGap-DerivedLengthThree-AllPrimes-ProfiniteNowhereDense-20261230/Lean/MixedWord/README.md), this establishes the sharp finite solvable derived-length boundary for generalized word gaps.

Reproduce with `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`.
