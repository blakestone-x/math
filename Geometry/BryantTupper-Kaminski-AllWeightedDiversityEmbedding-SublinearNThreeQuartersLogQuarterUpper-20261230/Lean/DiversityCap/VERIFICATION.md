# Build receipt

December 30, 2026: 27 + 56 + 7 + 23 + 24 + 10 theorem declarations independently replayed under pinned Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a) and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The source and separately imported axiom reports match exactly; only standard axioms (propext, Classical.choice, Quot.sound; choice printed unqualified) or fewer. No errors, warnings, sorryAx or native_decide. See replay.log. The precise external input is GraphSteinerInput, not the unweighted hypergraph theorem; the latter is established in the integrated proof.
