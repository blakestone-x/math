# Lean-checked finite core of the nearest-neighbor hypercube walk

This companion verifies the exact binary-reflected Gray path successor, reflection and cyclic wrap locality, reflection fiber of cardinality two for each compatible parity target (zero otherwise), in-place parity equivalence, unreflected modular sweep coverage, maximal last refresh selection, and equicardinal fair coin projection fibers. The full stochastic transition kernel's mixing-time estimates and spectral bound remain in the prose mathematical proof, not formalized here.

The author and a fresh root replay compiled all 18 declarations and the standalone importer with Lean 4.30.0-rc1, commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib and dependencies pinned in build.sh. The axiom reports are subsets of the standard propext, Classical.choice and Quot.sound. Exact frozen source SHA256: 6a9946cf96365d5036d5c9ef802c6f65e3c2be41d665edabf4e12f9a29ba235f.

Run bash build.sh with LEAN_BIN and MOORE_GRAY_CLOCK_DEPS pointing to the specified compiler and a built dependency checkout. The script verifies actual Git pins and recompiles the module in a fresh object directory, then imports it in Check.lean. The accompanying independent-check.log is the successful importer and axiom receipt. This is an independent local replay with exact inputs, not a clean GitHub Actions or full theorem check.
