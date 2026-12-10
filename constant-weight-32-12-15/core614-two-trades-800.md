# A 614-word core: exact extension count and two-deletion obstruction

The five [pinned AppleLamps 646-word checkpoints](https://github.com/AppleLamps/codeword-research/tree/755b0e740e0ad8ada5997c80ab3225344c732f9c/results/a32.12.15-646-checkpoints) share a **614-word core** \(K\). These are codes of length 32, constant weight 15 and minimum Hamming distance 12. The five checkpoints come from that repository; none of them is claimed as a new construction here.

**Theorems.**
1. Any such code retaining at least 612 of the 614 words in \(K\) has size at most 646. There are exactly **5,352,528** size-646 codes in that scope, of which **125,568** retain all 614.
2. The union of the five checkpoints together with [Blake's 643-word seed](code643.txt) also has maximum 646. Every optimum in this union avoids the 643-word seed and consists of the common core plus 32 words from the five-checkpoint union. Thus it has exactly the same 125,568 optimum codes as the full-layer problem with the core fixed.

Neither theorem gives a global upper bound or a new size record.

## Whole-layer calculation for the common core

A blocker means a member of \(K\) at distance less than 12 from an incoming word. Two full scans of all \(\binom{32}{15}=565{,}722{,}720\) words agree that the **64** nonmembers of \(K\) with no blocker are precisely the union's 64 words outside \(K\). The second scan also counts **43** nonmembers with exactly one blocker and **386** with exactly two; no other words can enter after at most two core deletions.

If precisely \(r\) core words are omitted, enumerate their set \(S\). The eligible incoming words are exactly the 64 no-blocker words plus any whose blocker sets lie in \(S\). The 64 no-blocker words have independence number 32 (also certified by an exact matching in their bipartite conflict graph). Hence a deletion set \(S\) that unlocks fewer than \(r\) additional candidates cannot reach size 646. Once those cases are discarded, exact independent-set size-and-count recursion on the eligible words gives:

| Core omissions | Deletion sets surviving the candidate-count test | Deletion sets that attain 646 | Number of size-646 codes |
|---:|---:|---:|---:|
| 0 | 1 | 1 | 125,568 |
| 1 | 40 | 20 | 1,054,176 |
| 2 | 2,545 | 169 | 4,172,784 |

None of the searched cases reaches 647. The eligible graphs are counted by including or excluding a fixed vertex, removing its neighbors on inclusion, and summing counts on equal optima; disjoint components add their sizes and multiply their counts. Each listed code has a unique actual set \(S\) of absent core words, so there is no double counting between rows or deletion sets.

## Exact union calculation with the 643-word seed

The seed is disjoint from the five-checkpoint union. Let \(R\) be the choice of residual words from the 64-word set outside \(K\), so \(|R|\le32\). Let \(C_R\) be the Blake words compatible with every element of \(R\). The conflict graph between \(C_R\) and \(K\) is bipartite. A matching saturating \(C_R\) with all left vertices reachable from unmatched right vertices by the standard alternating orientation certifies strict Hall expansion: every nonempty \(X\subseteq C_R\) satisfies \(|N(X)|>|X|\). Indeed, a tight set and its matched neighborhood cannot be entered by an alternating path from any unmatched right vertex. Thus any independent set using at least one Blake word has at most 613 words in \(C_R\cup K\). The certificate is inherited when restricting the left shore further.

For \(R=\varnothing\) the optimum is 643. Singletons give at most 632 after including \(R\). There are 1,956 compatible two-element residual sets; 1,856 give strict certificates immediately. For the 100 exceptions, the optimum with both residual words included is at most 621. If \(|R|\ge3\), either \(R\) contains a certified pair or its pairs are all among the 100 exceptions. In the latter case \(R\) contains a triangle of the exception-pair graph. All 210 such triangles give strict certificates on \(C_R\) for those triples. Thus an optimum of size 646 in the enlarged union cannot use a Blake word, and the 64-word residual count gives exactly 125,568 optima.

## Standalone replay

1. Fetch the five named checkpoint files `k2_seed1_646.hex` through `k2_seed5_646.hex` from the linked commit. Run the [six-pool checker](verify-code643-six-pool-800.cjs) with `code643.txt` and those five paths in that order. It pins the Git blob hashes, verifies the code distances, and reconstructs the 614-word core. Set `EMIT_CORE=core.hex` to save it. [Recorded output](code643-six-pool-800.out).
2. Compile the two C++20 scanners with optimization. The [increasing-tuple scan](verify-core-extension-800.cpp) enumerates the 64 no-blocker words. The [banked next-mask scan](verify-core-two-trades-scan-800.cpp) writes each nonmember with at most two blockers and its list of zero-based blocker indices. It tests Hamming distances by XOR rather than intersections. Run both with the reconstructed `core.hex`; capture the second scanner's standard output as `candidates.txt`. The sorted tail of the first scanner's output agrees exactly with the sorted one-field lines of `candidates.txt`. [Both scan summaries](core-scans-800.out).
3. Run the [exact core trades checker](verify-core-two-trades-800.cjs) with `core.hex candidates.txt`. It pins the candidate file, verifies the reported blocker lists directly, and checks every deletion set capable of reaching 646. [Recorded output](core-two-trades-800.out).
