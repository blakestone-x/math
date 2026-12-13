# Three diameters and six endpoints force four internal marks

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices, suppose the diameter graph consists of
three disjoint edges and no other edges. Then exactly
four pairs among the six endpoints realize the second
length. These are the four directed step-two pairs other
than an opposite pair of starts in their cyclic order.

This is a necessary condition, not a claim of realizability.
In particular the proof does **not** assume that a diameter
endpoint has a contact with a nonvertex.

## Six actual arcs, not six prescribed spokes

Normalize the second length to one. Write D for diameter,
p=D²−1 and m for minimum. A mark is a unit pair on the
strict hull; a spoke is a unit pair touching a nonvertex.
The seven low lengths below one are at least 1/128, with
successive ratios through one at most two by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
By [1690](../n19-six-diameter-endpoints-two-inactive-pairs-1690/theorem.md)
the three inactive hull vertices X,E,F have just XE=XF=1
between them.

Let K be the intersection of the unit disks of **all six**
diameter endpoints, including those with no spokes.
All thirteen inactive sites are in K. The ten nonvertices
are noncollinear since they have only low mutual distances.
Hence K has interior. For each disk its center's unique
diameter partner belongs to every other disk and is
strictly outside this one. The segment from an interior
point of K to that partner crosses the circle strictly
inside every other disk. Thus each circle supplies a
positive short arc: on one unit circle every other disk
cuts out an arc shorter than a semicircle and their common
part is connected.

Every junction has just two supports. At a triple tie the
three centers are on a common open semicircle about that
point, by comparison with any interior point. The middle
center's disk is redundant: every point other than the tie
in the two flanking disks is strictly within the middle
disk, by the same short-arc condition on the circle around
the tie. This contradicts the positive arcs just proved.
The arcs have the cyclic order of their centers, since
an outward normal n at the arc of A satisfies
n·(B−A)≥|B−A|²/2 for each other center B, so −n strictly
exposes A. For clockwise order the junction of consecutive
centers is therefore their right-hand unit intersection.
A geometric junction need not be an actual site.

The two-block argument of
[1699](../n19-h9-six-diameter-endpoints-at-most-five-centers-1699/theorem.md)
now applies up to its mark tests. Here are the inputs
explicitly. Read clockwise
```
             R A E F B M C X Q .
```
Every diameter and every active mark (a mark with both
ends active) crosses XE and XF. So there are three matched
ends in each block, RM=AC=BQ=D by crossing. A side of
the active hexagon cannot be marked, by comparing with the
disjoint opposite diameter as in 1699. Hence the only
possible active marks are
```
       group 0:   AM,CR      bases RA,MC   (slots 0,3)
       group 2:   BR,MQ      bases BM,QR   (slots 2,5).
```
Slots index consecutive pairs of R,A,B,M,C,Q starting
at zero. All other possible marks besides XE,XF are
XA,XB,EC,FQ, by the inactive diagonal tests in 1699.
Let u count XA,XB and v count EC,FQ.

In particular X occupies slot 1 when u=2. The nonvertex
doubles (two unit contacts) are in slots 0,2,3,5 only,
because a spoke crosses XE and XF, as in 1699: in either
four-set both chords are diameters. The junctions just
described are pairwise low and low to each active vertex
except their two supports. Indeed X is inactive and a
nonvertex cannot be farthest from an inactive vertex.
Every nonvertex contact is to an active vertex for the
same reason.

Write j for the number of nonvertex doubles, t for the
number unsupported, k for the number of active marks.
Counting the at least twenty units gives
```
             10−t+j + 2+u+v+k ≥ 20.
```
This counts actual contacts only. Also j≤3, since four
would give a spoke at every active vertex, excluded by 1699.

## Size and gap

As in the four-line estimate of 1699, p<1/4 by the
three matched diameters and XE alone. Whenever t=0,
```
              m ≥ sqrt(3/4+p)−sqrt(3/4).
```
Indeed otherwise p>m²+sqrt(3)m and m<1/7. Every inactive
site is exposed by a unit disk containing all thirteen:
a supporting disk for a nonvertex, or the opposite
inactive disk in XE or XF. At any shortest pair within
these thirteen the two chosen outward normals differ
by at most D+m<sqrt(3), so the shorter boundary turn is
below 120°. Thus it must be a side: an intervening vertex
would see the pair under more than 60°, impossible for
a minimum. This uses the shorter-normal-turn argument of
[1646](../n19-h9-seven-active-at-least-six-marks-1646/theorem.md)
on these thirteen exposed points; the directed sides and
hence both directed subchords through the intervening
vertex lie in a sector of width below 120°.

An active vertex has at most one inactive minimum neighbor:
at the inactive site, with l≤1 its distance to the
diameter partner, the supplement of the triangle angle
has cosine
```
          (D²−m²−l²)/(2ml)>sqrt(3)/(2l).
```
Thus the angle at the active site is below 30° too,
incompatible with two such rays.

There is no active minimum: for endpoints i,j of one
put i=(0,0), j=(m,0). The diameter partner of i has
abscissa at least (p+m²)/(2m)>sqrt(3)/2+m, by its
distance at most one to j. The partner of j has abscissa
at most m−(p+m²)/(2m). Their separation would exceed D.
This leaves at most 13+6=19 minima, impossible since
the diameter is already rare.

## Mark counts

We use earlier *local charts*, not their conclusions
requiring six vertices with spokes.

**k=0** requires j≥4, impossible.

**k=1** requires j=3 and u=v=2. More generally at
j=3, u=v=2 with k=1 or 2, either QR,RA or BM,MC are
both occupied by nonvertices. Reflect the labels by
A↔B, M↔R, C↔Q, E↔F if needed so QR,RA are occupied.
The four-ray calculation in
[1647](../n19-h9-matching-one-mark-fourteen-spokes-1647/theorem.md)
applies. It needs XA=XE=XF=XB=EC=FQ=1, the indicated
two junctions, the three opposite diameters, p≤1/3
and the low distances of the core and junctions.
The remaining possible marks BR,CR,MA,MQ are all
independently optional in its extensions: each interval
meeting one can be omitted there. No other spoke is
needed, nor a bound on m from full support.

**k=3** is excluded by the three modes of 1699. Its
rotation by three and reflection, leaving MQ as the
missing mark in one of two placements, use only the
hull order and mark pattern. The count j≥5−u−v+t
is unchanged. The six genuine disk arcs established
above supply exactly the same junction signs. Mode 0
uses the single-leg theorem of
[1678](../n19-h9-matching-single-leg-rank-1678/theorem.md),
whose local statement assumes positive arcs, not spokes
at all six centers. Mode 1 uses X as a real junction,
one of EC,FQ as a real contact (with shifted labels
when necessary), and one nonvertex double. Mode 2 uses
both inactive contacts and two nonvertex doubles;
t=0 there, so the weak bound on m is supplied above.
All three modes and the octagon disjunction use only
these sites.

**k=2.** Necessarily j=2 or 3. At j=2 one has u=v=2
and t=0; at j=3 either u=v=2 (already excluded) or
u+v=3 and t=0. Thus the weak bound on m is now available.

If there is one mark in each group, j=3 forces both
bases of a single-leg group and a third nonvertex
junction, excluded by the local theorem of 1678. At j=2
apply the six-site branch named “Six” in
[1684](../n19-h9-matching-gaps-144-1684/theorem.md).
Its four-ray core again uses XA=XE=XF=XB=EC=FQ=1.
The possibilities AM+BR, QM+CR and AM+QM or BR+CR
are precisely its styles 0,1,2. Its extension checks
each of RA,BM,MC,QR independently and requires at
least two successful nonvertex junctions. It needs
no additional spoke or relation between occupied
slots.

Suppose instead that one group is full and the other
unmarked. Use the local test below: a full base with
an adjacent junction permits no third junction
except the other neighbor of that base, under the
specified low conditions. In particular:

* If j=3, the three nonvertex slots among 0,2,3,5
  contain 2,3 or 5,0. One of that neighboring pair
  is a full base. Its other neighboring slot, 1
  or 4, is not among the three. This is impossible.
* If j=2, X is a junction in slot 1. For group 2 full,
  whenever slot 3 (MC) is occupied apply “Six” in
  [1675](../n19-h9-matching-opposite-two-marks-excluded-1675/theorem.md):
  QM=BR=1, the four-ray core and the MC junction
  suffice. For group 0 full the same argument after
  reflection excludes slot 5 (QR). Again the initial
  and extended lows are exact and there are no other
  required spokes. The pairs of nonvertex slots 5,0
  and 2,3 were already excluded by the same 1647 chart
  as above (it uses only those two slots).
  For group 2 this leaves 0,2 or 2,5; for group 0
  it leaves 0,2 or 0,3. Each includes a full base
  (2 or 0 respectively) with neighbor 1, and the
  remaining nonvertex junction is not the other
  neighbor of that base. The local test excludes all.

## A full base and a neighbor: third-junction test

Use fresh clockwise names A,B,P,U,F,Q for the six
active vertices. Take BF=PQ=AU=D and the only active
marks BQ=PF=1. Assume the mass and gap bounds above
(seven low lengths with ratios through one at most two,
p≤.33 and m≥sqrt(3/4+p)−sqrt(3/4)).
Write X,Z for the occupied junctions of BP,AB; X in
this paragraph is a new symbol. By shift by three
and/or reversal exchanging B,P and F,Q simultaneously,
any full base with either neighbor can be so labeled.
We rule out a third occupant W at UF,FQ or QA.
Require X,Z,W low to one another and to every active
vertex other than their respective supports. Each of
at least seven remaining nonvertices must have low
distances to all three and distances at most one to
the six active vertices. These hypotheses hold for
each cited application, whether or not one occupant
is the inactive hull vertex from the earlier notation.

Take exactly the local chart of
[1673](../n19-h9-matching-one-base-adjacent-1673/theorem.md)
**through the placement of U**, not its three subsequent
spoke tests. Here is the calculation. Write a=BP, b=FQ,
h=XZ, c(v)=sqrt(1−v²/4), L=c(a−b), J for the positive
quarter-turn, and turn(V,w)=(1−w²/2)V+w c(w)JV.
By the equal diagonals and equal legs, as in 1699,
and then the right junction at BP,
```
  p=ab,  B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
  X=(a/2,−c(a)).
```
From X to Z the short arc at B turns counterclockwise.
Thus
```
 v=(c(a)c(h)−ah/4,(c(a)h+a c(h))/2),   Z=X+h v.
```
The initial lows BP,FQ,FX,XZ,PZ,FZ,QZ use
```
 t=(2a−b)/(4(L+c(a))),    FX²=b²(1/4+t²),
 PZ²=1−2ah vₓ,           FZ²=FX²+h²+bh(−vₓ+2t vᵧ),
 QZ²=FX²+h²+bh(vₓ+2t vᵧ).
```
With r=AB and y the chord of the angle BAU use
```
          A=Z+turn(B−Z,r),   U=A+turn(D(B−A)/r,−y).
```
The first reverses the clockwise arc-normal turn; the
second uses clockwise ABU with angle acute since BU<1<D.
Append the five lows from A to B,P,F,Q,X and the six
from U to B,P,F,Q,X,Z using BU²=(D−r)²+Dr y².

Finally for each indicated successive pair S,T put
```
 W=(S+T)/2−c(|ST|) J(T−S)/|ST|.
```
Add its four lows to the other active vertices and
its lows to X,Z. This replaces the arbitrary contact
extensions by a specified third junction.

## Replay

```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks > actual.txt
diff -u replay.txt actual.txt
```

Use 1673's same interval arithmetic and palette test:
endpoints in units of 2⁻³⁴, outward products and positive
reciprocals with signed 128-bit intermediates, integer
correction of square roots and C++20 signed right shift.
Checked narrowing below 2⁶¹ leaves room for sums. Clip
squared lows to [1/16384,1] and the weak minimum bound
squared. The least upper endpoint bounds the first squared
rank; from H take the minimum of 4H, one and all upper
endpoints with lower endpoint above H for the next bound.
The seventh bound must cover all listed lower endpoints,
and four times it must reach one. There are at most
7+5+6+6=24 low entries in 48 slots.

For completion choose disjoint low intervals greedily
by increasing upper endpoint. Eight are impossible; seven
give the whole squared palette. For each ordered pair i,j
from it use both possible positions of a further site:
```
      g=(i−j+h²)/(2h),    X+g v ± sqrt(i−g²) Jv.
```
Require a palette distance to W and palette or unit to
the six active vertices. If each surviving box has
diagonal strictly below the lower bound on m from the
first palette interval, seven different boxes are needed;
otherwise the test makes no rejection.

Bisect a,b,h simultaneously from [1/128,1] to depth 14.
From primary depth d≥5 extend by r from [1/128,1]
to binary depth d+1. At r leaves for d≥7 extend by
y from [0,2], y²≤2, through d+2. Clip the length-D
initial direction components to [−2,2]. At y leaves
for d≥8 try the three choices for W, clipping unit
directions to [−1,1]. From d≥10 apply completion.
Keep closed halves; a possible extension permits deeper
primary subdivision. All 281,072 primary leaves close.

This finishes the necessity of k=4. The transferred
computations are earlier dependencies; the new replay
concerns the third-junction test alone.
