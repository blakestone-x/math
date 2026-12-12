# Rank 18: ordinary-order-22 seeds of girth at least six

**Finite theorem.** Let \(K\) be any finite connected simple cubic graph on 22 vertices of girth at least six. Choose any six distinct edges and subdivide each once. The resulting simple 28-vertex graph has an eight-edge matching whose endpoints induce a forest. No separator, pentagon, Hamiltonicity, or perfect-matching condition is assumed. This closes the girth-at-least-six part of the remaining ordinary-order-22 short seeds for rank 18; it does not assert any result here for girths three, four, or five, for undecorated triangles, or for unrestricted rank 18.

## Seed completeness and independent checks

Label a root 0, its three neighbors 1 through 3, and their six distinct fresh neighbors 4 through 9, in breadth-first order. This is possible in every desired graph: repeated vertices through the first two BFS layers would yield a cycle of length at most four. Complete each vertex's higher neighbors in increasing label order; an undiscovered neighbor is assigned precisely the next unused label. The cubic-degree and reachability tests prevent disconnected outputs. Adding an edge is forbidden if its prospective endpoints are joined in the partial graph by a path of length at most four. This is exactly the addition that would create a loop, duplicate link, or cycle of length at most five. Every desired graph admits the stated BFS labeling; its edges cannot be rejected by a path that would also exist in its final graph.

Deduplicate against the exact upper-triangular adjacency code (231 bits, stored in four unsigned 64-bit words). For every accepted graph, insert its code under all BFS relabelings, trying every root and all orders in which a batch of previously undiscovered neighbors can be named. Isomorphic graphs have the same sets of BFS codes, while equality of a code gives a literal isomorphism. Thus each isotype appears once and not just at most once. In particular, all choices of marks on any isomorphic labeling are represented by all choices on its representative.

The resulting 385 isotypes and 3,850,464 BFS codes come from the self-contained generator, not an imported catalogue. The count 385 agrees with [Aldred, McKay and Wormald, *Small hypohamiltonian graphs* (1997), p. 150](https://combinatorialpress.com/article/jcmcc/Volume%20023/vol-23-paper%2012.pdf#page=8) and [House of Graphs](https://houseofgraphs.org/Cubic). All are exact girth six, which also agrees with the zero count for girth at least seven. As a separate census check, deleting each edge and recomputing the shortest route between its ends recovers the shortest cycle length; testing all pairs and triples of removals finds no cut of size at most two and no nontrivial cut of size three. The witness theorem uses every generated seed and all six-edge mark masks, irrespective of this extra cut check.

## Universal witness cubes

An acyclic matching means that its endpoint-induced graph is a forest. For the current marked graph, select an eight-edge matching template and denote its chosen endpoint identities by \(V_0\). Identities consist of original vertices and, for subdivided links, the identity of the seed link being subdivided. Let \(P\) require marks on all selected subdivision-vertex identities, and let \(N\) require no marks on all seed links used directly in the matching. If needed, put additional links in \(P\). The sets are disjoint and the current decoration satisfies both sets of literals.

The independent certificate audit checks eight edges, disjoint endpoints, and required literals. It checks forestness from scratch by union-find using every adjacency at selected subdivision identities and **all** direct seed links outside \(P\) whose endpoints lie in \(V_0\). In any mark configuration satisfying \(P,N\), the same matching exists and the actual induced graph on \(V_0\) is a subgraph of this audited forest. The discovery order is irrelevant to soundness. To obtain a cube, the builder starts with the actual endpoint-induced forest and tries to restore direct adjacencies suppressed by marks; it adds a positive literal exactly when that putative extra edge would close a cycle in the growing union forest. The verifier then reruns the independent audit rather than trusting this builder. A complete increasing-edge search is also available: if adding an edge to the matching creates an overlap or induced cycle, no extension of those endpoint identities can fix it.

## Compact exact coverage

Mark masks are unsigned 64-bit integers because the 22-vertex seed has 33 links. Split the marking bits into six low bits and 27 high bits. Each possible high assignment of weight at most six owns a single 64-bit word, one bit for each low assignment of the complementary weight. This uses \(\sum_{j=0}^{6}\binom{27}{j}=397{,}594\) words, about 3.03 MiB per bitmap; it does not allocate a \(2^{27}\)-word table.

For a weight-\(w\) high assignment with increasing occupied positions \(b_1<\cdots<b_w\), its page is
\[
  \left(\sum_{j=0}^{w-1}\binom{27}{j}\right)+\sum_{i=1}^w\binom{b_i}{i}.
\]
The within-weight formula counts lower integer masks of the same weight, distinguishing them by the largest occupied position on which they differ. The implementation takes that rank using two small lookup tables, but initialization checks every entry against a direct combinadic sum and the independently increasing fixed-weight sequence. The initialized bit count per seed is therefore exactly \(\binom{33}{6}=1{,}107{,}568\).

For each cube, enumerate the high assignments meeting its high literals, grouped by complementary low weight. Look up the corresponding low-word pattern filtered by the low literals, then remove only those bits that are still set. Verify the product-sum count of high and low assignments equals the binomial capacity of the fixed-weight cube. Also require the generating candidate to have been removed. For distributed first cubes, recompute the subtraction separately by scanning actual masks and checking positive and negative literals directly, without the combinadic address lookup or the cube-weight recursion. Assert equality of the full post-subtraction bitmaps and removal counts. Each seed finishes with the bit count removed equal to the bit count initialized; overlaps between cubes cannot inflate this total.

## Replay

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o22_girth6.cpp -o verify_o22_girth6
./verify_o22_girth6
```

The optional arguments delimit a half-open seed interval. For instance `./verify_o22_girth6 0 12` is the bounded pilot, not the default theorem replay. Keep assertions enabled.

The default checks every one of the 385 seeds and all 426,413,680 masks, using 141,076 accepted witness cubes, 2,041,817,181 word visits, and 402,599 greedy trials, with no exact fallbacks. It independently compares 13 complete post-subtraction bitmaps. The full replay asserts all these counters. The initial full coverage pass used 56.3 CPU seconds.

```
girth>=6 seeds 385 ; BFS codes 3850464
ordinary=22 girth>=6 seeds=0..385 pages=397594 raw=426413680 covered=426413680 cubes=141076 word-touches=2041817181 greedy-attempts=402599 fallbacks=0 direct-audits=13
```

A separately staged census-only source, `census_o22_girth6.cpp`, needs no witness search and asserts the graph, cut, and six-mark counts above. Its optional `--dump` writes all 385 labeled representatives.
