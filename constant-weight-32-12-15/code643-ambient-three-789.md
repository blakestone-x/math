# Three-deletion local optimality in the entire constant-weight layer

Let \(C\) be the 643-word constant-weight code in [the pinned seed](code643.txt). Any length-32, weight-15 code of minimum Hamming distance 12 retaining at least 640 words of \(C\) has at most 643 words. **The additions may come from anywhere**, not just the original affine hull \(H\).

All \(\binom{32}{15}=565{,}722{,}720\) weight-15 words were directly scanned. Keeping only non-incumbent words with at most three blockers gives the following pools. A blocker is an incumbent at distance less than 12.

| Candidate location | 0 blockers | 1 blocker | 2 blockers | 3 blockers |
|---|---:|---:|---:|---:|
| Inside \(H\) | 0 | 6 | 171 | 978 |
| Outside \(H\) | 0 | 1 | 29 | 140 |

For the combined pool, count internally compatible subsets whose exact blocker union has size at most three. Test strict gain at every size. Four additions would already give gain, so there is no need to enumerate bigger sets.

| Addition set | 1 addition | 2 additions | 3 additions | 4 additions |
|---|---:|---:|---:|---:|
| Entirely inside \(H\) | 1,155 | 1,142 | 23 | 0 |
| At least one addition outside \(H\) | 170 | 397 | 35 | 0 |

No subset gives a strict gain. There are **35 distinct neutral three-for-three moves with at least one incoming word outside the original hull**, which creates starting points not covered by fixed-hull exhaustion. This does not assert that such a starting point has an improving continuation, or that all codes requiring four or more deletions are bounded.

A particularly simple route out of the fixed hull is the unique outside word with one blocker: replace seed word `91f6d109` by `93f65109`. The 642 retained words still span dimension 20, and the replacement brings the code to affine dimension 21, at size 643 and minimum distance 12. The [independent witness checker](verify-code643-rank21-witness-789.cjs) verifies the ranks and every pairwise distance. [Replay](code643-rank21-witness-789.out).

## Two exact exhaustions

The [Node checker](verify-code643-ambient-three-789.cjs), with [recorded output](code643-ambient-three-789.out), partitions on the upper eight bits and generates the requisite lower-bit combinations by Gosper's next-mask rule. It rejects a prospective addition as soon as four distinct incumbents block it. Once the survivors are found it performs one mixed search, recording whether at least one addition lies outside \(H\).

The [C++ checker](verify-code643-ambient-three-independent-789.cpp) uses increasing coordinate tuples over the full 32 coordinates, without partitioning on upper bits. It checks \(|x\cap y|\ge10\), equivalent to distance below 12 for two weight-15 words; reconstructs \(H\) with least-significant-bit pivots and a different anchor; and maintains literal blocker reference counts during a separately implemented mixed compatible-set search. [Recorded independent output](code643-ambient-three-independent-789.out). Run both with the unchanged seed. The C++ checker uses C++20; the seed's SHA-256 is 2965e01080a94d7f5cb8ff6e8409d2397231bc6e6e2a034eb0ba020bb4239522.
