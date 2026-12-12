# A right-angle obstruction for six distinct gaps in Erdős–Pach #132

Retain the diameter-forest and connected seven-edge support assumptions of
[batches 727](Fathom-proof-batch-2026-12-09-727utc.md) and
[731](Fathom-proof-batch-2026-12-09-731utc.md). The six positive
angular gaps are \(g_1,\ldots,g_6\), their sum is \(T\), and the
two-side word has no run of three.

**Theorem.** No connected seven-edge support with six distinct gap
sizes can have \(T\le\pi/2\). More generally, rank all distinct
gaps from zero. For each side \(S\), put
\[
 M_S=\#\{\text{moves on }S\}+
     \max\{\text{rank of a gap on }S\}.
\]
Then a support is impossible if either \(M_S\ge8\), or if
\(M_L=M_R=7\), as long as \(T\le\pi/2\).
The same conclusions hold in the additional range
\[
 \pi/2<T\le 2T_*,\qquad T-(g_1+g_6)/2\le\pi/2,
 \qquad T_*=\frac{\pi}{2}-2\arcsin(1/(2\sqrt2)).
\]
Here \(2T_*\) is about \(97.18^\circ\); the endpoint-gap condition
is required above a right angle.

## Bank saturation

As in batch 724, the bank \(S\) yields a chain of \(M_S\) lengths:
take every singleton rank at most that of its largest move, and
extend that move within the bank one move at a time up to the full
bank chord. Every extension is strict. The angular directions of
the displacement vectors lie in an interval of width
\(T-(g_1+g_6)/2\), so their mutual dot products are nonnegative,
and adding a nonzero vector increases the squared norm.
The chain lengths are all nonunit; a same-bank chord of unit
diameter would be an additional diameter edge closing a cycle in
the forest. The singleton lengths on either bank in this chain
are all nonunit by the same argument. Since the unit already
uses one of at most eight distances, \(M_S\ge8\) is impossible.

Now suppose both sides have \(M_S=7\). Each chain exhausts the
seven nonunit lengths, and its last chord is the largest of
them. Orient the two complete-bank increments consistently as
\(A,B\); their lengths are equal and \(A+B=e^{iT}-1\) after
rotation. Measured parallel to the sum, their projections are
both \(\sin(T/2)\). Measured perpendicular to it, the magnitude
of either projection is at most \(1-\cos(T/2)\): integrate
\(\sin(\theta-T/2)\), up to sign, over its set of move intervals
in \([0,T]\). The bound is the integral of the positive half,
or the absolute integral of the negative half. Equality would
force precisely one of those two halves as the bank's move set,
so the word would consist of two runs. That is impossible for
six moves with run length at most two. Consequently the largest
nonunit distance is strictly less than
\[
 \sqrt{\sin^2(T/2)+(1-\cos(T/2))^2}=2\sin(T/4).
\]

## A short switch provides a new length

There are two vertex-disjoint adjacent switches in any allowed
word. Otherwise the switch edges in the path on six positions
would all meet one vertex. At most one switch permits at most
four moves; two adjacent switches give a word \(L^u R L^v\)
or its reversal in sides, permitting at most five moves.
The two disjoint switches have total gap sum at most \(T\);
at least one uses angles \(x,y\) with \(x+y\le T/2\).
That switched chord is strictly less than the unit diameter,
by the positive dot product for its two increments. Its exact
square is \(1-8\sin(x/2)\sin(y/2)\cos((x+y)/2)\).
At fixed sum this is minimized at \(x=y\), hence its length
is at least \(2\cos(T/4)-1\). When \(T\le2T_*\) the latter is
at least \(2\sin(T/4)\), contradicting bank saturation.

For six distinct ranks, if rank five belongs to a bank with
at least three moves, that bank already has \(M_S\ge8\). Otherwise
the banks have sizes two and four. Rank four must also belong
to the smaller bank, or the larger bank has \(M_S\ge8\).
In the remaining case the maxima are ranks five and three,
giving \(M_L=M_R=7\). This proves the complete six-rank exclusion
in the stated scope; the other gap patterns and the full problem
remain open in general.

## Exact word-and-rank census

The companion script checks every allowed word and every ordered
surjective rank assignment, with no assumptions on angular ratios.
Among five-rank rows it excludes 15,552 by the one-bank test and
3,024 more by equal-bank saturation, leaving 28,224 to other
methods. Among six-rank rows it excludes all 18,720: 18,144 by
the first test and 576 by the second. Lower rank counts are
included as checks, not closures.

[Checker](../verify/erdos132-bank-saturation-734.js) · [Exact replay](../verify/erdos132-bank-saturation-734.replay.txt)
