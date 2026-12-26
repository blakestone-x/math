# Kernel-checked ternary quotient cardinalities

This module proves canonical minimum-coordinate representatives and exact 3^p−2^p cardinality for ternary words modulo constant shifts, products of independent signed blocks and the one-odd-prime formulas conditional on their rational kernel decomposition. The cyclotomic relation classification and faithful Temperley–Lieb/free-fermion bridge remain prose. Earlier TrueTuring n=9 refutation and prediction explicitly credited, not new first-disproof claim.

Independent replay of exact source and separate imported checker succeeded with Lean 4.30.0-rc1 at compiler commit 714601baf118066cbf3f282361339c6d06665b2a. Twenty-six principal axiom reports use only standard axioms or subsets; one harmless unused-simp warning. The script checks nine pinned dependency commits and rebuilds in a fresh object directory from installed dependencies. Not a fresh dependency bootstrap or public CI receipt.

- [Lean source](TernaryQuotient.lean)
- [Checker](Check.lean)
- [Build script](build.sh)
- [Independent local replay output](replay.txt)

Run `TERNARY_QUOTIENT_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`.
