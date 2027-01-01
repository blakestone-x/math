# Binary control-syndrome component verification

Six additional local components of the original paper's control-syndrome step, checked in Lean 4.37.1. The classical Hamming-code selector is credited in the original paper; this is a formalization supplement to our own spanner construction, not an independent new Hamming-code theorem.

- Source: [SpannerSyndrome.lean](SpannerSyndrome.lean), SHA-256 750bda58b7b61de9c577d50e42f07d7b2575e630754c3b15f22ed3926bfb9f88.
- Toolchain: official [Lean 4.37.1 Linux release](https://github.com/leanprover/lean4/releases/tag/v4.37.1), archive SHA-256 dd354d8f12414de3ca9c53290c70c38f4272bd6d6c9b659da24fd3438873bea1, compiler commit 6be762c4573d467cf3159beda61a8e74cc269a36.
- Reproduce by extracting the official archive beside these files and running `bash verify-syndrome.sh`. No Mathlib dependency. See [exact compiler output](verification-syndrome.log).
- Independent cold reviewers [one](Lean-Syndrome-Audit1.md) and [two](Lean-Syndrome-Audit2.md) each obtained a clean exit and byte-identical output. The coordinating reviewer also executed the standalone compiler against the same SHA-256 file and verified all six axiom reports.

## Statement scope

`syndrome_append`, `flip_changes_syndrome`, `allNonzeroColumns_length`, `allNonzeroColumns_mem`, `one_move_cover`, and `explicit_catalog_cover` formalize XOR composition, the exact syndrome change under one Boolean toggle, a list of length 2^r−1 containing every nonzero r-bit vector, and reachability of any target syndrome by zero or one control-coordinate change. The proof works for arbitrary input bits and all r including zero. All six axiom outputs use only propext, Classical.choice and Quot.sound (the length lemma uses only propext). No sorryAx or custom axioms.

The list's separate no-duplicate and zero-exclusion statements are not independently formalized here. Nor are graph degree, all path routing, whole fault tolerance, q-ary control, or the end-to-end spanner theorem. This supplements the existing 20 named local declarations, bringing the cumulative reported count to 26. External review remains pending.
