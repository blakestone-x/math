# Formal component: unequal-diagonal split algebra

**Status:** Actual Lean 4.30.0-rc1 author-side compilation of both exact modern modules and standalone import succeeded (16 source axiom reports + 3 importer reports, standard axioms only). Independent fresh public source and object replay from immutable commit 88d06b5383750ba105aeb7a4dc83a0e943d4087f also succeeded using the unmodified wrapper and pinned dependency cache. This is **not** a formalization of the entire graphon proof.

The components prove exact real sign inequalities, quotient identity, balance substitutions and the actual critical mismatch theorem `WWY.balanced_split_mismatch`. Its assumptions are the explicit row-balance and cross-weight equalities of Section 4 of the parent manuscript, with positive split weight, t>0 and t≠1. The checked conclusion is the row-average triangle integral differs from the cube of weighted edge density. Remaining graphon functional reduction/classification and other cases in the parent proof are informal.

- [Independent public-source replay PASS](public-source-replay.md)
- [Exact author compilation report](author-compile-report.md)
- [Base sign algebra](WWYUnequalDiagonal.lean)
- [Direct row balance theorem](WWYBalance.lean)
- [Import check](Check.lean)
- [Locked dependencies and build wrapper](build.sh)

Use pinned Lean toolchain and Mathlib manifest, obtain dependency cache (`lake exe cache get` or build targeted imports), then `bash build.sh`. The wrapper checks pins, compiles fresh proof objects, and imports them from scratch. No author theorem object is needed. `WWY_DEPS` and `LEAN_BIN` optionally point at the exact pinned dependency cache and binary. [Checksums](SHA256SUMS).
