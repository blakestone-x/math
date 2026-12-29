# Lean 4: actual five-layer lattice-path counting bijection

Eight-module formalization, two fresh pinned clean builds including standalone importers. 170 named declarations, 340 axiom reports (184 standard triple, 24 propext+Quot.sound, 50 propext, 82 none). Zero warning/error, sorry/admit or new axioms. Final literal theorem `Pak.parsimonious_five_layer_lattice` in [Final.lean](Final.lean).

Actual finite six-direction unit-step lists, Manhattan shortest lengths, forced positive directions, exact horizontal and vertical two-track classification with forced unit blocker paths; literal visited lattice points and all 16 relative collision cases. Explicit bijection between independent sets of the actual SimpleGraph crossing representation and *all* valid pairwise vertex-disjoint shortest path collections. Exact finite cardinal equality and terminal distinctness, every pair positive length and every visited vertex positive with z in {1,2,3,4,5}. This is the genuine combinatorial parsimonious construction, not a Boolean toy abstraction.

**Scope:** the prior constructive planar bipartite segment representation theorem, coordinate size/encoding complexity, independent-set #P-hardness and final #P inference are in the separate [audited prose paper](../manuscript.pdf), not claimed Lean verified here.

Reproduce via the Lean binary and pinned Mathlib dependencies listed in `build.sh` using `CLONECHAIN_DEPS`/`LEAN_BIN`, then `bash build.sh`. [Root replay](verification.log), SHA256 `fcf00d2e386114d9d802213f1b10e008e6b11b0f8e8e1b101d00bf5ce244bb1f`.
