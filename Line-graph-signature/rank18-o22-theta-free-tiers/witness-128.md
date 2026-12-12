# Rank 18: exact matching witnesses on the first 128 theta-free girth-five seeds

**Finite theorem.** For each of the first 128 distinct ordinary-order-22 exact-girth-five theta-free seed representatives emitted by the audited deterministic census, select any six of its 33 links and subdivide each selected link once. The resulting 28-vertex unit graph has an eight-edge matching whose endpoints induce a forest. This is a fixed half-open seed range \([0,128)\), not all theta-free seeds, all girth-five seeds, or unrestricted rank 18.

The census prefix using the original exact code and the compact-code prefix release have byte-identical representative edge lists and count rows. Either gives the same inputs to this chunk. The independent chunk reader checks degree three, simplicity, exact girth five, absence of a \(\Theta(2,3,3)\), and the absence of a nontrivial cut of size at most three. It recomputes the pentagon count of each seed and checks the relation of both residual mask counts to the audited census.

## Mark exhaustion

Every six-mark mask falls into one of three classes:

1. A forbidden pentagon pair occurs, so the established pentagon transfer gives an eight-edge witness via rank 16.
2. The mask avoids pentagon pairs but matches a proved clean six-port hexagon rule, so that rank reduction gives an eight-edge witness instead.
3. The mask survives both tests and is checked individually by the matching code.

The mark enumerator picks the marked-link indices in strictly increasing order. When it marks one link, it deletes all later links that would form a forbidden pentagon pair. Thus every mark mask with no forbidden pair appears exactly once. A separate branch-and-binomial count of these masks agrees per seed and with the earlier census. The earlier 171-rule hexagon table requires an exact interior-cycle mask and permits only a subset of marked spokes to be modeled; the checker tests each clean cycle with exactly this interpretation. The independently enumerated post-hexagon count also agrees with the earlier census on every seed.

## Actual matching witnesses

For every surviving mask, build the graph by subdividing the chosen six seed edges. While constructing a matching, store the vertex sets of the components of the currently endpoints-induced forest. Adding an unused candidate link brings two new endpoints joined by that link. The resulting endpoint graph stays a forest exactly when each prior component has at most one incident adjacency from the two new vertices combined; otherwise that component, together with the candidate edge when needed, closes a cycle. Single incidences merge the touched components through the two added vertices.

The independent audit does not rely on the recorded components. It reconstructs the marked graph from the seed and mask again, assigning each new vertex by the number of lower marked link indices. It checks that all eight selected edges are real, have disjoint endpoints, and select exactly 16 vertices. It then separately scans adjacencies and flood-fills the endpoint-induced graph, verifying that its edge count equals 16 minus its number of components. That equality certifies a forest.

Greedy orders merely select which witness to audit and cannot certify on their own. A complete fallback chooses edges in increasing order and rejects an overlapping or cycling partial selection, since extending it cannot undo either defect. Neither this fallback nor a budget cutoff was needed. Scope is hard-capped at 128 seeds per invocation; the checker also has an explicit 30,000,000 post-pentagon-mark budget, a 2,000,000-node exact-search budget, and a 40-second internal wall deadline. A budget exit would not count as coverage.

## Exact results and replay

| Quantity | Count on \([0,128)\) |
| --- | ---: |
| All decorations | 141,768,704 |
| Masks surviving pentagons | 3,301,283 |
| Additional masks excluded by clean hexagon transfers | 2,943,951 |
| Individual matching witnesses | 357,332 |
| Independent full witness audits | 357,332 |
| Greedy trials | 357,465 |
| Greedy edge visits | 7,965,506 |
| Exact fallbacks | 0 |

First obtain `hexagon-local-rules.txt` from the default clean six-port checker. Then generate the seed rows from the compact census. Its `--prefix-check` emits the first 1,024 rows and suffices for this chunk; a full second-tier dump has exactly the same initial rows.

```sh
./census_theta_g5_compact hexagon-local-rules.txt --prefix-check --dump > theta-seeds.txt
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_theta_g5_witness_chunk.cpp -o verify_theta_g5_witness_chunk
timeout 50 ./verify_theta_g5_witness_chunk hexagon-local-rules.txt theta-seeds.txt
```

The invocation without seed indices is exactly \([0,128)\), and all displayed counters are asserted. Other arguments specify a half-open range of at most 128 seeds, but no other range is included in this result.
