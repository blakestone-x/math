# Lean 4: formal Gaussian Ward identity and Bernoulli functional equation

Independent pinned local replay on 27 December 2026: actual proof module and fresh standalone importer EXIT 0. All 25 named declarations depend only on standard Lean axioms. No warnings, sorry or new axiom. This is not a public clean-checkout CI run.

The module proves actual rational polynomial Gaussian moments and coefficientwise Ward identity, Mathlib formal power-series substitution by h/(1+h), triangular uniqueness of the normalized log functional equation, and the Bernoulli-polynomial series solution for arbitrary rational shift. The derivation of the equation from algebraic Gaussian change of variables and passage from F_a to log remain mathematical prose, not formalized here.

Run LEAN_BIN=lean FORMAL_STIRLING_DEPS=/path/to/pinned/packages bash build.sh.
