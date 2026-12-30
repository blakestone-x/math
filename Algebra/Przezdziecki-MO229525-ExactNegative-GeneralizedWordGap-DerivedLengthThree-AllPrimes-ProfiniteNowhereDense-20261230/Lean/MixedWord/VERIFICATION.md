# Build receipt

December 30, 2026: clean named replay and independent importers for all three modules (36+15+17 = 68 declarations), under Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a) and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All 68 source/import reports match exactly, only standard axioms (propext, Classical.choice, Quot.sound) or fewer. No warnings, errors, sorryAx or native_decide. See replay.log.
