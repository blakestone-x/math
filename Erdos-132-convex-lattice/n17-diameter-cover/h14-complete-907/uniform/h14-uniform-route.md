# An independent uniform replay of the whole fourteen-hull result

Alongside the separate m=8,9,10 proofs and their local geometry, the grouped second-distance procedure for m=4 through 7 also applies unchanged at m=8,9,10. Thus a single finite proof driver suffices to check every integer m from 4 through 10 exclusively using complete higher/second-rank diameter and d markings, convex rank intervals, and the no-three-cover and no-nine-circle inputs in the four-through-six manuscript. There is no reliance in this uniform cross-check on the analytic end marking at m=8, on third-rank transfer routines, or on the previously published m=9 hull exclusions. The global counting and cover arguments dispose of m outside 4 through 10.

|Diameter pairs|Raw unit orbits|After cover|d marks|Group visits|Terminal roots|Lower-rank nodes|Max per terminal|Unresolved|
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
|4|202|41|762,117|41,148|166|1,850|167|0|
|5|593|278|1,034,666|60,758|598|6,140|181|0|
|6|1,374|1,032|806,633|81,612|730|7,920|181|0|
|7|2,565|2,338|410,060|78,940|966|12,600|203|0|
|8|3,784|3,693|150,873|59,386|830|13,952|237|0|
|9|4,494|4,467|46,071|36,346|376|9,988|223|0|
|10|4,151|4,146|11,393|16,728|235|5,503|113|0|

For each integer m=4,…,10 run `node verify-h14-uniform.cjs m` with that numerical argument; add `--positive` for the circle-control suite. The code rejects a new orbit only using the previous complete-marking capacity, three-vertex-cover obstruction, valid interval or forced nine-on-circle tests. All children of every rank split are visited where not already contradictory. A bound of 256 protects each terminal root; the largest across all seven values is 237, and none times out. There are no nonconflicting fully assigned leaves.

This alternative does use the previously established [no-nine-circle bound](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/nine-circle-bound.md) and [no-three-cover theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md). It corroborates, rather than replaces, the local results that avoid these dependencies where reported.
