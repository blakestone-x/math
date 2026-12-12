# Six centers at seven diameter endpoints must induce the matching

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132, suppose there are
nine strict hull vertices, exactly seven diameter endpoints
and six spoke centers. Then the diameter graph induced on
the six centers consists of three disjoint edges.

This excludes the strict gap for a **nonmatching** induced
graph and uses [1672](../n19-h9-seven-active-six-nonmatching-weak-gap-excluded-1672/theorem.md)
for the other gap. It does not exclude the matching or
the entire nine-hull case.

## A forced leaf

Normalize the second-largest length to one; a center is a
hull vertex having a unit contact to a nonvertex. Let A be
the seven diameter endpoints, I the ten nonvertices, X,Y
the two inactive hull vertices and T the sole member of A
not a center. These definitions apply since every center
is a diameter endpoint. Suppose the induced graph is not
the three-edge matching. For diameter D and minimum m,
1672 gives
```
                   D²−1 > m² + sqrt(3)m.                    (1)
```
As in 1672, XY=1, every diameter crosses XY, disjoint
diameters cross and there is no cycle of diameters.
There are at most seven unit pairs of hull vertices.
For j nonvertices with two supports (unit contacts) and
t unsupported ones, 3+t≤j≤4, the upper bound by
[1641](../n19-h9-seven-active-two-vacant-junctions-1641/theorem.md).
In particular t≤1.

By the [no-isolate theorem](../n19-h9-six-centers-diameter-graph-census-1532/theorem.md)
a center U has no diameter partner among centers. That
theorem needs just the six centers, nine hull vertices
and the counterexample setting, not a specific spoke
count. Hence U is a leaf with T as its only partner.

All diameter degrees are at most two. Indeed T has only
center partners, so this holds there by the fan bound
recalled in 1532. If a center P has at least three partners,
every partner intermediate in the angular order is not a
center, and thus must be T. This would give exactly three
partners V,T,W in that order. Then T cannot have any
partner other than P: an edge from T to V or W gives a
triangle, and for any other endpoint the edge would need
to cross both PV and PW. The open chains from P to V
avoiding T and from W to P avoiding T are disjoint, so the
other endpoint cannot be opposite T across both chords.
But T has U as a partner and U is a leaf, impossible.

Thus the diameter paths have sizes 7, 5+2, 4+3 or 3+2+2.
The four-direction estimate of
[1653](../n19-h9-seven-active-four-directions-1653/theorem.md)
uses only those graphs and the inactive pair in part 1,
giving D<8/7 and, in 3+2+2, D²<5/4. Hence by (1)
```
             m<1/6,    and in 3+2+2 even m<1/7,
```
since 1/36+sqrt(3)/6>15/49 and 1/49+sqrt(3)/7>1/4.

## Inactive contacts as intervening normals

**Inactive-contact lemma.** In a finite planar set with
noncollinear strict hull, suppose the two strict hull
vertices outside the diameter graph are X,Y with XY=1
(the second length), and XY crosses every diameter.
Assume (1), D≤4/3 and no diameter triangles or four-cycles.
For the intersection K of **all** closed unit disks at
strict hull vertices, use every nonvertex contact on its
boundary and the contacts Y of the disk at X and X of the
disk at Y. Then minimum pairs between diameter endpoints
and nonvertices form a matching, and a leaf can have a
supported nonvertex minimum neighbor only if its unique
diameter partner is that site's only support. For D≤1.2
each unsupported nonvertex has at most three minimum
neighbors among the diameter endpoints, the supported
nonvertices and X,Y combined.

This is a transfer of
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md).
The hypothesis there of a center on each open chain of
each diameter need not be imposed here. **Every such
chain contains X or Y**, with the opposite inactive site
a unit contact in K.
Indeed X,Y are within one of every site, and the two are
in opposite open chains. In K the vector Y−X at Y is
an outward unit normal belonging to the disk at X, and
likewise at the other end. These normals have their usual
place in the cyclic hull order by the boundary argument
in 1434, whether or not the inactive disks have positive
arcs. The contact is globally strict and all its distances
to nonvertices are below one: otherwise a nonvertex would
be a farthest site from an inactive vertex. No low length
to other hull vertices is needed; their distances to the
contact are at most one, enough for membership in K.

Here are both uses of the substitution. The projection
and partner estimates of 1434 use (1), D≤4/3 and absence
of triangles and four-cycles, not intervening centers.
Write a mixed minimum for a minimum pair joining A to I.
Each active vertex has at most one such neighbor. The
projection L of a leaf i, with partner P, is on the
open disk arc at P (strictly inside every other hull disk)
and within m/2 strictly of any mixed neighbor Z of i.
For a supported mixed neighbor of a leaf, any support R
other than P satisfies PR=D.

* If two active vertices share a mixed neighbor Z, the
  partner estimate in 1434 forces two leaves whose
  partners P,Q form a diameter. Their projections L,L′
  lie strictly within m/2 of Z. Their displayed disk
  normals differ by at most D+m below sqrt(3), so the
  shorter normal turn is below 120°. It includes the
  contact normal of an intervening inactive disk. The
  corresponding site W is the other inactive vertex,
  distinct from Z and both projections (each strictly
  inside that inactive disk). Thus angle LWL′ exceeds
  60° by boundary order, but both rays lie strictly
  within 30° of WZ since WZ≥m, a contradiction.
* If a supported mixed neighbor Z of i has a support
  R distinct from P, take L,Z with normals from P,R.
  Again PR=D and the normal difference is below sqrt(3).
  The intervening inactive contact W is distinct from both
  sites. Now angle LWZ exceeds 60°, whereas LZ<m/2 and
  WZ≥m give an angle below 30°.

Therefore mixed minima form a matching, and a leaf can use
a supported mixed neighbor only at a single supported by
its diameter partner. **In particular our leaf U has no supported mixed minimum.**
Also an unsupported site has at most three minimum
neighbors among A, the supported nonvertices and X,Y
combined when D≤1.2. Indeed
part 3 of 1434 now applies verbatim: it uses the matching
conclusion just verified and D≤1.2, not any further chain
witness. It allows one extra inactive neighbor, and both
are impossible since 2m<XY. This proves the lemma.

In our application all these conditions hold, in particular
D<8/7, and t≤1, so this last bound covers every neighbor
of the possible unsupported site.

## The equality budget

Let B consist of the supported nonvertices together with
X,Y. Count minimum pairs within A, from A to B, and within B.
The estimates of [1646](../n19-h9-seven-active-at-least-six-marks-1646/theorem.md)
apply with the following hypotheses.

* In A the exclusive-partner argument uses (1), D<5/4,
  m<3/10 and no diameter triangles or four-cycles. It
  forces identical singleton partner sets. Since degrees
  are at most two, only the leaves of a three-vertex path
  can give a minimum, and there is room for at most one
  such path (no isolates in A).
* There is no minimum from A to X or Y by the strict cone
  argument there. Indeed for a diameter iP a minimum iX
  would have angle iXY above 90°, using XY=1 and PY≤1;
  this gives iY>1, impossible. Thus at most six minima join
  A to B by the preceding section.
* B is strictly convex by supporting unit disks (use the
  opposite inactive disk for X or Y). At a minimum its
  supporting normals differ by at most D+m below sqrt(3);
  the shorter normal turn is under 120°, forcing the chord
  to be a side, since an intervening site would see it
  under more than 60°. At least one side is longer than
  m: the shorter chain by edge count from X to Y has at
  most six sides and 6m<1. Thus there are at most 11−t
  minima within B.

The planar diameter bound makes the diameter rare, so
there must be at least twenty minima. For t=0 we have at
most 1+6+11=18. For t=1 the upper bound 1+6+10+3=20
requires equality everywhere. In particular all active
vertices except U have a minimum neighbor in B. The
diameter paths have sizes 4+3 or 3+2+2. We have j=4
and hence five singles. In the six-disk intersection
the only slots vacant of nonvertices are those of X,Y,
as shown by insertion in 1672 independently of (1).

## The two path partitions

**4+3.** If T belongs to the three-vertex path, U being
its leaf neighbor would make T the pivot there. Both its
leaves would then lack a supported mixed minimum. Thus
the three-vertex path consists of centers. Its two leaves
are at distance m and occupy consecutive positions in the
center order; their slot is neither of the X,Y slots.
Indeed the leaves lie on the same open chain of XY, and
any intervening active vertex between them on that chain
would need a diameter to their pivot to meet both incident
diameters, impossible. Thus the junction of their disks
is occupied by a nonvertex.

For two diameter partners of a pivot at mutual distance
f≤1 the projection bound of 1672 gives the least possible
distance to their common unit disks as
```
          w(f)=sqrt(D²−f²/4)−sqrt(1−f²/4).
```
At the occupied junction of the three-vertex path this
gives m≤w(m). Each internal vertex of the four-vertex path
has partner separation f>m since the minimum within A is
unique; f≤1 by absence of triangles. Even if one partner
is T, every site of B lies within both disks. Thus its
minimum distance to B is at least w(f)>w(m)≥m. This
contradicts the required mixed minima of both pivots.

**3+2+2.** As in the middle-three argument of
[1655](../n19-h9-seven-active-one-unsupported-weak-gap-1655/theorem.md),
delete the sole longer side of B and number its path
from 0 to 10. Sites at positions 4,5,6 are each within
6m of all B-sites. Since 7m<1, none can be X or Y, and
none can have any support except U: a different support
has a minimum neighbor in B. Thus all three are singles
supported by U. But five of the six leaves have minimum
neighbors in B. These use all five singles, distinctly
and at their respective diameter partners. At most one
can use U since U is a leaf. This final contradiction
proves the theorem.
