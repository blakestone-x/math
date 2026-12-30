# Build receipt

December 30, 2026: clean named replay of all four modules and separate theorem importers under Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. All 76 source declarations and 76 matching independent-import reports have only standard axioms (propext, Classical.choice, Quot.sound) or fewer. No warnings, errors, sorryAx or native_decide; see replay.log. The final theorem quantifies actual finite metric data and arbitrary measures, not merely an algebraic certificate supplied a distance matrix.
