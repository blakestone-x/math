# Four-deletion local optimality in the full constant-weight layer

The [pinned original 643-word code](code643.txt) has length 32, weight 15 and minimum Hamming distance 12. Any length-32, weight-15 code of minimum distance 12 that retains at least 639 words of this original code has size at most 643. **The incoming words can come from anywhere in the weight-15 layer**, not just the original affine hull \(H\).

This strengthens [batch 789](code643-ambient-three-789.md) from three to four deletions. It is a local result and does not give an upper bound on the size of arbitrary codes, or test all moves with five or more deletions.

## Full-layer census

Both exact implementations scan all \(\binom{32}{15}=565{,}722{,}720\) words. A blocker is an original word at distance less than 12 from a proposed addition. The candidate counts excluding the incumbent words are:

| Candidate location | 0 blockers | 1 blocker | 2 blockers | 3 blockers | 4 blockers |
|---|---:|---:|---:|---:|---:|
| Inside \(H\) | 0 | 6 | 171 | 978 | 4,065 |
| Outside \(H\) | 0 | 1 | 29 | 140 | 615 |

Combine both pools in the same search. An internally compatible set of additions can be made by deleting the union of its blockers. If that union has size at most four, a strict gain must already appear in some set of size at most five: any larger set has a five-element subset still within budget and offering a gain. The exact compatible counts are:

| Location of additions | Size 1 | Size 2 | Size 3 | Size 4 | Size 5 |
|---|---:|---:|---:|---:|---:|
| All inside \(H\) | 5,220 | 22,714 | 3,327 | 31 | 0 |
| At least one outside \(H\) | 785 | 7,909 | 2,642 | 65 | 0 |

Every set counted has blocker union of size at most four and was tested for strictly positive gain. Thus the 96 size-four sets give neutral four-for-four moves, including 65 that leave the original hull. The two kinds of additions are allowed to mix, so a set crossing the hull boundary was not tested only in isolation.

## Exact replays

The [Node checker](verify-code643-ambient-four-794.cjs) splits on the eight high bits and uses the next-mask rule on the remaining 24 bits; it independently reconstructs affine membership and maintains literal blocker sets in its mixed search. The [independent C++20 checker](verify-code643-ambient-four-independent-794.cpp) generates increasing 15-coordinate tuples directly in 32 coordinates, tests intersection size at least ten (equivalent to distance strictly below 12), uses a different affine anchor and the opposite pivot convention, and tracks the cumulative blocker union with reference counts. [Node replay](code643-ambient-four-794.out) and [C++ replay](code643-ambient-four-independent-794.out). Both use the pinned seed, SHA-256 2965e01080a94d7f5cb8ff6e8409d2397231bc6e6e2a034eb0ba020bb4239522.
