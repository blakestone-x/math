# Lean core: cyclic B3 cardinal bound

This module formalizes the exact mixed-difference injection and cardinal lower bound used in the [numerical-semigroup extremizer paper](../../README.md).

For a positive modulus m, `Panse.cyclic_B3_cardinal_bound` proves that any indexed cyclic B3 set of e elements satisfies m ≥ e + e·binom(e,2). The B3 hypothesis is the actual equality of three-term sums modulo m implying equality of all index multiplicities. The injection and finite counting argument are proved explicitly. The numerical semigroup equality characterization and Bose–Chowla upper construction remain in the mathematical manuscript.

Run with Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a:

```sh
LEAN_BIN=/path/to/lean bash build.sh
```

No Mathlib dependency. Independent named compilation and importer succeeded: 18 declarations, 36 matching reports, only standard Lean axioms. [Root build log](root-build.log).
