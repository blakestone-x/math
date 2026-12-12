# A degree-word census for convex diameter patterns

## Reconstruction theorem

Let h vertices have fixed clockwise convex order. For any simple geometric thrackle on these vertices (every two edges meet at a common end or cross), the full cyclic degree word, including zeros, determines every edge. This statement concerns the combinatorial geometric drawing, not Euclidean realizability as a diameter graph.

Delete inactive vertices. Split each active vertex of degree d into d consecutive terminals, one per incident edge, placing the terminals in the order of the clockwise partner list starting immediately after that vertex. Two original edges that crossed still cross, because the order of their four distinct endpoint blocks does not change. If they met at one endpoint, the two new terminals are in the same order as their other endpoints on the remaining circle; hence the new edges cross. No two original edges share both endpoints, by simplicity. We have a pairwise-crossing matching on 2m terminals, where m is the number of edges. Such a matching is unique: for each edge, each of the other m−1 edges puts one endpoint on each open arc, so the matching partner of slot i is slot i+m modulo 2m.

Consequently, for any proposed degree word, put its nonzero degrees into blocks in that order and connect antipodal slots. Collapse each block to its original vertex. If this creates neither loops nor duplicate edges, the result is a convex thrackle: distinct edges either collapse into contact or were crossed and keep four distinct blocks in alternating order. The word encodes the result exactly. Dihedral comparison can therefore use the degree word, without sorting a transformed edge list at every orientation.

## Exact cut test and a closed labeled count

Let B mark the cut *before* each first slot of a block, on the circle of 2m slots. The conditions on B are:
1. No block has more than m slots. This is exactly absence of a contracted loop, since antipodal positions differ by m.
2. For every i, at least one of i,i+m lies in B. If both cuts were absent, the slot pair i−1,i and its opposite i+m−1,i+m would be in the same respective blocks, giving parallel edges unless a loop already occurred. Conversely, take any two parallel collapsed edges, oriented between the same two distinct blocks. The arc within their first block between the two endpoint slots is shorter than m, as is its antipodal image. Since the second block contains the two partners and has size at most m, it must contain the whole short image arc (it cannot contain the complementary longer arc). Every interior cut on the first arc, including the cut immediately before the second slot, and its antipode are therefore both absent.

A cut set with e active blocks must thus choose both cuts from exactly e−m antipodal pairs and just one from each other pair. There are binom(m,e−m)·2^(2m−e) before considering loops. If e>m then fewer than m cuts are absent, so a run of m consecutive missing cuts cannot happen. If e=m, a forbidden run consumes all m missing cuts, and each of the 2m intervals of m consecutive cuts is a distinct forbidden set. Count each degree word with slot zero the start of its first block, anchored at the lowest-labeled active vertex. Rotation is transitive on the slots, so exactly e/(2m) of allowable cut sets contain zero. For labeled h vertices in prescribed cyclic order, the number of convex thrackles with m≥1 edges and e active vertices is therefore
```
binom(h,e) * e/(2m) * [binom(m,e−m) 2^(2m−e) − 2m·1_{e=m}]
```
for m≤e≤min(h,2m), and zero otherwise. The empty case is one edgeless graph. In particular, at e=2m−1 there is just one nontrivial degree in the active word: a size-two block that turns two matching edges into a two-edge path. At e=2m−2, either one size-three block or two size-two blocks; the latter cannot be merged at antipodal cuts. No Euclidean distances or rank labels are used in this formula.

## How to use it in the #132 census

Generate the 2m-slot cut set, then insert the h−e zero-degree hull sites into the e gaps. For a dihedral census put any active vertex at hull index zero and distribute inactive gaps as a weak composition. Lift the antipodal pairs and apply the existing necessary hull-step and forced diameter-cap conditions verbatim. This is independent of the incumbent clique DFS over all chord candidates, and separately audits degree classes before expensive d-mark enumeration. It extends [batch 1125's matching argument](https://github.com/blakestone-x/math/blob/37be6fbc147f8e79679c8e50fb1b710affd1bd03/Erdos-132-convex-lattice/n19-h15-m6-twelve-matching-1125/theorem.md) to every degree pattern. Other filters and proofs are unchanged. No discarded d masks, rank closure, throughput claim, or solved 19-point case.

[Standalone Node audit](census.cjs) independently enumerates chord cliques and cut-set words. On h≤8 it checks every literal labeled edge set and the formula. In the larger cap-limited comparisons it compares canonical edge sets, rather than comparing counts or only degree words. For a direct comparison with the independent repository Python generator, run python3 compare.py ../n19-h15-m6-eleven-endpoints-1128 6. Related prior work includes [The exact chromatic number of the convex segment disjointness graph](https://arxiv.org/abs/1804.01057). No priority claim for either the method or the count.

## Replay output

11,254 literal labeled graphs for h≤8. Under the existing cap tests, both methods have identical sets of canonical edge lists in the following four cases (counts in order by active endpoints starting at m):

| hull h, edges m | by endpoints | Total |
|---|---|---:|
| 13,4 | 5, 169, 494, 344, 57 | 1,069 |
| 14,5 | 6, 337, 1,279, 1,372, 445, 47 | 3,486 |
| 15,6 | 1, 303, 1,851, 2,926, 1,578, 305, 19 | 6,983 |
| 15,7 | 15, 879, 4,448, 6,311, 3,269, 664, 49, 1 | 15,636 |
