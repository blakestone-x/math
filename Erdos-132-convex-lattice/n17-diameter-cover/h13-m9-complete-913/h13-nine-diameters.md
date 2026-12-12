# Thirteen strict hull vertices and nine diameter pairs are impossible

**Theorem.** A 17-point counterexample to the first question of Erdős–Pach #132 on exactly thirteen strict extreme vertices cannot have nine diameter pairs. With [the ten-diameter companion](../h13-m10-complete-911/h13-ten-diameters.md) and the general upper bound ten, any remaining example in this hull slice has at most eight diameter pairs. This does not exclude eight or fewer.

Use the [eight-rank count and no-three-cover theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md) and the [no-nine-cocircular theorem](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/nine-circle-bound.md). Label thirteen strict hull sites cyclically. The minimum cyclic diameter step is four; a step-four diameter forces both span-eight complementary subchords. The minimum step for a second-distance chord with two diameter-isolated endpoints is five. The four nonextremes, multi-ear capacity, and complete d-subset generation are as in the thirteen-hull ten-diameter proof, but the diameter and second-distance census is regenerated at exactly nine diameter edges. Each relevant type is independently checked for nonextreme d-degree at most two, and the duplicate-double/common-center filters are used only where supported by the induced-matching test. Here d is the second distance.

For each complete diameter mask use the grouped d-mask sieve: force shared d bits to 7 and cap bits absent from the entire family at 6; propagate [strict convex sums, shared products and Ptolemy order](https://github.com/blakestone-x/math/blob/df84aae8b998858c3edc0cf66709b405c3bf9d08/notes/Fathom-proof-batch-2026-12-10-892utc.md); enforce the eight-point circular cap by merging forced isosceles trapezoid circles across three sites. Split on both truth values of a distinguishing d edge. When a complete d marking is fixed, branch on every integer rank in a nonsingleton hull chord interval. The first-stage 512-node budget per marking/chamber leaves a marking unresolved rather than excluded when binding. The tables include all cyclic mask orbits, not an appeal to a global forest classification.

|Type|Raw orbits (labels)|Pass three-cover|Complete d masks|Handed off|
|---|---:|---:|---:|---:|
|Forest, one component|1,821 (46,722)|1,641|34,185|42|
|Forest, two|2,546 (64,883)|2,468|43,389|127|
|Forest, three|1,004 (25,766)|999|7,843|14|
|Forest, four|105 (2,457)|105|235|31|
|Cyclic|282 (6,721)|226|749|18|
|Total|5,758 (146,549)|5,439|86,401|232|

First-stage visits: 218,010 group nodes, 27,813 terminal mask/chamber roots and 1,443,499 low-rank nodes. 

### Final certificate

Start independently from each remaining diameter and d marking, not cached group intervals. Fix the diameters at 8 and the full d mask at 7. Generate the hull rank-6 (third distance t) candidate edges, forced edges and incompatible pairs using the [rank-three hull cap and crossing rules](https://github.com/blakestone-x/math/blob/df84aae8b998858c3edc0cf66709b405c3bf9d08/notes/Fathom-proof-batch-2026-12-10-892utc.md). For example, an uncrossed t edge opposite a diameter requires both diagonals to have rank at least 7. Opposite a d edge, either one diagonal is a unit or both must be at least d. Two disjoint noncrossing t edges require at least one longer diagonal. A proper span-six subchord of a longest-side cap has rank at least six. The equal-leg two-cap incompatibility rules apply to crossed pairs of equal diagonals.

Set every other hull pair to ranks 1 through 5, except that a permitted t candidate may reach 6 and all forced t edges are set to 6. Whenever an additional chord becomes forced at 6, remove 6 from every conflict neighbor; reject two conflicting forced t edges. Alternate with the interval/circle checks, then try every integer in a nonsingleton interval. A fully assigned nonconflicting leaf or a budget hit would be recorded as unproved. All ten top-four sum chambers and all 232 remaining d markings are rejected; no terminal branch hits the 4,096-visit limit. This search does not assume any bound on the number of t neighbors of a nonextreme point.

|Type|Exhausted d masks|Terminal visits|Maximum per chamber|
|---|---:|---:|---:|
|One component|42|62,422|2,161|
|Two|127|123,634|1,113|
|Three|14|9,274|561|
|Four|31|24,234|649|
|Cyclic|18|13,659|2,310|
|Total|232|233,223|2,310|

Run `node verify-h13-m9.cjs` for both stages. It checks the regenerated frontier against the embedded list (two base-36 digits per hull chord index) before discharging it. `--second-only` replays only the terminal step. The proof uses integer rank constraints and no numerical fitting.
