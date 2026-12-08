# A371823 at row 30, without finding the maximizing word

**Finite theorem.** Start from the [pinned exact row-29 winner](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Golden-permutation-patterns/row-29.md).
Every maximum-total-pattern candidate at the next greedy step has
all $\binom{30}{2}=435$ distinct linear two-deletion patterns.
Thus $T(30,28)=435$ for the literal [A371822](https://oeis.org/A371822)
rule from that pinned parent, regardless of tie-breaking **at row 30**.
This verifies one more case of [A371823](https://oeis.org/A371823)
and its [Left to Solve formulation](https://lefttosolve.com/p/oeis-a371823).
The exact winning word and maximizer score, the circular breadth of
all maximizing circles, and the all-size conjecture are not proved here.

## Finite comparison

There are 870 distinct linear candidates: take each of the 29 parent
rotations, then insert 30 in any of 30 slots. Removing 30 identifies the
rotation uniquely and the position of 30 identifies the slot.
Exactly 172 candidates fail the two-deletion property. The checker
computes their indices by ordinary Manhattan breadth $<4$, then
independently enumerates all 435 deletions at **each of the 870**
candidates and confirms the classification literally. The general
connection to breadth is due to
[Bevan, Homberger and Tenner](https://arxiv.org/abs/1608.06931).

Starting at the documented parent orientation (cut 0) and placing
30 first (slot 0) gives a candidate of breadth six and exact score
**762,762,753**. This is an exact score of one challenger, **not** a
claim about the optimal score. An independent C++ scorer records
the entire pattern profile by inserting the rightmost selected
position into a shorter pattern and exact-ranking its unsigned
integer keys. The 29 parent-rotation scores are the exact scores
from the pinned row-29 [all-cuts check on edge 11](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Golden-permutation-patterns/verify_row29_collision_scores.js).
The replay inherits those scores and the exact row-29 parent from
the pinned work; it does not recompute the row-29 maximum.

All 172 failing candidates have strict upper bounds below the
challenger. The largest upper bound is **762,757,381**
(parent cut 22, slot 0): a strict margin of **5,372**. The static
shadow bound retires 84 candidates. For the other 88, it suffices to
count just the initial new-pattern layers through at most **10**
selected older letters. No probabilistic estimate enters the comparison.

## Reusable lemma: one-swap shadows for the tail

Let $q$ be an arbitrary permutation created by inserting a new maximum
$n$ into a parent $p$. A *new* pattern means one represented in
$q$ and not represented in $p$. For two values $a<b$, let
$B_{ab}$ consist of all values whose positions in $q$ lie strictly
between the positions of $a,b$, or whose numeric values lie strictly
between $a,b$.

If an embedding selects $b$, omits $a$, and selects no element
of $B_{ab}$, replacing $b$ by $a$ preserves its pattern.
Indeed the replaced entry has the same position **among the selected
entries** and the same rank **among the selected values**; every other
entry's relative order and rank are unchanged. The new subset has a
strictly smaller numeric bitmask, where the bit weight increases with
the value. This is also valid when $b=n$; then the replacement
demonstrates outright that the pattern occurs in the parent.

Every new pattern has a minimum-bitmask embedding in the child, and
that embedding includes $n$ because the parent does not contain the
pattern. The minimum embedding cannot admit any of the above moves.
Thus, for any chosen collection of pairs $a<b$, if $U_j(q)$
counts the $j$-subsets of older entries which, with $n$ fixed
as selected, trigger **none** of those swap conditions, then the number
$\nu_j(q)$ of new patterns of length $j+1$ satisfies
$$
 \nu_j(q)\le U_j(q),\qquad
 S(q)\le S(p)+\sum_{j=0}^{k}\nu_j(q)+\sum_{j=k+1}^{n-1}U_j(q).
$$
Here $S$ is the number of distinct nonempty patterns and $k=-1$
means that no exact new-pattern layers have been counted. This is
an admissible upper bound even when some equal embeddings are not
connected by any sequence of one-swap moves. It is not asserted to
be an equality or a rule predicting the maximizing gap.

For the certificate use pairs with $|\{a\}\cup B_{ab}|\le5$.
Under the fixed condition that $n$ is selected, each swap condition
is a partial assignment to old-value bits (possibly impossible).
A reduced ordered binary decision diagram represents the union of
these assignments exactly. The generating polynomial of the union
is computed by summing the low and high branches, giving the high
branch a factor of $x$. Each skipped variable gives a factor of
$1+x$. Subtracting the coefficient of $x^j$ from
$\binom{n-1}{j}$ gives $U_j(q)$. Each of the 172 bounded candidates has only two or three distinct
assignments, so the finite replay additionally computes the coefficients
by plain inclusion–exclusion and checks equality with the diagram.
An intersection requiring $u$ selected old values and $v$ excluded
old values contributes $\binom{n-1-u-v}{j-u}$ at cardinality $j$,
or zero when it has conflicting requirements. Both methods count the
union once, not the sum of overlapping shadows. Neither an arbitrary variable order
nor all-large-$n$ polynomial runtime is assumed for this diagram.

For the closest exclusion (cut 22, slot 0), the three swaps are
$17\to14$, $19\to16$, and $30\to28$. Their individual shadow
sizes are $2^{23},2^{23},2^{27}$. The first two shadows conflict
on selection of 17; the third intersects each of the first two
in $2^{21}$ subsets. Hence the union excludes exactly
$2^{27}+2\cdot2^{23}-2\cdot2^{21}=146{,}800{,}640$
of the $2^{29}$ old subsets. Adding the pinned parent score
372,687,109 to the other 390,070,272 gives the reported upper bound
762,757,381 without any exact low layers.

The exact low layers use the pinned cardinality-layer idea with a
different implementation. A parent pattern of size $j+1$ is
identified by the pattern obtained by removing its greatest value
and the old position of that value (0 through $j$). The score
increment counts distinct such pairs realized using the inserted
maximum and not already marked in the parent. For each parent cut,
gap flags let all still-active candidates share the same pattern
IDs. The cumulative exact sum and remaining shadow tail produce the
strict certified bound at the first successful stopping layer.

## Replay

Run from this folder:

    python3 -B replay.py

The only dependencies are Python 3 and a C++20 compiler. The replay
compiles two small executables in a temporary directory and checks:

- 870 literal two-deletion classifications and candidate uniqueness.
- A literal small-permutation audit of the shadow diagrams, the full
  rightmost-position profiler, and the simultaneous extension scorer.
- The full exact 30-layer profile of the challenger (the large step).
- Coverage of all and only the 172 failures and byte-for-byte
  regeneration of [exclusions.txt](exclusions.txt).

Certificate columns are zero-based cut, zero-based slot, last counted
older cardinality (or -1), upper bound, partial exact increment,
remaining shadow-tail bound, and a strict-exclusion flag. The small
audits do not stand in for the large computations.
