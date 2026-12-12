# Row 34: low-deletion circular census and two strict linear exclusions

Start with the independently certified unique greedy row-33 word

    13 26 5 18 31 10 23 2 15 28 7 20 33 12 25 4 17 30 9 22 14 1 27 6 19 32 11 24 16 3 29 8 21

There are **1,122 distinct linear candidates** at the next
[A371822](https://oeis.org/A371822) step, not just 33. They arise
from 33 old linear cuts, with 34 slots in each. Removing 34
recovers both choices. Alternatively there are **33 distinct
circular buckets**, each with 34 linear seams. The circle index
of zero-based old cut $c$ and slot $g$ is $(c+g)\bmod33$.
The replayer constructs the two enumerations independently
and checks exact equality and the address mapping.

## Exact circular census, deleting $k=2,3,4$

A circular pattern here is standardized and then rotated so
its smallest retained label comes first. Count distinct *circular*
patterns produced by deleting $k$ labeled entries. The complete
33-row table in circular-deletions.tsv lists edge, the two old
labels delimiting its gap, circular Manhattan breadth, then
the three exact counts and the two equality indicators.

| $k$ | Deletion masks per circle | Distribution of distinct circular counts across the 33 edges |
|---:|---:|:--|
| 2 | 561 | 529 on 2; 560 on 4; 561 on 27 |
| 3 | 5,984 | 5,488 on 2; 5,953 on 4; 5,982 on 2; 5,983 on 6; 5,984 on 19 |
| 4 | 46,376 | 41,414 on 2; 45,909 on 4; 46,307 on 1; 46,315 on 1; 46,344 on 6; 46,372 on 5; 46,373 on 8; 46,374 on 6 |

In particular every row-34 child circle has at least two
four-deletion collisions, and the edge-0 counts are
**561, 5,982, 46,307**. These statements are about circular
patterns, not the linear greedy score or a conjectured linear
triangle entry of [A371823](https://oeis.org/A371823).
Even the circular counts shared by all seams of a circle do not
imply that those seams have equal linear scores.

The C++ enumerator explicitly visits each $k$-deletion mask,
subtracts the number of deleted smaller labels to get every
retained rank, rotates at the lowest retained label, and
sorts fully injective packed rank tuples. For $k\ge2$ there
are at most 32 retained labels, so five bits per zero-based
rank suffice. There is no counting approximation or hashing.
An independent Python tuple implementation checks every
two-deletion count, both equality flags for all edges, and both
three- and four-deletion counts at edge 0.

## Preserving edge exactly characterized, not determined greedy

Exactly edge 0, the gap **21 | 13**, preserves either of the
two translated equalities, and it preserves both:
\[
  \operatorname{cstd}(q\setminus\{1,2,5\})
  =\operatorname{cstd}(q\setminus\{3,33,34\}), \qquad
  \operatorname{cstd}(q\setminus\{1,2,18\})
  =\operatorname{cstd}(q\setminus\{16,33,34\}).
\]
For $b=3,16$, translate the retained labels of the first
deletion by $-2$. Compare the circular restrictions
$(q|_{[3,34]})-2$ and $q|_{[1,32]}$, dropping $b$ in both.
Before the newly translated 32 is inserted, these label orders
agree by the preceding row-33 circular equalities; the replay
also checks that equality directly. In the second restriction
the real label 32 is between 19 and 11 for both values of $b$.
The source gap in original labels for the translated copy of
34 must therefore be between 21 and 13. They are already
adjacent in the old circle. This proves uniqueness of the
preserving edge. In the census its three-deletion deficit is
exactly two, and the two equalities above give two distinct
doubleton collision classes, the only such classes at edge 0.

## Two strict linear endpoint eliminations

For a linearly ordered old permutation $P$ with greatest label
$m$, let $Q$ be obtained by removing $m$. Write $C$ for the
number of distinct nonempty linear standardized patterns. If
an old pattern is realized in $P$, then removing its largest
selected value produces a pattern of $Q$: if its embedding
contains $m$, that is the removed entry, and otherwise the
embedding already avoids $m$. Consequently each old pattern
of $P$ not in $Q$ yields a distinct *novel* pattern on
inserting $m+1$ at any prescribed slot. Use one old
embedding per old pattern and select the inserted maximum;
deleting it recovers the old pattern, which gives injectivity.
This proves a lower bound of $C(P)-C(Q)$ on novelty.

If the old maximum $m$ is first, prepending $m+1$ gives
exactly that amount of novelty. Every pattern realized with
the prepended entry is its largest entry followed by a
pattern $H$ of $P$. If $H$ occurs in $Q$, the whole pattern
already occurs by using the old $m$ at the first position
and that occurrence of $H$. If $H$ is not in $Q$, the
injection argument proves novelty. The empty continuation
gives the old one-letter pattern. Similarly, when $m$ is
last, appending $m+1$ gains exactly $C(P)-C(Q)$.

At old cut 12, old 33 is first. Slot 0 starts with $34,33$,
so has exact score $2C(P)-C(Q)$. Slot 33 at the same cut
strictly beats it: besides the guaranteed injections above,
it extends a longest increasing pattern of $P$ to a longer
one. That old increasing pattern lies in $Q$, since the
maximum first entry cannot belong to an increasing pattern
of length at least two. It yields a novel pattern outside
the guaranteed injections. A longest witness in this case
is $(4,9,14,19,24,29,31)$. Dually, at cut 13 the old 33
is last, and the appended slot 33 strictly loses to slot 0
by a longest decreasing witness $(25,17,14,11,8,5,2)$.
The two witnesses and their maximal lengths are checked by a
quadratic subsequence calculation, not a profile score.

These two losing words can also be bounded absolutely. In
both old rotations $Q$ is the exact row-32 winning word,
whose score is 3,253,746,652. The prior row-33 score
certificate bounds $C(P)$ at 6,570,335,175 and
6,569,926,188, respectively. Inserting anywhere into the
verified row-33 *winning orientation* instead gives at
least
$2(6{,}617{,}973{,}188)-3{,}244{,}018{,}303
=9{,}991{,}928{,}073$,
using its independently exact old-minus-33 auxiliary
score. Therefore:

| Discarded (cut, slot) | Circle edge | Strict numerical upper bound used | Certified feasible lower bound |
|:--|--:|--:|--:|
| (12, 0) | 12 | 9,886,923,698 | 9,991,928,073 |
| (13, 33) | 13 | 9,886,105,724 | 9,991,928,073 |

Only these two **linear seams** are excluded here, not either
whole circle. This leaves 1,120 linear candidates not excluded
by this particular certificate. No maximizing edge, full
row-34 score, or all-size claim is made.

## Replay

Python 3 without optimization and a C++20 compiler suffice.
From this directory:

    python3 -B replay.py ledger
    (ulimit -v 180000; python3 -B replay.py counts)

The second command regenerates all 99 exact circular counts
and the literal flags, with a 20-second cap for the enumerator.
The score bounds use earlier verified row-33 scoring and
winner directories and the exact row-32 certificate;
their paths are configurable via --scored, --winner
and --row32. No dense profile or large scratch disk is used.
