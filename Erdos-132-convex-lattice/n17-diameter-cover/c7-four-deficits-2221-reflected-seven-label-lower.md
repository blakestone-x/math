# A seven-label lower bound for reflected four-deficit C7 extensions

**Proposition.** If a planar set with at most eight distances contains an exactly-four-deficit seven-cycle diameter trunk and at least one further point, then its seven trunk vertices already determine at least seven distances. This excludes the reflected four-deficit case from the at-most-six-label endpoint lane; it is not a full exclusion of reflected extensions.

The other exactly-four multiplicity cases and nonpalindromic words are excluded for any extension in the preceding [4,1,1,1](c7-four-deficits-4111.md), [3,2,1,1](c7-four-deficits-3211.md), and [nonpalindromic](c7-four-deficits-2221-nonpalindromic.md) packets. Thus the word here is \(\mathrm{ABCCBAD}\). Use the [reflected rectangle](c7-four-deficits-2221-reflected-rectangle.md), \(r=\cos(a+b+c)\), \(C=\cos c\), \(S=C+r-1/2\), and the labels \(q_x=2-2\cos x\), \(f(x,y)=3-2\cos x-2\cos y+2\cos(x+y)\).

The five old values \(1,q_a,q_b,q_c,q_d\) are distinct because the four deficits are distinct and strictly between \(0\) and \(\pi/3\). The value \(f(c,c)\) is outside this five-value list: it cannot be unit by odd-trunk structure, cannot equal \(q_a\) by the [pure collision cuts](c7-four-deficits-2221-reflected-collision-cuts.md), and cannot equal \(q_b,q_c,q_d\) since their three collision shards [B\!-\!CC](c7-four-deficits-2221-reflected-b-cc.md), [C\!-\!CC](c7-four-deficits-2221-reflected-c-cc.md), and [D\!-\!CC](c7-four-deficits-2221-reflected-d-cc.md) admit no further point. If the trunk has at most six labels, every other skip-three label either lies in the five-value list or equals \(f(c,c)\).

Now \(f(b,c)\ne f(c,c)\), by strict monotonicity in \(b\) with \(c\) fixed. The pure cuts rule out \(f(b,c)=q_a,q_b,q_d\), so necessarily \(q_c=f(b,c)\). Also \(f(a,d)\ne f(c,c)\) by the [closed long-long shard](c7-four-deficits-2221-reflected-rational-pair.md). The pure cuts rule out \(f(a,d)=q_b,q_c\), and the same rational-pair packet rules out \(f(a,d)=q_d\) when a further point exists. Thus necessarily \(q_a=f(a,d)\).

These two equalities are incompatible. As in the [one-parameter models](c7-four-deficits-2221-reflected-five-models.md), they imply the two squared equations
\[
 (1-r^2)(1-S^2)=\left(\tfrac12+r(C-\tfrac12-r)\right)^2,\qquad
 (1-C^2)(1-S^2)=(C+r-CS)^2.
\]
Take the primitive resultant of their left-minus-right polynomials in \(C\), choosing its leading coefficient positive. It has degree eleven in \(r\). Its Bernstein coefficients for the interval \(0\le r\le1/2\) are
\[
 -1,\ -19/11,\ -29/11,\ -604/165,\ -155/33,\ -373/66,\ -2999/462,\
 -2389/330,\ -259/33,\ -442/55,\ -82/11,\ -6.
\]
Every coefficient is strictly negative, so the resultant is never zero on the full physical interval. This contradiction proves the seven-label lower bound.

**Replay.** `python c7-four-deficits-2221-reflected-seven-label-lower.py | diff -u c7-four-deficits-2221-reflected-seven-label-lower-replay.txt -` with Python 3 and SymPy 1.14.
