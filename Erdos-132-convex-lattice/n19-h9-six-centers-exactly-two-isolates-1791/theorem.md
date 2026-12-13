# Six centers on the strict nonagon require exactly two isolates

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
let the centers be the hull vertices having a contact at the
second-largest length with a nonvertex. If there are six centers,
the diameter graph induced on them cannot consist of the three
edges 02,03,15 (Type II), using cyclic numbering 0 through 5.

**Corollary.** The induced graph must have exactly two isolates.
Indeed [1720](../n19-h9-six-centers-one-or-two-isolates-1720/theorem.md)
leaves three one-isolate types and six two-isolate types. The
other two one-isolate types were excluded by
[1735](../n19-h9-five-center-path-and-isolate-excluded-1735/theorem.md)
and [1790](../n19-h9-six-centers-type-i-excluded-1790/theorem.md).
Thus up to rotation and reflection the remaining necessary
edge lists are
```
 02 13       02 14       03 14
 01 02 15    02 03 13    02 03 25.
```
None is asserted realizable. This is not a closure of six centers.

## The β witness

Use the normalization and reductions of 1790: diameter one,
second length d>5/6, p=1−d², exactly seven hull pairs at d
called marks, and seven low lengths below d followed by d
with consecutive ratios at most two. The Type II ledger has
42 remaining selections. The checker repeats the 1790 tests,
including the high-neighbor and α tests **before** choosing
a β witness. It still ignores possible extra occupation of
original slot 2.

Relabel the six centers **B,A,E,F,Q,T** clockwise. For the
rest of this proof Q is the isolated center; A is not the
isolated center. There are distinct hull noncenters P,X
giving this data in each remaining selection:
```
 clockwise word                  BXPAEFQT
 diameters                       BE BF PQ FX AT
 marks                           EX QX
                                 PF if marked=1; PT if marked=0
                                 two members of {BA,QA,ET}
 occupied by nonvertices         FQ QT
                                 one of AE or TB
```
All unlisted pairs in the word are low. The third occupation
is used only in the census. The script tries the diameter
partners P of Q and other hull noncenters X with XF=1,
XE=XQ=d in index order and verifies the displayed data at
the first such choice. For each of the three center mark
choices and each of the two third occupations there are
four selections with marked=0 and three with marked=1.
Thus 24+18=42 selections are covered.

Let H,Z be the actual nonvertices on the FQ,QT junctions.
As in 1790, these are distinct, low to each other, and low
to all listed hull sites except their own supports.

## Coordinates

Use the two-sided chart of 1790 through the construction
of P. Its hypotheses are the same in this subword:
crucially P is now a hull noncenter, but the chart needs
only its position in the hull order and the stated pair
lengths. We use no junction supported by P.

For clarity take X=(0,0), F=(1,0), R a positive quarter-turn,
c(t)=√(1−t²/4), and use
```
 u=EF, y=p/u, b=FQ, z=p/b, h=(u+y)/2, k=(b+z)/2,
 L₁=√(1−h²),  L₂=√(1−k²),
 D=(h,−L₁), G=(k,L₂), E=F−uD, Q=F−bG,
 B=D y/2+R(D)(−p/2−y²/4)/(L₁+c(u)),
 H=G z/2−R(G)( p/2−z²/4)/(L₂+√(d²−b²/4)).
```
If PF=d take P=zG, and otherwise use the clockwise turn
from QX to QP with unit-circle chord t:
```
 P=Q(d−1+t²/2)/d+R(Q)t c(t)/d,   XP²=(1−d)²+dt².
```
In particular P lies above XF.

At least one of QA,BA is marked. Try both modes:
```
 mode     M    N     sign
  2       Q    P      −
  3       B    E      +
```
We have MN=1, MA=d, AT=1. Take r,s the unit-circle
chords of the turns from MN to MA and from AM to AT,
respectively. In mode 2 both turns are clockwise by the
triples QPA and AQT; in mode 3 both are counterclockwise
by the triples BEA and ABT. Thus with the common sign,
```
 A=M+d[(N−M)(1−r²/2) ± R(N−M)r c(r)],
 T=A+ [(M−A)(1−s²/2) ± R(M−A)s c(s)]/d,
 AN²=(1−d)²+dr²,     TM²=(1−d)²+ds².
```
Here A lies above XF. The chords t,r,s whenever used
are below one since XP,AN,TM are low. Finally the actual
right-hand junction on QT is
```
 Z=(Q+T)/2−R(T−Q)√(d²−f²/4)/f,   f=QT.
```

## Exact replay

Use the same seven-rank test as 1790. Include the required
lows among X,F,E,Q,B,H and then after adding P, A, T, Z in
turn. There are three optional comparisons: the A distance to
the other of B,Q besides M, and the distances TP,TE. For each,
reject if definitely above d, and include as low only when
definitely below d. Reject if the first and TE are both
definitely low, since one must be marked. For marked=0 also
reject if TP is definitely low. In particular no entry at
the second length is charged as low. The low list includes
H to every listed site but F,Q and Z to every other site
but Q,T, using ZH once.

For squared lows clip outward to [d²/16384,d²] also using
the weaker floor 1/65536. Start with the smallest upper
endpoint as an upper bound for rank one. Six times take
the minimum of four times the previous bound, the upper
endpoint of d² and the upper endpoints of all intervals
starting above the previous bound. Each such interval
requires a later rank. Reject if a clip is empty, a lower
endpoint is not reached or four times the last bound does
not reach the lower end of d².

Use closed intervals in units of 2^(−34), widened products,
outward positive reciprocals and integer-corrected square
roots. The downward-rounded cap p≤.31 has slack by d>5/6.
In Z use f≥d/128>1/256 and clamp components of the unit
perpendicular to [−1,1]. As in 1790 bisect u,b in [1/256,1]
and y in [0,2] together through depth 18. At primary depth
i≥3 bisect t if needed, then r and then s, each from [0,1]
through depth i+1. All child intervals include the midpoint.
Only a surviving extension permits further primary splitting.

With Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
(python3 -B masks.py && ./ranks) | diff -u replay.txt -
```
Both sweeps close with 453,665 primary leaves in total
and none open. This excludes the remaining Type II selections.
