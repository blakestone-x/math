# Kernel-checked signed integer cut and exact transfer

The actual ternary axes and block arrays, residual range and integer-potential equality, finite signature attainability, and general inclusion-exclusion transfer formula are formally checked. The explicit real-feasible but integer-infeasible projection hole and the exact all-column one-row formula are kernel proofs. Larger example counts are independently checked by the JavaScript certificate in the companion; cyclotomic/Temperley–Lieb spectral bridge remains prose.

Independent replay of exact source and separate imported checker succeeded with Lean 4.30.0-rc1 at compiler commit 714601baf118066cbf3f282361339c6d06665b2a. Eleven principal axiom reports use only standard axioms or subsets, no warnings. The script checks pinned dependency commits and rebuilds in a fresh object directory from installed dependencies. This is not a public CI/bootstrap receipt.

- [Lean source](TLSignedTransfer.lean)
- [Checker](Check.lean)
- [Build script](build.sh)
- [Independent local replay output](replay.txt)

Run `TL_SIGNED_TRANSFER_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`.
