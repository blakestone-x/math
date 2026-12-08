# Row 31: 465 two-deletions and the unique defect-preserving insertion edge

**Finite theorem from the pinned unique row-30 winner.** Every
maximum-total-pattern candidate at the next literal A371822 greedy
step has all $\binom{31}{2}=465$ distinct linear two-deletion patterns.
Thus $T(31,29)=465$, regardless of tie-breaking at row 31.
In fact every maximizing *circle* has circular Manhattan breadth
at least four, so **each of its rotations** is linearly 2-prolific.
This does not determine the row-31 winner or solve the all-size
[A371823 conjecture](https://oeis.org/A371823).

The [exact pinned row-30 parent](../row-30-global/README.md) is

    12 25 4 17 30 9 22 14 1 27 6 19 11 24 16 3 29 8 21 13 26 5 18 10 23 2 15 28 7 20

and the exact row-30 global score is **781,538,861**. This is also a
valid **upper bound on the score of every rotation** of that parent:
each such rotation was among the eligible row-30 candidates.

## Which insertion edge preserves the two circular equalities?

Write $n=31$ and define the source and target windows of the new
circle $q$ by
$S=q|_{[1,29]}$ and $T=(q|_{[3,31]})-2$, preserving the circular order.
For $b=3,16$, the circular standardized patterns obtained by deleting
$\{1,2,b+2\}$ and $\{b,30,31\}$ agree exactly when
$S\setminus\{b\}$ and $T\setminus\{b\}$ agree as circular orders.
The first set of deletions retains the labels $[3,31]\setminus\{b+2\}$,
which are translated by two; the second retains the already
matching label set $[1,29]\setminus\{b\}$. Comparing on the same
label set removes the need to standardize within the two windows.

For either $b$, the already-known part of both windows agrees:
after omitting the still-to-be-inserted translated label 29, they
have the same circular order on $[1,28]\setminus\{b\}$. The position
of 29 in the fixed source window therefore determines the unique
gap in the compressed target window. All ordinary insertion edges
mapping into that gap are now known:

| Equality parameter | Gap for 29 in the translated window | Corresponding old-value gap in the compressed circle | Allowed insertion edges |
|---:|---|---|---|
| $b=3$ | $16\mid8$ | $18\mid10$ | 23 |
| $b=16$ | $3\mid8$ | $5\mid10$ | 22, 23 |

For $b=16$ the old 18 is removed in the compression, between 5 and
10, accounting for the two original edges; for $b=3$ the displayed
old values 18 and 10 are already adjacent. Thus **edge 23**, between
old 18 and 10, is the only edge preserving both equalities. Edge 22
between 5 and 18 preserves exactly the $b=16$ equality. All other
edges preserve neither. The verifier also checks the conclusion by
literal deletion and cyclic standardization at every edge. This
classification does not say the greedy maximizer uses edge 23.

## Static score bounds for all two-deletion failures

The 30 old parent rotations and 31 slots give **930 distinct
permitted candidates**. A candidate determines its parent rotation
and slot uniquely by deleting 31. Equivalently there are 30 child
circles and 31 distinct seams of each. The replay independently
builds both collections of words and verifies equality of the
two 930-element sets, including the edge address $(c+g)\bmod30$
for an old cut $c$ and slot $g$.

There are exactly 178 candidates of ordinary Manhattan breadth
below four; here they are exactly the two-deletion failures, as
checked directly by enumerating all 465 deletion pairs of **each**
of the 930 candidates. Thus the comparison does not need to rely
on the abstract breadth characterization for its finite conclusion.

Fix any candidate $q$. For old or new values $a<b$, define
$B_{ab}$ to be the values strictly between them in position or
numeric value. If an embedding selects $b$, does not select $a$,
and selects no value from $B_{ab}$, exchanging $b$ for $a$ preserves
the relative positions and the value ranks: it has the same
standardized pattern. This strictly decreases the embedding's
numeric value-bitmask. If the original pattern is genuinely new
(not represented in the old word), the numerically least
value-bitmask among its representations includes 31, and cannot
trigger any such downward exchange.

Fix 31 as selected. Each recognized exchange is a Boolean
partial assignment: require $b$ to be selected (unless $b=31$),
and require the values in $\{a\}\cup B_{ab}$ to be omitted.
Assignments conflicting with the fixed selection of 31 are
ignored, and we retain only assignments with at most six omissions.
If the union contains $D$ old subsets, the number of new patterns
is at most $2^{30}-D$. The code evaluates this union by exact
inclusion–exclusion: a consistent intersection fixes $u$ included
and $v$ omitted old values, so has size $2^{30-u-v}$. An inconsistent
intersection contributes zero. The cap of six affects the strength
of the upper bound, not its validity.

For every failure this proves a total-score bound
$781{,}538{,}861+2^{30}-D$. The largest [recorded bound](linear-static.txt)
is **1,482,680,309** at old cut 0, slot 6, where the union rejects
372,600,376 old subsets. No exact low-layer scoring of any of
these 178 failures is needed.

## The eight further circular-breadth exclusions

There are 186 candidates of circular breadth below four:
the 178 ordinary-breadth failures and **eight additional seams**
whose ordinary breadth is at least four. These eight are found
by direct geometry when generating the ledger; the code separately
checks that each passes the literal two-deletion test at its own seam.

For these eight only, admit swap conditions with at most **eight**
omissions; all other parts of the upper bound are unchanged.
The largest [additional upper bound](circular-extra-static.txt)
is **1,583,270,197**, at cut 5, slot 1.
Although some intersections contain dozens of assignment conditions,
the code prunes conflicting branches. It accumulates the
inclusion–exclusion terms modulo $2^{64}$ using standard unsigned
arithmetic. The true union count is nonnegative and at most $2^{30}$,
hence its residue uniquely recovers the integer. The exact process
gives the same numbers as an independent wide-integer check.

## The edge-23 challenger

In the pinned parent orientation (cut 0), insert 31 at slot 23
between 18 and 10. Here the exact old score is known, not just
bounded. For old cardinality $j$, encode a child pattern containing
31 by the standardized old core pattern and the position of the
new maximum within it. Removing the maximum recovers both
components, so the encoding is collision-free. Mark the
same keys already occupied by patterns of the old word and count
the distinct remaining keys. The C++ scorer assigns old pattern
IDs by extending by the greatest old value; all its regenerated old
layers agree with the exact pinned profile.

The exact new-pattern increments through $j=18$ give a certified
lower bound **1,488,159,906**, since uncounted increments are
nonnegative. This already exceeds the upper bound for **every**
two-deletion failure by at least **5,479,597**. The complete
[independent challenger fixture](challenger-0-23.txt) gives the
exact score **1,594,754,276**, but full scoring is unnecessary
for the linear theorem. The prefix ending at $j=21$ gives
**1,586,103,883**, enough also for the circular theorem with a
strict margin of **2,833,686** over its largest additional upper
bound. Neither this score nor the unique
defect-preserving edge implies that this challenger wins globally.

## Replay

The package requires Python 3 and a C++20 compiler (no third-party
packages). All needed row-31 inputs are embedded in the files;
the mathematical input about the row-30 score and its
winner is the separately certified pinned result.

    python3 -B replay.py static
    python3 -B replay.py linear-prefix
    python3 -B replay.py prefix
    python3 -B replay.py exact

Static mode rechecks the 930-candidate ledger, all literal
two-deletion classifications, the edge classification, the
inclusion–exclusion bounds, and the stored exact profile arithmetic.
It does not recompute the profile. Linear-prefix mode independently
counts new patterns through old cardinality 18 and suffices for
the linear theorem. Prefix mode goes through old cardinality 21
and suffices for both the linear and circular theorems. Exact mode
recomputes all 31 layers of the challenger and is optional. The full original challenger run took about 1m47
under a 2.6 GB virtual-memory cap; runtime varies with the machine.

For a lower-process-memory replay of both theorems:

    (ulimit -v 700000; python3 -B replay.py prefix --stream)

The optional scorer streams each old subset's exact pattern ID
to a temporary file instead of keeping the old and new ID arrays
in memory simultaneously. It uses the same mathematical recurrence
and checks the same prefix counts, not an approximation.
The prefix computation matched the stored layers under that
700,000-KB virtual-memory limit in about 61 seconds.
It needs approximately 1.3 GB of available temporary storage;
a system using a RAM-backed temporary filesystem will account for
that storage separately from the process memory limit.
