# A strip and a perimeter bound exclude P₄ plus P₂

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, take nine strict
hull vertices and fifteen spokes at the second length from
exactly six centers. The diameter graph induced by those six
centers cannot be a four-vertex path and a disjoint edge.
This removes the three rows with edges 02,03,14,25 in the
[1435 table](../n19-h9-six-center-fifteen-spoke-twelve-types-1435/theorem.md),
covering 340+192+267 of its labels. The proof below uses
a fresh, larger graph enumeration. There is no prescribed
count of second-length hull pairs.

## Local setup

Normalize the second length to one; denote the diameter by
D and the minimum by m. Write H for the nine hull vertices,
A for the diameter-active ones, C for the centers, Z=H−A,
z=|Z|, and I for the other ten sites. A spoke is a unit
pair from H to I. Use the setup of
[1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
and 1435. There are six positive arcs in center order on the
intersection K of the closed unit disks centered at C. All ten
I-sites are supported: five singles on open arcs and five
occupied junctions, leaving one vacancy (the gap). I-pairs
are below one. The polygon J on I∪Z is strictly convex:
its I-sites are exposed by their disks and Z-sites globally.
Its diameter is at most one since pairs touching an inactive
or non-hull site cannot be diameters. Thus (10+z)m≤π.

Use cyclic hull labels 0,...,8. The checker takes H−C={0,u,v}
with u≤v−u≤9−v by rotation and reflection. As in 1435
it enumerates all simple diameter graphs with the centers
active, disjoint diameters crossing, at most two partners
in C per vertex and no center intermediate in a diameter
fan. Use the degree sequence 1,1,1,1,2,2 on C with its
two internal vertices adjacent, as required.

Write N(i) for all diameter partners, S(i)=N(i)∩C, B
for the pivots (two center partners), U for the pivots
whose center-partner pair (flank) has an occupied junction.
The checker verifies:

* no diameter triangle or four-cycle; a center on each open
  hull chain of every diameter;
* the two centers of each flank consecutive in center order.
  Each flank has a disjoint noncrossing diameter against
  which at least one diagonal is not a diameter. Thus the
  flank is shorter than one by strict diagonal sum;
* for every choice of gap, U includes a center.

For a pivot with flank length x the least possible distance
to the intersection of the two flank disks is
```
             w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4),
```
uniquely at the nearer junction, as in 1435. At any pivot in
U, m≤w(x)<w(1) by strict increase, hence
```
             p=D²−1>m²+sqrt(3)m,         D>1+.86m.              (1)
```

## The four diameter directions

Denote the induced path by E,O,R,F in that order. Write x
for RE and y for OF, with angles β=2 asin(x/(2D)) at O
and γ=2 asin(y/(2D)) at R. In coordinates O=(0,0), R=(D,0)
put
```
        E=D(cos β,sin β),       F=R+D(−cos γ,sin γ).
```
They are on the same side of OR by crossing of OE and RF.
In particular 0<β,γ<π/3. Write g=2 acos(1/D). The separate
diameter crosses each of OE,OR,RF, and its angle oriented
upwards lies between β and π−γ. Indeed its lower endpoint
is between O and R in hull order on the side away from E,F,
hence below the two sloped lines by convexity; its upper
endpoint is above both by crossing.

Between the separate diameter and any path diameter the
smaller line angle is at least g: orient the vectors to this
angle and add them; the norm of the sum is at most two by
the cross lengths (none at D). The four successive angular
gaps modulo π are therefore β,γ and two gaps at least g.
Also the two outer path diameters have smaller line angle
at least 2 acos((D+1)/(2D)) by the same vector sum, allowing
one diameter cross length. Thus
```
   2 acos((D+1)/(2D)) ≤ β+γ ≤ π−2g.
```
In particular D<1.2: at 1.2 the inequality already fails
since 2(5/6)²−1 < sqrt(1−(11/12)²), and both angular lower
bounds increase with D. Now (1) implies m<.23 by w(1).

Expanding EF²≤1 in these coordinates gives
```
 p ≤ 2xy cos((β+γ)/2),                 xy ≥ D(D−1) = r₀.       (2)
```
By concavity of sine,
```
 (x+y)/2 ≤ 2D sin((π−2g)/4) = sqrt(2)(1−sqrt(p)) = h.          (3)
```
There is a useful perimeter consequence. The difference body
of the center polygon with itself contains the four diameter
vectors and their negatives. They lie on the D-circle and
have successive angular gaps as above, repeated twice.
Perimeter is monotone under convex inclusion and the
difference body has twice the perimeter, by integrating
support functions. Hence
```
   per(C) ≥ x+y+4D sin(g/2) ≥ 2 sqrt(r₀)+4 sqrt(p).             (4)
```

## The gap cannot subsidize an extra minimum

The local tests of 1435 hold with (1), the graph checks
above and D+m<sqrt(3). In particular:

* The set M of minima within A is a subset of the hull
  sides with identical singleton diameter neighborhoods.
* Each vertex of A has at most one mixed minimum (to J).
  These minima form a matching: for the I targets this is
  [1434, part 2](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
  with D<1.2 and the two open-chain checks; for Z targets
  use the inactive-neighbor argument in 1435, which also
  gives adjacency in H.
* Minima within J involving I are sides by the supporting
  normal test. By [1424](../short-cap-minimum-insertion-diagonals-1424/theorem.md)
  an insertion in any nongap side of I cannot have a minimum
  diagonal to another insertion. Thus a minimum diagonal
  requires three insertions in the gap slot; only the outer
  two could give it.

Let L count J-sides longer than m and d count its minimum
diagonals. In fact d≤L. Otherwise z=3, d=1, L=0. Write
X,T,W,T',Y in polygon order through that slot. By TT'=m
we have XY≤3m. Choose supporting unit normals at X,Y
from the gap centers. Their difference in norm is at most
1+3m≤1+3π/13<sqrt(3) since the centers are consecutive,
so not at D. The shorter turn between the normals is below
120 degrees. The corresponding polygon chain has all its
edge directions in that sector rotated through a right
angle, by convexity. If it contains W, angle TWT' exceeds
60 degrees, impossible at TT'=m. Otherwise it consists of
the nine other I-steps. Projecting onto the sector bisector
gives XY>9m/2, also impossible.

Let R₀⊆A be the vertices having mixed minima. Since at least
twenty pairs occur at m,
```
     L−d ≤ |M|−1−|A−R₀| = cap.
```
Thus M is nonempty. The checker finds no candidate M-pair
when z=3, so henceforth d=0 and L≤cap.

## Linked pairs with an inactive endpoint

Here is a local side lemma needed for the count. Suppose
AB' is in M, with common diameter partner P in C. Suppose
A and B' (using A locally for a vertex) have mixed neighbors
T,X respectively. Every neighbor in I is a single on the
P arc by the leaf conclusion of 1434. Every neighbor in Z
is a hull neighbor of the corresponding leaf. We show that
TX is a side of J, even with inactive sites.

Use temporary units of m and coordinates
```
       A=(0,0),    B'=(1,0),    P=(1/2,−sqrt(D²−m²/4)/m).
```
By (1) the square root exceeds 1+sqrt(3)m/2. Thus all of
J, being in P's unit disk in original units, lies strictly
below height −sqrt(3)/2. Write
```
        T=(−s,−c),      X=(1+t,−b),
        s²+c²=t²+b²=1,     c,b>sqrt(3)/2.
```
Then |s|,|t|<1/2, and the slope of TX has absolute value
below 1/sqrt(3). Indeed |c−b|≤|s+t|/sqrt(3) by the
derivative of sqrt(1−u²) between −s and t. If s+t<0,
use also |c−b|≤|s−t|/sqrt(3) by evenness and
|s−t|≤1−|s+t|.

Suppose a J-vertex W is strictly above line TX.
It lies horizontally between T and X. To see this at
the left end, if T is on P's circle, its tangent there
has slope strictly greater than that of TX: T lies above
P and X is strictly below the tangent line. W must likewise
lie below that line, hence cannot be above TX to the left
of T.
If T is inactive, the supporting line TA of H requires
```
        c(W_x−T_x) ≥ s(W_y−T_y).
```
For W_x<T_x this forces |W_y−T_y|>sqrt(3)|W_x−T_x|,
so W above TX would have to be higher than T by at least
sqrt(3)/2 using TW≥1. This is impossible. Equality in
horizontal coordinate is likewise impossible. The right
end is symmetric.

Put a=max(b,c)−sqrt(3)/2>0. Such a W would have height
between −max(b,c) and −sqrt(3)/2. The two horizontal
steps to W and then to X total at least 2 sqrt(1−a²),
but
```
  1+s+t ≤ 1.5+sqrt(1−max(b,c)²)
        ≤ 2−sqrt(3)a < 2 sqrt(1−a²),
```
by the tangent bound and 0<a<.14. Hence TX is a side.

Return to original units. Both T,X cannot be inactive.
For detail, if T is inactive the direction PT lies strictly
inside P's arc, by the local projection argument of
[1397](../n19-h9-sixteen-spoke-seven-center-one-inactive-strict-cone-1397/theorem.md).
Here the ray PA meets the open arc: all other centers are
within one of A, and for any other diameter partner Q of P
the unit projection has squared distance (D−1)²+AQ²/D<1
to Q. For PQ≤1 use segment convexity (and D−1<1 for
Q=A). Both adjacent centers are within one of P and A.
The angular margins to the arc ends are therefore at least
π/3−acos(D/2) by the disk margin in 1434. Their sines
are at least (D−1)/sqrt(3)>m/(2D), whereas the acute
or zero angle APT has sine below m/(2D) by angle ATP>150
degrees and the sine rule.

Any globally exposing normal at T is within 90 degrees of
T−P and more than 60 degrees from T−P: it must project
A−T negatively and this vector is within 30 degrees of T−P.
It thus points to the side of PT away from PA. The arc
endpoint on that side must be vacant. Indeed an occupied
endpoint E₀ would satisfy AE₀≤1 and hence angle APE₀ at
most acos(D/2)<60 degrees. Also angle APT is at most
asin(m/(2D))<7 degrees. Both directions PE₀,PT are on
the same short P arc, so its offset from PT would be less
than 67 degrees, below twice the normal angle. E₀ would
then project farther than T.
If X were also inactive it would require the other endpoint
vacant: the hull order T,A,B',X places PT and PX outside
the rays PA,PB' on opposite sides in the hull angle at P.
There is only one gap.

Two consequences give the side charges in the checker:

1. When both T,X are in I, TX=m implies w(m)=m. Indeed
   A−T=B'−X by the equal-sided quadrilateral (A,X have
   distinct intersections B',T of their radius-m circles).
   The two parallel chords of length m have a common
   perpendicular bisector through P. Both chords are on
   the same side of P by AT=m<1.
2. Suppose w(x)=m with x>2m. Then TX>m in all cases.
   For one inactive T and supported X, equality would give
   the same vector identity. Take direction PA as zero,
   measuring positively toward PB', at angle
   δ=2 asin(m/(2D)). The direction of A−T is positive:
   PT is strictly on the other side of PA from PB' by hull
   order. Also its angle from PA is at most ω=asin(x/(2D)),
   since
   ```
   (D²+m²−PT²)/(2Dm) ≥ (p+m²)/(2Dm) = cos ω
   ```
   by w(x)=m. But B'−X has direction δ±ω since PX=1.
   Neither value lies in (0,ω], as x>2m gives ω>δ.
   The both-supported case already follows from 1.

Distinct pairs give distinct sides by injectivity of
mixed minima. This avoids charging through unknown slots.

## The finite test

For each graph and gap use all nonempty M subsets of the
candidate sides and all miss sets A−R₀ giving nonnegative
cap. Put X₀=U∩R₀. Every pivot in X₀ must attain m at
its own junction, since that junction is occupied and
uniquely nearest in the two disks. Thus all of X₀ have
the same flank length x with w(x)=m. If a flank of U
belongs to M, w(m)≥m forces every X₀ flank into M.

Try every partial matching to Z from R₀−U using hull sides.
All other members of R₀ must go to I. They need a center
partner: the leaf condition was shown in 1434, and by the
support test in 1435 any other support at a nonleaf would
be adjacent at D to every diameter partner, giving a
four-cycle. Thus every member going to I outside X₀ needs
one of the five singles: it has either one center partner
or the two at the missing junction.

* If some X₀ flank is not in M, count those pairs of M
  whose two mixed neighbors are in I. Each charges a side
  by consequence 1, since w(x)=m and x>m.
* If both center pivots are in R₀ and one is in X₀, name
  the latter O (interchanging labels if needed). Now w(x)=m
  and w(y)≤m, since the other pivot also has a mixed
  neighbor in K even if its junction is vacant. Thus x≥y,
  so (2) gives
  ```
      x≥sqrt(D(D−1))>2m
  ```
  using .86(1+.86m)>4m for m<.23. Charge every pair of M
  with both leaves in R₀ and common partner in C by
  consequence 2.

Test each charge separately against cap. Of the 4,638
graph-gap labels before minimum tests the checker obtains
465 surviving assignments (not 465 distinct labels).
Every one has both center pivots in R₀ with at least one
in X₀ and cap=0. Thus L=0. Also
```
                     z+|C−R₀| ≤ 1.
```
Any missed center has an M-neighbor in R₀.

## The perimeter contradiction

The perimeter of J is now (10+z)m. Each center has distance
at most m to J, except possibly one missed center at distance
at most 2m by its M-neighbor. On a vertex normal interval
of the center polygon of angular width 2a, the integrated
support-function excess over J is at most 2l sin a when
that vertex is within l of J. Indeed subtract the dot product
of a fixed approximating point with the unit normal, and
integrate the normal vector. The six half-widths sum to π.
If no center is missed, concavity gives per(C)≤per(J)+6m≤17m.
If one is missed, then z=0. With a its half-width, the excess
divided by m is at most
```
 4 sin a + 2(π−a) ≤ 2 sqrt(3) + 4π/3 < 7.66,
```
by the tangent at π/3. Thus in either case per(C)≤17.66m.

Combine (2)–(4) and w(x)=m:
```
 r₀ ≤ h²,      x ≤ u=min(1,h+sqrt(h²−r₀)),
 2 sqrt(r₀)+4 sqrt(p) ≤ 17.66 w(u).                           (5)
```
The second bound follows from x+y≤2h and xy≥r₀.
For D≤1.01 the last inequality is impossible already from
4 sqrt(p)>17.66(D−1)/.86 and (1) applied to m (or directly
from w(u)≤w(1)<(D−1)/.86).

For 1.01≤D≤1.2 the checker covers 1,900 closed bins of
width 1/10000. At each left endpoint round the square roots
of p,r₀ down in units of 10^(−10); round h up, using that
it decreases in D, and bound u upward at that end. Discard
bins with the upper h² below the lower r₀. Evaluate 2w at
the right D and the upper u since w increases in both,
rounding the first radical up and the subtracted one down.
Each remaining bin satisfies
```
     100 · lower(2 sqrt(r₀)+4 sqrt(p)) > 883 · upper(2w(u)).
```
This contradicts (5), finishing the exclusion.

Run `python3 verify.py` with assertions enabled. All bin
rounding is by integer arithmetic including integer square
roots. Neither mark enumeration nor a realizability
assumption on the surviving assignments is used.
