# Four isolated centers are impossible

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose there are nine strict hull
vertices and exactly six second-length spoke centers. The diameter
graph induced by the centers cannot consist of a single edge and
four isolates. In combination with
[1533](../n19-h9-six-centers-all-isolated-excluded-1533/theorem.md),
it must contain at least two edges. This does not exclude six
centers or the whole nine-hull case.

## Normalization

Start from the twelve labels of
[1554](../n19-h9-four-isolates-twelve-labels-1554/theorem.md)
with the full hull numbering 0 through 8. Reflect and relabel
i↦−i modulo nine if necessary so that 03 is omitted. This swaps
03 with 06, 17 with 28, and 26 with 37. With the new order
counterclockwise, the exact hull lists are
```
 diameters     04 05 16 27 38
 marks         06 15 28 37 48 and exactly one of 17,26.
```
Normalize marks to one and let D be the diameter, m the minimum.
All other hull lengths are low (below one). The occupied
junctions of center disks are 34 and 56, together with one of
the following pairs:
```
             12 and 23,      67 and 23,      67 and 78.
```
Each is a nonvertex with the indicated two unit contacts and
all other distances to measured sites low. We will not need
vertex 4 or junction 34. We even allow the extra combination
12 and 78.

Put p=D²−1, w=sqrt(p). The four diameters 05,16,27,38 have no
further diameter on their eight endpoints. Among the four lines
modulo π some two make an angle at most π/4. Orient their vectors
accordingly. The norm of the sum is at least 2D cos(π/8), and
at most two by the two cross lengths. Thus w≤tan(π/8)<.415.
Use the inherited bounds
```
       1/128≤m≤1/2,    m≥p/(sqrt(D²−1/4)+sqrt(3)/2)
```
from [1548](../n19-h9-four-isolates-full-support-1548/theorem.md).

## The two links

Write P_i for positions, R for positive quarter-turn, and Rot(γ)
for rotation through angle γ. Use the trapezoid construction of
[1552](../n19-h9-four-isolates-two-forced-marks-1552/theorem.md)
on the ordered pairs of diameters
```
            05 to 16,       27 to 38.
```
For either pair AB to A'B' the cross lengths AB' and A'B equal
one, and the four vertices are ordered A,A',B,B'. Thus B,B'
are reflections across the perpendicular bisector of AA'.
Writing e for the unit direction of AA', we have
```
 A'=A+xe,        B'=B−ye,       xy=p,
 z=(x−y)/2,      f=sqrt(p+z²),  g=sqrt(1−z²),
 x=f+z,          y=f−z,         c=g/D,      s=f/D,
 B−A=f e+g Re,                  B'−A'=−f e+g Re.
```
The projection on e gives the product and the sign of the
perpendicular component follows by order. Use subscripts L,H
for the first and second link. Since the bases are low,
w≥1/128 and both z's lie in [−1/2,1/2].

Fix P₁=(0,0), P₆=(0,D). For F=(c_L,−s_L) we have
```
              P₀=P₁−x_L F,     P₅=P₆+y_L F.
```

## Crossing the partial link

Let α,β be counterclockwise turns specified next. Each is at
most 60° since the rays have lengths one and D with endpoints
at distance at most one. The directions follow from the full
cyclic order.

* With 17 marked, turn from 16 to 17 by α at 1. At 7 turn
  from 71 to 72 by β.
* With 26 marked, turn from 61 to 62 by α at 6. At 2 turn
  from 26 to 27 by β.

For A=(cos α,sin α), E=(cos(α+β),sin(α+β)) set
```
 T=Rot(α)(D sin β,1−D cos β)=RA−D RE.
```
Then the two constructions are
```
       17 marked:   P₇=RA,        P₂=T,
       26 marked:   P₂=P₆−RA,     P₇=P₆−T.
```
In both, P₇−P₂=D RE. The code uses a=sin(α/2), b=sin(β/2)
and the ordinary double-angle formulas. Define
```
       q(t)=(D−1)²+4Dt².
```
For 17 marked, the squares of 12,67 are q(b),q(a);
for 26 marked, q(a),q(b). The square of the unmarked
cross pair among 17,26 is |T−P₆|², or by rotating back
through α,
```
       D²(sin β−sin α)²+(1−D(cos α+cos β))².
```
The abscissa of 2 lies in [0,1] and that of 7 in [−1,0] by
hull order and the unit disk at 1. The ordinates of 0,5,2,7
and later 3,8 are in [D−1,1] by the unit disks at 1 and 6.

For the second complete link use
```
 W=c_H E+s_H RE,       P₃=P₂+x_H W,     P₈=P₇−y_H W.
```
Indeed f_H W+g_H RW=D RE. In particular 03 is low here;
this is the reason to normalize the omitted mark first.

## Delayed fifth variable and replay

On a directed side PQ of length l with unit direction U the
junction is (P+Q)/2+sqrt(1−l²/4) RU, the left intersection
by center order, as in 1552. Thus for 56 use −F. For 12 or
67 use the directed side divided by the square root of the
appropriate q. For 23 or 78 use W or −W respectively.

Start with the six hull sites 0,1,2,5,6,7 and junction 56.
Try either 12 or 67 for a second junction. After adding 3,8
using the second link, try either 23 or 78 for the third.
List the low squares on the measured sites in stages, including
each new junction's distances to nonincident hull sites and
all earlier junctions. The final list has 40 entries: 19
low hull squares, 18 low junction-to-hull squares and three
mutual junction squares.

As in 1554, clip low squares to the available lower bound on
m² and to one. Start at the least of 1/4 and the listed upper
endpoints. Six times take the least of one, four times the
current bound and every listed upper endpoint whose interval
starts above it. This bounds consecutive squared ranks by the
factor-two length ratios through one. Require the final bound
to reach 1/4 and every listed lower endpoint.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative
part. Clip unit components to [−1,1] and low bases to [1/128,1].
The shorter paired base may also be evaluated as p divided by
the longer. Bisect w in [1/128,.415], z_L in [−1/2,1/2] and
a,b in [0,1/2] simultaneously through depth 18 with closed
children. Rounding .415 down still covers sqrt(2)−1. From
depth q≥7 require the additional tests involving z_H to survive
some interval after up to q+1 bisections of [−1/2,1/2].
A surviving interval only sends the primary box onward; each
new primary box restarts this test at full range.

Run with assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 6,267,872 primary leaves close, exhausting the twelve labels.
