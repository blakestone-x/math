# Melchionna sandpile: actual weighted cyclic selection

Actual Boolean active/sleep flags on a modular n-cycle, 0<δ<1 and nonempty activity ≤δn imply existence of an active starting point whose clockwise successor prefix has at least (1−δ)r sleepers for every r≤n−1. This is the finite deterministic mechanism, NOT the full stochastic result.

Independent fresh object replay pinned Lean 4.30.0-rc1 passed 7 standard-only axiom reports. No public clean CI claim. Reproduce with exact dependency pins in build.sh and SANDPILE_CYCLE_DEPS/LEAN_BIN.

- [Actual Lean theorem](SandpileCycle.lean)
- [Standalone importer](Check.lean)
- [Build](build.sh)
- [Replay](replay.txt)
