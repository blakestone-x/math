# Greedy row 33: perfect two- and three-deletion counts, and a precise preserving edge

**Finite theorem from the [independently certified unique row-32 parent](../row-32-global/README.md).**
At the next [A371822](https://oeis.org/A371822) greedy step, every circle
whose linear representatives include a score maximizer has circular
Manhattan breadth at least five. All rotations of any such circle
therefore have **528** distinct length-31 patterns and **5,456**
distinct length-30 patterns. In the [A371823](https://oeis.org/A371823)
triangle, this gives $T(33,31)=528$ and $T(33,30)=5{,}456$ independently
of the greedy tie convention.

Exactly edge 0 (inserting 33 between 20 and 12) preserves both tracked
circular three-deletion equalities. No other edge preserves either.
Both equalities are possible, but this certificate does not show
whether a maximizer uses this edge. It does not identify the
row-33 score winner or make an all-size claim.

The pinned row-32 parent is

    12 25 4 17 30 9 22 14 1 27 6 19 32 11 24 16 3 29 8 21 13 26 5 18 31 10 23 2 15 28 7 20

Its independently certified exact score is 3,253,746,652. Its full
32-length profile is the previous theorem input; the replay embeds
and checks it rather than taking any scores of the other rotations
as exact.

## Bounded comparison

| Excluded scope | Words | Certified maximum upper bound |
|:--|--:|--:|
| Linear breadth below four | 190 | 6,273,222,620 |
| Additional circular breadth below four | 8 | 6,544,200,435 |
| Circular breadth exactly four | 198 | 6,555,685,052 |

A single competing word between 21 and 13 at cut 0 / slot 20 gives
a strictly larger score. Its exact novelty prefix through old-core
cardinality 22, plus the full old score, is 6,530,930,229. A
proved lower bound of 28,013,479 on its unvisited novelty tail
gives a **total lower bound of 6,558,943,708**. This beats the
largest upper bound above by **3,258,656**. The shorter old-core
prefix through 19 suffices for the linear breadth-four conclusion:
6,115,679,824 plus 222,177,948 gives 6,337,857,772.

For the 198 words of circular breadth exactly four, the expanded
shadow calculation uses up to all exclusion sizes, with an explicit
2,200,000 visit cap for each attempted union. If the cap is hit,
a strictly shorter list of exclusion conditions is counted again
from scratch; the interrupted count is discarded. Omission of
conditions can only enlarge the score upper bound. Signed sums
are taken modulo $2^{64}$; the nonnegative exact union size is
at most $2^{32}$ and is recovered as its unique residue.

The static replay independently checks all 528 two-deletion
patterns per word for all 1,056 candidates. A separate literal
enumerator checks all 5,456 three-deletion masks in every one of
the 660 remaining circumference-breadth-at-least-five words.
Both enumerators standardize directly rather than relying on an
unproven implication about Manhattan breadth.

## Replay

Run without Python optimization. Requires Python 3 and a C++20
compiler. From this directory:

    python3 -B replay.py geometry
    python3 -B replay.py static
    (ulimit -v 1500000; python3 -B replay.py prefix --scratch /path/to/disk)

The default static mode reproduces both geometry checks, all
printed upper bounds and the arithmetic from the archived score
prefix. Prefix mode additionally regenerates the exact profile
through old cardinality 22 and compares it byte for byte. There
is no full row-33 score sweep, and the scorer refuses to go
beyond cardinality 22. The tested prefix run took 7m49.6s under
a 1,500,000 KiB virtual-memory cap. Allow at least 5 GiB of
free space in the scratch filesystem on disk; avoid memory-backed
/tmp for the streamed subset-ID layers. The default scoring
timeout is 540 seconds and can be raised on slower hosts.

## Geometry and the two tracked circular equalities

Use zero-based old cuts and insertion slots. For each cut $c$ of the
32-letter parent, insert 33 at a slot $g$ between 0 and 32. Removing
33 from the child recovers this unique address, so there are
$32\cdot33=1{,}056$ candidates. They are also the 33 linear seams of
each of 32 child circles. The circular edge is $(c+g)\bmod32$.

In a candidate circle $q$, fix $b=3$ or $b=16$. To compare deletions
$\{1,2,b+2\}$ and $\{b,32,33\}$, translate the retained labels of the
first by $-2$. Both orders are then on $[1,31]\setminus\{b\}$, and their
circular standardizations agree exactly when those label orders
agree. Write their two windows as $T=(q|_{[3,33]})-2$ and
$S=q|_{[1,31]}$, and drop $b$ in each. Before inserting the translated
label 31 (which comes from 33 in $T$), the windows agree: this is
exactly the corresponding equality for the certified row-32 parent,
or it can be checked directly on the pinned word.

The distinguished 31 lies between 18 and 10 in $S$ for both values
of $b$. As 18 and 10 are not $b$, the needed insertion in the original
labels of $T$ lies between 20 and 12. These two labels are already
adjacent around the parent circle, so exactly **edge 0**, between 20
and 12, permits either equality. It permits both. This is a
classification of the feasible preserving edge, not a statement
that a row-33 maximizer uses it.

## Exact failure count for two-deletion breadth

The parent has circular Manhattan breadth seven. Insertion cannot
shorten either circular arc joining two old labels. The only possible
violations of circular breadth four thus involve 33 and either 32 at
cyclic distance one or two, or 31 at cyclic distance one. On edges
11, 12, 13, 14, 24 and 25 these occur at distances
2, 1, 1, 2, 1 and 1, respectively, and each of the six circles has just
one offending pair. These six circles account for $6\cdot33=198$
linear seams in circular-bad circles. An offending pair at cyclic
distance $d$ ceases to be offending linearly exactly when the
seam cuts its short arc, in $d$ places. This gives $198-8=190$
linearly bad addresses and eight additional circularly bad addresses.
The replay verifies the classification by independently forming
every pair of deletions in every linear word and counting its
standardization keys as well as checking its breadth.

## Score inequalities

Every old cut is a rotation of the certified row-32 winner.
It was eligible at that previous step, so each old score is at most
$3{,}253{,}746{,}652$. For a child word every new pattern has an
embedding containing 33. Use bits for its selected old labels.
A pair of values $a<b$ provides a discard condition if $b$ is
selected, $a$ is absent, and none of the intervening values or
positions is selected. Then replacing $b$ by $a$ leaves the
standardized pattern unchanged while lowering the mask. The condition
is impossible if the permanently selected 33 would need to be
absent. Every new pattern therefore has a least embedding among the
masks that escape all counted discard conditions. Compatible
conditions with $u+v$ distinct required or excluded labels leave
$2^{32-u-v}$ masks. The union is counted exactly by inclusion–exclusion
with a fixed explicit recursion limit; no truncated answer is used.

For the challenger, an exact key is the old core pattern's ID and
the number of selected old positions before 33. This key determines
the entire new standardized pattern. Count old keys by their own
largest selected label; likewise count keys with 33 inserted.
Their set difference is the exact novelty increment $\nu_j$ for
old-core cardinality $j$. The increase in total score through
cardinality $d$ is $\sum_{j=0}^d\nu_j$. The exact old ID tables
are stored by mask order on disk. To reconstruct the next row, the
cores available at each successive possible largest label are
precisely a prefix of the previous table, and dense IDs come from
rank in the old-key bitmap. The pinned old profile is checked
through all visited lengths.

An independent lower bound applies to each unvisited layer:
choose one embedding for every distinct old length-$j$ core.
Appending 33 at its prescribed position yields $P_j$ distinct keys,
because taking out their largest letter recovers their distinct
cores. At most $P_{j+1}$ of them are present in the old word.
Consequently $\nu_j\ge\max(0,P_j-P_{j+1})$, with $P_{33}=0$.
Adding this tail to the exact prefix gives a rigorous lower bound
on the total challenger score, without scoring all the layers.
