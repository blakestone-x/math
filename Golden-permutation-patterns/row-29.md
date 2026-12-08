# Exact greedy row 29 by admissible score bounds

All **812** candidates for the step from [row 28](row-28.md) have been compared exactly against one challenger. The unique row-29 winner has **382,856,256** distinct nonempty linear patterns. It comes from parent cut 0, insertion slot 11, between old values **3 and 8**; this is circular edge 11 in the documented parent orientation.

~~~text
9 22 14 1 27 6 19 11 24 16 3 29 8 21 13 26 5 18 10 23 2 15 28 7 20 12 25 4 17
1 2 6 24 120 720 5040 40243 338596 2260494 9238585 23558107 42258252 58446700 65699902 61763062 49315258 33711986 19788796 9964432 4284383 1559979 474973 118754 23751 3654 406 29 1
~~~

The full winning profile was obtained by both the [all-cuts cyclic scorer](verify_row29_collision_scores.js) and the dense fixed-cut scorer. Linear and circular breadth are both six. The linear one-, two-, three-, and four-deletion layers are complete; the linear five-deletion layer falls one short, with 118,754 distinct patterns versus 118,755. This verifies the finite row-29 case of [A371823](https://lefttosolve.com/p/oeis-a371823), not an all-size statement.

## Exact comparison without computing every losing score

The two [exceptional circular edges](row-29-circles.md), 0 and 11, account for 58 candidates. Their scores are all exact and tabulated in the [two-edge comparison](row-29-collision-scores.md). Edge 11's best score occurs at one cut only; the second score on that edge is 382,327,803. Edge 0's best is 380,196,992.

For every other edge we used a rigorous upper bound. Fix a parent cut \(p\), a slot \(g\), and let \(\nu_j\) count the genuinely new length-\((j+1)\) patterns from inserting the maximum and selecting exactly \(j\) older letters. These sets sort the new patterns by their length, so the child has score \(S(p)+\sum_{j=0}^{28}\nu_j\). The old score \(S(p)\) is already exact for each parent rotation from the row-28 winner's circle. Each chosen \(j\)-subset of old letters supplies at most one pattern containing the maximum, so \(\nu_j\le\binom{28}{j}\). Consequently, after counting the first layers exactly,
\[
 S(q_g)\le S(p)+\sum_{j=0}^{k}\nu_j+\sum_{j=k+1}^{28}\binom{28}{j}.
\]
This uses no assumptions about the remaining layer frequencies. The [fixed-cut extension algorithm](row-28.md) computes the new-pattern counts, omitting a candidate only when its bound is strictly below the score to beat.

The certificate covers 28 distinct parent cuts and all **754** ordered cut/slot pairs on the other 26 edges. Every such candidate retired strictly below 382,856,256. The largest upper bound in the certificate is **382,852,631** (cut 27, slot 10, edge 9); no candidate needed layers beyond old subset size 16. This upper bound is not itself a runner-up score. Together with the exact scores for the two exceptional edges it proves uniqueness among all 812 candidates.

## Reproduction

The [recorded certificate](row29-bounds.jsonl) records every excluded candidate. The [bound checker](verify_row29_bounds.js) includes the exact source-parent rotation scores and independently checks its bound bookkeeping against literal scoring on 29,550 small cases. Run the full bound certificate as follows:

~~~sh
node verify_row29_bounds.js audit
node --expose-gc verify_row29_bounds.js full > row29-bounds.jsonl
node verify_row29_bounds.js summarize row29-bounds.jsonl
~~~

The 28 cuts can be distributed among `shard INDEX COUNT` runs; the summary mode accepts several JSONL files. Expected summary: 28 cuts, 754 candidates, maximum upper bound 382,852,631, deepest old subset size 16 and no surviving candidate at or above the target. For the other two edges, use the commands in [the two-edge note](row-29-collision-scores.md).

## The winning circle preserves both collisions

The winning circle has exactly the two circular three-deletion collisions \(\{1,2,5\}\leftrightarrow\{3,28,29\}\) and \(\{1,2,18\}\leftrightarrow\{16,28,29\}\). It is not merely one of a tie of possible edges; every collision-free candidate scores strictly less. The [adjacent-swap pattern](shift-defect.md) is therefore present in every verified greedy circle from 18 through 29. Neither the finite maximum nor the existence of a separate [infinite collision-preserving continuation](shift-family.md) proves that greedy choices will preserve it forever.
