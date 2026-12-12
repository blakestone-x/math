# Rank 16: reducing the remaining seeds to simple 3-edge-connected cubic graphs

This extends the rank-16 short-chain and fourteen-ordinary-vertex certificates. Those leave the loop-only cubic expansions with ordinary seed order \(O=16\) or \(18\), and with no two units removable consecutively from one chain. A loop-only expansion includes a bridgeless one. The central simple unit graph \(U\) is connected and bridgeless. It has \(N=15+O/2\) vertices and \(R=15-O/2\) units, where a unit is a degree-two vertex arising from either a contracted double pair or a loop port. Here it suffices to find an acyclic matching of seven edges. Its matched endpoints induce a forest in \(U\), and it lifts to a qualifying matching in the cubic expansion by selecting at most one vertex per double unit and no loop vertices.

**Result of this note.** All such cases with a nonsimple seed or a simple seed with a two-edge cut satisfy the upper bound 8. The unproved rank-16 cases can be restricted to **simple 3-edge-connected cubic seeds on 16 or 18 vertices**, with respectively seven or six distinct edges each subdivided once. This is not a proof of the unrestricted rank-16 maximum.

## Prerequisite: size six on smaller unit graphs

The rank-14 and rank-15 work supplies an acyclic matching of size six for every connected simple bridgeless subcubic unit graph with fictitious rank \(r=|V(U)|-c(U)+2\) equal to 14 or 15 (where \(c(U)\) is the usual cycle rank). Every such unit graph can be realized by adding a loop leaf to each degree-two vertex, so color restrictions are not needed. The older smoothing proofs may be run directly in the simple unit graph when using their outputs here. Delete and suppress an ordinary free edge; newly parallel pairs in the resulting bridgeless multigraph cannot touch an old degree-two unit (otherwise the third link at its partner would be a bridge). Contract the newly doubled pairs to form the smaller unit graph, lift its matching to the multigraph with at most one endpoint per new pair, then undo the ordinary smoothing by the selected-forest argument. This restores the original simple unit graph without making extra adjacencies by a final contraction.

## Double bundles are reducible

In the unresolved short cases, a doubled seed bundle has sorted chain lengths \((0,1),(0,2)\), or \((1,1)\). It gives a triangle or square whose ordinary endpoints \(u,v\) have exactly two exterior links, one at \(u\) ending at \(a\), and one at \(v\) ending at \(b\). The outside is connected: if its two links met different components, each would give a bridge. The exterior endpoints are distinct: if both links met one outside vertex, its remaining link would be a bridge, since the whole graph has order 23 or 24 and this module is small.

- For the \((0,1)\) triangle \(u,v,w\), first suppose \(a,b\) are not adjacent. Delete the triangle and add the link \(ab\), obtaining fictitious rank 14. If its matching uses \(ab\), replace it by \(au,bv\), selecting \(u,v\) but not \(w\); the old selected connection is replaced by a path. If \(ab\) is not matched, retain the matching and add \(uw\), which can attach to the old selected forest only at \(a\).
- If \(a,b\) are adjacent, both must be ordinary. Otherwise the block formed by the triangle together with \(a,b\) would have at most one exterior edge, which would be a bridge (or it would be the entire graph). Thus this larger five-vertex module has two exterior links, from \(a\) to \(c\) and from \(b\) to \(d\), and two internal independent cycles. Its outside is connected and \(c\ne d\) by the same arguments. Replace the module by \(c-z-d\) with one new unit \(z\), yielding fictitious rank 14. If \(z\) is matched to \(c\), replace that match by \(ca\) and add \(uw\), leaving \(v,b\) unselected; the mirror operation works if \(z\) is matched to \(d\). If \(z\) is unmatched, add \(uw\) with \(a,b,v\) unselected. In all cases the new graph has one more matching edge and no new circuit among selected vertices.
- For either square replace its four vertices by \(a-z-b\), again yielding fictitious rank 14. In the \((0,2)\) case the internal edges are \(uv\) and \(u-x-y-v\). If \(z\) is matched to \(a\), use \(au\) and \(xy\), leaving \(v\) unselected; use the reflected choice if it is matched to \(b\). If \(z\) is unmatched add \(xy\). In the \((1,1)\) case the internal paths are \(u-x-v\) and \(u-y-v\). If \(z\) is matched to \(a\), use \(au,xv\), leaving \(y\) unselected. If both exterior endpoints were selected, their old connection through \(z\) is replaced by a path; if not, this only adds a path from the selected endpoint. If \(z\) is unmatched add \(ux\) with \(v\) unselected. The other orientation is symmetric.

All replacement graphs are simple (a new unit on a path avoids any duplicate outside adjacency), connected and bridgeless. An old outside cycle that used the module can use the replacement path instead; the added path lies on a cycle because its distinct ends are connected outside. This proves the upper bound 8 for every nonsimple seed without testing a large seed catalog.

## A small two-port verifier for simple seeds with a two-edge cut

Take a two-edge cut of a simple bridgeless cubic seed. The ordinary order \(k\) of each side is even by degree sum, and at least four since a side on two vertices would require parallel internal links. Each side is connected. Its two internal ports lie at distinct vertices, because two crossing edges at one vertex would make its third edge a bridge. Complete the chosen side by adding one edge between its two ports. The completed small seed is a bridgeless cubic multigraph, possibly with a doubled edge, and deleting that completion edge recovers the simple block. Consequently the existing exhaustive seed catalogs at \(k=4,6,8,10\) include all its possibilities.

In \(U\), include only the chosen side's ordinary vertices and its \(s\) units on **internal** links in the module. Units on either cut edge, if present, are treated as outside vertices; the exterior endpoints of the module are the first vertices across its two exterior links. They are distinct and the outside is connected by the earlier two-link argument. The module has \(k+s\) interior vertices and cycle rank \(k/2\). Replacing it by a path through \(q=k/2+s-2\) new degree-two units reduces the fictitious rank by two, to 14. For \(q=0\), or when the shorter path's profile is insufficient, use \(q+1\) units instead (rank 15); this path has at least one interior vertex so it cannot duplicate a preexisting outside edge.

The exact local checker certifies at least one more matching edge after recovering the original module from the replacement path. Its boundary state records which outside endpoints are matched outside, which are matched locally, and whether the induced selected local forest contains a path between the two exterior endpoints. It enumerates all local matchings, checks the induced forest including edges between selected local vertices, and keeps the maximum local count for each state. For every feasible state of the small path, it finds an original-module matching of size at least one more which does not consume an endpoint matched outside, uses only a subset of the originally locally matched outside endpoints, and does not create a new connection between the two occupied exterior endpoints. Dropping a locally matched endpoint can only remove outside selected edges; if the recovered forest connects the endpoints that were already connected through the path, the old outside forest cannot have another route between them. Thus the exact dominance check is sufficient to preserve the whole induced forest, irrespective of the outside graph.

| Ordinary side order \(k\) | Max internal units \(s\) | Rooted seed/link cases | Subdivision profiles | Via rank 14 | Via rank 15 | Unresolved |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 4 | 7 | 6 | 192 | 186 | 6 | 0 |
| 6 | 7 | 20 | 5,100 | 5,100 | 0 | 0 |
| 8 | 3 | 68 | 15,776 | 15,776 | 0 | 0 |
| 10 | 2 | 306 | 32,436 | 32,436 | 0 | 0 |

There are 53,504 tested profiles, with repetitions retained across rooted isomorphism. These sizes suffice for every two-edge cut in the 16- or 18-vertex simple seed. If its smaller side has size at most six, use that side. For a split \(8+8\) at order 16, at least one side has at most three internal units because the total is seven. For a split \(8+10\) at order 18 with six total units, take the 8-side if it contains at most three internally; otherwise the 10-side has at most two. Thus all such seeds are settled.

## Replay

Generate the seed catalogs from the prior exact rank-16 short-chain checker (negative seed choice \(-2\) lists seeds only). Then compile the companion `verify_two_port.cpp` and run:
```sh
g++ -O3 -std=c++17 verify_two_port.cpp -o verify_two_port
for n in 4 6 8 10; do ./verify_rank16_short_chains "$n" 16 -2 > seed$n.txt; done
./verify_two_port 4 7 seed4.txt
./verify_two_port 6 7 seed6.txt
./verify_two_port 8 3 seed8.txt
./verify_two_port 10 2 seed10.txt
```
The initial 4- and 6-vertex module counts were also reproduced by an independent JavaScript edge-subset profile enumerator. The cases not covered here remain open unless caught by a separate structural argument such as the Hamiltonian girth-five subclass at order 18.
