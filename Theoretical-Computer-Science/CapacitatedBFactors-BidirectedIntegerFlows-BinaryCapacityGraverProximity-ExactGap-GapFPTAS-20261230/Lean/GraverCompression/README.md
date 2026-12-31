# Graver compression and gap proximity

Forty theorem declarations establish the finite-dimensional conformal decomposition, exact zero-cost move removal, prefix-label injectivity and cube count, and augmented Graver bound from a base bound and Steinitz ordering. The LP/IP proximity step is conditional on the conic representation; this formalization does not establish the entire randomized optimization algorithm or the prior matching reduction.

Lean 4.30.0-rc1, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. In a project using that revision, run `lake env lean GraverCompression.lean`, then compile the module to an olean and run `lake env lean CheckGraverCompression.lean` with that module on LEAN_PATH. The independent source and imported-module reports each contain 40 standard-axiom-only results and are identical.

- [Formal source](GraverCompression.lean)
- [Independent import audit](CheckGraverCompression.lean)
- [Source report](source.log)
- [Import report](import.log)
