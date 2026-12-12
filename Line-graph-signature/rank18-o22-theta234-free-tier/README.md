# Rank 18: bounded census pilot with the incremental theta(2,3,4) prune

**Scope.** This pilot emits the first 512 deterministic isotypes of exact-girth-five, ordinary-order-22 simple cubic seeds subject to the directly enforced absence of \(\Theta(2,3,3)\), vertex-disjoint pentagons, and the newer absence of \(\Theta(2,3,4)\). The [earlier](../rank18-o22-theta-pentagon-pair/README.md) and [latest](../rank18-o22-theta234-transfer/README.md) portable transfers justify these as restrictions on any unresolved seed. The pilot stops by seed cap, so it does **not** exhaust the restricted class, much less the unfiltered ambient class. No matching witnesses or clean-hexagon mark counts were attempted.

## Exact monotone detector

A \(\Theta(2,3,4)\) consists of three internally vertex-disjoint paths of lengths two, three, and four between two branch vertices. It is present exactly when a pentagon and a hexagon share three vertices and two edges: these edges constitute their common two-edge path, and the rest of the two cycles gives the disjoint length-three and length-four paths. A triangle is excluded, so the two shared edges cannot be accompanied by a third edge on those three vertices. Moreover in girth at least five every pentagon and hexagon is induced: a chord would yield a cycle of length at most four. Therefore on these cycles their common edges are exactly the graph edges among their shared vertices.

The rooted-pentagon breadth-first generator maintains exact active vertex masks of all pentagons and hexagons in the current partial graph. When testing an edge \(uv\), every newly closed \(k\)-cycle, for \(k=5,6\), uses that edge, and corresponds to a simple \((k-1)\)-edge return path from \(u\) to \(v\). The detector enumerates these paths with distinct interiors. It checks every newly closed pentagon against prior and newly closed hexagons, and every newly closed hexagon against prior pentagons. Older pairs need no retest because the preceding partial graph had no forbidden theta. It rejects only if a checked pair has three common vertices and exactly two adjacency edges among them. The corresponding forbidden subgraph persists when further edges are added, making the prune monotone. Previously established no-theta and intersecting-pentagon checks are retained, and rejects use that priority before counting the new theta-only category.

The separate whole-graph oracle traverses all current five- and six-cycles, starting at their least vertex and choosing an orientation once. It records explicit undirected edge lists and counts literal common edges, rather than computing adjacency on a return path or using the incremental cycle state. On each audited proposal it checks every stored or newly closed cycle vertex mask against the independently enumerated complete lists, then compares both overlap flags and the theta flag. These checks also run on every completed labeling, including duplicates prior to exact deduplication. The usual two-word breadth-first graph key keeps exact full equality; the compact graph key checks are unchanged.

## Exact pilot and limits

| Quantity | Count |
| --- | ---: |
| Recursive nodes | 515,543 |
| Edge proposals passing degree and girth | 332,098 |
| Original theta(2,3,3) rejects | 10,159 |
| Additional intersecting-pentagon rejects | 16,411 |
| Additional theta(2,3,4)-only rejects | 58,886 |
| Incremental short-cycle pair comparisons | 924,691 |
| Whole-graph proposal audits | 163 |
| Positive audits by priority: old theta / overlap / new theta | 21 / 20 / 31 |
| Whole-graph audits of completed labelings | 10,934 |
| Cycle occurrences on audited completed labelings, pentagons / hexagons | 16,780 / 110,452 |
| Distinct seed isotypes, all surviving earlier cut checks | 512 |
| Retained exact BFS keys | 125,616 |
| Full key round trips / evaluated BFS relabelings | 531 / 155,304 |

Generation was limited to 1,000,000 recursive nodes, 1,200,000 proposed edges, 250,000 stored exact keys, and 512 seed representatives, with a 10-second internal deadline. The code table is fixed at 8 MiB; the external invocation uses a 25-second timeout and 100,000 KiB address-space cap. The replay hit the seed cap only (status 3), in under half a CPU second; other criteria did not truncate this prefix. Since the cap was reached, the 512-seed number is not the size of the full restricted class.

| Pentagons in seed | Seed count | Six-mark masks after the established pentagon rules |
| ---: | ---: | ---: |
| 1 | 298 | 191,432,220 |
| 2 | 196 | 62,527,012 |
| 3 | 18 | 2,202,076 |
| 4 | 0 | 0 |
| Total | 512 | 256,161,308 |

The count column uses exact conflict branching on the established pentagon rules and is not a matching result. In particular the absence of four-pentagon seeds in the prefix is not a proof that none exist. No marking beyond this bounded count was tested.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic census_theta234_free_tier.cpp -o census_theta234_free_tier
(ulimit -v 100000; timeout 25 ./census_theta234_free_tier --dump > theta234-free-tier.txt)
```

Omit `--dump` for the exact asserted summary only. With `--dump`, the replay prints all 512 chosen seed representatives and their post-pentagon mask counts, without invoking a witness checker.

The exact replay dump has SHA-256 `fbcec5b6b0892a4c686d7e15c22f1e6ea47430195d0829d94bc3ce4930a19fe2`.
