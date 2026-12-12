# Nine hull vertices require two hull pairs at the second length

**Theorem.** A nineteen-point, exactly-nine-distance counterexample
to Erdős–Pach #132 with nine strict hull vertices would have **at
least two** pairs among those vertices at the second-largest length.
This does not exclude larger hull-pair counts or settle the
nineteen-point problem.

The key is that a shortest pair in the outer layer would have to
span an isolated two-edge diameter path. The middle vertex's contact
arc then loses at least one potential shortest pair in the inner layer,
even when a single extra site subdivides the arc. No classification of
few-distance sets or assumption about the third length is needed.

## Full occupancy

Normalize the second length to 1, write D>1 for the diameter and
m for the minimum, H for the nine strict hull vertices and I for
the ten remaining sites. The planar diameter bound makes D rare,
so every other distance, including 1 and m, occurs at least twenty
times. Farthest sites are strict hull vertices by strict convexity of
disks. Thus D-pairs lie in H; any unit pair touching I has its other
end in H with a diameter neighbor (otherwise the inner site would
be farthest from that end). Call such a unit pair a spoke.

Suppose there is at most one unit pair in H. At least nineteen
spokes are required. Each site of I has at most two spokes by the
[local degree bound](../second-distance-local-degree2-1030/README.md).
In particular at least nine sites have two spokes, and at least
three hull centers have spokes since two circles meet at most twice.

Use the [cyclic contact argument](../n19-nine-h6-cyclic-spokes-1031/README.md)
on just the c hull centers with spokes. The intersection K of their
closed unit disks contains I and has interior: ten collinear sites
would already give at least nine distances within I, which has at
most seven. Each circle contributes a connected arc shorter than
a semicircle by the dot-product constraints. A singleton would be
a spoke endpoint at which at least two other disks were tight (one
other tight circle crosses transversely), contradicting the local
degree bound. The c positive arcs occur in their centers' cyclic
order, since at any arc point the outward normal exposes that center
as unique minimizer among centers. A double contact is a junction.
Hence there are at most 10+c spokes. Equality throughout forces
c=9, all nine junctions occupied, one additional site in the open
part of one arc, and exactly one unit pair in H. All sites in I are
strict vertices of their own convex hull, by the supporting disks;
their cyclic order is inherited from the boundary of K.

Every hull vertex now has a diameter neighbor and at most two, by
the [fan argument](../n19-h6-diameter-fan-1198/theorem.md):
of three neighbors in angular order the middle one cannot have a
spoke. Disjoint diameter edges cross by the strict diagonal-sum
inequality. No diameter is a hull side, since its ends could then
account for at most four active vertices in total. At a degree-two
vertex P its diameter neighbors A,F are consecutive in the hull
order. Indeed a vertex strictly between A,F on the boundary chain
avoiding P could have no diameter meeting or crossing both PA and
PF except to P itself, forbidden by the degree bound.

The perimeter of the convex ten-gon I is at least 10m and at most
π times its diameter (integrate widths over a half turn). Thus
0<m<π/10<63/200. A second bound records the total turning of K.
Write b(z)=2 asin(z/2) for the minor-arc angle with unit-circle
chord z. Then
```
 sum over nine hull sides UV of b(UV)
 + sum over ten inner sides XY of b(XY) = 2π.                (1)
```
The first sum is the turns between the two outward unit normals
at each junction, whose difference has norm UV. The second sum
is the turning along the circular arcs, split at the one extra
contact. This identity with *actual side lengths* uses every
junction being occupied and every inner site supported; we do not
apply it with a missing junction or an unsupported site.

## A small cone at every hull vertex

Since nine is odd, a vertex of diameter degree two exists. Take
any such vertex P and its neighbors A,F. Their shared junction J
is occupied. Put p=D²−1, h=AF≤1. On the perpendicular bisector of
AF the offsets of P,J from its midpoint are
sqrt(D²−h²/4), sqrt(1−h²/4), with the same sign since PJ≤1.
Thus
```
 m ≤ PJ = w(h) = p/(sqrt(D²−h²/4)+sqrt(1−h²/4))
                ≤ w(1) < sqrt(p).
```
The strict inequality follows from the product of the difference
and sum of the two offsets at h=1. In particular mD<p because
the denominator at h=1 exceeds D. The function (p+x²)/(2x)
decreases up to sqrt(p), giving
```
 (p+m²)/(2m) ≥ (p+w(1)²)/(2w(1)) = sqrt(D²−1/4).           (2)
```
If U in H has diameter partner V and UZ=m with VZ≤1, (2) puts
the projection of UV along UZ at least sqrt(D²−1/4). The angle
at U is therefore strictly below 30 degrees. All mixed minimum
neighbors of U meet this condition with the same V; two distinct
ones would be less than m apart. There are at most nine mixed
minimum pairs.

## Minimum pairs within a layer

We recall a normal-direction test. At X,Y in a strictly convex
finite layer with XY=m suppose there are supporting disks containing
the layer, tangent at X,Y respectively, with outward unit normals
u,v satisfying |u−v|<sqrt(3). Then XY is a layer side. Put XY
horizontal, Y on the right. Strict containment in the supporting
half-planes away from tangency gives u_x<0<v_x. Taking angles
α in (π/2,3π/2), β in (−π/2,π/2) for u,v and reflecting across
XY if necessary gives 0<α−β<2π/3. Any layer site above XY would
form base angles with sum at most (α−π/2)+(π/2−β)<2π/3, so
its opposite angle would exceed π/3, impossible for a shortest
side. Hence the line supports the layer.

For H use radius-D disks centered at diameter partners. The normal
difference is at most 1+m/D<sqrt(3). So a minimum pair A,F in H
shares an occupied junction J. In coordinates A=(0,0), F=(m,0),
J=(m/2,l), l=sqrt(1−m²/4), a diameter partner Q of A not also
partnering F would have FQ≤1. Thus (2) gives Q_x≥sqrt(D²−1/4),
|Q_y|≤1/2. But QJ≤1 would require
```
 D² ≤ m Q_x + 2l Q_y ≤ mD + 1 < D².
```
Consequently A and F have identical diameter neighbors. They
cannot share two, since the resulting four-cycle would require
two different pairs of crossing diagonals on four vertices.
Thus A,P,F form an isolated three-vertex diameter path. Each
minimum hull pair uses a distinct such path, so there are at
most three.

If there is no mixed minimum pair, we can already finish.
Minimum edges within I cannot cross, by the diagonal-sum inequality
applied to two crossing shortest diagonals. There are at most
2·10−3=17 edges, and equality would triangulate the ten-gon by
equilateral triangles. Each interior angle would be at most 120
degrees by strict convexity, violating the angle sum. Hence at
most 16+3=19 minimum pairs occur.

Otherwise D≤1+m by a mixed minimum and a diameter partner of its
outer endpoint. For the layer I choose supporting unit disks from
spokes. The normal difference at a minimum pair is at most
D+m≤1+2m<sqrt(3). Therefore every inner minimum pair is one of
the ten consecutive slots in (1).

## Charging a minimum hull pair to a lost slot

Take an isolated path A,P,F as above with AF=m. The unit arc
centered at P has endpoints L,K' shared with the two hull neighbors
S,T of P. Put s=PS, r=PT, so both are at most one. Take P as origin.
The two directions A/D,F/D are strictly inside the arc. Indeed,
for U outside the path, both P,A lie in the closed disk about U
of radius one, by isolation; the open segment lies strictly inside.
For U=A,F the distances from A/D to U are at most m+D−1≤2m<1.
The same holds at F/D.

Define, on the triangle-feasible domain 0<z≤1, 1≤x≤1+z,
```
 M(z,x) = acos(z/2) − acos((z²+x²−1)/(2zx)).
```
At L the angle between PS and PL is acos(s/2); between PS
and either projected direction it is at most
acos((s²+D²−1)/(2sD)) by SA,SF≤1. Thus either projected direction
is at angular distance at least M(s,D) from L. Likewise the other
endpoint gives M(r,D). Both projections are on the short arc and
are separated by 2 asin(m/(2D)), so the whole angle is at least
```
       M(s,D) + M(r,D) + 2 asin(m/(2D)).                    (3)
```

We show (3) exceeds **4 asin(m/2)**. Then even if the additional
inner site splits this arc into two slots, not all its slots can
have length m. Distinct minimum hull pairs use distinct centers
P, so they lose distinct slots. With at most nine mixed pairs
this gives at most 9+10=19 minimum pairs, the contradiction.

### Exact one-variable inequality

From m≤w(m) at P we have D≥d₀=sqrt(1+2ml+m²), with l as above.
For fixed x>1, M(z,x) decreases as z increases. Indeed the
derivative of acos(z/2) is −1/sqrt(4−z²), and the second term
after subtraction contributes
```
 (z²+1−x²)/(z sqrt(4z²x²−(z²+x²−1)²)).
```
When positive it is smaller in magnitude, by squaring and using
4z²x²−(z²+x²−1)²=4z²−(z²+1−x²)².
Also M_x=(x²+1−z²)/(x sqrt(4z²x²−(z²+x²−1)²))≥1/2,
using the equivalent radicand 4x²−(x²+1−z²)².
The absolute x-derivative of 2 asin(m/(2x)) is
m/(x sqrt(x²−m²/4))<1. These comparisons extend continuously
to degenerate endpoints. Thus (3) is bounded below by its value
at D=d₀, with s,r replaced by any valid upper bounds.

For m≤1/4 use s,r≤1. For m≥1/4 we can order the two neighbors
so that s≤49/50, r≤1: if both exceeded z=49/50, (1) and
b(y)≥y+y³/24 would imply
```
        2π > 17/4 + 2z + z³/12 > 44/7,
```
impossible. The bound for b follows by integrating
1/sqrt(1−y²/4)≥1+y²/8 from zero.

The standard-library checker proves the resulting strict inequality
on both closed intervals by comparing
```
 sin(M(s,d₀)+M(1,d₀))/m > sin(4 asin(m/2)−2 asin(m/(2d₀)))/m.
```
This suffices since the right-hand angle is in (0,π/2) and both
margins are nonnegative. To allow the limiting endpoint m=0 in
the computation, write a=z/2, k=(z²+d₀²−1)/(2zd₀),
g=(2l+m)/(d₀+1). Then
```
 (k−a)/m = g(d₀+1−z²)/(2zd₀),
 sin(M(z,d₀))/m = ((k−a)/m)(k+a)/(k sqrt(1−a²)+a sqrt(1−k²)).
```
The right-hand sine is expanded by double angles. Arithmetic
is outward-rounded integer intervals in units of 2^(-44) with
exact integer square roots and positive denominators. Bisection
covers both closed intervals including their common endpoint.
All 102 leaves pass. This is a fresh scalar verification, not a
replay of any previously enumerated incidence rows.

Run with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
