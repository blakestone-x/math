# Friedman urn finite horizon in Lean

Exact integer path-weight recurrences, adjacent coupling identity, killed reflection, survival and first-hit formula, denominators, normalized finite mass and transition, exact closed imbalance moments and variance. This covers actual finite identities used in the research proof, not the asymptotic LLT, root-real law or stochastic path-space theorem.

- [Mathematical proof and source scope](../../Probability/Antal-BenNaim-Krapivsky-Balaji-Mahmoud-Friedman-Urn-Exact-First-Hit-and-Recurrence-20261226/README.md)
- [FriedmanUrn](FriedmanUrn.lean), [FriedmanMoments](FriedmanMoments.lean)
- [Pinned full build](build-moments.sh), Lean 4.30.0-rc1 and matching Mathlib package commits, set FRIEDMAN_MOMENTS_DEPS and LEAN_BIN.
- [Actual core root clean build](root-build.txt), [incremental moments](root-moments.txt), [final standalone importer](root-moments-importer.txt): exit 0; 23 imported declaration reports all standard axioms only. Harmless linter warnings about unused variables/tactics do not affect kernel checking.
- [Exact source checksums](SHA256SUMS)
