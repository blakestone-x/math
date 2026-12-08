# Rank 18: tight disjoint-pentagon girth-five census pilot, ordinary order 22

**Scope.** This computes the first 512 isotypes in a deterministic, hard-capped breadth-first search of the simple cubic exact-girth-five seeds on 22 vertices with no \(\Theta(2,3,3)\) and pairwise vertex-disjoint pentagons. The new portable [edge-sharing pentagon theorem](../rank18-o22-theta-pentagon-pair/README.md) and the earlier duplicate-neighbor hexagon theorem reduce the remaining rank-18 girth-five problem to these restrictions, together with the prior cut exclusions. This is a census prefix, not a complete classified family or a matching-witness theorem. No witness searches were run. All 512 seeds are absent from the earlier fixed 8,192-row dump: every row there has intersecting pentagons.

## Sound incremental rejection

The generator retains the exact rooted-pentagon BFS construction and the original no-theta check. The rooted initial partial graph is the two BFS layers plus the edge that supplies the distinguished pentagon, and the independent cycle enumerator confirms there is exactly one pentagon at this initial step. A legal proposal never creates a triangle or square.

Maintain \(P\), the union of the vertex sets of all existing pentagons in the partial graph, with the invariant that those vertex sets are pairwise disjoint. Upon adding \(uv\), a newly closed pentagon necessarily uses \(uv\), hence has exactly one simple four-edge return path \(u-a-b-c-v\) for this orientation. The detector enumerates all such return paths with distinct vertices. It rejects if the new cycle meets a vertex of the old \(P\), or meets another cycle newly closed by this same edge. Otherwise it adds all new cycle vertices to \(P\) and continues the branch. An intersecting pair, once created, cannot disappear when edges are added, so this rejects no member of the target restricted class. Conversely, if the first intersecting pair appears, at least one of its two members is among these newly closed cycles, so it is detected. In a graph of maximum degree three a shared vertex already forces a shared incident edge between the two cycles. The test therefore detects precisely the intended overlap, not a broader notion of proximity. The old no-theta check is retained separately for accounting; a positive old-theta test also asserts a pentagon overlap. Each reject is counted once, under old theta first or additional overlap second.

The independently written oracle ignores the return-path update and \(P\): it scans all five-cycles in the whole current partial graph by least vertex and orientation, computes their vertex union, and flags any pair intersection. Its results agree with the incremental result on distributed proposals, targeted positive proposals, and all complete labelings. The exact old no-theta oracle is also checked on these proposals and all complete labelings.

Exact BFS deduplication uses the already established two-word lossless key. All compatible BFS codes share the initial ten links; the other 23 forward neighbors have 115 bits, and row lengths reconstruct from degree three. The generator compares full keys, not hashes; the key audit checks a full inverse reconstruction on every emitted seed and on distributed relabelings. The cap may stop traversal before the next distinct isotype, so the positive output identifies a fixed deterministic prefix only.

## Budgets and observations

| Quantity | Exact pilot count |
| --- | ---: |
| Accepted distinct seed isotypes, cap reached | 512 |
| Recursive nodes | 501,138 |
| Edge proposals passing degree and girth | 313,138 |
| Rejected by original no-theta prune | 18,240 |
| Additional rejects by new overlap prune | 19,448 |
| Global partial-graph oracle audits | 157 |
| Positive old-theta audits | 22 |
| Positive overlap-only audits | 26 |
| Full completed-label audits, including repeats before deduplication | 1,618 |
| Stored exact BFS codes | 159,272 |
| Exact key round-trip audits | 533 |
| BFS relabelings evaluated | 168,480 |
| Seed isotypes surviving old cut checks | 512 |

The source caps 1,000,000 recursive nodes, 1,200,000 proposals, 250,000 stored codes, and 512 emitted seed isotypes. It uses an 8 MiB fixed code table and checks a 10-second generation deadline periodically. The replay also uses a 100,000 KiB address-space limit and a 25-second external timeout. The seed cap was reached before any other limit, in about 0.25 CPU seconds. This does not establish how many restricted isotypes lie beyond the cap.

| Number of pentagons | Number of seeds | Six-mark masks remaining after the pentagon rules |
| ---: | ---: | ---: |
| 1 | 37 | 23,768,430 |
| 2 | 245 | 78,002,467 |
| 3 | 202 | 24,589,387 |
| 4 | 28 | 698,672 |
| Total | 512 | 127,058,956 |

The mask column uses exact independent-set counting for the known pentagon mark-conflict pairs. It is not a count after clean-hexagon filtering or a count of matching certificates. The exact source asserts all displayed counters, as well as the counts of cycle occurrences on completed labelings and the first BFS branch statistics.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic census_disjoint_pentagon_tier.cpp -o census_disjoint_pentagon_tier
(ulimit -v 100000; timeout 25 ./census_disjoint_pentagon_tier --dump > disjoint-pentagon-tier.txt)
```

Omit `--dump` to run only the exact asserted summary. The output with `--dump` contains all 512 representative edge lists and exact post-pentagon mask counts; it can be used for an independently bounded next check.
