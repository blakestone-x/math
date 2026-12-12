# Row 32: winner-independent two-deletions and an exact preserving edge

**Finite theorem from the pinned unique row-31 parent.** At the next
literal A371822 greedy step, every maximizing circle has circular
Manhattan breadth at least four, so **every rotation** of every
maximizing circle has all $\binom{32}{2}=496$ distinct linear
two-deletion patterns. Thus $T(32,30)=496$ regardless of the
tie convention at this step. This does not determine the row-32
winner or settle the [A371823 conjecture](https://oeis.org/A371823).

The pinned row-31 parent is

    12 25 4 17 30 9 22 14 1 27 6 19 11 24 16 3 29 8 21 13 26 5 18 31 10 23 2 15 28 7 20

and its score is **1,594,754,276**. That is also a uniform
upper bound on every rotation's score, because every rotation
of the winning circle was one of the eligible linear
candidates of the row-31 step.

## Exact classification of both tracked circular equalities

Let $q$ be a proposed child circle, $S=q|_{[1,30]}$,
and $T=(q|_{[3,32]})-2$. For $b=3,16$, deleting $\{1,2,b+2\}$
and deleting $\{b,31,32\}$ give the same circular standardized
pattern exactly when $S\setminus\{b\}$ equals
$T\setminus\{b\}$ as a circular order on the matching label set
$[1,30]\setminus\{b\}$. Indeed, translating the first retained
label set by two gives the second, which is the
order-preserving bijection used by standardization.

For each $b$, the two windows without the newly translated
label 30 already agree, by direct comparison of the pinned
parent orders on $[1,29]\setminus\{b\}$. The fixed source
window places 30 between 17 and 9 for **both** values of $b$.
The corresponding compressed target gap is therefore between
**19 and 11** in the old labels. Those values are already
adjacent even before compression, so just one full old gap maps
to it: **edge 12**, with edges numbered before the old element
at that zero-based index. Consequently edge 12 alone preserves
either equality, and preserves both. Literal circular
standardization on all 31 edges verifies this independently of
the compressed-window argument. This says nothing about which
edge maximizes the score at row 32.

## Upper bounds: 184 linear failures and eight additional seams

The allowed candidates are the **992** distinct words formed
by choosing one of the 31 old rotations and one of its 32
insertion slots. Deleting 32 from a child recovers its old
rotation and slot. Our replay independently enumerates all 31
child circles and all 32 cuts of each, and checks equality
of the 992-word sets, including $e=(c+g)\bmod31$ for old
cut $c$, insertion slot $g$, and circular edge $e$.

Exactly 184 candidates have ordinary Manhattan breadth below
four, and those are exactly the two-deletion failures by
literal standardization of all 496 deletion pairs of **each**
candidate. There are 192 candidates of circular breadth below
four, consisting of the same 184 and **eight extra seams**.
It suffices to exclude all 192 against one exact or bounded
challenger.

For any candidate, if a subset selects $b$ and omits a
smaller $a$ and every value strictly between them in position or
numeric value, replacing $b$ by $a$ preserves the standardized
pattern. It gives a strictly smaller numeric value-bitmask.
For a genuinely new pattern, every embedding contains 32, and
its minimum-mask embedding has no such downward swap.
With 32 fixed as selected, a swap condition is a cube of old
include/exclude decisions. We count the union of accepted
cubes exactly by inclusion-exclusion, skipping conflicting
intersections. A feasible intersection fixing $u$ included
and $v$ omitted old values has $2^{31-u-v}$ old subsets.
The candidate's score is at most the old rotation upper
bound plus $2^{31}$ minus the size of this union. The code
has an enforced visit limit; it does not accept a partial union
count. Signed arithmetic stays exact: every term is at most
$2^{31}$ and the hard limit of two million terms keeps
intermediate absolute sums below $2^{52}$.

- For the [184 linear failures](linear-static.txt), we use
  swap conditions having at most six required omissions. The
  maximum score upper bound is **3,046,938,228**.
- For the [eight additional short circular seams](circular-extra-static.txt),
  we use up to twelve required omissions. The maximum score
  upper bound is **3,209,392,657**.

These are static bounds; **no exact pattern scorer is used on any of
the 192 rejected candidates**.

## Certified challenger from exact prefix plus a tail lower bound

We use old cut 0 and insert 32 at slot 12, between 19 and 11
(the unique defect-preserving edge). The parent profile and
score are exact at this cut. At old cardinality $j$, a new
pattern containing 32 is represented by the old core pattern
and the insertion position of the new maximum. The
representation is injective, since removing the maximum
recovers both pieces. We count the distinct keys at each
layer that are not already represented in the old word.

There is also a general lower bound for **uncounted** layers.
Write $P_j$ for the old word's exact number of length-$j$
patterns, with $P_0=1$ and $P_{32}=0$. Choosing one embedding
per old pattern and inserting the new maximum gives at least
$P_j$ different extension keys. At most $P_{j+1}$ of those can
already occur in the old word. The number of genuinely new
length-$(j+1)$ patterns is therefore at least
$\max(0,P_j-P_{j+1})$. On the decreasing part of the pinned
profile these bounds telescope.

| Scope | Last exact old size | Old score + counted novelty | Certified uncounted novelty | Total lower bound |
|---|---:|---:|---:|---:|
| Linear | 18 | 2,955,482,761 | $P_{19}=137,638,893$ | **3,093,121,654** |
| Circular | 20 | 3,177,972,782 | $P_{21}=44,099,073$ | **3,222,071,855** |

The lower bounds are strictly above the respective failure caps,
by **46,183,426** and **12,679,198**. Thus every maximizing
candidate has circular breadth at least four. Every cut of
such a circle has ordinary breadth at least four, since the
ordinary position distance is at least the circular position
distance; the literal checks above establish the 496
two-deletion count for all such cuts in this finite universe.

For completeness, the challenger was also scored through all 32
layers, giving **3,253,746,652** distinct nonempty patterns.
The [exact fixture](challenger-0-12.txt) records that profile.
Neither this score nor the unique preserving edge settles which
edge or seam wins globally.

## Bounded replay

Requires Python 3, a C++20 compiler, and no third-party packages.
The only mathematical inherited input is the [pinned exact row-31
parent and profile](../row-31-global/README.md). The challenger replayer streams 32-bit parent
pattern IDs through two temporary files on a disk-backed filesystem.
Extension keys are 64-bit, since the central key universe can
exceed $2^{32}$. Rather than allocating two central key bitsets,
the scorer snapshots the old occupied bitset to disk, adds new keys
in place, and restores the old snapshot for rank computation.
A rank checkpoint every four words further reduces process memory.

From this directory run:

    python3 -B replay.py static
    (ulimit -v 760000; python3 -B replay.py prefix)

Static mode verifies both independent coverage enumerations,
all literal two-deletion results, the structural and literal
preserving-edge checks, and both static cap tables. It checks
the archived profile arithmetic without re-scoring it.
Prefix mode independently recomputes through old size 20 and
is sufficient for **both** finite theorems. The still smaller
linear-prefix mode goes through old size 18 and proves only the
linear conclusion. Exact mode reproduces the optional full
challenger score. None scores any other candidate exactly.

The original full challenger completed in about 3m28s under
the 760,000-KB virtual-memory cap. Use --scratch to specify an
existing disk-backed directory with at least about 2.6 GB free;
by default a fresh subdirectory is made beside this package.
The verifier cleans up its own temporary folder and uses a
420-second scorer timeout unless overridden with --timeout.
