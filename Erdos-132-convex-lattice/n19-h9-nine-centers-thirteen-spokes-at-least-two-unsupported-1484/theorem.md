# Thirteen spokes at nine centers need at least two unsupported sites

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose the nine strict hull vertices H
all have spokes at the second-largest length, and there are exactly
thirteen spokes. Then among the other ten sites exactly **two or
three** are unsupported. These alternatives are necessary, not
assertions of realizability.

## Setup and local facts

A spoke joins a member of H to a site outside H; a mark joins two
members of H, in both cases at the second-largest length, normalized
to one. A site outside H is supported if it has at least one spoke.
Write D for the diameter, m for the minimum, and
```
                 w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
```
By [1482](../n19-h9-nine-centers-weak-gap-at-most-two-junctions-1482/theorem.md),
we have at least seven marks, the strict gap m<w(1), and at least
one unsupported site. If t sites are unsupported, then j=3+t of
the 10−t supported sites occupy junctions of the unit disks at H,
with two supports each. The remaining 7−2t are singles with one
support each. Thus t≤3. Suppose t=1, and let Y be the nine
supported sites, four junctions and five singles.

Use the strict-gap local facts in
[1458](../n19-h9-nine-centers-fourteen-spokes-no-one-unsupported-1458/theorem.md),
not its fourteen-spoke count. In the diameter graph G on H each
vertex is a leaf or a pivot (degree two). Disjoint diameter edges
cross, no diameter is a hull side, and each pivot has two consecutive
partners whose pair is its flank, of length h<1. The graph cannot
be three isolated three-vertex paths: the two cyclic possibilities
in 1458 each allow only six marks by the diameter-diagonal test
alone. Hence G has at most one isolated three-vertex path and has
four disjoint diameters inducing at most seven edges, as proved
there. Their direction bound gives D<1.143 and m<w(1)<.163.

Write k for the number of minimum pairs within H, L for the set
of minimum pairs between H and Y, and r for the number of sides
of the strictly convex polygon Y longer than m. We use:

* Each minimum pair within H is a hinge, the pair of leaves of
  an isolated three-vertex path of G. Thus k≤1. Within Y only
  polygon sides can be minimum.
* L is a matching. On an edge iW of L with i in H, every support
  of W is a diameter partner of i. Thus a leaf can use only a
  single on its partner's arc, and a junction used by L must
  be the flank junction of its matched pivot.
* The unsupported site has at most three minimum neighbors in
  H union Y.

These are the local rules of 1458, also stated for supports in
[1462](../n19-h9-nine-centers-fourteen-spokes-no-two-unsupported-1462/theorem.md).
In particular the matching and degree bounds of
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
apply: D<1.2, the gap is strict, both open hull chains of each
diameter contain centers, and G has no triangle or four-cycle.
A triangle would leave an outside edge unable to cross all three
sides; a four-cycle cannot have both disjoint edge pairs crossing.
No count of singles is needed for these rules.

## Counting the ends of a minimum path

There must be at least twenty minimum pairs. Therefore
```
       20 ≤ k + |L| + (9−r) + 3,      9 ≥ |L| ≥ 8+r−k ≥ 7+r.
```
For any iW in L, choose any spoke iZ; such a Z belongs to Y
because all hull vertices are centers. A path from W to Z along
at most five minimum sides of Y would imply
`1=|iZ|≤6m<1`. With r=0 the nine-cycle always gives a path of
at most four sides. With r=1 number the vertices 0 through 8 on
the remaining path. For W at position u we need
`max(u,8−u)≥6`, so only 0,1,2,6,7,8 are available. But L needs
at least eight distinct positions. Thus r≥2, forcing
```
                  r=2,       |L|=9,       k=1.
```

## The isolated hinge needs two different singles

All sites of Y are now used by L. In particular all four occupied
junctions are flanks of four distinct matched pivots. Let A,P,B
be the isolated diameter path with AB=m.

The flank AB is vacant. Otherwise its occupied junction is at
distance w(m) from P, giving m≤w(m). For any other pivot of flank
length h, that flank differs from AB and h>m since k=1. Every
site of Y is in the two unit disks at the ends of this flank, so
its distance from the pivot is at least w(h)>w(m)≥m, impossible
for a matched pivot. Here w is strictly increasing and w(h) is
the nearest distance to the two-disk intersection by the bisector
projection in 1458. There are at least three other matched pivots.

Since the path is isolated, no other pivot has A or B as a
diameter partner. Thus none of the four occupied junctions can
support a spoke from A or B. Each of these two centers must have
a single, and these are different sites. Both singles are used
by L. Their matched hull vertices must each be P, the only
diameter partner of either leaf. This contradicts the matching
property and excludes t=1.

Consequently the possible counts (unsupported, junctions, singles)
are (2,5,3) and (3,6,1). This argument is analytic and uses no
additional interval searches.
