# Internal synthesis audit: all simple odd diameter cycles (2173)

**PASS, 2026-12-13 UTC.** I reviewed the exact 2,206-byte `theorem.md` including final LF, SHA-256
`859631b8590c4eac0a51b14ee940c7c6237296428b70d529677352497fdba123`.
I read back all six linked theorem files at [the same repository revision](https://github.com/blakestone-x/math/tree/948d6d94ea2bcfe0613aebf1368a5764c4faa60b/Erdos-132-convex-lattice). The two pentagon files matched the separately reviewed bytes.

## Branch and witness checks

* An odd simple cycle has length $3,5,7,9,11$ or an odd length at least 13. Only the $h$ edges of the given cycle are diameters, so their multiplicity is $h\le n$. An isolate is isolated only in that graph. No argument deletes such sites or replaces the original order in a multiplicity threshold.
* At three vertices the required triangle is equilateral at the diameter of the full set. Theorem 1985 assumes $n\ge5$ and permits even additional diameter endpoints; it applies to this subcase.
* The regular and nonregular alternatives in 2168 and 2170 are disjoint and exhaustive at five. Both require the whole diameter graph to be that cycle and isolates. The smaller-order portion of 2170 retains its finite and classification dependencies.
* At seven, nine and eleven, 2152 gives the rare-distance conclusion, and when ranks two and three are both rich it gives **regularity of all the active vertices**. Consequently 2110 applies to exactly this same set after a harmless rescaling. Its §4 uses $k+j>h$ to realize $r-q$ and bounds all minimum pairs by fewer than $3i<n$ using $i<j\le h$, including the collinear inner case. Thus the stated weaker bound of at most $n$ is valid.
* For odd $h\ge13$, 2167 directly gives rarity of the minimum under both richness hypotheses. If either rank is not rich it already supplies the second witness. The scale normalization preserves all ranks, ties and unordered multiplicities. Three distinct lengths exist for $h\ge7$, for example by the active-side scan in 2095 §1.

These are checks of the synthesis against its inputs, not an independent rerun of their entire proof trees. In particular the interval-certificate input 2151 used by 2152 and 2167 and the finite classifications behind 2170 remain dependencies. This is not an assertion for cycles with arbitrary attached trees, diameter forests, or all planar sets. No novelty claim, formal verification or external review is implied.

## Source locks

SHA-256 of each cited theorem at the pinned revision:

* [1985](../equilateral-diameter-triangle-classification-1985/theorem.md): `c4a02cae9f9f582b7b3a13d7c592c3c0f3a70b1c7f99bc4efe41ef2f60b9cbc8`
* [2168](../regular-five-diameter-cycle-rarity-2168/theorem.md): `f3fdb2c6cd678278a5678044a85d4387085dd3f3a17698e8f33b633ac0e71ea6`
* [2170](../irregular-five-diameter-cycle-rarity-2170/theorem.md): `238781f7f38962a210dfcca3b7f909adbef2e37d9263c6d70df3ea512b8e61a0`
* [2152](../odd-diameter-cycles-seven-nine-eleven-2152/theorem.md): `1d00ca80ae2926a5cf0b36169c9d9d51d04a7bf6f2b65f4585e552a08ccb4c88`
* [2167](../large-simple-odd-diameter-cycles-2167/theorem.md): `3e1dacb7c5620d65a82bfbbd1ceabbe4cd8d0ce80050852de8df9b468808f5cc`
* [2110](../regular-odd-diameter-cycle-eight-rank-rarity-2110/theorem.md): `42cb93abb551d553e0ddbe917d3775b649f80496108e1347c2e4d65ff9f9ab14`
