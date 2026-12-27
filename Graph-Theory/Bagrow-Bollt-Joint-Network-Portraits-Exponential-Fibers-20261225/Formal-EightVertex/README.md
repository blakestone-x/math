# Exact finite portrait collision — local Lean replay

Formal verification of the existing [December 25 manuscript, Section 2](../manuscript.md), not a separate mathematical discovery. Eight-vertex complements of C8 and C4 disjoint union C4; actual SimpleGraph distances, reachability, both portraits for every row/count, and graph nonisomorphism. Final theorem `CyclePortrait.exact_portrait_collision`.

Author elaboration and a separate fresh local object build/importer both returned exit 0 with 17 distinct standard-only axiom reports and no warnings. No `sorry`, `admit` or native/trusted decision axiom. The build checks Lean 4.30.0-rc1 and nine dependency commit pins. This is local pinned reproducibility, not a public clean-checkout CI certificate. General ambiguity asymptotics and Latin square counts remain prose.

To reproduce using an existing pinned Mathlib package cache, set `CYCLE_PORTRAIT_DEPS` to its packages directory and `LEAN_BIN` to the matching compiler, then `bash build.sh`. See [axiom report](AXIOMS.txt).
