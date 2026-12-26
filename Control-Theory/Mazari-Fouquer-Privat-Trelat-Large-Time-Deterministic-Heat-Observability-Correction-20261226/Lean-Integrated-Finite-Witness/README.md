# Kernel-checked actual Dirichlet heat finite witnesses

This module proves the exact finite real exponential squared-energy Gram integral, actual normalized sine orthogonality and spatial integrals, an explicit five-mode center witness, and a strict centered-window upper bound below the uniform density value using the source's actual final-state denominator. The two-mode centered half-interval strict gap also passes. The PDE correspondence, global optimization/compactness argument, and all interval fractions remain in the prose paper; no claim of an accepted erratum.

Independent replay of exact source and separate imported checker succeeded with Lean 4.30.0-rc1 at compiler commit 714601baf118066cbf3f282361339c6d06665b2a. Thirty-two theorem reports use only standard axioms; two harmless unused-simp warnings. The script checks nine pinned dependency commits and rebuilds in a fresh object directory from installed dependencies. This is not a fresh dependency bootstrap or public CI receipt.

- [Lean source](HeatObservation.lean)
- [Checker](Check.lean)
- [Build script](build.sh)
- [Independent local replay output](replay.txt)

Run `HEAT_OBSERVATION_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`.
