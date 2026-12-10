# Six diameters are impossible in the two-inactive ten-hull sector

**Theorem.** In a hypothetical 17-point counterexample to Erdős–Pach #132 with ten strict hull vertices, if exactly two hull vertices are not endpoints of any diameter pair, then there are only four or five diameter pairs. The four- and five-diameter cases are not excluded by this theorem.

The [two-inactive lens theorem in batch 966](https://github.com/blakestone-x/math/blob/c86b2ee2a452917d4992d30e4d94fe966be576ad/Erdos-132-convex-lattice/n17-diameter-cover/h10-two-inactive-lens-966/theorem.md) gives ten possible diameter supports in this sector, with multiplicities four, five, six, seven occurring in one, two, four, three types respectively. [Batch 967](https://github.com/blakestone-x/math/blob/3339fa16980bc36683bf273d335958dd08c8bd79/notes/Fathom-proof-batch-2026-12-10-967utc.md) rules out every seven-diameter type and one six-diameter type (type 4). We exclude the other three six-diameter types:

| Type | Diameter chords |
|---|---|
| 3 | 16, 17, 27, 28, 38, 49 |
| 5 | 16, 17, 27, 38, 39, 49 |
| 6 | 16, 17, 27, 38, 48, 49 |

The input census is the exact lens and seven-site support enumeration of 967. A hull second-distance marking must include the inactive chord, admit both its contacts on a heavy side, and obey the strict convex diagonal comparison. A nonextreme support has size at most two and a double is an allowed adjacent pair of active sites. Those footprints may not repeat; every active vertex is supported. We enumerate all allowed support multisets, retaining repeats of singletons, check multiplicity and the correlated half-occupancy, and test the independent-set form of nine-core using both largest ranks. No separate four-cycle or third-rank spoke condition is needed.

For each type we then quotient the surviving hull marks by the dihedral maps preserving its diameter forest and the unordered inactive chord. All exact lower hull-rank completions are enumerated in both top-three rank-sum chambers, with the two upper ranks fixed. The only exclusions are completed zero-leaf searches, based on strict convex quadrilateral inequalities, product/trapezoid rules, oriented SSS, and the no-nine-cocircular reduction. The code is unchanged from 967.

| Type | Surviving hull marks | Reflection representatives | Completed chambers | Visits | Complete hull words |
|---|---:|---:|---:|---:|---:|
| 3 | 208 | 208 | 416 | 1,523,088 | 0 |
| 5 | 98 | 53 | 106 | 739,970 | 0 |
| 6 | 98 | 54 | 108 | 574,273 | 0 |

All 630 chambers completed with a maximum of 36,031 visits in any single chamber. No Gram or affine verdict was necessary in these three types. Together with 967 this exhausts six diameters, leaving only four or five in the stated two-inactive class.

**Replay.** Run python3 verify.py to independently reconstruct the support and orbit coverage and check every terminal receipt. For each mask in the relevant ledger, node rank.cjs TYPE MASK repeats both exact chambers; its distributed 90,000 cap is above the observed maximum. Budget exhaustion would report a failure to certify, never an exclusion.
