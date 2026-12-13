# Eleven distances: a diameter tree and two single edges

Let $n\ge23$ distinct planar points realize **exactly eleven**
positive distances. Normalize the largest two to $D>1$ and one.
Suppose the diameter graph is one tree with at least two edges,
two disjoint single-edge components, and any number of isolates.
Assume no pair of isolates is at unit distance and that the
minimum distance satisfies
$$
                   m\ge\sqrt{D^2-1/4}-\sqrt3/2.
$$

**Theorem.** Two different distances each occur on at most $n$
pairs.

This is the consecutive pair of single edges at **three**
nontrivial components, not an application of a four-component
theorem. We use the local coordinate and interval methods of
[2391](../eleven-length-weak-no-cut-forests-arbitrary-single-edge-runs-2391/theorem.md)
(main `8fdfa46983bea58546503026f8b27712b4ebd19a`)
with a separate proof of all size and ordering inputs, including
a substitute for its fourth diameter. We do not claim a reduction
for arbitrary numbers of distances or with cuts.

## 1. The original count

Let $t$ denote the graph diameter in edges of the tree and let it
have $t+u$ edges. The star case is already covered by
[2183](../three-diameter-stars-low-deficit-2183/theorem.md).
If $(t,u)=(3,0)$ use
[2180](../three-components-one-hinge-2180/theorem.md); this
invocation does not allow extra leaves on the four-vertex path.
Thus $t\ge3$, $t+u\ge4$.

Under a counterexample all ten nondiameter ranks are rich,
because the diameter is rare. As in 2391 §1,
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md) and
[2199](../only-low-deficit-diameter-forests-2199/theorem.md)
give $p=D^2-1$, $1/512\le m=\lambda_1<\cdots<\lambda_9=d<1$,
$d^2>1-p$, successive ratios through the unit at most two and
$\lambda_2^2\le(2+\sqrt3)m^2$. Lengths below one are low.
To set the scale take two disjoint diameters in the tree and
the two other diameters. As in
[2322 §1](../n19-weak-no-cut-diameter-forests-three-or-more-components-2322/theorem.md)
the four projective direction gaps sum to $\pi$. By exchanging
heads, each is at least $2\arccos((1+1/D)/2)$ (both swapped
pairs cannot be diameters by acyclicity) and at least two are
at least $2\arccos(1/D)$ across components. At $D=1.12$ the
cosine of the sum of the two half-gap bounds is
$(1325-\sqrt{327\cdot159})/1568<.7$, so $D<1.12$, $p<.255$.

Use the original rolling diameter list, not one with the
$u$ extra leaves removed. By the original mark and selection rules
in [2378 §1](../eleven-length-weak-no-cut-forests-separated-single-edges-2378/theorem.md),
obtained there from
[1867](../second-distance-occupancy-defect-1867/theorem.md),
[1964](../diameter-matching-support-budget-1964/theorem.md)
and [2255](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md),
each jump between the three blocks admits two possible crossed
unit marks, and the ordinary sides are low. The blocks meet
pairwise only once. Doubly supported isolates select only ordinary
sides, at most one per side: the shared-mate chords are low
using a diameter of another component and the pivot distance
test is strict even at the stated lower bound on $m$. None
of this requires separated single edges.

For clarity, every strictly intermediate mate in a fan is a leaf,
and suppressing these mates only for description leaves a path
through the nonleaf pivots with two extreme leaves. Its length
$t$ is the original graph diameter: both terminal pivots have
leaf mates and the nonleaf vertices form the path between them.
In the rolling list each such pivot gives one run of advances of
one row. In the **original** tree block there are $t-1$ runs and
at most $t-2$ internal marks, one per switch. With $a=t+u+5$
diameter endpoints, and $j_J$ ordinary selections and $b_J$
missing crossed marks per jump, the active unit count is at most
$6+t-2-\sum b_J$. By no cuts at most $n-a+\sum j_J$ further
unit pairs occur. If $b_*$ is the number of unmarked internal switches, then
$$
                       \sum_J S_J\ge2+u+b_*,\qquad S_J=j_J-b_J.   \tag{1}
$$
As in 2391 let $F_j,A_j,B_j$ be jumps with respectively zero,
one and two missing marks. Only $F_2$ scores two, and $F_1,A_2$
score one.

## 2. Actual site roles and the opposite terminal edge

For either central single edge one adjacent terminal edge is
the other single edge and the other is a tree terminal. The
two terminal edges of the tree use its two extreme leaves and
their different pivots, so are disjoint for $t\ge3$. The four
cross pairs between the two outer edges **facing the central
single edge** are all low. Although their two blocks meet at the
remaining jump, that jump uses the tree's opposite terminal
edge, hence cannot mark its facing edge. This holds also with
extra leaves and on reversing the central orientation.

The following nine diagrams of 2391 §§2–4 therefore have exactly the
stated ranks here whenever invoked:

* In case 0 a full jump selecting both sides ($F_2$) meets
  the tree. The actual inward neighboring edge at its terminal
  pivot, even with inserted leaves, supplies the extra active;
  this active has no mark to the single edge because their only
  jump uses the terminal edge.
* In cases 2,3 a half-marked doubly selected jump ($A_2$)
  meets a single edge with a mark or selection at its other
  jump. Orient toward $PQ$ as in 2391 §3. That other jump
  supplies $Z$ in the form of a new active on a mark, or a
  selected isolate; $Z$ is unit to exactly one of $P,Q$ and
  low to the other five measured sites. This follows by the
  ordinary side rule, the facing-edge observation, and exact
  supports. This includes the reverse test against an $F_2$:
  choose a marked new active rather than either of the two
  selections there. The orientation is identical, since at
  $C=P$ or $Q$ the corresponding ray toward $X$ or $Y$ makes
  the clockwise boundary of the sector cut out by the first
  jump's other active on that side. The new active is strictly
  below one to this latter active, so occurs at a strictly
  positive counterclockwise turn below $\pi$ from the boundary.
* In cases 4–9, for a singly selected full jump ($F_1$) facing
  another full jump, $A_1$ or $B_2$ across the central single
  edge, the terminal active sites and their unlisted cross pairs
  have exactly the same order and low restrictions. In case 9
  both missing active centers are on the facing edge of the
  $B_2$ neighbor. Each is low to the six required anchors and
  is the prescribed unit mate of the seventh.

  The same inputs hold if the full jump also selects $RS$,
  but we designate just $X$ on $WN$. For clarity, its preceding
  neighbor $ZT\to WR$ uses the new terminal actives $Z,T$ in
  case 4 (ignore selections there too); the active on the
  preceding mark and the preceding selection in cases 5,6;
  both new actives and the preceding selection in cases 7,8;
  both preceding selections with $Z,T$ as extra centers in
  case 9. Choosing $WR$ as the central edge may require reversing
  the order and reflecting; choose rows so $X$ is on $WN$.
  All these sites are distinct from the ignored $RS$ selection.
  An ignored selection remains an ordinary auxiliary, allowed
  to have its two actual unit contacts to the actives. It is
  low to each **measured isolate**, and never used as a
  diameter endpoint.

Auxiliaries are chosen outside the measured sites (and outside
the two missing centers in case 9). Every required isolate sees
all these auxiliaries low by its two named supports and no cuts.
Thus $q=16,15,14$ auxiliary lower bounds apply respectively for
cases 0 and 2–6, 7–8 and 9. The central single edge has no further
diameter mates in cases 2–9.

**Opposite-terminal test, only for $t\ge4$.** For the original
anchor sets of cases 2–9 use the tree terminal edge on the side **away from** the central
single edge. Its two endpoints are among the auxiliary sites:
the only tree actives measured or used as extra centers are on
the facing edge, and isolate sites are not active. Both ends
are low to the central single edge because their blocks meet
only at the facing edge. To all other anchors the distances
are at most one, and low to each measured isolate. Indeed:
(i) the other single edge belongs to a different component;
(ii) no diameter joins endpoints of the two terminal edges of
the tree, since the nearest such pair consists of the terminal
pivots at graph distance $t-2\ge2$; (iii) isolate supports
have been accounted for. At $t=4$ the pivots may share a
diameter mate, but are **not** diameter mates of each other.
The two auxiliary ends are distinct and at distance $D$. This
proves the exact filter in 2391 §5 without needing a fourth
component. It works whether the tree is the block carrying
the high-scoring jump or the other neighboring block. This test
is **not** used at $t=3$, where the terminal pivots are adjacent.

**Extra anchor only in case 4, $t\ge4$, $u=0$.** The two
outer edges $ZT,NS$ consist of a single-edge component and the
facing terminal edge of the tree. We test either edge as the
tree terminal and either endpoint as its leaf $A$; let $P$ be its
pivot. There is a further active $Q$ on the next tree edge,
with $PQ=D$ and $AQ=l$ low by the common mate rule. Its path
index from $A$ is two, so $Q$ is neither of the two terminal
leaves nor either terminal pivot, even for $t=4$. Thus its
contacts to all four other single-edge actives are low by the
jump rule. Its contact to the measured isolate $X$ is low as
well. This gives six new low pairs and one diameter. The
complete role table for all thirteen primary boxes (listed by
integer endpoints in the replay with denominator $2^{34}$) is
$$
\begin{array}{cc|c|c|l}
 A&P&D&l&\text{five other low lengths}\\\hline
 Z&T&QT&QZ&QW,QR,QN,QS,QX\\
 T&Z&QZ&QT&QW,QR,QN,QS,QX\\
 N&S&QS&QN&QW,QR,QZ,QT,QX\\
 S&N&QN&QS&QW,QR,QZ,QT,QX
\end{array}
$$
For any of these remaining five sites $B$, the exact square
used is the squared norm of the displayed $Q$ below minus $B$,
i.e. $|Q-B|^2$. No unit distance to an active in another block
is possible: both adjoining jumps of this tree use its actual
terminal edges and $Q$ is on neither.

Only when the original seven-anchor population test retains a
depth-16 primary box does `further4` bisect $1/512\le l\le1$
to depth 18, using both signs in
$$
 Q=A+\frac{l^2}{2D^2}(P-A)\ \pm\
      \frac lD\sqrt{1-\frac{l^2}{4D^2}}\ J(P-A)
$$
where $J$ is a quarter turn. This is the rotation about $P$
through the two possible angles carrying $A$ to $Q$. Require
the six new low slots with the original twelve, then repeat
the population bound on the surviving depth-18 boxes with
$Q$ appended as the eighth anchor and **15** remaining sites
necessary. Only $X$ has the designated low-to-all requirement;
$W,R$ remain the central single edge. The circle count still
uses just the first seven anchors as a relaxation; the spatial
test uses all eight. Crucially the opposite-terminal test is
**disabled on this second call**: $Q$ may be a diameter mate
of the far terminal pivot at $t=4$. The first call remains valid
because $Q$ was then just one of the original sixteen auxiliaries.

## 3. Changed angle bounds and verification

Use the [verifier](verify.cpp) with the formulas and notation
of 2391 §§2–6. Here is the complete scope change to its
geometric pruning; all reference to turns is to the original
rolling list in the projective half-circle. There are three
jumps, each costing at least $2\sqrt p$ after multiplication of
its angle by $D$. There are $t+u-1\ge3$ single advances, each
costing at least $m$. Use $p\le.255$ instead of $.172$ and
$G=(9818/3125)D$. For cases 4–6 only, use the additional hypothesis that
$t\ge4$, $u=0$ and every internal switch is marked (justified
before those cases are applied in §4). On five successive path
vertices $A,B,C,E,F$ in the tree the four edges are
diameters and $AE=BF=1$. The three original one-row advances
have chords $r=AC,s=BE,l=CF$. Expanding the four squared
lengths gives
$$
 -p=AE^2+BC^2-AB^2-CE^2=2(C-A)\cdot(E-B).
$$
The same comparison one edge later yields $2rs,2sl\ge p$.
Thus $r+s+l\ge s+p/s\ge2\sqrt p$. These are three distinct
turns in the original block, not three necessarily different
distance labels. Their total angle times $D$ is at least the
sum of their chords. They do not meet any of the three ordinary
jumps in this angular accounting.

With these hypotheses the following costs must not exceed $G$:
$$
\begin{array}{c|l}
\text{case}&\text{cost}\\\hline
0 & x+y+4\sqrt p+z+2m\\
9 & x+y+4\sqrt p+3m\\
2,3 & \sqrt{x^2+y^2+2p}+4\sqrt p+3m\\
4,5,6 & x+y+z+v+4\sqrt p\\
7,8 & x+y+\sqrt{z^2+v^2+2p}+2\sqrt p+3m\\
9\text{ (each extra center)} & a'+4\sqrt p+3m.
\end{array}
$$
Here $a'$ is the moving chord of the missing center's jump.
Case 0 counts $z$ in place of one single advance; in cases 5,6
the virtual side in $z+v$ is only Ptolemy's lower bound. The
last line charges one ordinary jump by a single side and adds
the two other jumps and three single advances. There is no
other use of the four-component count.

All coordinate ranges, signs, the continuous two-label inequalities
of [2359](../ten-label-double-selection-order-and-shared-palette-2359/gradient.md),
primary and auxiliary low slots, bidirectional squared-rank
bounds, circle tests, independent polar searches, merged spatial
covers and shared-label bins are as justified in 2391. In
particular the square $[-2,2]^2$ still covers the required sites
since $D<1.12$ and the full-jump origin is at most $1/2$ from
a base end (in cases 2,3 it is at a site). The fixed-point
grid has scale $2^{34}$; primary depth caps are 17 in cases
0,7,8 and 16 otherwise. The [replay](replay.txt) uses

```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify > actual.txt && diff -u replay.txt actual.txt
```

or the concatenation in order of cases 0,2,3,4,5,6,7,8,9 passed
as individual arguments. All nine cases have zero open boxes.
The thirteen rows prefixed Q4 are exactly the retained
seven-anchor primary boxes before the second test. Each is
printed just before all eight terminal/sign choices are taken.
A single retained branch of any such test would return an
open box at the depth cap and fail the assertion. The next line
reports case 4 with zero open, so every row was rejected.
Case 1 of 2391 is intentionally **not** used: its stronger
one-contact test has unresolved boxes in this larger range,
including near $p=.236$. No feasibility is implied by an
unresolved box. Likewise case 5 with only $3m$ in place of
the marked-switch contribution has unresolved boxes near
$p=.183$; we assert no exclusion under that weaker input alone.

## 4. The three scores

First use case 0 only. It applies even at $t=3$ since $t+u\ge4$,
so after its single advance at least two more are available.
Write the three positions from the tree around to itself.
Each end has score at most one; the middle at most two.

No two adjacent positions in this linear order can be positive.
Indeed they would center on a single edge. Regard a possible
$F_2$ in this pair as $F_1$ by ignoring one of its selections.
If either jump is $A_2$, the other positive jump supplies a new
active involved both in a mark and in a selection (use the mark
on the selected active in $F_1$ or the selection on the marked
active in $A_2$).
This is exactly case 6 or 7 of [2378 §§2–3](../eleven-length-weak-no-cut-forests-separated-single-edges-2378/theorem.md).
If both are $F_1$, this is case 4 or 5 of that same local
calculation. To check the transfer: its outer active pairs are
low as proved in §2, both selected sites see all $n-8\ge15$
remaining sites low, and its double-full turn bound uses one
further jump and three single advances, supplied here by
$t+u-1\ge3$. The common scale and palette are exactly those of
2378. These particular local tests do not need a second multi-edge
block once these actual inputs have been checked. The ignored
$F_2$ selection is an allowed auxiliary, low to both designated
isolates and with its active unit contacts permitted. This excludes
both alternatives.

Therefore the sum of the scores is at most two: if the middle
is positive both ends are nonpositive, and otherwise the two
end caps suffice. By (1) we need equality, $u=b_*=0$. In
particular $t\ge4$, as the bare hinge was already treated.
This justifies both the opposite-terminal test and the three-chord
bound from two marked switches in cases 4–6.

Finally apply cases 2–9. Across either single edge an $A_2$
forces $B_0$ on its other side (cases 2,3). An $F_1$ or $F_2$
forces a negative score on that side: cases 4–9 rule out
$F_j,A_1,B_2$, and cases 2,3 in reverse rule out $A_2$. This
is not the stronger rule that an $F_2$ forces $B_0$. If the
middle position is positive both ends are negative and the sum
is at most zero. If it is zero neither end is positive. If it
is negative the sum is at most $1-1+1=1$. Each alternative
contradicts (1).
