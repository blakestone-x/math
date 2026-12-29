# Lean verification of Werman’s sharp five-image finite witness and upper-five combinatorial theorem

37 actual declarations and 74 axiom reports (56 standard triplet, 18 propext-only), five mathematical modules and a separate importer in two fresh pinned independent builds. Formalizes literal five-image order/genericity, Radon sign-change/common-partition tables, exact cross ratios and mirror handedness, real exceptional-set adjacent/opposite compatibility, four-type Helly-two, finite lower witness with every proper subfamily feasible, and arbitrary finite upper-five witness selection under the source criterion. The source projective-geometric reconstruction criterion and Radon equivalence remain prose; not the full geometric theorem in Lean.

## Reproduce
Lean 4.30.0-rc1 with pinned Mathlib and dependencies listed in `build.sh` and their compiled caches. Run `CLONECHAIN_DEPS=/path/to/.lake/packages LEAN_BIN=/path/to/lean bash build.sh`. Checks pins, compiles five modules in a fresh directory, then imports actual statements separately. No sorry/admit/native_decide. [Independent replay log](root-replay.log).
