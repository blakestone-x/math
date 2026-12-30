# Lean: weighted Lüroth sumset geometry

This module formalizes the principal weighted equal-bound set-theoretic criterion, including all three sufficiency strips and exact endpoint inequalities; the exact interval-thickening criterion; and a nonempty gap window for unequal bounds. These statements use the explicit digit/admissibility assumptions of `SourceHyp`, `FirstSplit`, and `GapHyp`.

Key actual declarations include `equal_bounds_iff`, `thickening_iff`, `deficit_nested_gap`, and `deficit_window_gap`. The full source expansion and verification of the assumptions for Lüroth digit sets, as well as the irrational rotation/density argument giving arbitrarily many unequal-bound gaps, remain mathematical prose. This is not a claim that the entire unequal-bound theorem is formalized.

Run with Lean 4.30.0-rc1 and Mathlib pinned at a090f46da78e9af11fee348cd7ee47bf8dd219d2:

```sh
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh
```

Independent exact source and importer recompilation passed: 52 declarations, 104 matching source/import reports, no admissions and only standard Lean axioms. [Root build log](root-build.log).
