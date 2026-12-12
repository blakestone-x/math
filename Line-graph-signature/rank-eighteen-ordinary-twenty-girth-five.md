# Rank 18: pentagon transfers and the ordinary-order-20 girth-five reduction

**Local theorem.** Let \(C=v_0v_1v_2v_3v_4v_0\) be a pentagon in a simple cubic seed of girth at least five. Suppose its five exterior spokes end at distinct vertices and its outside is connected. Subdivide marked seed edges once, elsewhere arbitrarily subject to the unit-graph model. If either (i) two or more pentagon edges are marked or (ii) edge \(v_i v_{i+1}\) is marked and a spoke at \(v_i\), \(v_{i+1}\), or \(v_{i+3}\) is marked, one can replace the pentagon by a tree of fictitious rank two lower and lift any smaller acyclic matching with at least one more edge. Indices are modulo five. This condition is independent of orientation.

At cyclomatic number 18 the replacement has fictitious rank 16 and therefore a seven-edge matching by the previously established rank-16 unit witness theorem. Thus a passing pentagon gives an eight-edge matching in the original unit graph. The argument does not rely on a 2-factor, Hamiltonicity, or marked-degree conditions.

## Why ignoring some marked spokes is legitimate

Include the units on all marked **internal** pentagon links in the module. For a marked external spoke there is a genuine choice: either include its unit in the module (taking the port at its opposite original endpoint) or leave that unit outside (taking the port at the unit). In the second choice the spoke is *unmarked inside the module*. This does not delete any unit or change the original graph or the outside matching. The outside stays connected: ignored units just add pendant vertices to the connected induced outside. All five ports remain distinct. This makes the sufficient mixed pair rule extension-safe, regardless of additional external marks. If there is any further marked internal edge then the case falls under (i).

Each checked module with \(s\) included units has \(5+s\) internal vertices and one internal cycle. Replace it by a tree of three ordinary centers carrying the same five ports and \(s-1\) units distributed on its seven links. The order drops by three and the usual cycle rank by one; hence the fictitious rank \(r(U)=|V(U)|-c(U)+2\) drops by two. The replacement is simple and connected. It is also bridgeless: each tree link separates two nonempty groups of ports joined by a route outside, and any old outside edge with a bypass through the original module has the same bypass via the replacement tree.

There are 15 labeled trees: pick the port attached to the middle center in five ways, and split the remaining four into two unordered end pairs in three ways. The exact verifier tries all nonnegative distributions of the \(s-1\) units over these seven links until a transfer passes. For an exhaustive boundary comparison, enumerate all local matching endpoint sets and all disjoint sets of externally matched ports; reject induced cycles by exact union-find. Retain the largest local matching size for each tuple of exterior matched ports, locally consumed ports, and local forest connectivity relation on selected ports. If every replacement state can be lifted with at least one extra edge, with a subset of locally consumed ports and no new port connectivity, the transfer is valid globally. To see this, sketch the incidence multigraph of old outside and local forest components, with one edge for each selected port shared. The global induced graph is a forest exactly when this incidence multigraph is. Refined connectivity and removed ports only split local components or delete incidences, which cannot create a cycle. This is the standard exact profile condition verified here.

The local replay proves all 26 configurations of two or more internal marks, ignoring all exterior marks, and exactly 15 of the 25 configurations with one internal edge and one selected exterior spoke included in the module. All 41 certified configurations work by dropping rank two. The ten other mixed configurations were tested also for drop one and were not certified by these comparisons: this is a negative transfer result, not a matching or signature counterexample.

## Why the motif applies at ordinary order 20 and girth five

A pentagon in a girth-five seed is induced. If two of its vertices shared an exterior neighbor, the shorter arc along the pentagon would have length at most two, creating a 3- or 4-cycle. So all five exterior endpoints are distinct. In the remaining ordinary-order-20 simple seed, all 2-edge cuts are already covered by the [previous port lemma](rank-eighteen-port-refinement.md); the seed was bridgeless. Hence each connected component of the pentagon outside must meet at least three of its five spokes. There can be only one component. These are exactly the hypotheses above. All remaining seven-mark assignments are therefore independent sets in a conflict graph on the 30 links: make every internal pair of each pentagon conflict and add its 15 certified mixed pairs. No profile assumption is made about an unmarked pentagon.

## Exact pentagon-root census

The self-contained generator fixes an oriented seed pentagon \(r,x,a,b,y,r\) at BFS labels \(0,1,4,6,2\), with the third root neighbor at label 3. The partners at labels 5 and 7 are the other children of 1 and 2; labels 8 and 9 are the two children of 3. Girth at least five guarantees all ten labels are distinct. Start the partial graph with the root's depth-two discovery tree and edge \(4\,6\); each other edge is added by cubic row completion, forbidden when it closes a path of length at most three. Thus there is no cycle smaller than five, while every desired graph has a BFS labeling of this form because it contains a pentagon. At each terminal seed the exact cache inserts all such compatible relabelings, by trying every oriented pentagon, both orders for the two children of vertex 3, and all BFS continuation orders. These labelings and their restrictions are invariant under isomorphism. Exact equality of adjacency codes never identifies nonisomorphic graphs.

This produced 5,751 seed isotypes and 2,189,787 compatible BFS adjacency codes. The independent [House of Graphs census](https://houseofgraphs.org/Cubic) gives 5,783 connected simple cubic graphs of order 20 at girth at least five and 32 at girth at least six, agreeing with the complete exact-girth-five output. Each pentagon is found once using its minimum vertex and the smaller of its two neighbors as the first step; the conflict graph is the union over all such cycles.

For each seed count the possible seven-mark sets by the deletion/contraction recurrence for fixed-size independent sets. At a nonisolated conflict vertex \(v\), omit it or choose it and delete all of its conflict neighbors; for an edgeless conflict graph the exact count is a binomial coefficient. This proves the full residual census without solving any matching:

| Syntactic filter on all 5,751 exact-girth-five seed types | Raw masks | Active seeds |
|---|---:|---:|
| No filter | 11,707,885,800 | 5,751 |
| Internal marked pairs only | 1,659,358,796 | 5,750 |
| Internal pairs and certified mixed pairs | 307,261,394 | 5,668 |

The resulting cube search is bounded by these 307,261,394 masks, about 38.1 times fewer than the raw universe. This count intentionally includes any seed already covered by an earlier separator theorem, so it is an upper bound on the true residual search size. It is not by itself a proof that the surviving masks all have eight-edge witnesses.

```sh
node verify_rank18_pentagon_motif.js
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o20_pentagon_census.cpp -o verify_o20_pentagon_census
./verify_o20_pentagon_census 1
./verify_o20_pentagon_census 2
```

The girth-five seed generation and either census finish in about four CPU seconds. This reduction applies to the stated pentagon configurations at any ordinary order satisfying the port hypotheses; no lower-girth O20 or O22 search was run.

## Completed exact girth-five subfamily

After the independently verified motif, the full residual cube scan succeeded. There were 307,261,394 admitted masks on 5,668 active seeds, all covered by 1,509,458 audited eight-edge matching cubes. The checker performed 11,398,794 greedy trials and 3,506,403,454 word visits, with zero exact fallback and no failures. The full search took 84.6 CPU seconds (85.7 wall seconds). The 307 million mark count is also independently recomputed per seed by the earlier conflict-graph include/exclude census; indexed fixed-weight initialization must agree with it.

The matching/cube implementation is the same exact method as in the preceding ordinary-order-18 certificate. A selected subdivision vertex is identified by its seed edge, requiring that edge marked; matched direct seed edges must be unmarked. Independently audit the template against a universal graph on its 16 matched endpoints: include the links at its selected subdivision vertices and every possible direct adjacency not forced marked. A forest there certifies every mark mask in the literal cube, since each induced endpoint graph is a subgraph. In addition, every conflicting partner of a required mark can safely be forced absent: this only restricts the cube and cannot lose the uncovered source mask. A split 30-bit bitset clears exactly the admissible assignments satisfying each cube, verifying cardinal identities and counting only newly cleared bits. The exact fallback, if needed, enumerates all candidate matchings, and a genuine failure stops and prints its seed and mask.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o20_girth5_cubes.cpp -o verify_o20_girth5_cubes
./verify_o20_girth5_cubes
```

Keep assertions enabled. Optional arguments specify a half-open seed index interval; the default asserts the full observed totals. The surviving domain was about 38.1 times smaller than the unfiltered universe, and each audited matching cube covered about 204 surviving masks on average. The discarded true residual cases are covered by the pentagon transfer above. Together with the [preceding theorem for girth at least six](rank-eighteen-ordinary-twenty-girth-six.md), this settles every ordinary-order-20 seed of girth at least five in the rank-18 reduction. It leaves the ordinary-order-20 seeds of girth three or four, and ordinary order 22; this is not an unrestricted rank-18 upper bound.
