# Constructing a nontranslation-invariant metric from cubic cycle feasibility

The Lean development proves exact graph path-sum potentials from closed cycle relations, antipodal averaging of cubic edge functions, and the actual metric axioms together with bidirectional triangle equality. The main theorem `cubic_cycle_metric` establishes a genuinely nontranslation-invariant metric under the explicit finite exposed-vertex, ascent, antipodal and positive coefficient conditions.

The source polytope geometry establishing these hypotheses, the fundamental-cycle reduction, necessity via tensor trace, and scalar rigidity classification remain in the manuscript/appendix.

## Reproduction

Use Lean 4.30.0-rc1 and matching pinned Mathlib. Run `LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh`. Independent clean replay: 46 declarations, 92 matching source/import axiom reports.
