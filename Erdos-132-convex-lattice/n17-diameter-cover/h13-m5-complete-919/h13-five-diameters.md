# Five diameter pairs are impossible at thirteen hull vertices

**Theorem.** A hypothetical 17-point counterexample to the first question of Erdős–Pach #132 with exactly thirteen strict extreme vertices cannot have five diameter pairs. Together with [the four-diameter exclusion](../../../notes/Fathom-proof-batch-2026-12-10-916utc.md), [the eight-diameter exclusion](../../../notes/Fathom-proof-batch-2026-12-10-917utc.md), their linked high-count companions, and the trivial end bounds from the count and cover theorems, only six or seven diameter pairs remain in this hull-size slice.

Use the eight-distance count and the [no-three-vertex-cover theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md), and the [no-nine-cocircular theorem](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/nine-circle-bound.md). As in batch 916, the complete diameter masks use the thirteen-vertex cap/step tests; all cyclic choices are retained unless independently rejected. The multi-ear profiles give the four nonextremes at most two second-distance neighbors each. Generate all hull second-distance markings compatible with the exact cap, conflict and incidence tests.

For each of the ten crossed-sum chambers, group complete second-distance masks by their common fixed and forbidden edges. The checker propagates the same necessary convex rank, trapezoid-product, circle and Ptolemy rules as batch 916; uncertain intervals branch on every allowed rank, and undecided marks split into both possibilities. After fixing a mask it applies the conditional third-distance eligibility, forced-edge and pair-conflict rules. Reaching a visit cap is an unresolved marking, not a rejection.

|Diameter type|Raw orbits|After cover|Entering d masks|Unproved after coarse cap|Terminal visits|Max terminal visits per marking/chamber|
|---|---:|---:|---:|---:|---:|---:|
|Forest, one component|102|0|0|0|0|0|
|Forest, two|436|0|0|0|0|0|
|Forest, three|462|180|876,087|808|543,844|1,651|
|Forest, four|147|147|529,340|273|172,000|705|
|Forest, five|14|14|90,174|44|29,594|745|
|Cyclic|1|0|0|0|0|0|
|**Total**|**1,162**|**341**|**1,495,601**|**1,125**|**745,438**|**1,651**|

The first stage uses a 400-visit budget for each low-rank search. The second independently restarts from every unproved complete diameter/second-distance marking in all ten chambers, allowing up to 4,096 visits per marking/chamber. Every marking is excluded; no final budget binds. Run `node verify-h13-m5.cjs`; the driver regenerates both stages and asserts the complete ledger. This is a thirteen-hull, 17-point case exclusion, not the full thirteen-hull case or the unrestricted problem.
