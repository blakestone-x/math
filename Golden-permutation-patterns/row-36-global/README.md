# The unique greedy permutation at row 36

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

**Theorem (computer-assisted).** In [A371822](https://oeis.org/A371822) the unique greedy continuation of [row 35](../row-35-global/README.md) inserts 36 in the gap from 2 to 15 without changing the first letter. The result is

    16 3 29 8 21 35 13 26 5 18 31 10 23 2 36 15 28 7
    20 33 12 25 4 17 30 9 22 34 14 1 27 6 19 32 11 24

This word contains **54,452,365,147 distinct nonempty patterns**, ahead of the second score by **27,308,677**. Its 630 pairs of deletions give 630 different patterns. Hence $T(36,34)=630$ in [A371823](https://oeis.org/A371823). Counting the empty pattern as in [the doubling question](https://lefttosolve.com/p/oeis-a371823.R2.H2), we obtain

$$
54{,}452{,}365{,}148-2\cdot26{,}966{,}286{,}344=519{,}792{,}460.
$$

This proves the case $m=35$ of that question. Both the doubling assertion for all $m\ge32$ and the [original assertion for all rows](https://lefttosolve.com/p/oeis-a371823) remain open.

## Exhausting the candidate set

For a permutation $w$ let $C(w)$ count its distinct nonempty standardized subsequences and let $U(w)=C(w)-C(w\setminus\{\max w\})$. Rotate the parent left by $c$ positions and insert 36 after $g$ letters. Removing 36 recovers the rotation and its old position recovers $g$. The comparison therefore contains $35\cdot36=1,260$ candidates, exactly the set obtained by inserting first and then rotating. The [table verifier](../row-35-global/verify.py) checks both descriptions explicitly.

The [630 level entries](levels.tsv) suffice to compute $C$ for all parent rotations by telescoping $U(w_{\le j})$. Here $w_{\le j}$ retains just labels at most $j$. Every such restriction is a rotation of the corresponding restriction of the uncut word and is determined by its first label.

| Cut $c$ | Slot $g$ | Parent $C$ | Added $U$ | Child $C$ |
|---:|---:|---:|---:|---:|
| 0 | 14 | 26,966,286,343 | 27,486,078,804 | 54,452,365,147 |
| 0 | 13 | 26,966,286,343 | 27,458,770,127 | 54,425,056,470 |

The [full table](children.tsv) contains nine exact contributions and 1,251 rigorous upper bounds. The upper bounds use widths 20, 25, 28, 29 and 30 on 1,231, 15, 3, 1 and 1 words respectively. The largest of these totals, **54,424,617,453** at $(32,16)$, lies only 439,017 below the second score. An upper bound in the table gives no exact ranking among the remaining words.

The [row 34 proof](../row-34-global/README.md) supplies the two counting algorithms. Each distinct pattern has a least mask of selected labels. A mask contributes to $U$ precisely when it is least in its class and contains the largest letter. A partial matching of two occurrences preserving both orders, with the highest changed label decreasing, rules out every mask extending the donors by fixed entries outside the forbidden intervals. The recursive matching starting at that highest label witnesses every nonminimal mask. Limiting the interval width can only omit witnesses, giving an upper bound.

The [primary counter](../row-34-global/score.cpp) visits 5,153,399,186 maps in computing the winner's added contribution. The [other counter](../row-34-global/audit.cpp) works with position masks and separately enumerates matching lists of positions with no fixed pairs. It visits **18,109,669,246** maps, recovering the full score directly and giving the [profile at every length](profile.tsv). The word, parent, scores and checks are in [result.json](result.json).

## First collisions and future insertions

The counts near the right edge are as follows. They were also checked by directly deleting labels and standardizing the words.

| Letters deleted | Choices | Different patterns |
|---:|---:|---:|
| 1 | 36 | 36 |
| 2 | 630 | 630 |
| 3 | 7,140 | 7,140 |
| 4 | 58,905 | 58,905 |
| 5 | 376,992 | 376,992 |
| 6 | 1,947,792 | 1,947,789 |

All three collisions at six deletions survive from row 35. Delete the five labels in the first column, then either one of the labels in the second. The latter become consecutive both in position and in rank. The three resulting patterns are distinct, so these pairs account for the entire shortfall.

| Common deletions | Last choices |
|---|---|
| 4, 5, 6, 7, 29 | 3 or 8 |
| 9, 22, 31, 32, 33 | 30 or 34 |
| 2, 3, 4, 5, 27 | 1 or 6 |

The circular breadth of a permutation is the minimum of the circular distance between two positions plus the absolute difference of their labels. It is 7 here. The [prolific permutation criterion of Bevan, Homberger and Tenner](https://arxiv.org/abs/1608.06931) applied after any rotation implies injectivity through five deletions. To understand future insertions, the following elementary observation is useful.

**Extension bound.** If a circular word of length $m$ with labels $1,\ldots,m$ has circular breadth at least $d\ge2$, at least $m-(d-1)(d-2)$ of its gaps preserve that bound on inserting $m+1$.

Indeed distances between old letters cannot decrease. The label $m+1-j$ can only cause a violation when $1\le j\le d-2$, and only at a gap placing the new letter within $d-j-1$ positions of it. There are at most $2(d-j-1)$ such gaps. Sum over $j$ and take a union bound. For $d=7$ this excludes at most 30 gaps. Thus one can extend this row indefinitely with at least five-deletion injectivity by choosing gaps appropriately.

For 37 the exact list of allowable gaps, before any rotation and indexed by the number of letters to their left modulo 36, is $0,1,22,23,24,31,32,35$. The [direct check](geometry.py) verifies this list, the analogous list for 36, the three collisions and the right edge of the profile. Breadth alone does not distinguish the top two scorers, since both preserve 7. What remains is to control the **greedy** choice. The next doubling threshold is 108,904,730,296 including the empty pattern.

## Reproduction

Keep the two preceding sibling directories alongside this one. From this directory with Python 3.10 or later and assertions enabled, set `CXX` to a C++20 compiler if `c++` is unavailable.

    python -B geometry.py
    python -B ../row-35-global/verify.py tables --folder .
    python -B ../row-35-global/verify.py deletions --folder .
    python -B ../row-35-global/verify.py test --folder .
    python -B ../row-35-global/verify.py winner --folder .
    python -B ../row-35-global/verify.py all --folder . --jobs 1

Tables mode checks the candidate arithmetic and direct deletions through three. Deletions mode checks through six. Test mode compares both programs with small direct counts. Winner mode replays the independent position audit. All mode also replays the 1,890 primary entries. The computation is external to Lean. The position audit uses an 8 GiB bitmap and an exact final contribution uses a 4 GiB bitmap. Allow extra memory for other data and the system. A full replay is CPU-intensive.
