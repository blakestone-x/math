# Two further nine-hull diameter cases

Let S be a hypothetical 17-point Erdős–Pach #132 counterexample, with nine strict hull vertices 0,...,8 in cyclic order and largest lengths D>d>t. There are exactly eight lengths; every non-D length occurs at least 18 times.

Neither of these complete diameter-edge sets is possible:
- A, m=8: 03,04,05,06,16,17,27,38.
- B, m=7: 03,04,05,06,16,27,38.

These are named-case exclusions. Their independent proof does not assume a full census of nine-hull diameter graphs or the no-three-cover theorem. The uniform degree consequence is stated separately.

## Inputs and second-distance patterns

Use the pinned [nine-point-core theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-nine-point-core/README.md), the [active-disk adjacency lemma](https://github.com/blakestone-x/math/blob/857be4212461f2fbb04229264ca1105400305f50/notes/Fathom-proof-batch-2026-12-10-877utc.md), and the [degree-two Hall-compression identity](../degree-two-hall-885/hall-compression.md) proved in the preceding nine-hull packets.

The eight nonextreme points have no diameter or mutual d pairs. Nine-core forces each hull vertex to have a nonextreme d-neighbor. For each of these two graphs, the checker independently verifies the multi-ear upper bound two on nonextreme d-degree and a graph-induced matching of two diameters. Thus d>=D/sqrt(2); every d-double occurs at most once. Applying the common-diameter-center extreme-neighbor rule and active-disk cyclic order leaves exactly six possible doubles:
01,08,12,23,67,78.

They form the path 6-7-8-0-1-2-3, with 4 and 5 isolated.

The strict crossed-diagonal test leaves these six possible hull d edges:
- A: 07,15,26,28,37,48.
- B: 15,17,26,28,37,48.

Eight points with six possible nonrepeatable doubles supply at most 14 d incidences, so at least four of the six hull candidates must be d. Enumerating every subset of size four, five, or six gives 22 full hull-d assignments per case. No m=8-specific multiplicity upper bound is used in case B.

For each such assignment, enumerate all double subsets that can supply at least 18 d pairs. A chosen subset with e doubles can supply at most 8+e incidences. Its attachment components are consecutive hull paths. The checker verifies that at most one of these components contains a hull D/d chord. The exact Hall identity requires a singleton loop in every other component. The eight available attachment slots therefore force exactly one chord-containing component without a singleton, exactly one singleton in each other component, and no d-isolated nonextreme. All possible singleton locations in those components are enumerated.

All eight nonextremes lie on the boundary of the strictly convex disk intersection K=intersection B(H_i,d). They are in strict convex position and have the known cyclic order given by active-center arcs and double transitions.

## Exact third-distance certificate

The same conservative necessary-condition procedure as in the [previous four-type packet](../nine-hull-four-more-888/nine-hull-four-more-types.md) is applied to every remaining full hull t assignment:
1. Enumerate the complete weak radial-sign orders at a nonextreme point, including antipodal ties and hull-edge placements.
2. Use radius-disk convexity and strict crossed-diagonal domination to obtain an optimistic hull t-neighborhood for each fixed d-neighborhood and radial order. Retain every subset and every producing signature; do not require maximal neighborhoods to occur.
3. Couple each pair of profiles by testing all positions of their joining ray and its reverse. Retain separate possibilities for distance exactly t and for an unspecified distance at most the fifth ascending rank.
4. An inner t edge needs an opposed hull witness bridge of length D or d between its d-neighbor sets. Any two disjoint inner t edges must cross in the known inner convex order. Compute the largest compatible set, including edges forced by failure of the lower-rank alternative.
5. In three separate exact-radius adjacency layers D,d,t, reject any two distinct centers with three common points at fixed radii. Unknown lower-rank pairs are never entered in these layers.
6. Reject every complete assignment whose hull, hull-inner, and optimistic inner t counts total less than 18.

The script asserts the elementary degree/matching and hull-pool checks, the six-double list, the Hall slot constraints, each inner bridge bound at most eight, and the complete final stage counts. Pair-compatibility results are cached across attachment patterns for the same hull D,d,t marking. The cache key contains both exact d/t profiles and does not depend on the inner point labels, so it does not add a mathematical assumption.

## Outcome

| Case | Hull d assignments | Surviving hull t masks | Coupled instances | Search nodes | Complete profile assignments | Survivors |
|---|---:|---:|---:|---:|---:|---:|
| A, m=8 | 22 | 96 | 289 | 94,455 | 1,026 | 0 |
| B, m=7 | 22 | 96 | 295 | 29,871 | 18 | 0 |

The detailed 22-row counts for each case are asserted in the standalone checker. Run `node verify-nine-hull-two-degree-four-cases.cjs`.

This excludes the two named diameter graphs, not all nine-hull configurations. No unrestricted resolution of Erdős–Pach #132 is claimed.
