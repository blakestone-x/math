# Proof batch 168: unique exact greedy row 32

The [full bounded certificate](../Golden-permutation-patterns/row-32-global/README.md) verifies all **992** literal candidates obtained by inserting 32 into the certified row-31 parent. The unique winner inserts 32 between 19 and 11 at cut 0, slot 12. Its exact standardized-subsequence score is **3,253,746,652**. Every other candidate is bounded below that score by at least **107,449**, not an exact runner-up gap.

The corrected full bounded replay reproduced all static, depth-12, and deeper comparisons; the disk-streamed exact winner profile separately reproduced byte-for-byte. All zero-through-five deletion counts attain their binomial maximum; six deletions give 906,181 distinct patterns, 11 below the maximum. Only this literal greedy extension is claimed, not a maximum over all permutations or another row.
