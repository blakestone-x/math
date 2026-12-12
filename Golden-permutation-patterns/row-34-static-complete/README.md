# Row 34: complete static one-swap coverage

The verified row-34 append candidate (old cut 0 / slot 33) has
score **at least 13,166,277,450**. The previous low-breadth
ledger bounded 204 eligible linear words from six child circles
and strictly excluded 196 at that threshold. The present package
extends the same safe symbolic test to the **918 linear words**
of the other 27 circles. It computes **no full profile, exact
child score, dense subset-ID layer, or disk score tier**.

The merged ledger covers all **1,122 distinct eligible linear
words** of the next [A371822](https://oeis.org/A371822) step.
It strictly excludes **683** of them, of which **487** are
new, leaving **439** not excluded.

Exactly one whole circle is excluded: **edge 17**, inserting
34 between **17 and 30**. The largest verified upper bound
among its 34 seams is **13,152,488,065**, at cut 17 / slot 33,
which is strictly below the known feasible score by
**13,789,385**. Each of the other 32 circles retains at least
one seam. This does not identify the maximizing circle or
linear word, and a surviving bound is not evidence of an
exact score.

Across all candidates the largest safe upper bound in this
ledger is 13,549,058,696. This gives the bracket
\[
13{,}166{,}277{,}450 \le \max C \le 13{,}549{,}058{,}696
\]
for the next greedy score, not the location of that maximum.

## Disjoint bounded scope

An old cut $c$ and insertion slot $g$, both zero-based,
determine a unique eligible word: removing 34 recovers both.
Its circular edge is $(c+g)\bmod33$. The replay independently
compares all 33 old cuts times 34 slots against all 33 child
circles times 34 seams, including the edge address.

| Scope | Circular edges | Linear words | Strictly excluded |
|:--|:--|--:|--:|
| Previous verified ledger | 11, 12, 13, 14, 25, 26 | 204 | 196 |
| New group 0 | 0–8 | 306 | 152 |
| New group 1 | 9, 10, 15–21 | 306 | 196 |
| New group 2 | 22, 23, 24, 27–32 | 306 | 139 |

Scopes are disjoint and exhaustive. The separately proved
endpoint exclusions are already within the 196 verified
predecessor exclusions, so are not counted again.

## Certified symbolic upper bounds

In each child, fix the new largest label 34 as selected. A
replacement event requires a larger label $b$ selected,
a smaller label $a$ absent, and no chosen label strictly
between them in position or value. Swapping $b$ for $a$
preserves the standardized pattern and lowers the binary
label mask. Consequently such a mask cannot be the least
realization of a novel pattern. If the replacement removes
34, the pattern already occurs in the parent. The event
is impossible if its absent set itself contains 34.

Count the union of these one-swap cubes by cardinality.
With $a$ fixed selected and $b$ fixed absent old labels, a
compatible intersection covers $\binom{33-a-b}{j-a}$ old
subsets of size $j$. The code accumulates signed terms
modulo $2^{64}$, which uniquely recovers the completed
nonnegative union counts (at most $2^{33}$). If the
2,200,000-visit budget binds, discard the interrupted count
and recount using a shorter cube list. Because omitting
events can only leave more masks, this remains a safe
upper bound.

For each size $j$, intersect the remaining mask count with the
position/factorial cap
\[
(\min(j,g)-\max(0,j-(33-g))+1)\,j!.
\]
This bounds the number of distinct old-core keys paired with
a feasible position of the new maximum. Sum the minima and
add the verified score upper bound of the actual old
rotation, rather than a worst-case score for all rotations.
The 33 inherited rotation caps are byte-pinned to the
earlier verified ledger, and their old row-33 addresses
are rederived by deleting 33 from each old rotation.

Only upper bounds strictly below the certified feasible
score are used to exclude. Possible ties are retained.

## Reproduction

With Python 3 (without optimization) and a C++20 compiler:

    python3 -B replay.py ledger
    (ulimit -v 256000; python3 -B replay.py bounds)

The first command verifies the threshold, the inherited
204-word ledger and old rotation caps, and the complete
address accounting. The second recompiles and reproduces
all three new groups, using only one symbolic process at
a time, at most 90 seconds per group and a virtual memory
limit of 256,000 KiB (250 MiB). The original symbolic runs
took 9.619s, 9.793s and 11.068s respectively. No large
temporary files are created. The predecessor certificate
directories are configurable with --first, --lower and
--lowk.

The all-1122-uppers.tsv, strict-exclusions.tsv and
remaining.tsv tables give zero-based old cut, slot,
circular edge and safe upper score. The circle-summary.tsv
table gives edge, excluded seams, retained seams, minimum
and maximum upper score. None of these fields is an exact
row-34 score.
