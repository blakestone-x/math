# Lean 4: Galois residual-code rank inequality and triangular injection

Independent pinned local replay on 27 December 2026: actual proof module and fresh standalone importer EXIT 0. All 16 unique named declarations use standard Lean axioms only. No warnings, sorry or added axiom. This is not a public clean-checkout CI run.

The formal theorem covers the actual residual-code Galois support-dimension inequality with automorphism conjugation, vector-valued Vandermonde injection, exact repeated-slot matroid rank inequality, and triangular information-set injectivity for general Jordan-chain lengths given scalar information-set injectivity. Standard Frobenius distinctness, Edmonds's base-packing theorem, sparse counting and probability moment/limit arguments remain prose. No full conjecture or p-adic weak-root theorem formally verified here.

Run LEAN_BIN=lean SHEN_RESIDUAL_DEPS=/path/to/pinned/packages bash build.sh.
