# Exact rank 15 for the line-graph signature

**Theorem.** For all finite connected simple graphs \(G\) of cyclomatic number \(15\), the largest line-graph adjacency signature is **8**. There are no assumptions on bridges, subdivisions, pendant trees, or order. This gives the Paone–Paone conjectured value at rank 15. The unrestricted rank-14 case is not addressed here.

The lower bound comes from [Paone and Paone's alternating polygon construction](https://doi.org/10.5281/zenodo.21706797), as previously used for the smaller ranks. The [exact lower-witness replay](verify_rank15_lower.py) gives line-graph inertia (45, 0, 37) for the 15-cycle alternating chain. We prove the upper bound.

## Separator reduction and the central graph

Use the cubic-expansion and acyclic-matching reduction in the [earlier forest manuscript](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/forest-bounds.md): if a cubic expansion \(C\) of the branch kernel has an acyclic matching of size \(h\) consisting of originally single edges at loop-free vertices, it gives \(s(L(G))\le c(G)-1-h\). Acyclic means that the induced **multigraph** on the matched endpoints is a forest. The reduction already includes all subdivisions and pendant trees.

The [bridge and one-vertex separator bounds](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md) give \(s(L(G))\le f(a)+f(b)\) for a bridge between ranks \(a,b\) in \(C\), even if that bridge was synthetic. A surviving bridge of the branch kernel is realized by bridges along its subdivided path. If the bridge was made by a vertex split, contracting the splitting trees returns a one-vertex separation of the same ranks; exactly one splitting tree can cross a bridge, so the side ranks are preserved. The smaller maxima \(f(r)=\lfloor(r+1)/2\rfloor\) for \(1\le r\le13\) are the Paones' rank-one result and the [verified earlier cases](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/README.md).

| Possible unordered bridge-side ranks in \(C\) | Consequence |
| --- | --- |
| \((2,13),(3,12),(4,11),(5,10),(6,9),(7,8)\) | Additive separator bound is \(8\), because one rank is odd and one is even. |
| \((1,14)\) | Treat below; the additive bound alone does not prove the target. |
| \((0,15)\) | Impossible: a side of a bridge of a cubic multigraph on \(n\) vertices has rank \((n+1)/2\), by degree sum with one crossing incidence. |

Thus if a bridge has not already settled the bound, every bridge isolates a rank-one side. The same degree sum forces that side to be one vertex carrying a loop. This applies to the *chosen cubic expansion* after separator pruning; no assumption that artificial cubification preserves a preexisting loop-only structure of the root is needed.

Delete those loop leaves from \(C\). The central graph remains connected and bridgeless: removing the leaf vertices cannot affect connectivity among surviving vertices, and any remaining bridge would already have been a bridge of \(C\) not incident to a loop leaf. A vertex in the center with an attached loop leaf has central degree two, and every other central vertex has degree three. There cannot be two loop leaves at one central vertex, because its remaining link would then be a non-leaf bridge, or the entire cubic graph would have order at most four. A double pair cannot use a port with a loop leaf either: in the center both edges at that degree-two port would go to its partner, so the partner's only other central edge would be a bridge, unless that pair were the entire center. These exceptional small orders cannot occur at rank 15. Call a degree-two port supporting a deleted loop leaf an \(L\)-unit.

Contract each double pair in the center to a degree-two \(D\)-unit, discarding its two internal parallel copies. The result \(U\) is simple, connected, bridgeless and subcubic. Parallel links between two double units would saturate both; parallel links from a unit to a different vertex would either saturate a separate degree-two vertex or leave a bridge at a degree-three vertex. Parallel links not incident to double units are excluded by their definition. No loop survives. Every edge of \(U\) is an originally single edge of \(C\).

There are \(O\) ordinary degree-three vertices in \(U\) and \(R\) degree-two units of the two types. Thus \(2c-2=O+2R\) and
\[
R=c-1-O/2,\qquad |V(U)|=c-1+O/2.
\]
An acyclic matching of \(U\) lifts to \(C\) using the actual single link for each matched link. Each \(D\)-unit contributes at most one selected original vertex, each \(L\)-unit contributes only its port, and deleted loop vertices contribute none. Therefore no internal doubled edge or loop has both endpoints selected; the resulting induced multigraph is a subgraph of the selected forest of \(U\). For the upper bound it suffices to find six matching edges, except when the separator already applied. The unit types and equation choices require no separate cases in this matching certificate.

The same central compression works for a cubic graph of rank 14 with no bridge other than loop-leaf bridges; in that case it is used only as an auxiliary matching statement, not as an assumption about all rank-14 cores.

## The rank-14 auxiliary check and rank-15 smoothing

When \(O=0\), \(U\) is a cycle, and at ranks 14 and 15 it has length \(13\) or \(14\). Deleting one vertex and taking six disjoint path edges gives the desired matching. Otherwise, suppress all degree-two units of \(U\) to a connected bridgeless cubic seed on \(O\) vertices. This seed is loopless: a loop would consume two ports at a degree-three vertex and make its remaining link a bridge. A nonnegative chain length is assigned to every seed edge, with at most one zero per parallel bundle, exactly the condition for restoring a simple \(U\). Both \(L\) and \(D\) units are represented just by their chain positions.

At rank 14 and \(2\le O\le10\), the following *unit-level* test has six-edge acyclic matchings in every length orbit. It is a single witness problem per orbit; it is not the earlier equation-mask computation.

| Ordinary seed order | Seeds | Rank-14 length orbits | Missing matching |
| ---: | ---: | ---: | ---: |
| 2 | 1 | 18 | 0 |
| 4 | 2 | 570 | 0 |
| 6 | 5 | 13,316 | 0 |
| 8 | 16 | 202,581 | 0 |
| 10 | 66 | 2,108,805 | 0 |

For rank 15 and \(O\le10\), one can legally shorten a chain by one degree-two unit: if any chain length is at least two, shorten it while maintaining positivity; else a positive length-one chain can only be blocked if it belongs to a parallel bundle already containing a zero. For a seed of order greater than two, there is no triple edge, and each such bundle uses two ordinary vertices, so at most \(O/2\) positive chains can be blocked. But \(R=14-O/2>O/2\). For the two-vertex seed there are just three chains, so one has length at least two. The shortened graph is one of the rank-14 auxiliary unit graphs. An acyclic matching survives a one-edge subdivision: when the edge was unchosen, keep the matching; when the edge was chosen, retain one endpoint and match it to the new subdivision vertex, leaving the other endpoint unselected. Hence six edges also suffice at rank 15 and \(O\le10\).

For \(O\ge14\), \(|V(U)|=14+O/2\ge21\). The [Fürst–Rautenbach bound](https://arxiv.org/abs/1710.10076), in the same vertex-order form used in the earlier forest manuscript, gives at least \(\lceil |V(U)|/4\rceil\ge6\); its small exceptions are irrelevant.

It remains to treat \(O=12\), \(R=8\). Call an edge of the seed *free* if it belongs to no two-edge cut. The [bridgeless-core proof](https://github.com/blakestone-x/math/blob/67666328eed1961f72931e4b22afc6e710ab423d/Line-graph-signature/bridgeless-ranks-14-15.md) proves that a bridgeless cubic seed on \(O\) vertices has at least \(O/2+2\) free edges by splitting at a two-edge cut and completing the sides. Thus there are at least eight free edges.

If a free edge has length zero, its corresponding link \(xy\) is between ordinary vertices and is free in the central graph: any second single-link deletion along another chain projects to the corresponding seed edge deletion, and one deletion of a copy of a doubled pair cannot affect connectivity when the other parallel copy remains. The zero-length chain itself has no second link. Delete \(xy\) and suppress \(x,y\) in the center, leaving their preexisting loop leaves (all other vertices) untouched. As in the earlier smoothing proof, the old central graph without \(xy\) is connected and bridgeless. Suppressing a degree-two internal vertex preserves this: if a resulting link were a bridge, one of the two edges of the old path it replaced would already be a bridge. The two suppressed vertices are distinct nonadjacent degree-two vertices after the deletion, with distinct neighbors on each path, so there is no new loop. New parallel links give legitimate double pairs; the center remains bridgeless, so no new double pair can involve a loop port. The resulting cubic graph has rank 14, only loop-leaf bridges, and ordinary seed order at most 10; the rank-14 unit test applies. Lift its matching and undo the smoothing as follows. If neither smoothed edge was matched, keep the matching. If exactly one was matched, replace it by the incident link from one surviving endpoint to its restored subdivider, dropping the other endpoint. If both were matched, keep their endpoints facing away from the unique path joining the two matched edges if they were in the same selected-tree component (otherwise choose arbitrary endpoints); dropping the other endpoints makes the two kept endpoints lie in different components. Match each kept endpoint to its restored subdivider. The restored \(xy\) joins different components, so no cycle occurs. If a smoothed edge is one copy of a new parallel pair it cannot have been matched; this is already included in the cases. This transfers six matching edges back to \(C\).

If every free edge has positive length, there are exactly eight free edges and each has length one. All nonfree edges have length zero. The next small replay verifies that final case.

## Four equality seeds and exact witnesses

To enumerate twelve-vertex seeds with exactly eight free edges, one need not enumerate all twelve-vertex cubic multigraphs. In a two-edge split and completion as in the free-edge bound, equality in that bound forces both smaller completed sides to attain their lower bounds and both completion edges to be free. A seed with no two-edge cut can attain the bound only at order two, where it is the triple edge. Thus every equality seed is generated by repeatedly taking two smaller equality seeds, deleting a free edge from each, and joining the two pairs of exposed endpoints, allowing both bijections. Conversely every such join attains equality: a prior nonfree edge had a two-edge cut with another side edge not equal to the free completion edge; that cut still disconnects the join, because the replacement connection through the opposite side connects only the original completion endpoints. The two crossing edges are nonfree. All other free edges are retained by the free-edge lemma.

The recurrence gives four inequivalent equality seeds on twelve vertices. Subdivide every free edge once. Here are explicit witnesses, with each seed listing its edges in order, repeated when parallel. For each seed create vertices \(12,\ldots,19\) in order along the eight free seed edges, iterating the listed edge order.


**Seed 1.** `0-1 0-2 0-3 1-4 1-5 2-6 2-6 3-7 3-7 4-8 4-8 5-9 5-9 6-10 7-10 8-11 9-11 10-11`  
Witness: `0-1 2-12 3-14 4-16 5-18 6-10`.

**Seed 2.** `0-1 0-2 0-3 1-4 1-5 2-6 2-7 3-5 3-7 4-8 4-9 5-9 6-10 6-10 7-10 8-11 8-11 9-11`  
Witness: `0-1 12-3 2-6 4-8 15-9 16-10`.

**Seed 3.** `0-1 0-2 0-3 1-4 1-5 2-6 2-7 3-7 3-8 4-9 4-9 5-10 5-10 6-11 6-11 7-11 8-9 8-10`  
Witness: `0-1 12-3 2-6 4-14 5-16 18-11`.

**Seed 4.** `0-1 0-2 0-3 1-4 1-5 2-6 2-7 3-8 3-8 4-9 4-10 5-10 5-10 6-11 6-11 7-9 7-11 8-9`  
Witness: `0-1 12-4 2-6 13-7 3-14 5-16`.


The separate exhaustive generation of all 365 twelve-vertex seeds gives the same four types. The compressed graph generated by each prescribed subdivision is simple and each displayed six-edge matching induces a forest.

## Replay

Compile `rank15_unit_matching.cpp` with `g++ -std=c++17 -O3 rank15_unit_matching.cpp -o rank15_unit_matching`. For the table:
```sh
for o in 2 4 6 8 10; do ./rank15_unit_matching "$o" 14; done
```
The optional next two arguments are an inclusive seed-index interval for splitting the ten-vertex run among workers. For the four equality seeds:
```sh
./rank15_unit_matching 12 15 0 1000 1
```
To rebuild the complete 365-seed catalog rather than using the recurrence, use the companion `verify_unit_matching_audit.cpp` with the same exceptional-case arguments.

The generator enumerates cubic multiplicities with full row sums, rejects bridges, and uses the minimum encoding over all breadth-first orderings (all roots and all orders of unvisited neighbors) for isomorphism. The prefix column-order prune only discards an encoding that cannot be lexicographically minimal under unrestricted vertex relabeling. The seed automorphisms preserve bundles of parallel edges and may reverse individual chains, which does not affect this uncolored matching test. The matching routine maintains the connected components on selected endpoints. Inserting a candidate edge merges the new two-vertex pair with each hit component; if a prior component receives two links the routine rejects the insertion because it would close a cycle. A shared old neighbor also causes immediate rejection. The exact fallback explores all edge subsets if the greedy constructions fail; in the recorded replay each needed witness was found during the greedy phase with these exact checks. A fixed-stride audit rebuilds the whole selected induced graph to check that its edge count equals its vertex count minus the number of components.

This proves \(s(L(G))\le8\) in every case at rank 15 and, with the lower construction, \(f(15)=8\).
