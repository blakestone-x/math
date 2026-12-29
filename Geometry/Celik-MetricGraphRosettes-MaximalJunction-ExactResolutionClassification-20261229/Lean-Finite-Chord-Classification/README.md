# Lean verification of Çelik finite noncrossing chord classification and normalized counts

37 actual declarations and 74 axiom reports (66 standard triplet, eight propext/Quot.sound), four mathematical modules and independent standalone importer in two fresh pinned builds. Actual centrally symmetric noncrossing chords have a unique diameter; all maximal bounded noncrossing interval chord families are reconstructed exactly by the recursive interval grammar, yielding Catalan half counts and normalized diameter-index central binomial and rooted-path counts. Full central gluing/rotation bijection, dual path equivalence, and metric-graph realization remain prose; no full geometry formalization claim.

## Reproduce
Lean 4.30.0-rc1 with pinned Mathlib and dependency caches listed in `build.sh`. Run `CLONECHAIN_DEPS=/path/to/.lake/packages LEAN_BIN=/path/to/lean bash build.sh` to check dependency pins, compile four modules in a fresh directory, and separately import the precise theorems. No sorry/admit/native_decide. [Independent replay log](root-replay.log).
