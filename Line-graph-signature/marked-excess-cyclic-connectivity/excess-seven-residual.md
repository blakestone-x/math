# Cyclic six-edge-connectivity: exact residual for t=0, j=7

Let K be simple, bridgeless, cubic, of girth at least six and cyclic edge connectivity at least six. Subdivide distinct links once to form an even-rank graph U. Let t=0 and j=7 in the maximum matching normalization of [the direct small-excess note](small-excess.md). This note proves the acyclic matching target r/2−1 for all distributions of surplus among overfull full-marked components except a single geometric residue described below. The [terminal orientation exchange](excess-seven-zero-exposure.md) resolves the remaining residue.

## Adjacent erasures and cotree score

For a full-marked component of surplus a (rank a+1), erase up to floor(a/2) specified adjacent pairs, sequentially leaving every marked component cyclic. For one pair this is [the adjacent-erasure lemma](excess-five.md). For repeated pairs, the deepest-special construction of [the two-center note](excess-six-low-exposures.md) always allows an initial adjacent pair leaving a connected fragment of rank at least the previous rank minus two; repeat in that fragment. At any step the center has degree three in the current marked graph. No specified erased edge joins two centers: an endpoint of an earlier erased edge has lost degree, and erasing the only surviving edge of an earlier center would isolate it. Keep a spanning unicycle in each final marked fragment. The erased edges other than the specified pairs are called easy; each has a retained marked bypass.

If g≤3 pairs were specified, the ordinary J=K−L is connected. In a split, any actual component contains a retained marked cycle because it contains an endpoint of an erased intercomponent edge. Only the 2g specified edges could join actual components. Thus g≤2 makes a split impossible outright; for g=3 a split would give a cyclic 6-cut containing all six specified edges, contrary to its being a matching.

For an obstructing inclusion-minimal maximizing Nebeský partition let F be the score, p=k the number of odd parts, and q the number of crossing L links. Each part is cyclic with a cyclic complement, so its ordinary boundary is at least six. The usual inequalities F≤p+1 and F≤q−p≤7−p and parity force F=3 with p=2,3,4. Its crossing-edge deletion X in J has |X|=2p−3. In the three cases:
* p=2: q=5,6,7, and the two parts form a cyclic cut of size q+1.
* p=3: q=6 or 7. At q=6 all three ordinary boundaries equal six; at q=7 their sorted list is (6,6,8) or (6,7,7).
* p=4: q=7 and all four boundaries equal six.

If the cut size is at most eight, a vertex cannot have three crossing links (moving it preserves both cycles and decreases the cut by three). Any center of an intact pair in the cut consequently has exactly two crossing links. Two such centers cannot be joined by a crossing link, since their specified pairs have no mutual links. Moving any collection of intact centers across the cut simultaneously decreases its size by at least their number, while preserving the original cycles: each center has internal degree at most one. Any internal links between moved centers only increase the decrease. This generalizes the two-center argument.

## Completed distributions

Write the positive surpluses of the overfull components as a partition of seven.

If there are six or seven overfull components, use no specified pairs. Each full-marked component with a crossing erased link supplies a distinct retained bypass edge across the ordinary partition. There are at least 6−(7−q) such components, which exceeds |X| in all three cases.

If there are five overfull components, the surplus distributions are (3,1,1,1,1) and (2,2,1,1,1). Specify one pair in one component of surplus at least two, leaving four untouched components with connected unicycles. At p=2 at least two untouched components have crossing erasures, contradicting |X|=1. At p=3 with q=7 all four supply bypasses, contradicting |X|=3. With p=3,q=6, either the pair remains intact and violates a cyclic 6-cut, or the only internal L edge is in the pair and all four untouched components supply bypasses. At p=4 the intact pair violates the matching property of its center's cyclic 6-cut.

If the distribution supplies three specified pairs, choose them. For p=2 at least q−4 complete pairs survive and moving their centers would lower the cut below six. For p=3,q=6 and for p=4, at least one intact pair violates a cyclic 6-cut. For p=3,q=7 all three pairs are intact and their centers must belong to parts with ordinary boundary above six. If boundaries are (6,6,8) all three lie in the 8-part; if (6,7,7) at least two lie in the same 7-part. Moving the centers from that part gives a cut below six.

## Two-pair distributions: a single remaining geometry

The remaining surplus distributions are (5,1,1), (3,3,1), (4,1,1,1), and (3,2,1,1). Specify two pairs, both in the same component when it has surplus four or five and one in each of the two larger components otherwise. In every case the remaining three easy erased links belong to three distinct full-marked components.

At p=2, q=5 or 6, avoiding the center-move obstruction requires at least one internal erased edge in each broken pair: for q=5 both pairs must be broken, and for q=6 at least one must. Thus all internal erased links must be specified pair edges, and all three easy links cross. The same is true when q=7. Their distinct bypass edges contradict |X|=1. At p=4, and at p=3,q=6, at least one surviving pair violates a cyclic 6-cut. Only p=3,q=7 remains.

In this residue the three easy links all cross, with each receiving at least one separate retained bypass edge. Exactly one X link can cross between any pair of parts by the inclusion-minimal Nebeský choice; with |X|=3, X is therefore a triangle on the parts. Each easy link's bypass uses precisely the sole X link from its full-marked component, so there is exactly one easy L link between each pair of parts as well. The four specified pair edges account for the rest of the crossing links.

If boundaries are (6,6,8), both centers lie in the 8-part and each has one specified link to each 6-part, since two links to the same 6-part would violate its matching cut. If boundaries are (6,7,7), the centers lie one in each 7-part (two in the same part would lower its boundary below six). The crossing ordinary multiplicities between parts, after removing one X and one easy link on each pair of parts, are one from each 7-part to the 6-part and two between the 7-parts. Hence each center has one specified link to the 6-part and one to the other 7-part.

In both cases remove the two centers from their assigned parts. Each was an ordinary leaf in its own part (degree three, exactly two crossing links); if both occur in the same part they cannot be adjacent, since then that cyclic connected part would not be connected. The resulting three cores are connected and cyclic, each of ordinary boundary six. Each pair of cores has exactly two ordinary links between them, one retained X and one erased easy L. Each of the two fully marked centers has exactly one ordinary neighbor in each core. The six boundary owners of each core are distinct by the matching property of a cyclic 6-cut. The three pairs of X/easy links belong to three distinct overfull full-marked components. This same geometry accounts for both numerical boundary patterns above; closing it settles the entire t=0,j=7 case.
