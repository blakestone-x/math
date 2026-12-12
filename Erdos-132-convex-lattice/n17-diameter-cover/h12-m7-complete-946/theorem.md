# Twelve strictly extreme points and seven diameter pairs are impossible at seventeen points

**Theorem.** A counterexample at 17 points to the first question of Erdős–Pach #132 cannot have twelve strictly extreme sites and seven diameter pairs. The other five sites may be on hull edges. This is a complete fixed-multiplicity result, not a solution of the full problem.

## Necessary geometry and completed sectors

Use the no-three-cover and no-nine-cocircular inputs and all twelve-hull lemmas pinned in [the ten-diameter result](https://github.com/blakestone-x/math/blob/cd0337210df11a1efbe5d137525d3f919cff4ebf/Erdos-132-convex-lattice/n17-diameter-cover/h12-m10-complete-926/theorem.md). They constrain the diameter chord spans, convex diagonal sums, second-distance spokes, and exact rank propagation independent of the number of diameter pairs. The forest/cyclic component label is used only to split the work, not as a premise.

The independent clique census gives 101,808 labeled diameter markings, or 4,342 dihedral classes. The three-site cover test leaves 2,409 classes. Independent Python enumeration regenerates 610,743 possible second-distance hull marks. The complete admissible census comprises the cyclic class `c0` and the forest classes `f1` through `f5`, where the suffix for a forest is the number of its nontrivial components.

[Batch 937](../../../notes/Fathom-proof-batch-2026-12-10-937utc.md) closed the cyclic, four-tree and five-tree sectors; [batch 943](../../../notes/Fathom-proof-batch-2026-12-10-943utc.md) closed the entire single-tree sector, including its one budget-only residual. Here the two- and three-tree sectors are replayed in twelve disjoint shards of the canonical diameter orbit index, all with an empty unproved list:

| Forest sector | After cover | Hull d marks | Fresh terminal marks | Visits | Max | Open |
|---|---:|---:|---:|---:|---:|---:|
| Two trees | 1,134 | 321,834 | 11,340 | 4,713,804 | 6,835 | 0 |
| Three trees | 754 | 151,061 | 7,480 | 3,490,761 | 3,695 | 0 |

Across all six sectors there are 25,667 stage-two inputs and 11,964,167 visits. Every stage-two budget miss stays unproved; the sole such row (in the single-tree sector) was completely rechecked with 31,413 visits and no complete rank label in 943. The combined ledger records all entering sectors and that one row, then the cited 943 supplies its closure. No product of per-shard successes is used as a statistical inference.

## Replay

Portable reference: set `SECTOR=f2,f3` and run `node ../h12-m7-m8-sectors-937/verify.cjs 12 j 7` for each integer j=0 through 11. The completed primary runs used the independent N-API C++ port of four hot rank tests, calibrated against the portable JS receipts in batches 940 and 942. Build it on Linux with `c++ -std=c++17 -O3 -shared -fPIC rank-addon.cpp -o allfast.node`; then run `SECTOR=f2,f3 node verify-accelerated.cjs 12 j 7`. Do not disable assertions. `python3 independent-all-d.py 7 1 0` independently regenerates the entire 610,743-mask input census. `node ../h12-m7-m8-sectors-937/independent-census.cjs 7` independently regenerates the diameter classes with a different enumeration order.

Together with the prior six-, eight-, nine-, and ten-diameter results, and the pair-count ceiling of ten, a hypothetical twelve-hull counterexample can now have only four or five diameters (one through three are excluded by the no-three-cover theorem). This last sentence uses those separately proved results and does not settle the remaining two multiplicities.
