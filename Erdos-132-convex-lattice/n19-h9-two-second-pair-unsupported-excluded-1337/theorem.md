# A missing inner contact forces repeated turns in the diameter graph

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices H
and two hull pairs at the second length. The row c=9,t=1,j=9 of
the [endpoint reduction](../n19-h9-two-second-pair-endpoint-reduction-1329/theorem.md)
is impossible. That is, all nine centers cannot have spokes with
one unsupported inner site and all nine junctions occupied.
No condition on the position of that unsupported site relative
to the inner convex hull is assumed.

The proof counts the shortest pairs, then uses the forced equality
of several turning angles. The only enumeration here is a short
diagonal test on labeled paths and cycles. In particular, no
six-distance classification or inner-diameter incidence is used.

## Minimum-pair geometry

Use D>1 for the diameter, normalize the second length to 1, and
let m be the minimum. Write J for the nine occupied junctions of
the unit disks at H, and Z for the remaining unsupported site.
Every J site has two spokes, there are no other spokes, and J
is strictly convex, in boundary order. By the perimeter bound
applied to J,
```
                   0 < m < π/9 < 7/20.
```
Every length except D is required to occur at least twenty times.

As in the endpoint reduction, the diameter graph on H has degrees
one or two; no hull side has length D or 1. The two neighbors
of any degree-two vertex are consecutive in hull order, so they
share an occupied junction. There is at least one degree-two
vertex. Thus the small cone argument gives, for p=D²−1,
```
        m ≤ w(h) = sqrt(D²−h²/4) − sqrt(1−h²/4) < w(1),
        p > m²+sqrt(3)m,       mD < p.                       (1)
```
Here h<1 can be the distance between the two neighbors at any
degree-two vertex. We detail the consequences needed with Z
present.

* Any hull vertex U has at most one mixed minimum neighbor Y
  (a site in J or Z). Against any diameter UV, the constraint
  VY≤1 puts UY in an open 30-degree half-angle cone about UV
  by (1) and the decreasing function (p+x²)/(2x) at x≤w(1).
* A shortest pair in H of length m can only be the two ends
  of an isolated three-vertex diameter path. Indeed they have
  a common spoke contact if adjacent, but adjacency is not
  needed: the exclusive-partner projection proof of the endpoint
  reduction applies without change. Its estimates
  2 sqrt(D²−1/4)−m>D and 2D²−mD−D>1 hold with the current bound
  m<7/20. In particular there are at most three such pairs,
  and each hull vertex is on at most one.
* A diameter degree-one vertex U cannot be at distance m from
  a site Y of J. The endpoint test in that reduction gives at
  most one possible actual spoke at Y: with V the diameter
  partner of U, its possible centers are V or a second diameter
  partner of V, which cannot share a spoke. The test uses only
  (1), VY≤1 and the hull incidences, not support of any other
  inner site. In particular U may still be at distance m from Z.

Every pair X,Y in J at distance m is a side of the convex
nine-gon J. Choose a supporting unit disk at each so that the
centers are at distance at most one. This is possible: use
a common center if available, and otherwise the two sets of
two centers cannot have all four cross-distances D (a diameter
four-cycle). The two outward normals differ by at most
1+m<sqrt(3). The [normal test of 1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md)
shows that the line supports J, as claimed.

There are at most five minimum pairs at Z, counting **both**
layers. Directions are separated by at least 60 degrees.
Six would give a regular hexagon of minimum neighbors, with
consecutive sites also at distance m. A hull site on that hexagon
already has a mixed minimum to Z; its two neighbors on the
hexagon would therefore both be in H, impossible since it has
at most one hull minimum. But if all six lie in J, the six
hexagon edges would all be sides of a convex nine-gon, also
impossible.

If there are no mixed minima, the bounds 3+9+5 already suffice.
Henceforth D≤1+m by the triangle inequality at a mixed minimum
and a diameter partner.

## An arc loss and the component count

Each minimum hull pair A,F loses one potential minimum side of J.
Indeed take the middle vertex P of its isolated path. Its unit
arc has no extra site between its two occupied endpoints. As
in 1325 the rays PA,PF meet the unit circle at points strictly
inside that arc: the segments from P to A,F have both ends
in every unit disk centered outside the path by isolation,
and the projected points are within m+D−1≤2m<1 of A,F.
For either endpoint of the arc the corresponding neighboring
center S has PS≤1 and SA,SF≤1. Hence the angle of that arc
is at least
```
     2 M(1,D) + 2 asin(m/(2D)),    M(1,D)=acos(1/2)−acos(D/2).
```
This uses just the margin bound M(PS,D)≥M(1,D) in 1325,
not the full-occupancy turning identity or its scalar check.
The expression is strictly larger than 2 asin(m/2): at D=1
they agree, and for 1≤D≤1+m the derivative 2/sqrt(4−D²)
of the first term exceeds the magnitude m/(D sqrt(D²−m²/4))
of the other derivative. Thus the endpoint chord exceeds m.
Different hull minimum pairs use different arcs, and each arc
corresponds to one side of J. Consequently
```
          number of minimum pairs within H or within J ≤ 9.     (2)
```

A diameter cycle would have to use every vertex: it is odd
by the [diameter crossing proof](../n19-h6-diameter-fan-1198/theorem.md)
and cannot have a disjoint diameter edge. In the absence of
a cycle the graph consists of k paths of order at least two.
Only the 9−2k internal vertices can have a mixed minimum to J.
Adding (2) and at most five pairs at Z gives at most 23−2k,
so k≤1. Thus the only possibilities are a nine-vertex path
or cycle, and in either case there must be at least six mixed
minimum pairs from H to J.

## Equal pivot angles

Label the vertices V₀,...,V₈ in diameter path order, closing
the last edge in the cycle case. Their hull order up to reversal
and rotation is
```
                        0,2,4,6,8,1,3,5,7.
```
Indeed the odd and even runs are each forced by consecutiveness
of the neighbors of internal vertices, and the directions of
the runs agree since V₀V₁ and V₂V₃ cross.

For every degree-two index i put βᵢ=angle Vᵢ₋₁ Vᵢ Vᵢ₊₁,
hᵢ=2D sin(βᵢ/2). In the cycle use indices modulo nine. We have
0<βᵢ<π/3. The junction Xᵢ of the two neighbors of Vᵢ is the
unique closest point to Vᵢ in the intersection of their unit
disks, at distance w(hᵢ). To see this, use the axis from the
midpoint of the neighbors toward Vᵢ. The two disk inequalities
give an axial coordinate at most sqrt(1−hᵢ²/4), with equality
only on that axis, where the near junction lies. Consequently
a mixed minimum from Vᵢ to J requires m=w(hᵢ). As w(h) is
strictly increasing for 0<h<1, the minimum pivot angle β occurs
at least six times. Refer to these smallest angles as ordinary.

For four successive vertices the distance between the first
and last has square
```
         D² − 2hᵢ hᵢ₊₁ cos((βᵢ+βᵢ₊₁)/2),                  (3)
```
where i,i+1 are the internal indices. This follows by taking
the middle diameter horizontal and the first and last vertices
on the same side of it, since the two disjoint diameters cross.
The chord is strictly decreasing in either angle: differentiating
the product of the first sine factor and the cosine leaves a
positive multiple of cos(βᵢ+βᵢ₊₁/2), and similarly at the other
end. Thus a pair of ordinary turns yields a maximal three-step
chord.

The diagonal test leaves only three-step chords as possible
unit hull pairs on the cycle. On the path it also allows
V₀V₈ and V₁V₇. To reproduce, for each candidate nondiameter
edge and every disjoint diameter edge, in the displayed cyclic
order, require either crossing or both diagonals D. This is
necessary since in the noncrossing case the diagonal sum exceeds
D+1. The script checks all 27 cycle and 28 path candidates
individually.

On the cycle at most three exceptional turns remove at most six
of nine ordinary adjacencies, leaving at least three maximal
three-step chords. On the path at most one exceptional turn
removes at most two of six, leaving at least four. The maximal
three-step chord is in either case strictly below one, since it
is a nondiameter and there are just two unit hull pairs. This
excludes the cycle. On the path we must have
```
                        V₀V₈ = V₁V₇ = 1.                    (4)
```

## Ruling out one exceptional pivot

Suppose first that all seven turns on the path are ordinary.
The displayed hull order gives the same orientation to every
successive triple. The path therefore consists of eight equal
steps with a constant signed rotation of magnitude θ=π−β
between steps. Its sites lie on one circle with successive
central rotations of that magnitude, by summing a geometric
progression. Equation (4) gives cos(8θ)=cos(6θ); since
0<θ<π this requires 7θ to be a multiple of π. Then V₇
either coincides with V₀ or is antipodal to it, giving a
distance larger than D since θ<π. Both are impossible.

There is therefore one exceptional turn, leaving exactly six
mixed minima from H to J. Equality is required in (2) because
20=9+6+5. A diameter path of order nine has no isolated path
of order three. Hence **all nine sides of J have length m**.

For 2≤i≤6 the arc about Vᵢ has endpoints Xᵢ₋₁ and Xᵢ₊₁:
its neighboring centers are Vᵢ₋₂,Vᵢ₊₂. The angle of this
arc equals
```
         βᵢ − δ(hᵢ₋₁) − δ(hᵢ₊₁),
         δ(h) = asin(h/2) − asin(h/(2D)).                    (5)
```
Indeed Xᵢ₋₁ lies between Vᵢ₋₁ and the midpoint of Vᵢ,Vᵢ₋₂
on the perpendicular bisector. Thus the ray to Xᵢ₋₁ from Vᵢ
is turned from the ray to Vᵢ₋₁ toward Vᵢ₋₂ by δ(hᵢ₋₁),
by the right triangles at that midpoint. This is toward the
side containing Vᵢ₊₁, by crossing of the disjoint diameters.
At the other end the turn is reversed. The rays cannot swap
order: for the first endpoint, the other endpoint is strictly
inside the disk about Vᵢ₋₂ and must therefore be angularly
closer to VᵢVᵢ₋₂. All these directions lie in the open
semicircle at the strict vertex Vᵢ. Thus the arc angle
is exactly the difference in (5).

The function δ is strictly increasing, by differentiating.
Among indices 2 through 6 there is both an ordinary index
beside the exceptional turn and an ordinary index with two
ordinary neighbors: a single exception spoils at most three
of the five centered triples. Formula (5) gives different
angles there. Their chords cannot both have length m, since
the arcs are shorter than a semicircle. This is the final
contradiction.

## Replay and scope

Run Python 3 with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
```
Only the diagonal test needs a discrete replay. The case with
eight centers and the all-supported case with a missing junction
are not addressed here.
