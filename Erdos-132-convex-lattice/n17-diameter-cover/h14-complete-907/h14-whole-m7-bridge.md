# No fourteen-vertex convex hull in a 17-point Erdős–Pach #132 counterexample

**Theorem.** If a planar set of 17 distinct points has exactly fourteen extreme vertices, then at least two distinct positive distances each occur on at most 17 unordered pairs. Equivalently no 17-point counterexample to the first question of #132 has exactly fourteen extreme vertices. Points on hull edges which are not extreme are not counted among the fourteen.

**Last case, seven diameter edges.** Work in the established [17-point eight-distance/no-three-cover reduction](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md). Use the [no-nine-on-a-circle lemma](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/nine-circle-bound.md), not a rule banning every eight-point circle. Regenerate diameter masks with exactly seven edges. Of the 2,565 dihedral types, 2,338 pass the three-cover test. There are 69,555 labeled masks including two cyclic masks in one orbit; that orbit has no candidate second-distance marking. Every surviving orbit satisfies the verified nonextreme second-distance degree bound of two, using the [multi-ear methodology](https://github.com/blakestone-x/math/blob/7cc92f45953dd80c5e9c88a35afce0936ddb2cd6/Erdos-132-convex-lattice/n17-diameter-cover/fourteen-nine-five-861/h14-nine-multiear.md). Only orbit-specific grades are used; where an induced matching of two diameters cannot be verified, the weaker three-site degree bound is substituted.

Use exactly the preceding four-through-six grouped second-distance verifier, with m=7: all full candidate d-markings enter the appropriate group; shared forced/forbidden d edges tighten interval ranks; split both ways on a distinguishing bit and then branch on all shorter rank values. Shared circles of isosceles trapezoids are merged **only** across three common extreme sites; a merge of at least nine vertices contradicts the pinned circle lemma. The four highest rank sum chambers, exact trapezoid product and Ptolemy rules follow the [published interval sieve](https://github.com/blakestone-x/math/blob/df84aae8b998858c3edc0cf66709b405c3bf9d08/notes/Fathom-proof-batch-2026-12-10-892utc.md). See the four-through-six companion for each rule and its justification. Neither the absence of cyclic graphs nor a prior seven-edge classification is assumed.

| Seven-edge graph type | Orbits passing cover | Complete d markings | Group visits | Low-rank nodes | Max visits per terminal root |
|---|---:|---:|---:|---:|---:|
|Forest, 1 component|55|12,581|3,006|336|33|
|Forest, 2 components|540|120,879|22,192|2,339|69|
|Forest, 3 components|1047|193,040|36,964|6,658|203|
|Forest, 4 components|570|72,118|12,840|1,117|19|
|Forest, 5 components|117|10,952|3,246|1,511|147|
|Forest, 6 components|7|384|280|37|11|
|Cyclic|1|0|0|0|0|
|Forest, 7 components|1|106|412|602|129|
|Total|2,338|410,060|78,940|12,600|203|

All 966 terminal mask/chamber searches reject, none at its protective 256-visit budget. A budget hit or nonconflicting complete assignment would have been recorded as unresolved. Run `node verify-h14-m7-grouped.cjs` or add `--positive` for the independent circle controls.

**Completeness across all diameter counts.** Write m for the number of unordered pairs at the diameter. If m≤3, selecting one endpoint per diameter gives a vertex cover of size at most three, forbidden by the no-three-cover result. If m≥11, the seven nondiameters, each occurring at least 18 times, would use more than the 136 available unordered pairs together with the diameters. The intermediate cases are exhaustive:
* m=4, 5, 6: [four-through-six grouped second-distance proof](../h14-m4-m6-906/h14-m4-m6-grouped.md).
* m=7: the present proof.
* m=8: [fourteen-hull eight-diameter companion](../h14-m8-complete-900/h14-m8-complete.md), covering its cyclic case and all six forest component counts.
* m=9: [complete fourteen-hull, nine-diameter proof](https://github.com/blakestone-x/math/blob/df84aae8b998858c3edc0cf66709b405c3bf9d08/notes/Fathom-proof-batch-2026-12-10-892utc.md).
* m=10: [fourteen-hull ten-diameter proof](../h14-m10-complete-902/h14-m10.md), with both direct d-only and third-rank routes.

The conclusion has no restriction on the number of diameter pairs within this hull slice. It does not by itself prove anything about configurations with a different number of extreme vertices or solve the general problem.

## Uniform alternative

[One checker for every diameter count 4 through 10](uniform/h14-uniform-route.md) also verifies the whole slice from the same grouped second-distance rules. This is a separate computational route for the already settled counts 8–10.
