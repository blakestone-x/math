# An induced octagon for the two remaining four-vertex paths

**Theorem.** Suppose a nineteen-point counterexample to
Erdős–Pach #132 has exactly nine distances, nine strict hull
vertices, and exactly six centers (vertices having a contact
at the second-largest length with a nonvertex). Label the
centers cyclically. Suppose their induced diameter graph is
one of
```
           I    01,02,15        II    02,03,13 .
```
Normalize the second length to one. Write D for diameter;
a mark is a unit hull pair. Eight of the hull vertices can
be labeled cyclically 0,…,7 **in new labels**, with the
following properties:
```
     Center numbers in octagon order  (0,3,4,5,6,7)
       I     0 1 2 3 4 5         II   1 2 3 4 5 0
     Induced octagon diameters
       I     04 15 26 37 03      II   04 15 26 37 47
     Nonvertex double contacts
       I,II  45 56 67
```
There are exactly five marks in the octagon, drawn from
the nine lists for that type in replay.txt; in particular
47 is marked in I and 03 in II. The ninth hull vertex
therefore has two marks. These are necessary conditions,
not a claim of realizability or closure.

## Extracting the eight vertices

By [1808](../n19-h9-six-centers-p4-two-unsupported-excluded-1808/theorem.md) there are exactly seven
hull marks and all ten nonvertices are supported. Use its
clockwise center table with letters renamed as follows:
```
                     ordered centers
       I             C E O H J T
       II            T C E O H J
```
In either row CO,ET are diameters, the extra center diameter
is CE or OT respectively, and OH,HJ,JT are low (below one)
and occupied by three distinct nonvertex doubles. In
particular these three pairs do not have common diameter
partners, even among noncenters. Indeed such partners
at separation x<1 around the common pivot would give a
distance
```
           √(D²−x²/4)−√(1−x²/4)<√(D²−1/4)−√3/2
```
from the double to the pivot, by the same projection as
1805. The larger intersection distance is over one and
impossible for a nonvertex. The smaller violates
[1773](../n19-h9-seven-marks-full-support-forces-weak-gap-1773/theorem.md)
under full support and seven hull marks.

As in [1805](../n19-h9-six-centers-p4-one-unsupported-excluded-1805/theorem.md)
the isolate centers H,J have noncenter partners Y,Z
in the open gap from C to E. They must be distinct and in
this order by crossing of YH,ZJ. Use the eight sites
C,Y,Z,E,O,H,J,T as octagon 0,…,7. This is **not** the
case of a pure four-edge matching.

The finite incidence check is included. As in 1805 enumerate
all placements of the six centers on the strict nonagon,
starting the first at zero. Generate every extension of the
prescribed diameter graph by edges involving a noncenter,
requiring crossing of disjoint diameters, all centers active,
and at least eight diameter endpoints as there. Choose seven
marks off the diameter set; for noncrossing disjoint edges a
mark and diameter require two diameter diagonals, two marks
require at least one, by strict diagonal sum. Discard if
any of OH,HJ,JT has a common partner. For each remaining
label, for **each** choice Y,Z the checker asserts the above
order and the complete diameter list, and that the mark list
is one of 29 possibilities: choose five to seven of
```
             05 14 16 25 27 36  and  47 (I) or 03 (II).
```
The counts in replay.txt include all choices, with no
additional quotient. A retained label is one nonagon placement,
diameter set and mark set; the octagon choices count each
such label with each permitted ordered Y,Z. The nine remaining
lists per spelling below count different internal mark sets
only, not geometric or dihedral orbits. All 29 lists occur at this stage
in each type. The four disjoint edges with only one
additional diameter give
```
                       p = D²−1 < .21
```
by the direction-gap calculation in [1528](../n19-h9-eight-centers-fourteen-spokes-lift-and-outer-subcases-1528/theorem.md).
The seven low lengths have successive ratios through one
at most two, hence minimum at least 1/128 by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

## The three-mark obstruction

The marks **05,14,16** cannot all occur. Reflecting by
i↦3−i modulo eight proves the same for **27,36,25**.
Removing just these two patterns leaves the nine printed
lists per type. We give a single interval test for the first.

Read B,P,K,F,Q,R as 4,5,6,0,1,2 in clockwise order.
The pairs BF,PQ,KR are diameters and BQ,PF,KQ are
unit (14,05,16 respectively). In particular **PR = 25 is not required to be unit**.
It is at most one. Among B,P,K,F,Q the other distances
are low. Let X,Y₀,Z₀ be actual doubles on BP,PK and
the next center pair (67) respectively. Each has low
distance to all five letters except its indicated supports;
among these letters Z₀ is supported only by K. Their
mutual distances are low.

Use l(t)=√(1−t²/4), rot for counterclockwise quarter-turn
and T(v,t)=(1−t²/2)v+t l(t) rot(v). The full trapezoid
BPFQ gives a=BP,b=FQ,p=ab as in
[1534](../n19-h9-eight-centers-fourteen-spokes-double-full-chain-1534/theorem.md):
the two opposite endpoints have interchanged distances to
B,P and lie on the same side of the line. Use
```
 L=l(a−b),   B=0, P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
 X=(a/2,−l(a)),     u=(2a−b)/(4(L+l(a))).
```
Set g=PK, h=p/g. By Ptolemy in PKQR,
D²≤g QR+KQ·PR≤g QR+1, so 0<h≤QR<1. Do **not**
identify h with QR or add h as a low distance. Since
KQ=1, the unit direction v of PK has dot product
(g+h)/2 with Q−P; K is left of PQ. Thus
```
 v=((Q−P)(g+h)/2+rot(Q−P) l(g−h))/(1+p),
 K=P+g v,     Y₀=P+g v/2−l(g) rot(v).
```
The signs of X,Y₀ are the right-hand intersections for
clockwise centers: the successive outward disk normals
turn clockwise by less than π at a junction. Z₀ is next
on the short K arc so
```
                 Z₀=K+T(Y₀−K,−z),    z=Y₀Z₀ .
```
The signs require no absence of intermediate singles.

Use a,b,g and
```
     BK²=a²+g²+2ag vₓ,        KF²=1−p−2bg vₓ,
     FX²=b²(1/4+u²),          KX²=1+g²+g(a vₓ+2l(a)vᵧ)
```
in squared low slots. These expansions only use the displayed
coordinates, KQ=1 and X−F=b(−1/2,u), not PR=1. Also FX<b
since |u|≤1/(2√3). Add distances from Y₀ to B,F,Q,X
as low; for Z₀ add those to B,P,F,Q,X,Y₀ as low.

## Certificate

Use Python 3 and GCC C++20 with assertions:
```sh
g++ -std=c++20 -O3 chain.cpp -o chain
(python3 -B masks.py && ./chain) | diff -u replay.txt -
```
Arithmetic is outward in units of 2⁻³⁴ with widened
integer products and integer-corrected square roots. Bisect
a,b,g in [1/128,1] simultaneously through depth 16,
in closed halves. Clip h above at one. Intersect low
constraints with the range from 1/128 through one and the
weak minimum lower bound p/(√(3/4+p)+√(3/4)).
A strict interval separation or the stated FX<b gives
a strict edge on the low lengths. A walk of seven edges
is impossible. On the primary slots propagate lower
bounds for the seven zero-based ranks: a strict comparison
with squared ratio above 4^j demands a gain of j+1 or
more. The final step to one is subject to the same ratio
bound. From primary depth i≥8 bisect z on [1/128,1]
through i+1 closed halvings; a surviving extension allows
primary subdivision, not rejection.

At terminal z intervals use two-anchor completion as in
1534. Greedily choose disjoint closed squared low intervals
by least upper endpoint, insisting on strict separation.
Eight are impossible; seven cover all low squares, the
first containing the squared minimum. If fewer than seven,
or if no positive lower bound on the first, decline this test.
Every one of the eight nonvertices besides X,Y₀ is low
to both. Try all 49 ordered pairs r,t of the chosen intervals
as squared distances from X,Y₀, and both signs in
```
     d=XY₀,    V=(Y₀−X)/d,     f=(r−t+d²)/(2d),
     X+fV ± √(r−f²) rot(V).
```
Decline below a 1/256 certified lower bound for d. Drop
strictly negative radicands and include zero when crossing
it. Coordinates can be clipped to [−2,2] since B=0
and D<2. Require low or unit possibilities to all five
letters B,P,K,F,Q, including for the already measured Z₀.
If every surviving box has squared diagonal strictly below
the first interval, each holds at most one site, so fewer
than eight boxes reject. Overlaps cannot harm this upper
bound. The receipt gives open, bound, strict-walk, rank-gap
and failed-extension leaves; none remain open.
