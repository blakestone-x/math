# Lean verification of exact finite tree-state partition counts and rounded CDF error

44 actual declarations and 88 axiom reports in each of two fresh pinned builds (60 standard triplet, eight propext/Quot.sound, 20 propext-only). Formalizes arbitrary finite weighted child words, cancellation-free first-occupied formula, pinned local state masks, arbitrary-degree recursive rooted trees with virtual boundary stubs, full disjoint-child relative-error induction with exact zeros, arbitrary finite allowed-state conditional CDF error ≤2Nδ and explicit upward mantissa rounding. Independent BigInt finite experiments reproduce 123,612 tree/pin DP cases, 494,448 rounded-tree runs, 2,500 CDF cases and 107,328 mantissa checks; not a substitute for the proof. Halo coupling, distributed scheduling, and whole exact sampler theorem remain prose. No complete CONGEST algorithm formalization claim.

## Reproduce
Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and pinned dependency compiled caches listed in `build.sh`. Run `CLONECHAIN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. It checks pins and compiles fresh modules and independent importer. The two logs are fresh pinned builds of the reconstructed source after a cloud reset, not merely a prior compilation receipt. No sorry/admit/native_decide.

Independent finite check: `node TreeBrute.js` and `node CDFExact.js`. [Exact output](verify-output.txt) · [first fresh Lean log](fresh-replay.log) · [second fresh Lean log](second-replay.log).
