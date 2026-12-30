# Weighted connectivity switching: exact Lean reduction to matching

The formalization proves the positive weighted shape reduction in the [companion manuscript](../../manuscript.pdf). For a finite set of vertices and switches, finite nonempty position sets with arbitrary rational weights, and every pairwise-intersecting shape comprised of two-element edges, the last theorem `Switching.Model.weighted_shape_matching_reduction` constructs the minimum baseline and shape realization and proves, for every distinct pair of terminals and rational budget, equivalence between feasible original switching configurations and matching feasibility in its literal constructed incidence graph at the same budget after accounting for baseline weight.

The nine modules establish local/global matching gadgets, path extraction and converse, signed cost bounds, star/triangle shapes, exact baseline normalization, and the typed bridge to the original model. Empty and repeated positions and negative rational position weights are allowed. Algorithmic running time, negative hardness, and minor-free FPT claims are not part of this formalization.

## Reproduce

Lean 4.30.0-rc1 (commit 714601b) and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 are pinned. Build their dependencies using the standard Mathlib workflow, then run:

```sh
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/mathlib bash build.sh
```

The script builds all nine modules into a fresh temporary directory, checks their independently importing check files, compares each report, and rejects placeholders or nonstandard axioms.
