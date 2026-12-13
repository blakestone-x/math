# Eight active letters and eight marks: at most six diameter pairs

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull
vertices, suppose eight sites are endpoints of diameter
pairs and there are eight hull pairs at the second-largest
distance. There are at most six diameter pairs.

We impose neither a lower bound on the number of hull
vertices supporting nonvertices nor a prescribed minimum
gap. Of 119 hull labels passing the elementary diagonal
conditions this removes the 22 with at least seven
diameter pairs. It does not decide the other 97.

## Virtual arcs

Temporarily normalize the second length to one. Call
it the mark length, D the diameter, G the diameter edge
set, M the marked hull pairs. The eight diameter endpoints
are active. As in
[1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md),
the seven low lengths start at or above 1/128 and have
successive ratios up through one at most two. Every
nondiameter length occurs at least twenty times. A pair
touching a nonvertex is at most one and equality requires
an active other end by strict convexity of squared distance.
The ten nonvertices have at least twelve unit contacts
in total. There are at most two at each by the
[local contact bound](../second-distance-local-degree2-1030/README.md).
Thus there are at least two nonvertices with two supports.

Use only hull order and strict diagonal sum for the
census. Require disjoint diameters to cross. Disjoint
noncrossing diameter and mark require both diagonals
in G, and disjoint noncrossing marks require at least
one diagonal in G. Generate increasing edge lists for G
covering eight sites, keeping the lexicographically
least up to the dihedral group of the nonagon. Choose
eight marks outside G, keeping least representatives
under its stabilizer. Counts by size of G from four through
eight are 25,39,33,18,4. The scan below decodes the last
two counts and prints original G,M, then the original
labels in chart order, then the chart labels in clockwise
order, reflecting the picture if needed.

In each of the 22 cases G contains three disjoint
diameters and no four-cycle, directly from the forms
below. The angle between any two such unoriented lines
is at least 2 acos((D+1)/(2D)): orient at their smaller
angle and regroup their vector sum into two cross
lengths, not both D. Thus D≤1/(sqrt(3)−1)<sqrt(2) and
D(D−1)<1.

Intersect the unit disks centered at the active sites.
They contain all eleven inactive sites, including the
sole inactive strict hull vertex T. The intersection has
interior by the noncollinear ten nonvertices (with at
most seven lengths). Apply just the disk insertion argument
of [1710](../n19-h9-six-diameter-endpoints-strict-gap-1710/theorem.md):
in a three-partner fan the intermediate leaf's disk
contains the intersection of the two flank disks strictly
by the positive combination there. Delete that leaf, if
present. Each remaining site has degree one or two in
the reduced graph. D(D−1)<1 guarantees a positive arc
for each remaining disk whether or not it has an actual
contact. Indeed, for the disk at Z, a diameter partner
P is an outside witness in all the other disks if it
has no other partner. If it has a second partner R,
use (1−a)P+aR for a=1−1/D, as in 1710.

Consequently by the local arc argument of 1733 the
arcs follow hull order and every double contact, including
T if twice marked, occupies a distinct transition
between successive remaining letters. In clockwise
order it is the right intersection: the two outward
normals turn clockwise through less than π, giving
negative determinant of the oriented support edge
with the vector to the contact. Each such contact is
low to all six other active sites and to every other
such contact. In particular the deleted leaf cannot
acquire a contact.

## Chart labels

The eight active letters are 0 to 7, and T is letter
8. In the P cases the remaining clockwise order is
02461357 and the diameters are successive edges of
the walk 0 through 7. In five cases (regular) all five
third steps and both sixth steps of the walk are marks.
The P8 lens proof of
[1589](../n19-h9-eight-centers-low-spokes-excluded-1589/theorem.md)
uses only these equalities and the fact that T lies
in all eight unit disks but outside the active hull:
the equalities force eight vertices of a regular
nonagon, whose eight disks do not protrude beyond
their convex hull. This excludes just those five.
For the remaining P cases all but one of those seven
pairs are marked. After reversing the walk if necessary
the exception is 03,14,25,06 respectively in P0,P1,P2,P6.

In F the remaining clockwise order is 0246135 and
there is a diameter walk 0 through 6. The additional
diameters and active marks are:
* F0: diameters 06,07; marks 04,27,57 and the four
  third steps of the walk. The leaf 7 is between 6
  and 1 in the fan at 0.
* Fq for q=1,2,3: diameter q7; marks 06,15, all third
  steps in which q is **not** an interior pivot, and
  pairs from 7 to walk letters at index difference
  two from q. The leaf 7 lies between q−1 and q+1 in
  the fan at q.

All other active pairs are low. Except for regular
and F0, T is twice marked, supported either by 61 or
by the wrap edge (70 for P, 50 for F). Moreover in
the remaining clockwise order T is inserted in the
**other** of these two gaps. Hence T lies strictly
to the left of that other directed edge. These facts
are checked directly on the hull lists. For F0 we
ignore T altogether.

## Inverting consecutive pivots

Now divide by D. Write A=1/D² in [1/2,1] for squared
mark length. Parametrize an angle α in (0,π/3) by
its diameter-circle chord x=2 sin(α/2); put
c(x)=sqrt(1−x²/4). Each pivot angle between successive
rays to walk neighbors is in that range by their low
mutual length. The walk directions turn by π−α at
each pivot, by the stated order. The squared span of
three consecutive edges at angles α,β with chords x,z is
```
   3−2 cos α−2 cos β+2 cos(α+β) = 1−H(x,z),
   H(x,z)=2xz(c(x)c(z)−xz/4).
```
It decreases strictly in either argument: for example
H=2z(sin(α+β/2)−sin(β/2)), with α+β/2<π/2.
Thus equal overlapping marked steps force equal
alternating angles. More generally if H(x,z)=h then
```
 t=z/2+h/(2z),   C=sqrt((1+sqrt(1−t²)c(z)−tz/2)/2),
 x=h/(2zC).
```
Indeed t=sin(α+β/2) and C=cos((α+β)/2)>1/2.

Take h=H(a,b)=1−A. In the following table w is the
sequence of chord parameters starting at pivot 1;
x is given by the inverse above, and u=z c(b)+b c(z)
stands for the chord of the sum of the angles for z,b.
```
 P0    z b a b a b        z>a
 P1    x z a b a b        z>b, x<a
 P2    x z x b a b        x>a, z<b
 P6    a b a b a b
 F0    a b a b a
 F1    u a b a b
 F2    x u a b a
 F3    z x u a b
```
For P, the inequalities follow by strict decrease at
the omitted low span and H(x,z)=h when x is present.
For Fq, q positive, split the angle at q along the ray
to 7. Its clockwise subangles from the ray to q−1
to the ray to q+1 have chords z,b respectively.
The mark 7 to q+2 gives H(b,a)=h with the next
pivot chord a. Likewise when q≥2 the mark 7 to q−2
gives H(z,x)=h with the preceding pivot chord x.
The unaffected third steps give the remaining entries.
For F0 the four marked steps force alternation, and
the span 7,0,1,2 being marked makes the subangle
from ray 01 counterclockwise to 07 have chord b.
This also explains why the F formulas use no full
fan angle in a marked third step. All parameters a,b,z
actually used are distances between distinct sites,
so belong to [1/256,1].

## Replay

Run `python3 -B scan.py`, then
`g++ -O3 -std=c++20 pivots.cpp -o pivots && ./pivots`
with assertions enabled. Compare concatenated output
to `replay.txt`.

Bisect a,b and (except P6,F0) z jointly on [1/256,1]
through depth 14. Set vertices 3,4 to (0,0),(1,0).
For positive quarter-turn J the operator
```
 R(v,x) = (1−x²/2)v + x c(x) Jv
```
is used on directed steps v, giving −R(v,−w) forward
and −R(v,w) backward at the corresponding pivot.
Place 7 in positive Fq by rotating the ray to q−1
by chord −z and in F0 by rotating ray 01 by b.
Use the listed squared lengths, replacing two-step
squared distances by their w². Clip direction and
walk point components to [−1,1] by diameter.

From depth four, for every remaining directed edge
UV of length f take the possible junction
```
 (U+V)/2 − sqrt(A−f²/4) J(V−U)/f.
```
In F0 require two such contacts with all nonsupport
lows and their mutual low. Otherwise require a valid
T with the indicated strict side sign, plus at least
two other transitions each separately compatible
with T (even ignoring their mutual pair).

Dyadic endpoints use scale 2^34, widened products,
outward shifts and reciprocals, and square roots
corrected against integer squares. Clip squared lows
to [1/65536,upper(A)]. For the first squared low rank
start with the smallest available upper endpoint.
For each of the next six take the minimum of one,
four times the current bound and each upper endpoint
of a low interval starting strictly above the current
bound. That interval must represent a rank at least
the next, proving the update. The last bound must
reach every low lower endpoint and four times it
must reach at least 1/2. This is a necessary test
only. All child boxes cover their parent. No box
remains open in any of the eight chart modes.
