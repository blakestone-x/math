# Rank 16: all residual order-16 small-cycle seeds

This is the companion to the [exact girth-at-least-five check](rank-sixteen-girth5-exact.md). It covers the remaining seed girths three and four for *ordinary order 16* after the previously verified separator and local-port reductions. It does not require rerunning the Hamiltonian or two-factor arguments.

## Residual input conditions

We are in the rank-16 loop-only branch-core case, reduced to a bridgeless simple degree-two/degree-three unit graph. Non-loop bridges, long chains, unit graphs with at most fourteen or at least twenty ordinary vertices, nonsimple seeds, and the previously proved two-port and three-port local reductions are handled separately. Thus at ordinary order 16 the remaining seed \(K\) is simple cubic, 3-edge-connected, and has exactly seven distinct once-subdivided links. Write \(U\) for the subdivided graph.

1. **Triangle rule.** Distinct triangles in the residual simple 3-edge-connected seed cannot overlap. Sharing a vertex would force a common edge at degree three; two triangles sharing an edge have a diamond union with a cut of size two, unless that union is an entire component \(K_4\), impossible here. Every triangle must have all six internal or incident edges unmarked, by the [exact three-port transfer](rank-sixteen-three-port-reduction.md) with its three exterior units included. An exterior endpoint repeated at a triangle would itself create an overlapping triangle. The checker skips overlapping-triangle seeds and excludes all marks touching any triangle. It does *not* need to eliminate adjacent but disjoint triangles or apply any further seed cut filter.
2. **Square rule.** In the residual seed, a square has no diagonal and its four external neighbors are distinct. A diagonal would make a two-edge cut around the square. A repeated outside endpoint makes a three-edge cut around the square plus that endpoint (or a smaller cut, forbidden here). The five-vertex side is already covered by the three-port transfer. The outside of a residual square is connected, since each of its components must meet at least three of the four spokes. Thus the [exact four-port transfer](rank-sixteen-square-ports.md) applies. It allows restriction to masks with no marked square edge, and no marked opposite spokes of a square (in particular, no three marked spokes). The checker imposes these restrictions on every square. It need not separately reject a square with repeated external vertices, because every genuine residual seed has distinct external vertices, and extra checked seeds do not affect completeness.

The prior transfers justify these restrictions only for the **residual** class. The resulting finite checker proves the existence of a seven-edge acyclic matching in an explicit superset of that residual class. The forest lemma then yields the signature upper bound 8.

## Reproducible search

The C++20 source `verify_small_cycles.cpp` uses exactly the breadth-first construction and relabeling quotient in the preceding girth-at-least-five note, except for two changes. The initial mandatory tree contains only root links \(01,02,03\): distinct second-layer neighbors are no longer forced. The row loop starts at vertex 1. In mode 4, it rejects a proposed edge if there is already a path between its endpoints of length at most two, forbidding triangles; in mode 3, it rejects repeated edges and loops only. Every valid BFS ordering is still tried, and presence in the seen-set uses exact edge bitsets after all breadth-first relabelings of each retained seed. This reproduces 792 connected simple cubic isotypes of girth at least four, or all 4,060 connected simple cubic isotypes, in agreement with the [independent House of Graphs counts](https://houseofgraphs.org/Cubic).

Run mode 4 only for seeds actually containing a square, mode 3 only for seeds containing a triangle and no overlapping triangles. The cycle scan uses a cycle's minimum-labeled vertex as the first vertex and its smaller of two cycle neighbors as the second vertex, so no triangle or square is missed. The scan accumulates an allowed-edge mask and a symmetric conflict list pairing the opposite spokes of every square. Marks are chosen in strictly increasing edge-index order. At a search node, the currently available edges exclude all disallowed edges, all earlier indices, and all conflicts with the already chosen set. Choosing an available edge and removing its conflict partners therefore maintains this invariant. Conversely any permitted set is reached by following its unique increasing order, since no member is disallowed or conflicts with a prior member. The only numeric early stop is when the number of remaining available edges is smaller than the number still needed.

Each resulting unit graph has the seven-edge forest certificate described in the girth-at-least-five note. Every accepted greedy endpoint set is independently tested by component flood-fill and exact edge count. The same exhaustive overlap/cycle-pruned fallback remains available, but neither run needed it.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_small_cycles.cpp -o verify_small_cycles
./verify_small_cycles 16 4
./verify_small_cycles 16 3
```

| Seed girth | Total generated connected seed isotypes | Active seeds admitting at least one permitted marking | All tested masks | Witnesses |
|---|---:|---:|---:|---:|
| Exactly 4 | 792, of which 743 have a square | 579 | 8,065,450 | 8,065,450 |
| Exactly 3 | 4,060, of which 3,268 have a triangle | 1,040 | 2,887,283 | 2,887,283 |

The full order-16 checks assert the totals and shape bins. Both successful passes used zero exact fallback calls. Together with the independent girth-at-least-five closure (16,959,096 tested markings) and the previous separator reductions, this proves all rank-16 cases at ordinary order 16. This note alone makes no claim about the remaining ordinary-order-18 cases.
