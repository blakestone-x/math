# Fourteen hull vertices and eight diameter pairs are impossible at 17 points

**Theorem (scoped).** A putative 17-point counterexample to Erdős–Pach #132 cannot have precisely fourteen strict extreme vertices and precisely eight diameter pairs. This is a whole (h,m) slice, not a solution for all 17-point configurations.

The [earlier high-component result](../h14-m8-high-components-897/h14-m8-high-components.md) excluded the cyclic orbit and forest counts k=5,6. The [next companion](../h14-m8-three-four-898/h14-m8-three-four.md) excluded k=3,4. Here k denotes the number of connected components containing a diameter edge; an isolated vertex is not counted. With eight forest edges at fourteen hull vertices, k ranges from 1 to 6. The following certificate rules out k=1 and 2, completing the slice.

### Exact final two cases

Use the eight positive distance ranks of the [17-point reduction](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md), with diameter rank 8 and other distances each occurring at least 18 times. The hull may omit some low ranks. Regenerate the ordered-diameter crossing/step/extension enumeration and the complete multi-ear, d and t markings described in the preceding two companions. The one-component case does **not** skip any marking by a previous isolated-subgraph result. Both k values use all applicable forests and compare their own distinct rank configurations anew. No nine-core classification or all-17 diameter forest input is needed.

| k | Forest types | Complete candidate d marks | Passing some d-level chamber | Surviving top-three hull markings | Remaining after lower-rank search |
|---|---:|---:|---:|---:|---:|
| 1 | 226 | 9,586 | 90 | 40 | 0 |
| 2 | 1,203 | 65,356 | 321 | 21 | 0 |

For each candidate forest, compatible multi-ear profiles have d-degree at most 2, and an induced matching of two diameters exists (both verified for each type). Nonextreme sites cannot be endpoints of a diameter, or form a d edge with each other, by strict convexity of an enclosing disk. Thus the same distinct-double and three-site capacity bounds from [the multiear proof](https://github.com/blakestone-x/math/blob/7cc92f45953dd80c5e9c88a35afce0936ddb2cd6/Erdos-132-convex-lattice/n17-diameter-cover/fourteen-nine-five-861/h14-nine-multiear.md) apply. Only its per-configuration geometry is used, not its numerical census for nine diameters. The exact top-rank search uses strict crossed-sum chambers and the [trapezoid-product/Ptolemy rank interval rules](https://github.com/blakestone-x/math/blob/df84aae8b998858c3edc0cf66709b405c3bf9d08/notes/Fathom-proof-batch-2026-12-10-892utc.md), exactly as in the three/four companion.

For each of the 61 final markings and ten top-four chambers, fix the top three ranks; all other hull distances are in [1,5]. Propagate the necessary crossed-sum, equal-product involution, and Ptolemy product order bounds. Reject an empty interval. Otherwise branch over every integer rank in one nontrivial interval and repeat. A nonempty fully assigned leaf or a visit budget reached before elimination returns *unproved*, never a certificate. All chambers and all markings were eliminated. On the one-component side 40 nonempty chamber roots required 242 search nodes altogether, at most 17 per marking/chamber. On the two-component side 63 nonempty roots required 499 nodes, at most 39 per marking/chamber. The budget is 100. All true length vectors are covered by the strict-chamber convention (perturb only to determine crossed-sum order, retaining all required original strict comparisons); all exact product tests are necessary for the unperturbed vector.

Run `node verify-h14-m8-final.cjs` without arguments or with `1` or `2` for an individual component count. The companion proofs and their separate verifiers supply the other component counts. No floating-point geometry or numerical fitting is involved.
