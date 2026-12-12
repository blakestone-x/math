# Rank 18: the order-22 three-triangle residual catalogue and fixed witness pilot

**Result.** The three-triangle lane reduces to exactly **112,703** expansion types from cyclically four-edge-connected order-16 cores with a distinguished independent triple. After the verified square and geometrically clean pentagon transfers there are **68,165,509** admitted masks across those types. A fixed distributed sample of **64** types was then fully covered: clean hexagon rules leave **6,164** direct masks on them, and every one has an audited eight-edge acyclic matching. This does not close the other 112,639 types of the three-triangle lane; neither the one- nor two-triangle lane is touched.

The [four-triangle theorem](https://github.com/blakestone-x/math/blob/4c4b8c91ecb9e7c094852aeecb33fde6fbe7c982/Line-graph-signature/rank18-o22-four-triangles/README.md) is the different maximal-triangle lane. The similarly named [pinned two-triangle census](https://github.com/blakestone-x/math/blob/3a98bf257ad8ef1d03a18c1ff9ebc64f3442d420/Line-graph-signature/rank-eighteen-ordinary-twenty-two-triangle-census.md) is about ordinary order **20**, not 22; its valid order-16 core generation is re-used, but the new distinguished sets are triples.

## The stronger core restriction is valid with triangles in the expansion

Use the [order-22 two-port result](https://github.com/blakestone-x/math/blob/3384d2bb8d9709de12e59bcf42f1485c1cc1975a/Line-graph-signature/rank-eighteen-ordinary-twenty-two-two-edge-cuts.md) and [rank-18 triangle refinements](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md), exactly as in the maximal-triangle proof. The residual \(K\) is 3-edge-connected; triangles are disjoint, nonadjacent and unmarked on every incident or internal link. Here there are exactly three triangles. Contract them to an independent set \(T\) of three ordinary centers in a simple cubic order-16 graph \(J\). Distinct outside neighbors of each triangle follow from no overlapping triangles; parallel links or adjacent centers cannot arise. The inverse expansion is unique up to isomorphism for a core with an independent triple meeting every core triangle. It creates only the three designated triangles by the distinct-port argument. The preimage of each cut of \(J\) has the same size in \(K\). Hence \(J\) is 3-edge-connected.

In fact \(J\) can be required to have **no nontrivial three-edge cut** (called cyclically four-edge-connected here). If \(S\) were a nontrivial shore of one, both preimage shores in \(K\) would have odd order at least three, given by \(|S|+2|S\cap T|\) on the first shore and the same formula on the complement. A preimage shore of size three is impossible: its corresponding core shore would be a size-three triangle missing \(T\). Therefore the smaller lifted shore has order five, seven, nine, or eleven. The [rank-18 small three-port theorem](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) covers five and seven. The [9+13 theorem](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/Line-graph-signature/rank-eighteen-ordinary-twenty-two-thirteen-side.md) and [11+11 theorem](https://github.com/blakestone-x/math/blob/28e9052aac15dbdf4adaca1059eb225b74b89266/Line-graph-signature/rank-eighteen-ordinary-twenty-two-eleven-side.md) cover the others **without requiring either seed or cut side to be triangle-free**. In particular, for the 9+13 split, either the nine-side has at most four internal marks or the thirteen-side has at most one; the two exact side certificates cover both. The triangle-free nine-side shortcut from order 20 is not used. A cyclically four-edge-connected core on 16 vertices has no triangle, because a triangle would be a nontrivial three-cut. Thus every independent triple in such a core is a transversal automatically.

Conversely these cores really do expand into the stated post-cut catalogue. As in the four-triangle theorem, a cut of size at most two of the expansion cannot split a triangle: a split uses both boundary links internally; replacing the split triangle by its majority-side center would give a one-edge cut of \(J\). For a cut of size three that splits a triangle, exactly one link in addition to those two internal crossing links is available. If this third link is not the minority vertex's spoke, place the contracted center on the majority side. Both projected shores are nonempty (each still contains a triangle neighbor), and at most two links cross, impossible. If the third link is the minority vertex's own spoke, all three outside neighbors are on the majority side; after contraction there are no crossing links, so the minority shore consisted solely of that triangle vertex. Therefore every split-triangle cut of size three is trivial, and any other three-cut projects with whole triangles to a core three-cut. A nontrivial such cut of the expansion can then only isolate one of the three whole triangles (from a trivial center cut in \(J\)). This proves that the exact core restriction has neither added nor lost any unresolved structural types. An expansion isomorphism preserves its three actual triangles; it therefore gives an isomorphism of the pairs \((J,T)\).

There are 24 core edges, nine incident to \(T\). Expansion replaces those nine by forbidden spokes and adds nine forbidden internal links. The remaining **15** links are the markable ones, giving \(\binom{15}{6}=5{,}005\) masks per type before any marking filter.

## Complete contraction census, not a raw graph scan at order 22

The order-16 catalogue is regenerated by connected BFS row completion. Choose an arbitrary root and assign the next unused labels to each batch of fresh neighbors; every connected graph has such a labeling. At each row complete all higher neighbors in increasing order. For every retained adjacency, insert the exact 120-bit encodings of all compatible BFS relabelings. Key equality is exact (not a hash digest), and every compatible labeling of that graph is in its table entry orbit; this establishes deduplication and completeness. A fixed open-addressed table uses two 64-bit words per slot and \(2^{22}\) slots. The output reproduces the known **4,060** order-16 cores and **3,311,918** labels from the pinned prior order-16 generation.

Delete edge sets of sizes one, two, and three on each core, accepting trivial three-cuts only. Counts in priority order are 186 with a bridge, 1,046 with a two-cut, 2,221 with a nontrivial three-cut, and **607** cyclically-four cores. Independent literal vertex-set cuts cross-check 12 core classifications. For each of the 607, enumerate all independent triples and quotient by the BFS permutations preserving its exact adjacency; they are precisely its automorphisms. Burnside's fixed-set sum independently checks the orbit count per core. There are **165,104** eligible labeled triples and **112,703** orbit representatives. Every emitted expansion is checked by literal triangle enumeration, by contracting those actual triangles back to the original edge list, and by recovering the exact 15 allowed links. Literal edge-omission cut checks on 111 dispersed expansions independently verify the core cut prediction. This stage performs no matching and does not enumerate any six-edge mark masks.

## Mark workload and exact fixed pilot

The [published square profile](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md) excludes marks inside a square or on opposite exterior spokes. In this residual every square is chordless, since a chord creates two overlapping triangles. If an exterior neighbor met two of its spokes, the square plus that vertex would make a forbidden five-vertex cut side. Its exterior is connected, since two components would need at least three of its four spokes each. The evaluator checks the clean port conditions explicitly. The [pentagon profiles](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) are applied only on explicitly induced, connected-exterior pentagons with distinct exterior endpoints, exactly as in the pinned [order-20 three-triangle result](https://github.com/blakestone-x/math/blob/c9b48bdace17ebfce60d23ec8e1a850a71b2f84f/Line-graph-signature/rank-eighteen-ordinary-twenty-three-triangles.md). Clean pentagons exclude pairs of internal marks and the certified mixed internal/spoke pairs. No rule is imposed on a pentagon which fails the port check. These boundary profile results depend on the checked local module and glued exterior, not on absence of triangles elsewhere.

For the full catalogue count independent sets of weight six in the allowed/conflict graph by the exact disjoint recursion (omit the pivot, or use it and remove its conflict neighbors), with a binomial base case. Do not scan the raw mark universe. Across all 112,703 types this finds 84,678 squares, 260,287 pentagons, and 89,795 clean pentagons:

| Global structural types | Masks | Active types |
| --- | ---: | ---: |
| Raw | 564,078,515 | 112,703 |
| After clean squares | 245,394,465 | 108,277 |
| After clean pentagons | **68,165,509** | **95,668** |

The global maximum after either stage is 5,005 on one type. The full symbolic count uses 1,182,872 DP calls. The global clean-hexagon remainder was not enumerated in this task.

The predeclared witness sample is exactly catalogue IDs \(\lfloor112703i/64\rfloor\) for \(0\le i<64\), in deterministic expansion order. Its raw width is just 320,320 masks. For those 64 types, test clean hexagon geometry explicitly: induced cycle, six distinct external endpoints, connected exterior. Use the [171 local rank-18 six-port masks](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and [the four-through-six interior mark theorem](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md), which do not require triangle-freeness elsewhere. Omitting marked spoke units from the local model is permitted, while the internal mask must match exactly. The exact pilot count is:

| Stage on fixed 64 types only | Masks |
| --- | ---: |
| Raw | 320,320 |
| After square filters | 154,436 |
| After clean-pentagon filters | 49,199 |
| Discharged by six-port chart, with priority | 39,475 |
| Discharged further by pure four-through-six | 3,560 |
| **Directly witnessed** | **6,164** |

Use independent edge-rooted cycle enumeration, literal boundary reconstruction and direct fixed-weight enumeration on eight dispersed pilot types; all 40,040 raw audit masks agree with the primary counts on those types. Then recompute the same count-stage predicates on the whole pilot and check each directly admitted witness in an independently reconstructed actual induced graph. The builder uses the standard deterministic acyclic matching search; each successful candidate needs eight real edges, 16 distinct endpoints, and its entire endpoint-induced graph must satisfy \(e=16-c\). There were 47 additional direct union-find audits, including the first successful witness on each of the 46 active types; the other 18 types are wholly discharged by the prior transfers. There were zero fallbacks, 6,164 greedy trials, and 136,963 candidate-edge steps. The witness digest is **649f8e9b8ac87b3d**. The pilot theorem closes precisely those 64 fixed types, not the remaining 112,639.

## Replay

Keep exact assertions enabled. The full structural list is regenerated; only hashes and compact transcripts need be archived.

~~~sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic census_o22_three_triangles.cpp -o census_o22_three_triangles
(ulimit -v 150000; ulimit -t 30; timeout 35 ./census_o22_three_triangles --dump > o22-t3-census-final.txt)
g++ -O3 -std=c++20 -Wall -Wextra -pedantic measure_o22_t3_and_fixed64.cpp -o measure_o22_t3_and_fixed64
(ulimit -v 100000; ulimit -t 30; timeout 35 ./measure_o22_t3_and_fixed64 --count o22-t3-census-final.txt > o22-t3-mark-final.txt)
(ulimit -v 100000; ulimit -t 20; timeout 25 ./measure_o22_t3_and_fixed64 --pilot-witness o22-t3-census-final.txt o22-t3-mark-final.txt > o22-t3-witness-final.txt)
sha256sum census_o22_three_triangles.cpp measure_o22_t3_and_fixed64.cpp o22-t3-census-final.txt o22-t3-mark-final.txt o22-t3-witness-final.txt
~~~

~~~text
48a449d4a8e9fa32ac618ed04f50bae53bc9f9387cae5ac7661f36be20b08e47  census_o22_three_triangles.cpp
786a06af02ed5d0b1095167762900c9feb9e886558535f3f70d4cc4da7cb8438  measure_o22_t3_and_fixed64.cpp
2da3b1202fd870e70842961b116e09937ea9398bfbfb71f7bfe1b4bdba3c4baa  o22-t3-census-final.txt
1380b6529301cccc1f96c98eadeeb30c72632dc7544124f1f134134620eb5955  o22-t3-mark-final.txt
00d15e384bda3e99a759b16a980e9fec57cf2b44a2e71549c06a32ebfac82b1e  o22-t3-witness-final.txt
~~~

Single-threaded authoring times were 3.679 s for the census, 0.616 s for the count, and 0.119 s for pilot witnesses. Peak measured child memory was 67,840 KiB, dominated by the exact census table. Census stage caps are 500 million prefix nodes, 3.4 million exact codes, 250,000 expansions, and 30 internal wall seconds; the observed prefix count is 54,800,818. Count stage caps are two million DP calls and 320,320 pilot candidates or witnesses. No full-lane t3 witness scan is part of this replay.
