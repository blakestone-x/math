# At most four shortest edges at the unsupported site

**Theorem.** Consider the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132. Suppose the eight
strict hull vertices H are all diameter-active, their diameter
graph is not a matching, and exactly eighteen second-length
pairs (spokes) join H to the other eleven sites I. Suppose
exactly one site Z of I has no spoke. Then **at most four**
minimum pairs meet Z, counting neighbors both in H and in I.

There is no condition here on the number of second-length pairs
within H. We do not conclude that this occupancy is impossible.

## Setup

Write D for the diameter, 1 for the second length, m for the
minimum, J for I without Z. All distances from I are at most 1,
those within I below 1. By the local degree and contact arguments
of [1355](../n19-h8-eight-active-nineteen-spoke-matching-1355/theorem.md),
the ten supported sites in J consist of eight double contacts and
two singles: all eight centers have positive unit-circle arcs,
and all eight junctions are occupied. The two centers of any
double are consecutive on the hull. The sites J are strictly
convex in boundary order. Thus
```
             0 < m < π/10 < .315
```
by the perimeter bound on J. The same fan and crossing arguments
of 1355 apply since all centers have spokes. The diameter graph is
a union of paths with degrees one or two, and no hull side is a
diameter or unit. There is at least one degree-two vertex P, and
its partners A,F are consecutive. For their occupied junction X,
the perpendicular bisector calculation of 1355 yields
```
 m ≤ PX = sqrt(D²−h²/4) − sqrt(1−h²/4)
       < sqrt(D²−1/4) − sqrt(3)/2,             h=AF<1.
```
Consequently
```
                      D² > 1 + sqrt(3)m + m².                (1)
```

### Why we may take D≤1+m

If D>1+m there are no mixed minimum pairs, by the triangle
inequality against a diameter partner. A hull minimum still joins
ends of an isolated three-vertex diameter path: the exclusive-partner
argument of [1337](../n19-h9-two-second-pair-unsupported-excluded-1337/theorem.md)
uses (1), m<.35, and the same path degree and crossing facts.
There are at most two such pairs.

Within J a minimum pair is a consecutive side whenever its
supporting unit disks can be chosen with centers at distance
at most 1: their normals differ by at most 1+m<sqrt(3), so
use the [normal test of 1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md).
This works for every double-double pair, since a diameter
four-cycle is impossible. Each single can have at most one
exceptional double partner for which this choice fails: both
centers of that double must be diameter neighbors of the
single's center, which has at most two, with just one common
junction. A single has at most three minimum neighbors within
J by 60-degree separation in an open semicircle. If the singles
are not consecutive in J, at most six double-double sides and
six edges touching singles are minima. If they are consecutive,
there are seven double-double sides. They have at most five
minimum edges touching them when joined by a minimum; otherwise
each can use at most one adjacent double and one exceptional
double. Thus J contributes at most twelve pairs.

At most five minimum pairs can meet Z in this case. Six would
give a regular hexagon of neighbors in J, each at the minimum
from its two neighbors. No further vertex can be inserted in
its cyclic order: if C were inserted between successive vertices A,B,
the exterior triangle ACB would have both base angles strictly
less than 60 degrees by strict convexity at A,B and the
hexagon angles of 120 degrees. Its angle at C is then greater
than 60 degrees and larger than both base angles, giving
AC,BC<AB, impossible. Hence at most 2+12+5=19 minimum pairs
are possible, contradicting the required twenty.

## The angular test around Z

Henceforth D≤1+m<1.315. Suppose there are at least five
minimum neighbors, and select five, including a hull neighbor
if any. Their directions from Z are separated by at least
60 degrees. For a support center S in H use the vector
```
                              q_S=Z−S.
```
For a neighbor Y in J, take S with SY=1, so |q_S|≥1−m>.685.
For a hull neighbor Y take a diameter partner S, so
|q_S|≥D−m>1−.14m>.955 by (1). When SY≥SY' for another
chosen neighbor Y', the vector q_S is angularly at least as
close to ZY as to ZY': expand the two squared distances using
|Y−Z|=|Y'−Z|=m. Thus if Y is farthest from S among a cyclic
selection of directions, q_S belongs to its closed angular
Voronoi cell, between the midpoints of the two adjacent gaps.

Here are elementary angle bounds for these vectors. For
radii at least a,b and center separation at most c, a negative
numerator a²+b²−c² gives the cosine lower bound
(a²+b²−c²)/(2ab); for a positive numerator the angle is acute.
Hence the following bounds, all strict, with exact decimals:
```
     a      b       c       cosine greater than       angle below
   .685   .685     1              −.066                 100°
   .685   .685    1.315           −.843                 150°
   .955   .685    1.315           −.267                 110°
   .955   .955    1.315               0                  90°
   .714   .714    1.315           −.700                 135°.
```
Use sin(10°)>1/6 and sin(20°)>sqrt(3)/6 by tripling.

### A hull neighbor

Let U be such a neighbor and V a diameter partner. The angle
of q_V with ZU is strictly less than 30 degrees: writing
r=|q_V|≤1, its cosine is
```
              (D²−r²−m²)/(2rm) > sqrt(3)/2
```
by (1). This applies to every chosen hull neighbor and its
own partner. No other chosen neighbor can be at D from V,
since two directions within 30 degrees of q_V would violate
the 60-degree separation. Therefore the four remaining neighbors
are in V's unit disk. Their angular deviations from −q_V
are less than 100 degrees, since their cosines are at least
```
         (r²+m²−1)/(2rm) > −.14/.955 > −1/6.
```

Order these four directions on that interval of length 200
degrees. The two extremes cannot both belong to H: their
smaller angular separation is greater than 160 degrees
(the span is at least 180 and less than 200), so their
diameter supports would have angle greater than 100 degrees,
contrary to the acute angle bound.

There is now a middle neighbor Y that is itself in H or
forms a consecutive triple of J-sites with its two neighbors
in this list, Y in the middle. Indeed if both middle sites
are in J, use the end that is also in J. The chosen support
of Y has Y farthest among this triple, so q_S lies between
the two adjacent angular midpoints. Both are within 70
degrees of −q_V by the 60-degree separation. Thus q_S makes
angle greater than 110 degrees with q_V, again impossible.

### Five supported neighbors

All five selected neighbors are now in J. Let L be the set
of **all** their supporting centers. The successive circular
gaps of the five rays are at least 60 and at most 120 degrees.
Each q_S is in the closed angular cell of the neighbor it
supports, and each cell is represented. Thus the gap from
one represented cell to the next is at most the intervening
ray gap plus half each adjacent gap, at most 180 degrees:
the intervening gap is at most 120 and the three gaps
together at most 240. Gaps within a cell are smaller.
Equality at 180 is impossible by the 150-degree bound.
It follows that Z is interior to conv(L); in particular
the q_S are distinct in direction, ordered cyclically as
their strict hull centers.

Some successive angular gap of these centers must exceed
100 degrees. Otherwise, bracket the antipode of any q_S by
two neighboring directions. Neither can coincide with it
by the 150-degree bound, and each is more than 30 degrees
from it. Since their gap is at most 100, each is less than
70 degrees from the antipode. Thus both centers are at D
from S by the first angle bound. This gives minimum degree
two in the diameter graph induced by L, impossible for
a union of paths.

Take such a gap, with endpoint centers A,F. Necessarily
AF=D and the gap is less than 150 degrees. Its complementary
arc is longer than 210 degrees. Each other center in L must
be at D from A or F: otherwise the two spans from it to the
endpoints along that complementary arc would span less than
100 degrees each, as the route through the chosen gap already
exceeds 100. This is impossible. The degree bound now gives
|L|≤4.

There are at least eight incidences, since at least three of
the five sites are doubles. Each center supports at most two
chosen neighbors by intersection of two circles of radii 1,m.
Thus exactly four centers occur, each supporting two sites,
and three distinct center pairs are double contacts. Those
pairs are hull sides, so on the complementary arc with centers
A,B,C,F in order they are precisely AB,BC,CF; AF is a diameter.
For each of the four vectors, supporting two rays separated
by at least 60 degrees gives, with r its norm,
```
        1 ≤ r² + sqrt(3)mr + m²,
        r ≥ sqrt(1−m²/4)−sqrt(3)m/2 > .714.
```
In particular every pair angle is now below 135 degrees.
Moreover each vector bisects a gap between successive neighbor
rays, being common to two closed angular cells. The four
bisectors are distinct, so successive center directions
are separated by at least 60 degrees. The three gaps AB,BC,CF
are each below 100 degrees as their center pairs are not
diameters. The two-gap spans AC and BF, each below 200
degrees, must therefore be below 135 degrees: a route the
other way of less than 135 degrees would require a span
above 225 degrees. But the sum of the spans AC, BF and
the chosen gap FA equals 360 degrees plus gap BC, at least
420 degrees, while all three are below 135 degrees. This
contradiction proves the theorem.

