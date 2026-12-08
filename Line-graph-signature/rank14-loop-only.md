# Rank 14 when all cubic bridges are loop leaves

**Theorem.** At cyclomatic number 14, suppose that the branch kernel admits a cubic expansion \(C\) in which each bridge is incident to a vertex carrying a loop. Then \(s(L(G))\le7\). The condition includes a bridgeless expansion but not arbitrary bridges. Together with the earlier separator result, the remaining rank-14 problem may be restricted to expansions with a non-loop bridge and no bridge with an even/even rank split.

Use the [rank-15 unit-matching reduction](exact-rank-fifteen.md). Deleting loop leaves leaves a bridgeless center; each loop port and each contracted double pair becomes one degree-two unit in a simple graph \(U\). An acyclic matching of six edges in \(U\) lifts to \(C\) using at most one original vertex of each double pair and no loop vertices. In the argument below one may also lift an acyclic matching from a smaller kernel and then undo a smoothing, with the same six-edge count. The original all-options acyclic-matching lemma then gives \(s(L(G))\le 14-1-6=7\), for arbitrary subdivisions and pendant trees.

Let \(O\) be the number of ordinary degree-three vertices in \(U\), and let \(R=13-O/2\) be the number of units. The case \(O=0\) is a thirteen-vertex cycle. The rank-15 auxiliary check already covered \(O=2,4,6,8,10\) at rank 14, and for \(O\ge16\), \(|V(U)|=13+O/2\ge21\) gives the earlier Fürst–Rautenbach acyclic matching bound. This leaves \(O=12,14\).

## Direct rank-14 test at \(O=12\)

Suppress the degree-two units to a loopless bridgeless cubic seed. There are 365 seed types of order twelve. Distribute all seven units over the seed's eighteen edges exactly as in the rank-15 support check: at most one zero in each parallel bundle, and quotient by seed automorphisms. All **15,771,010** chain-length orbits have a six-edge acyclic matching, found with the exact incremental witness routine. There were **4,036** fixed-stride literal induced-forest audits.

## Restoring an ordinary-edge smoothing at \(O=14\)

Here \(R=6\). The [free-edge lemma and smoothing](https://github.com/blakestone-x/math/blob/67666328eed1961f72931e4b22afc6e710ab423d/Line-graph-signature/bridgeless-ranks-14-15.md) gives at least nine free seed edges, so at least one has zero chain length. As in the rank-15 proof, this is a free ordinary-ordinary edge of the center; delete it and suppress its two endpoints. The resulting rank-13 cubic graph still has only loop-leaf bridges. Ordinary count falls by two and by two more for each new double pair (at most two). Thus its new ordinary count \(O'\) is in \(\{8,10,12\}\).

Test all rank-13 compressed unit graphs at those three orders:

| Smaller \(O'\) | Seeds | Length orbits tested | Without a six-edge acyclic matching |
| ---: | ---: | ---: | ---: |
| 8 | 16 | 89,142 | 15 |
| 10 | 66 | 741,499 | 2 |
| 12 | 365 | 4,427,193 | 0 |

Whenever the smaller compressed graph has a six-edge matching, lift it to its cubic kernel and undo smoothing exactly as in the rank-15 proof. A smaller compressed graph not passing that test is not a line-graph signature counterexample. For those 17 exceptions the following inverse reconstruction instead searches the **actual larger** unit graph.

Let \(q=(12-O')/2\). Before compressing the rank-13 graph, exactly \(q\) new double pairs must have been created by ordinary-edge smoothing. In a smaller compressed exception, choose \(q\) of its degree-two units and expand each into two endpoints joined by two parallel edges, placing its two incident links on different endpoints. The two choices of port labeling are isomorphic. Choose two distinct edge copies in this partially expanded graph, with at least one copy from each expanded double pair. Subdivide these two copies at new vertices \(x,y\), and add \(xy\). No old double pair other than the expanded ones needs to be represented in this procedure: every other unit remains compressed in the final \(U\), and a choice of its incident link specifies the appropriate port. An expanded pair loses at least one parallel copy to subdivision, so it is no longer a double pair in the parent. This enumerates all possible compressed parents of the exception, regardless of colors \(L\) and \(D\), possibly with repetitions. In particular it includes choosing both copies of a single marked double pair when those were exactly the two smoothed edges.

The inverse verifier independently checks that the listed smaller graphs fail the six-edge matching test, then verifies a six-edge forest matching on every generated parent. It deduplicates by sorted labeled edge list, not by isomorphism.

| Smaller \(O'\) | Exceptions | Raw parents | Distinct labeled parents | Unresolved parents |
| ---: | ---: | ---: | ---: | ---: |
| 8 | 15 | 1,680 | 420 | 0 |
| 10 | 2 | 630 | 322 | 0 |
| 12 | 0 | 0 | 0 | 0 |

All 742 tested parent witnesses were obtained by the greedy exact component test; the code also has an exhaustive matching fallback. This completes \(O=14\) and the claimed scope. It does not close the non-loop odd+odd bridge remainder.

## Reproduction

Compile the new [scan](scan_unit_matchings.cpp) and [exception catalog](catalog_bad_rank13.cpp):
```sh
g++ -std=c++17 -O3 scan_unit_matchings.cpp -o scan_unit_matchings
g++ -std=c++17 -O3 catalog_bad_rank13.cpp -o catalog_bad_rank13
./scan_unit_matchings 12 14 -2 > seed12.txt
./scan_unit_matchings 12 14 0 364 0 seed12.txt
```
The cache is only a compact seed list; it can be regenerated by the first command. The run is partitionable into any disjoint inclusive seed intervals. For the smaller exception runs:
```sh
./catalog_bad_rank13 8 13 2>/dev/null | grep -E '^FAIL|^done' > r13-o8.txt
./catalog_bad_rank13 10 13 2>/dev/null | grep -E '^FAIL|^done' > r13-o10.txt
./catalog_bad_rank13 12 13 0 364 0 seed12.txt 2>/dev/null | grep -E '^FAIL|^done' > r13-o12.txt
node reconstruct_o14.js r13-o8.txt r13-o10.txt r13-o12.txt
```
The twelve-vertex catalog may be reused from the earlier command. Compare the tables to [the recorded replay](rank14-loop-only-replay.txt); the published companion input logs retain every exception, not just exemplars.
