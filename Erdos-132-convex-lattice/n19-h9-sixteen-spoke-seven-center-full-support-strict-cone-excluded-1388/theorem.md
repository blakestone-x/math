# One missing junction at seven centers: the all-active strict cone is excluded

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, let there be nine
strict hull vertices H, sixteen spokes at the second length,
seven centers C and all ten other sites I supported. Suppose
all nine hull vertices are incident to diameters. Normalize
the second length to one and write D for the diameter and m
for the minimum. Then
```
                         D²−1 ≤ m²+sqrt(3)m.
```
In particular every pair of centers with a common diameter
partner whose flank junction is occupied must have mutual
distance one. We use no exact number of unit hull pairs.
The inactive and nonstrict cases are not excluded.

## One gap, not full occupancy

The contact count of [1360](../n19-h9-three-second-pair-seventeen-spokes-1360/theorem.md)
now gives six doubles and four singles, hence one unoccupied
junction (the gap) in the cyclic intersection of seven center
disks. The ten I-sites form a strict convex polygon in contact
order, all its pairs below one, so m<π/10<.315. Every distance
from I is at most one. At least twenty pairs are needed at m.
We do not use full-occupancy absorption or require a diameter
partner in C at each vertex.

Use the same cyclic diameter graph enumeration as in
[1377](../n19-h9-three-second-pair-seven-center-strict-cone-excluded-1377/theorem.md)
restricted to all nine active vertices. The two noncenters have
labels 0,v with 1≤v≤4 up to symmetry. Disjoint diameters cross
and intermediate diameter neighbors in each radial list cannot
be centers. Write N(i) for the full diameter neighborhood, B
for the pivots with two center partners. As there, the graph
test checks no triangles or four-cycles, each pivot flank joins
consecutive centers, and a pivot with all partners in B has
just two partners. Write U for the pivots whose flank is not
the gap. For i in U with flank length x,
```
 m ≤ w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4),
```
the uniquely attained distance to the two disks, at the occupied
junction. Thus a minimum to I requires that junction and w(x)=m.
All such pivots have equal flank length by strict increase.
This also proves the stated flank consequence of the theorem.

## Counting under the strict cone

Assume p=D²−1>m²+sqrt(3)m. The local cone and projection
arguments of [1342](../n19-h9-two-second-pair-sterile-reduction-1342/theorem.md)
and 1377 apply with this strict inequality, regardless of the gap:

* The actual minima M within H must be hull sides with identical
  singleton diameter neighborhoods. Each hull site has at most
  one mixed minimum (a minimum to I). Two hull sites with a
  common diameter partner cannot share a mixed minimum neighbor
  by the strict 30-degree cone at that neighbor; nor can sites
  at D by 2m<1.
* Within I every minimum is a side by supporting normals.
  Indeed as in 1377 every graph has three disjoint diameters,
  so D<1.37, giving normal difference ≤D+m<sqrt(3).

If r hull sites have no mixed minimum and L I-sides exceed m,
then
```
               20 ≤ |M| + 9−r + 10−L,      L ≤ |M|−1−r.
```
In particular M is nonempty, and we need a mixed minimum since
there are at most nine hull sides. Thus D≤1+m.

For a mixed minimum iY and each support c of Y, the disk margin
estimate (2) of 1342 gives c≠i, ic not in M, and
`c in N(i) union N(v)` for every v in N(i). If ic is not
a diameter, it satisfies a further test:
```
                              ic > 2−D.
```
Indeed choose v in N(i), so cv=D. The angle civ is acute and
vi makes an angle below 30 degrees with Yi at i. Hence
`1=cY²<ic²+m·ic+m²`. But ic≤2−D<1−.86m would make the
right side below one since m<.315. Consequently every disjoint
noncrossing diameter together with ic needs at least one diameter
diagonal by strict diagonal sum. This is the check called
`near`; it does not assert ic is marked.

## Assignment ledger

For each diameter graph, gap and nonempty M among eligible
sides, assign mixed minima, or leave r sites unassigned within
the limit above. For members of U allow only their own junction
or no minimum, even if the support tests are not repeated at
that junction. If any flank in U belongs to M, w(m)≥m, so
allow mixed minima only at flanks in M among members of U.
Other vertices can use any occupied junction or single whose
support set passes all tests, respecting the sharing rules.
Used singles are introduced in order of first use, allowing
repeated centers; remaining singles are initially unspecified.

For regular center losses use only centers with both junctions
occupied, no assigned single, and neither adjacent center at D.
Count a loss if a diameter partner is outside B (Loss 1 of 1377),
or if the center is in U and all its partners are in U with
assigned mixed minima (Loss 2). These arguments are local:
in the first case the two occupied endpoints bound an arc with
the two angular margins of Loss 1; in the second the center
flank is occupied and its two partners have occupied flanks no
longer than its own by w-monotonicity. Their junctions give
both arc endpoints. The bounds D≤1.315 and m<.315 and the
three-edge angle estimate are unchanged. No other junction
is needed. Allow each unspecified single to cancel one loss.
Remaining distinct lost sides cannot exceed |M|−1−r.

## Linked minima

Write θ=2 asin(m/2), b=2 asin(m/(2D)). Take a hull minimum
AB in M with partner P, where the mixed minima AX,BY both
have P among the supporting centers of X,Y. The rays PX,PY
differ from PA,PB respectively by the common angle τ, with
`2τ<b`: angle AXP exceeds 150 degrees by the strict cone,
so sin τ<m/(2D) and τ is acute. Since angle APB=b, the
angular separation of PX,PY is at most b+2τ<2θ. Thus X,Y
are consecutive on P's occupied contact arc in the list of
actual sites, even if a junction elsewhere is missing. Their
separation is at least θ>b, so the two displacements are
outward, one at each end.

If XY=m then AB and XY are parallel equal chords symmetric
about the same bisector, with corresponding ends on the same
side. Hence AX=w(m)=m. So if any pivot in U with a mixed
minimum has its flank outside M, strict increase of w forces
XY>m. Count the resulting side losses separately against
|M|−1−r, not additively with regular-center losses. The sides
charged here are distinct: at a common P no two different
hull sites with that partner can share the same mixed neighbor.
Two different P's cannot support the same pair of sites, since
each pair of centers shares at most one junction.

## The final split fan

After these tests the checker leaves 60 assignments, four with
two hull minima and 56 with three. In each, r=|M|−1, so every
I-side has length m, and all four singles are assigned. The
checker certifies the following further properties.

* Three disjoint diameters have at most one additional diameter
  among their six ends. The smaller line angles therefore have
  lower bounds `2 acos((D+1)/(2D))` once and `2 acos(1/D)`
  twice by adding oriented diameter vectors. Packing modulo π
  gives D<6/5 (at equality `2(5/6)²−1 < sqrt(1−(11/12)²)`),
  whence m<.23.
* Write X₀ for the pivots in U with mixed minima. There is a
  center P with exactly two singles X,Y on its open arc,
  assigned respectively to A,B in N(P) with at least one
  intervening diameter neighbor in the fan at P. Either
  |X₀|≥4 or P is itself in X₀ with |N(P)|−1 pairs of M
  joining members of N(P).

In both cases the common flank length x at X₀ is less than .793.
In the first case the four flanks are distinct sides of the
center polygon (no diameter four-cycle), hence
```
       4x ≤ πD−3m ≤ (22/7)D−3(D−1) < 4(.793).
```
In the second the indicated pairs of M connect the fan: they
are hull sides in a proper subset of the hull cycle, hence form
a forest with the required number of edges. Thus x≤3m<.793
since the fan has at most four vertices.

Now angle APB is at least 2b by the intervening neighbor.
The singles X,Y are consecutive I-sites on P's arc, so angle
XPY=θ. This would require 2b−2τ≤θ. But w(x)=m gives
`p=m²+2m sqrt(1−x²/4)`, so the cosine law at X followed
by the sine rule gives sin τ=mx/(2D).

Put s=m/2, t=s/D. Then
```
 sin(b−θ/2)/t
    = 2 sqrt(1−s²) sqrt(1−t²) − D + 2st
    = 2−D−(s−t)²−(sqrt(1−s²)−sqrt(1−t²))²
    > .793 > x.
```
Indeed s−t<m/12, both square roots exceed .99, and their
difference in magnitude is at most (s−t)m/1.98. The angle
b−θ/2 lies between −π/2 and π/2, so b−θ/2>τ. This is the
contradiction.

Run `python3 verify.py` with assertions enabled. The 746
graphs, 607 initial assignments and 255 surviving the regular
losses are labeled necessary data only. The argument does not
fill the gap or exclude nonstrict configurations.
