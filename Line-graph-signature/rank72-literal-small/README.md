# Rank-72 toolkit: the smaller literal rounding factors

For a nonempty connected simple triangle-free quotient of maximum degree four with a simple subcubic literal expansion of girth at least seven, obtained by contracting a perfect matching, the following factors a=4n−m−1 guarantee the listed acyclic matching sizes in the expansion:
```
factor             36 47 51 62 69 73 80 84 91
acyclic pairs      11 14 15 18 20 21 23 24 26
```
No strict score at factor 25 is asserted. Use the [rank-72 singleton-cross and score-aware cap](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses), with earlier justified scores only. The resulting literal witnesses may rematch their endpoints.

The bridge/cut/peel convention is the [older toolbox](../rank70-literal-122-125/README.md#split-and-omission-conventions): side factors sum to a at a bridge, and to a−1 at a degree-four cut vertex x of a bridgeless graph. Each side meets x twice, so including x on either increases its factor by two. All easy bridge/cut rows use earlier scores or actual Shi–Xu forest gluing. A noncut degree-four peel preserves the factor. The proper-side spare incidence excludes the 4-regular a15/a19 upper-size exceptions.

## Exact exceptional splits

The remaining cut rows are below, with the smaller side omitting an x-neighbor and the larger side including x. A square gives three pairs, and factor 14 gives four by the preceding small-shore rule. The other omission guarantees use the finite exact ledgers: after dropping an x-neighbor of degree d, the k components have summed factor A−3+d−k, with k=1 for d≤2 and k≤2 for d=3.

| Factor | Exceptional cut and repair |
|---:|---|
| 36 | (11,24): square 3 plus a26→8. |
| 47 | (11,35): square 3 plus a37→11; (14,32): 4 plus a34→10. |
| 51 | (11,39): square 3 plus a41→12. |
| 62 | (11,50): square 3 plus a52→15. |
| 69 | (11,57): square 3 plus a59→17; (14,54): 4 plus a56→16; (25,43): 7 after omitting one neighbor, plus a45→13. |
| 73 | (11,61): square 3 plus a63→18; (14,58): 4 plus a60→17. |
| 80 | (11,68): square 3 plus a70→20; (14,65): 4 plus a67→19; (21,58): 6 after omission, plus a60→17; (25,54): 7 after omission, plus a56→16. |
| 84 | (11,72): square 3 plus a74→21; (25,58): 7 after omission, plus a60→17. |
| 91 | (11,79): square 3 plus a81→23; (14,76): 4 plus a78→22; (25,65): 7 after omission, plus a67→19; (32,58): 9 after omission, plus a60→17. |

The two bridge deficits are factor 36 at (11,25), and factor 69 at (11,58). In each reserve the literal bridge endpoint b, omitting its original square pair and keeping the other three square pairs. On the larger side omit its bridge-mouth pair containing c. The remaining components' factors sum to A−3+d−k for internal degree d and 1≤k≤d≤3. Restore only b and c as one cross match: each has at most one attachment after its old mate is omitted.

At factor 69, the exact A58 reserve ledger gives sixteen before the cross, for 3+16+1=20. At factor 36, the A25 reserve ledger gives seven before the cross except when d=k=2 and both residual factors are 11. Then the larger side has two squares, each with its single link to the deleted pair c,w. Because c has the original bridge and old match, it can own at most one of those two links; w owns at least one. Reserve its endpoint in the corresponding square exactly as above. Keep three pairs in each square, including the initial outer square, and use both restored links as matching edges: b−c and the link from w to its designated square endpoint. Each square attaches at most once and the central c−w edge just joins two of these branches. Thus all 11 pairs are acyclic. This is an exact two-square exception, not an assumption of strict factor 25.

## Final subcubic stage

The score-aware positive-deficit cap settles all orders except the five endpoints printed below. These use the previously proved cubic/one-low/two-low singleton cross. After deleting two adjacent high pairs the order falls by two and the rank by three; the cap on the residual is followed by restoring a single literal cross.

| Factor | Old order, rank | Degree-two vertices | Residual order, rank | Omission cap | Matching size |
|---:|---:|---:|---:|---:|---:|
| 47 | 19,10 | 1 | 17,7 | 4 | 14 |
| 62 | 25,13 | 1 | 23,10 | 6 | 18 |
| 69 | 28,15 | 0 | 26,12 | 7 | 20 |
| 80 | 32,16 | 2 | 30,13 | 8 | 23 |
| 84 | 34,18 | 0 | 32,15 | 9 | 24 |

Run `node verify.js | diff -u replay.txt -`. It checks factor splits, reserve/omit arithmetic, and subcubic order/rank states, not ambient graphs or markings.
