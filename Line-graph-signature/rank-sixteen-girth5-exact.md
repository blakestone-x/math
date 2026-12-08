# Rank 16: exact ordinary-order-16 closure at seed girth at least five

**Theorem.** Let \(K\) be a connected simple cubic graph on 16 vertices, of girth at least five. Mark any seven distinct edges. Subdivide each marked edge once to obtain \(U\). Then \(U\) has a seven-edge matching whose endpoints induce a forest.

This is a finite theorem, not a claim about all ranks or all small-girth seeds. In the rank-16 line-graph signature problem it closes every remaining 16-ordinary-vertex, simple-seed, short-chain girth-at-least-five unit graph, with or without a 2-factor. In fact the theorem does not require any edge-connectivity assumption on \(K\). In using it for residual unit graphs specified by **unit** girth at least five, the previous decorated triangle and square reductions are needed: a seed triangle or square would have to be decorated to prevent a 3- or 4-cycle in \(U\), and those cases were already removed. Two-edge and nontrivial three-edge-cut cases do not need to be filtered for this finite check. The usual acyclic-matching forest lemma gives the signature bound \(16-1-7=8\).

## Exact generation and quotient

The supplied C++20 program generates the seeds directly, independently of any graph catalog. Choose a root and label the vertices in first-discovery breadth-first order, processing each vertex's list of as-yet undiscovered neighbors in any order. The root has three distinct neighbors, labeled 1, 2, 3. Its neighbors each have two further neighbors, giving six different labels 4 through 9: repetition would produce a triangle or square. Those nine initial edges are forced for this labeling.

After fixing the initial tree, process rows $u=4,\ldots,15$. All edges to lower labels are already decided. Fill the remaining degree of $u$ using strictly increasing higher labels; a neighbor is either already discovered or exactly the next fresh label, and every endpoint must have spare capacity. Forbid any candidate endpoint at distance at most three from $u$ in the current partial graph. Adding an edge creates a cycle of length at most four exactly when it closes such a path. This gives simple cubic girth-at-least-five outputs; refusing to process a not-yet-discovered vertex gives connected outputs. Conversely, take any breadth-first labeling of any connected cubic graph of the required girth and follow its ordered upper-triangular rows. The edge in each row to any not-yet-discovered neighbor is assigned the next fresh label; degree and short-cycle tests cannot reject an edge of that graph. Thus at least one labeling of every desired graph is generated.

At a completed graph, encode the upper triangle as exact bits, not as a hash-only identifier. When the encoding is new, retain the seed and insert encodings for every breadth-first relabeling, by trying every root and every permutation of new neighbors at each discovery step. Any isomorphism between two completed graphs maps a breadth-first labeling to one of these breadth-first relabelings. Thus no two retained seeds are isomorphic, and exact equality of encodings never identifies nonisomorphic graphs. The run yields 49 seeds, consistent with [House of Graphs' independent enumeration](https://houseofgraphs.org/Cubic), and 43,348 distinct breadth-first labelings in the exact set.

## Decorations, deficiency, and witnesses

Generate every seven-element subset of the seed's 24 edges. The fixed-weight bit-mask successor takes the lowest one of the rightmost adjacent block of ones, advances the nearest one with a preceding zero, and packs the remaining trailing ones at the least significant positions. This is the next larger mask of the fixed weight, so from \(2^7-1\) to just below \(2^{24}\) there are exactly \(\binom{24}{7}\) trials per seed. There is no quotient or exclusion of markings by seed automorphisms.

For the optional deficiency classification, precompute all edge masks of seed matchings leaving zero or two original vertices exposed. At the least remaining vertex either expose it (up to two total) or match it to any remaining neighbor. This is an exhaustive disjoint split into precisely those possible cases. A matching survives the marking exactly when its edge mask is disjoint from the mark mask. This partitions the trials by deficiency zero, two, or at least four in the unmarked spanning graph. A 2-factor of the subdivided graph is equivalent to deficiency zero: both links at each subdivision vertex must belong to a 2-factor, so suppressing them and taking the cubic complement gives a perfect matching in the unmarked links, and conversely.

The witness checker maintains the endpoint set of a partial matching and the exact connected-component partition of the graph it induces. A candidate edge must have both endpoints new. Because its endpoints are joined to each other, adding them preserves acyclicity exactly when the old vertices in each old component have at most one incident link to the two new vertices. Two links into one old component create a cycle using the unique old tree path and either a single new vertex or the new edge; if no component has two links, the new edge joins disjoint old trees by at most one edge each, producing a larger tree. The checker counts links separately at both new vertices, including the case when they share an old neighbor. This proves the maintained invariant by induction. Trying deterministic greedy orders supplies concrete witnesses quickly; every accepted greedy endpoint set is also independently flood-filled and must have edge count 14 minus its component count, hence induce a forest. If the greedy orders fail, the exact fallback tries edge indices in increasing order, with precisely the same safe overlap/cycle rejection. The only other prune is an insufficient number of remaining edge indices. Any prefix of an acyclic matching itself has a forest of endpoints, so this fallback cannot skip a valid witness. The fallback was never needed at ordinary order 16.

## Replay

Use the adjacent file `verify_girth5.cpp`, with assertions enabled:

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_girth5.cpp -o verify_girth5
./verify_girth5 16 0
./verify_girth5 16 4  # optional: only require witnesses in the deficiency >=4 bucket
```

The full first run took about 42 seconds on the authoring computer.

| Unmarked-seed matching deficiency | Masks checked | Greedy witnesses | Exact fallback required |
|---|---:|---:|---:|
| 0 | 7,503,588 | 7,503,588 | 0 |
| 2 | 9,364,926 | 9,364,926 | 0 |
| At least 4 | 90,582 | 90,582 | 0 |
| Total | 16,959,096 | 16,959,096 | 0 |

In the previously reduced bridgeless girth-at-least-five class the last bucket is exactly deficiency four: counting each odd component boundary with at least three edges in a Tutte obstruction gives \(3\delta\le 2|S|=14\). The finite test intentionally permits all connected cubic seeds and does not need that restriction.
