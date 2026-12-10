# Seven diameter pairs are impossible at thirteen hull vertices

**Theorem.** A hypothetical 17-point counterexample to the first question of Erdős–Pach #132 with exactly thirteen strict convex-hull vertices cannot have exactly 7 diameter pairs.

Use the [eight-distance reduction and no-three-cover theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md) and the [no-nine-cocircular theorem](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/nine-circle-bound.md). The [thirteen-hull four-diameter proof](../../../notes/Fathom-proof-batch-2026-12-10-916utc.md) explains the cap, incidence and exact rank conditions. This certificate rebuilds the complete diameter and second-distance census at 7 diameter edges, including cyclic orbits; no global acyclicity assumption is used. The necessary inequalities and forced-circle checks are kept throughout the grouped exact search.

For each of the ten crossed-sum chambers, split by complete second-distance masks and by each possible integer rank of every forced branching chord. Conditional third-rank cap and crossing rules are applied to each selected d marking. The first 400-node cap merely hands unproved markings to the second stage; it never counts them as rejected. Restart from each unresolved diameter/second-distance marking, in every chamber, with the complete conditional third-rank state and a 4,096-node budget. Any budget hit or consistent full rank assignment would leave the marking unresolved.

|Type|Raw orbits|After cover|Candidate d masks|First-stage frontier|Terminal visits|Max terminal visits|
|---|---:|---:|---:|---:|---:|---:|
|Forest, 1 components|676|262|66,270|93|90,365|2,192|
|Forest, 2 components|1,892|1,317|337,454|1,017|777,907|1,937|
|Forest, 3 components|1,524|1,405|285,906|793|504,750|765|
|Forest, 4 components|431|431|61,780|174|109,936|675|
|Cyclic|34|10|92|0|0|0|
|Forest, 5 components|39|39|3,978|20|13,442|537|
|Forest, 6 components|1|1|79|1|1,094|543|

All 2,098 frontier masks were excluded in 1,497,494 terminal visits, with maximum 2,192 in any marking and chamber. No final budget bound was reached. The default `node verify-h13-m7.cjs` independently regenerates both stages from the entering 755,559 candidate d masks; the reference receipt summarizes the asserted outcome.

## Complete thirteen-hull theorem

Consequently, **every 17-point planar set with exactly thirteen extreme vertices determines at least two distinct distances each occurring on at most seventeen unordered pairs**. For a putative counterexample the pinned reductions give eight distances, seven each used by at least eighteen pairs, and diameter vertex-cover number at least four. At most three diameter pairs would give a cover by at most three vertices; eleven or more would give at least 137 pairs, but only 136 exist. The remaining counts 4 through 10 are covered by the exact proofs:

- [Four diameter pairs](../../../notes/Fathom-proof-batch-2026-12-10-916utc.md), [five](../../../notes/Fathom-proof-batch-2026-12-10-919utc.md), and [six](../../../notes/Fathom-proof-batch-2026-12-10-920utc.md).
- Seven diameter pairs: this packet.
- [Eight](../../../notes/Fathom-proof-batch-2026-12-10-917utc.md), [nine](../../../notes/Fathom-proof-batch-2026-12-10-913utc.md) and [ten](../../../notes/Fathom-proof-batch-2026-12-10-911utc.md).

Together with the [complete fourteen-extreme-vertex theorem](../../../notes/Fathom-proof-batch-2026-12-10-907utc.md), this excludes both of these hull sizes at 17 points. Neither theorem claims the unrestricted 17-point case or the unrestricted conjecture.
