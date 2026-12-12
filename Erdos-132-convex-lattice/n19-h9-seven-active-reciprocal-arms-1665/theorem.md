# The inactive pair cannot supply both extra junctions

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices,
suppose exactly seven are diameter endpoints and each has a
unit contact to a nonvertex, normalizing the second length to
one. Then at most one of the two inactive hull vertices has
two unit contacts to the seven centers. In particular at least
three of the seven unit hull pairs join centers.

This is a local four-contact extension of a reciprocal-arm
calculation. It removes 72 of 336 initial labeled cases at
three nonvertex doubles and does not exclude the other 264.

## Incidences

Use [1660](../n19-h9-seven-active-four-doubles-excluded-1660/theorem.md).
Label the strict hull clockwise 0,…,8 with X=0, Y=4 inactive,
XY=1. The seven centers are 1,2,3,5,6,7,8. For diameter D,
p=D²−1 and minimum m,
```
         0<p<1/4,  m≥sqrt(3/4+p)−sqrt(3/4).
```
Seven low lengths below one lie in [1/128,1), with successive
ratios through one at most two. There are seven unit hull pairs
(marks), three nonvertex doubles, seven singles. The table of
diameters, possible junctions and marks in 1660 used only the
path partition and the vacancies at 18,35 and the pivot flank
for its layout. Thus take the same three diameter graphs, now
with **three of** the four available junctions. In particular
at least one of 12 and 23 is occupied by a nonvertex: those
two pairs belong to every four-slot list. There are
3·4·binom(8,6)=336 labels before reflection, retaining all
six-element subsets of the eight candidates besides 04.

Suppose both inactive vertices have two marks to centers.
Then 03,05,14,48 are all marked. This accounts for
3·4·binom(4,2)=72 labels. Use the clockwise word
```
                B,Y,P,F,X,Q = 3,4,5,8,0,1.
```
Here XB=XP=YF=YQ=1 and BF=PQ=D. The other eight lengths
on these six sites are low. On the intersection K of the
seven center disks, X is the actual BP junction, Y the
actual FQ junction. The boundary arcs are short, positive
and in center order. For each of B,P,F,Q choose one unit
contact to a nonvertex. These four contacts are distinct
and low to all six sites outside their own support. Indeed
the only consecutive-center pairs among the four are BP
and FQ, neither with a common nonvertex contact.

For one corner C among B,Q choose its contact W specifically
at the occupied junction with E=2. In the strict hull E is
between Q and B on their short list Q,E,B. Its distances to
Q,B,X,Y are low. Its distances to P,F are at most one by
the three diameter lists. The other three chosen contacts
have low distances to W, and distances at most one to E.

## Longest-arm coordinates

Use the six-site chart of
[1622](../n19-h9-seven-active-eight-marks-three-active-marks-four-diameters-1622/theorem.md)
only, not its mark count or hull completion. Set
```
              x=YB,  y=YP,  z=XF,  w=XQ.
```
Exchange B,P and F,Q simultaneously with reflection of the
picture, or shift the six-cycle by three exchanging X,Y and
B,F and P,Q. These symmetries act transitively on the four
arms; take x largest. The word is still clockwise. The fifth
center E now lies either on the Q-to-B chain or on the
P-to-F chain, adjacent to its chosen corner C; the checker
tries all four choices of C and uses only these chain
restrictions and the respective low/at-most-one conditions.

Let J denote counterclockwise quarter-turn, l(a)=sqrt(1−a²/4).
The coordinates and the two low base lengths are
```
 X=(0,0),  Y=(1,0),
 B=(1−x²/2,x l(x)),  P=(1−y²/2,−y l(y)),
 F=(z²/2,−z l(z)),   Q=(w²/2,w l(w)),
 BP=x l(y)+y l(x),  FQ=z l(w)+w l(z).
```
The same two diameter equations as in 1622 give
```
 p/2=f(x,z)=f(y,w),    f(a,b)=ab(l(a)l(b)+ab/4).
```
The function increases in both arguments up to one, so
z≤min(y,w). Also p≤2x by the unit-vector dot product.
For b=p/(2x) and h=bx/2+l(x)²,
```
                  z=b sqrt(2/(h+sqrt(h²−b²))).
```
Indeed z² solves u²/4−hu+b²=0; the large root is at least
2h≥3/2, leaving the rationalized smaller root. Thus the
three primary axes are x,y,w. Record the eight low squares
from x,y,w,z,BP,FQ,BQ,PF.

## Junction and additional contacts

Index B,P,F,Q by 0,1,2,3. For a selected corner C of
index j let O=X for j<2 and O=Y otherwise. Put σ=+1 at
B,F and −1 at P,Q. For r=OW and t=CE,
```
 W=O+(r²/2)(C−O)−σ r l(r) J(C−O),
 E=C+(t²/2)(W−C)+σ t l(t) J(C−W).
```
In fact B,F each have O at their following-center junction.
Move backward on that arc, counterclockwise about C from O
to W, then backward in center order at W, counterclockwise
from C to E about W. At P,Q both turns are clockwise.
This proves the signs by the normal order on K. In the
Q-to-B case require det(B−Q,E−Q)>0 by clockwise Q,E,B;
in the P-to-F case require det(F−P,E−P)>0. Equality is
retained by the interval test.

Record W's five low distances to the initial six outside C.
Record E's distances to all six, allowing either corner
on the opposite chain to meet one. For **each** of the
other three corners use its chosen contact T, given by
the first rotation formula with its own corner, sign,
initial junction and chord. This is valid on the open arc
and at its other endpoint. In code rr=A[q]−org, so the
coefficient of J(rr) is positive for odd q and negative
for even q exactly as for W. Record five lows to the initial
six, the low TW and the at-most-one distance TE. Each T
is tested independently from the same W,E box. No condition
on distances between different T's is imposed.

## Exact replay

For any allowed unit square whose interval meets one, use
a duplicate t² in its low slot. Clip squared lows below by
1/16384 and the lower bound on m² above, and above by one.
There are at most 8+5+6+7=26 slots in a 32-entry array.
A new extension overwrites its own slots before use. The
smallest listed upper endpoint bounds the first squared
length above. Use in addition
```
                    m² ≤ (π/12)² < 121/1764.
```
Indeed the ten nonvertices and X,Y are distinct boundary
sites of K: none has a diameter to a center, all are within
one of every center, and each is exactly one from at least
one center. Each is exposed, since its supporting disk
has a tangent meeting that disk only there. Their convex
polygon has diameter one (XY=1, all other pairs low) and
hence perimeter at most π by the width integral: project
the boundary onto each line direction, count twice the
width and integrate over a half turn, obtaining twice the
perimeter. Every side is at least m. Use π < 22/7 and the
integer cap floor(2³⁴·121/1764)+1 in scaled units.
This argument requires
both inactive vertices and full support, exactly as assumed.

Given an upper bound H for rank i, take
the minimum of 4H, one and the upper endpoints of every
listed interval starting strictly above H for rank i+1.
These intervals can represent only ranks after i. The
seventh bound must cover every listed lower endpoint and
four times it must reach one.

All axes and extension chords range over [1/128,1].
Bisect the three axes simultaneously in closed halves
through depth 13. At primary depth d≥7 try all four choices
of corner, bisecting r, then t and then each remaining
contact chord through binary depth d+1. Rejection at this
stage requires that no choice and no retained r,t box
allow all three continuations. An undecided extension
permits deeper primary subdivision. Interval endpoints
are integers in units of 2⁻³⁴. Products and positive
reciprocals round outward via signed 128-bit intermediates
and C++20 shifts; integer comparisons correct square-root
seeds to enclose the nonnegative part. Checked narrowing
bounds leave signed 64-bit room for endpoint sums. The
arithmetic follows 1622, using the upper-rank test of
[1654](../n19-h9-matching-one-center-mark-excluded-1654/theorem.md).

Run with assertions enabled:
```sh
g++ -std=c++20 -O3 four.cpp -o four
./four | diff -u replay.txt -
```
All 77,631 terminal primary boxes close. With 04 mandatory
and at most three further marks incident to the inactive
vertices, at least three of the seven marks join centers.
