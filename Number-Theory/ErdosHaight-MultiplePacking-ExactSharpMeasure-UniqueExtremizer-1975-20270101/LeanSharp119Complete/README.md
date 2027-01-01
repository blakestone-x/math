# Sharp quantitative Erdős–Haight multiple-packing stability

[Exact sharp stability manuscript](https://github.com/blakestone-x/math/tree/de86b46f233644ab9cdebd3972e7bd38aad6187f/Number-Theory/ErdosHaight-MultiplePacking-ExactSharpMeasure-UniqueExtremizer-1975-20270101/SharpStability).

The literal theorem `HaightStability.complete_stability` uses actual measurable real subsets of (1,∞), the original pointwise admissibility condition, Lebesgue measure and symmetric difference. Every admissible S satisfies |S△S*| ≤ 119(1141/720−|S|), with equality iff S agrees almost everywhere with (S*\T)∪T/4∪T/3∪2T/5 for a measurable T⊆(20/3,27/4). `exchange_admissible` is pointwise; `exchange_sharp` computes exact exchange deficit and symmetric difference. `equality_deficit_range` proves precisely the attainable equality deficits [0,1/720], and `optimal_constant` proves the best possible global constant 119.

All 343 rational open cells and 720 scaled-breakpoint pairs are checked in small kernel-evaluated chunks, without an external numerical or certificate hypothesis. `certified` packages these exact statements and discharges the intermediate Certified parameters in the final theorem. The infinite tail uses a simplified bound: the perturbed weight is still at least 2 on (1,3/2) away from breakpoints, and at least 1 on (3/2,2), so the original harmonic lower bound log(3)-5/s is already >60/59 for s≥72. Actual integration, equality saturation, inverse scaling of null sets and exact mass balance establish the full equality classification.

Public dependencies:
- [LeanSharpMeasure](https://github.com/blakestone-x/math/tree/cc03d1092d3df8dfad5fd8ad4abfda51b55bd50b/Number-Theory/ErdosHaight-MultiplePacking-ExactSharpMeasure-UniqueExtremizer-1975-20270101/LeanSharpMeasure)
- [LeanCompleteUniqueness](https://github.com/blakestone-x/math/tree/933ef8aeba88f76c7c4055b459c7373aced41a4d/Number-Theory/ErdosHaight-MultiplePacking-ExactSharpMeasure-UniqueExtremizer-1975-20270101/LeanCompleteUniqueness)

The cutoff-one result is fully formalized; the direct rescaling and positive-number variants in the manuscript are not separate theorems in this package.

Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Defaults assume this directory is a sibling of both dependency directories; override BASE_DIR and UNIQUE_DIR if needed. Sequential kernel evaluation takes several minutes; no generated binary files are required. All 142 new source declarations are checked against matching fresh-import reports. No placeholders or nonstandard axioms.
