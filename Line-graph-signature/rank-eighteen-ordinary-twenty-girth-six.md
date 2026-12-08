# Rank 18: ordinary-order-20 seeds of girth at least six

**Finite theorem.** Let \(K\) be a connected simple cubic graph on 20 vertices, of girth at least six. For any seven distinct edges of \(K\), subdivide each once. The resulting graph has an eight-edge matching whose endpoints induce a forest. This is one bounded subfamily of the rank-18 reduction, not the full ordinary-order-20 or rank-18 result. It assumes no separator, matching deficiency, or 2-factor condition.

## Exact generation

Use breadth-first discovery labels from a chosen root. The root has three neighbors and these have six distinct new neighbors, because a repeated vertex in these first two layers yields a cycle of length at most four. Fix those labels as in the ordinary-order-18 generators. Complete each vertex's cubic row in increasing higher-endpoint order, assigning a fresh endpoint precisely the next unused label. At each proposed edge, run a four-step breadth-first reachability expansion from its first endpoint in the partial graph. Reject the new edge exactly when its other endpoint is already reached, including distance zero. This is exactly the condition that it would create a cycle of length at most five (or a loop or repeated edge). Therefore every output has girth at least six. Conversely, following a breadth-first labeling of any desired seed, each of its edges passes those tests because a forbidden partial path would also exist in the final graph. The root-discovery rule ensures connected outputs.

For each new completed seed, deduplicate by the exact upper-triangle adjacency code, trying all roots and all orders of newly found neighbors in each breadth-first traversal. Isomorphisms preserve the class of labelings, so this retains exactly one seed per isomorphism class. Its marks represent all marks on any isomorphic labeling. The self-contained generator finds 32 simple cubic seeds, with 78,272 compatible exact adjacency codes, in agreement with the independent [House of Graphs count](https://houseofgraphs.org/Cubic).

## Exact cube check

The following uses the same independently audited certificate as the ordinary-order-18 cube theorem. A matching template on original and subdivision-vertex identities has a required-mark set \(P\), including every selected subdivision identity, and a required-unmarked set \(N\), including each matched direct seed edge. The sets are disjoint. On the selected vertices, form one graph containing the selected links at every selected unit and every direct seed edge outside \(P\). When this graph is a forest, the same eight-edge template is valid for all masks in the cube: their endpoint-induced graphs are subgraphs of that forest. Each accepted certificate is checked from scratch at the union-forest level. An exact increasing-edge fallback is available if greedy witness orders fail.

Initialize one bit for every seven-edge mask. Split its 30 marking bits into high 24 and low six (a 64-bit word); an exact cube removal enumerates each high assignment with the complementary weight, then uses the precomputed word for the low assignment and low literals. Count only bits cleared from the current uncovered set. Check the product sum of the high and low counts against the binomial count of the whole fixed-weight cube. Each accepted certificate must clear the mask that generated it. A second summary bitset identifies the least remaining nonempty word. With the original count equal to the actually cleared-bit count and the whole set exhausted, all markings are rigorously covered, regardless of overlaps between cubes.

## Replay

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_rank18_o20_girth6.cpp -o verify_rank18_o20_girth6
./verify_rank18_o20_girth6
```

The optional arguments restrict to a half-open deterministic seed interval; the unqualified run covers all 32. Keep assertions enabled. The full run covered exactly \(32\binom{30}{7}=65{,}145{,}600\) markings with 51,133 audited cubes, 340,563 greedy trials, 284,082,806 word visits, and zero exact fallbacks. This is approximately 1,274 admissible masks per witness cube. The authoring run took 7.48 CPU seconds (8.56 wall seconds). No ordinary-order-20 seed of smaller girth or any ordinary-order-22 seed is treated here.
