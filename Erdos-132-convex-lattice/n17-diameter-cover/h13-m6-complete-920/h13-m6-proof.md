# Six diameter pairs are impossible at thirteen hull vertices

**Theorem.** A hypothetical 17-point counterexample to the first question of Erdős–Pach #132 with exactly thirteen strict convex-hull vertices cannot have exactly 6 diameter pairs.

Use the [eight-distance reduction and no-three-cover theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md) and the [no-nine-cocircular theorem](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/nine-circle-bound.md). The [thirteen-hull four-diameter proof](../../../notes/Fathom-proof-batch-2026-12-10-916utc.md) explains the cap, incidence and exact rank conditions. This certificate rebuilds the complete diameter and second-distance census at 6 diameter edges, including cyclic orbits; no global acyclicity assumption is used. The necessary inequalities and forced-circle checks are kept throughout the grouped exact search.

For each of the ten crossed-sum chambers, split by complete second-distance masks and by each possible integer rank of every forced branching chord. Conditional third-rank cap and crossing rules are applied to each selected d marking. The first 400-node cap merely hands unproved markings to the second stage; it never counts them as rejected. Restart from each unresolved diameter/second-distance marking, in every chamber, with the complete conditional third-rank state and a 4,096-node budget. Any budget hit or consistent full rank assignment would leave the marking unresolved.

|Type|Raw orbits|After cover|Candidate d masks|First-stage frontier|Terminal visits|Max terminal visits|
|---|---:|---:|---:|---:|---:|---:|
|Forest, 1 components|276|0|0|0|0|0|
|Forest, 2 components|1,012|333|384,955|525|413,180|3,773|
|Forest, 3 components|990|732|674,648|924|595,150|889|
|Forest, 4 components|324|324|238,289|337|203,394|689|
|Cyclic|4|0|0|0|0|0|
|Forest, 5 components|36|36|25,708|14|10,640|587|
|Forest, 6 components|1|1|1,471|2|1,732|433|

All 1,802 frontier masks were excluded in 1,224,096 terminal visits, with maximum 3,773 in any marking and chamber. No final budget bound was reached. The default `node verify-h13-m6.cjs` independently regenerates both stages from the entering 1,325,071 candidate d masks; the reference receipt summarizes the asserted outcome.
