# The noncenter is inactive at twelve or fewer spokes

**Theorem.** In an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 with nine strict hull vertices
and eight centers, suppose there are at most twelve spokes.
The sole noncenter hull vertex T must be inactive in the
diameter graph.

The graph argument first forces exactly twelve spokes and
eight marks if T is active. The weak gap is then excluded
by 1570. The new strict-gap argument checks which local
steps in the nine-center proofs survive deletion of one
center arc. The inactive case is not excluded.

## The active census

Normalize the second length to one and write D for diameter,
m for minimum, e for marks (unit hull pairs) and s for spokes
(unit pairs from the hull to nonvertices). Every other pair
than the diameters, marks and spokes has one of seven low
lengths below one. In particular the ten nonvertices are
pairwise low since a nonvertex cannot be a farthest point
from another nonvertex. Every nondiameter length requires
at least twenty pairs, so e≥20−s≥8. Use the gap terminology

    w(h) = sqrt(D²−h²/4) − sqrt(1−h²/4);
    strict: m<w(1),     weak: m≥w(1).

Label the hull cyclically 0,…,8 with T=8. Suppose all
vertices are diameter-active. Use the incidence rules of
[1537](../n19-h9-eight-centers-full-support-weak-gap-1537/theorem.md)
and [1560](../n19-h9-eight-centers-thirteen-spokes-seven-hull-marks-1560/theorem.md).
Disjoint diameters cross. No vertex has more than two center
partners at D; only T can be intermediate in a radial list
of diameter partners. Disjoint noncrossing diameter and mark
require two diameter diagonals, two such marks at least one.
A neighbor marked in the combined radial list of diameter and
mark neighbors can be intermediate only if it is T. Hence
e≤10: each vertex can have two end marks, and there are at
most two intermediate marks counted by incidence, since T has
at most two mark neighbors.

With Python 3.10+ run

    python3 -B scan.py | diff -u receipt.txt -

The program generates all 149 active graphs in increasing
diameter-edge order, then the mark subsets of sizes 8 through
10 satisfying these tests. There are 46 labels. **Only after
these tests**, forget the location of T by taking the least
graph and mark words over all cyclic relabelings and
reflections. All cases below allow T anywhere. Read digit
pairs in the receipt.

| Row | Diameter graph | Marks | Labels |
|---|---|---|---:|
| Cycle | 04 05 15 16 26 27 37 38 48 | eight or nine step-three chords | 10 |
| F9 | 04 05 15 16 26 27 37 38 | 03 06 14 17 25 28 36 48 | 9 |
| F7 | 04 05 15 16 26 27 38 | 03 06 14 17 25 28 37 48 | 9 |
| F5 | 04 05 15 16 27 38 | 03 06 14 17 26 28 37 48 | 9 |
| F3 | 04 05 16 27 38 | 03 06 15 17 26 28 37 48 | 9 |

The cycle is impossible by
[1546](../n19-h9-eight-centers-nine-cycle-at-most-thirteen-spokes-excluded-1546/theorem.md).
Thus e=8 and s=12. In the unit-disk intersection at the
eight centers, the supported nonvertices Y lie on positive
short arcs in cyclic center order, with either one support
on an open arc or two supports at the junction of consecutive
arcs. Write Z for the t unsupported sites. There are y=10−t
sites in Y, j=2+t occupied junctions and 8−2t singles. In
the weak gap, [1570](../n19-h9-eight-centers-weak-gap-one-junction-1570/theorem.md)
gives j≤1 because e≥8. Thus this gap is impossible.

## Strict gap: long paths

Suppose now the gap is strict. By 1537 full support would
force the weak gap, so 1≤t≤4 and j≥3. At most one junction
is on a pair not consecutive in the full hull (the pair
straddling T). Thus at least **two distinct strict hull
sides** carry nonvertex double contacts.

* On F9, the calculation in
  [1488](../n19-h9-nine-centers-twelve-spokes-p9-excluded-1488/theorem.md)
  uses just the displayed diameters and marks to force the
  seven low squared lengths above .087 in diameter units.
  Its final double-contact test on any strict hull side
  needs only a site inward from that side at the second
  distance to its ends, and gives a smaller squared length.
* On F7, use the two-variable test of
  [1490](../n19-h9-nine-centers-twelve-spokes-p7-edge-excluded-1490/theorem.md).
  This is the identical hull row, hence the identical
  alternating-turn path, completion of vertices 3 and 8,
  and sparse-four diameter bound. The seven low lengths
  are at least 1/256 in diameter units by the same rich
  factor-two bound. Its junction stage tests all pairs
  of ordinary hull sides: their two inward intersections
  are low to each other and to the seven nonsupporting
  vertices apiece, including T. It needs no spoke at T
  and no assumption on the other nonvertices. Thus the
  zero-open replay there applies without modification.

## The two remaining forests

In F5 and F3 deleting vertex 5 leaves the induced matching
04 16 27 38. As in
[1496](../n19-h9-nine-centers-excluded-1496/theorem.md),
the four diameter directions modulo π have mutual separation
at least 2 acos(1/D): orient the two vectors to realize the
smaller angle, and regroup their sum as two nondiameters.
Therefore

    m²+sqrt(3)m < D²−1 ≤ 3−2sqrt(2) < .172,
    D<1.083,    m<.100,    D>1+.86m.

Write M,L,R for minimum edges within the hull, from the
hull to Y, and within Y, respectively, and put
k=|M|, l=|L|, r=y−|R|. Here are the local rules used.
As in [1547](../n19-h9-eight-centers-thirteen-spokes-unsupported-inactive-noncenter-1547/theorem.md)
every diameter has a center on both open hull chains,
there are no diameter triangles or four-cycles, and all
hull vertices have a diameter partner. The strict-gap
projection, minimum and support rules apply with these
bounds on D,m, independently of s.

* M consists only of hinges (leaves with the same sole
  partner). R consists only of sides of the strictly convex
  Y polygon. The minimum edges between hull and nonvertices
  form a matching. All supports of a mixed target in L are
  diameter partners of its source. Thus a mixed double
  (a junction used in L) requires a degree-two pivot whose
  partners are both centers; its flank is their pair, with
  distance h satisfying w(h)=m. Conversely an occupied
  flank with w(h)=m necessarily gives the mixed edge.
  A pivot with T as partner need not have a flank in
  the center list and is **not** used for such a double.
* Consequently in F3, k≤1 and l≤8−2t+1. In F5, k=0
  and l≤8−2t+3. In both cases l≤y.
* By the unsupported-degree and independence arguments of
  [1502](../n19-h9-eight-centers-fourteen-spokes-no-three-unsupported-1502/theorem.md),
  each Z site has at most three minimum neighbors outside Z,
  and two attaining three cannot be minimum neighbors of
  one another. The degree bound uses D≤1.2 and a center on
  each open hull chain of every diameter. Independence uses
  just the proposed pair, each end's three external neighbors
  and at least one support per neighboring Y site, not a
  particular number of Z sites. Every hull neighbor here is
  active, and all nonhull endpoints are within one of each
  center. Equivalently one can use the nonhull-ray proof
  transferred in 1496, since D<1.143, m<.163, D>1+.86m.
  With b sites attaining three, at most
  2t+b+binom(t,2)−binom(b,2) minimum edges touch Z.

Subtracting this last bound from twenty, with
b−binom(b,2)≤1, gives

| t | y | j | Singles | Required k+l+y−r |
|---:|---:|---:|---:|---:|
| 1 | 9 | 3 | 6 | ≥17 |
| 2 | 8 | 4 | 4 | ≥14 |
| 3 | 7 | 5 | 2 | ≥10 |
| 4 | 6 | 6 | 0 | ≥5 |

For t=1,2 there must be a mixed source other than T,
since k+1+y falls short. Its target and some site it
supports cannot be connected in R: otherwise the unit
spoke would span at most y minimum steps and ym<1.
Thus r≥2. But k+l is at most 9 or 7 respectively, giving
totals at most 16 or 13.

## Losing the last arc

A whole arc has no single on it. On the part of the
boundary between consecutive Y sites at most two whole
arcs can occur: every such arc has an occupied endpoint,
since its center has a spoke. If that pair is in R every
whole arc there has chord at most m. Indeed as in 1496
the two support normals differ in norm by at most D+m,
so their shorter turn is below 90°. It must trace the
boundary part without intervening sites, since such a
site would subtend a minimum chord at more than 90°.
Forward chords in the short tangent sector add without
shortening.

As in 1496 a whole arc at a center with a leaf diameter
partner requires its containing side to be absent from R.
The two bounding centers are at most one from that leaf
and from the arc center: no diameter in the table has
hull step one or two. The leaf has only this one diameter
even when it is T. Thus the unit projection toward the
leaf is inside the arc and the angular margins are at
least π/3−acos(D/2). Their full chord exceeds w(1)>m
by the endpoint inequality used in 1496. This needs no
mixed edge. The vertices with a leaf partner before
omitting T are

    F3: 0,1,2,3,6,7,8;     F5: 0,1,2,3,7,8.

At t=3 at least four such whole arcs remain in F3
after omitting T and allowing two singles. Thus r≥2
and k+l+y−r≤1+3+5<10. At t=4 the only arcs escaping
this loss in F3 are 4 and 5, so |R|≤2 and
k+l+|R|≤1+1+2<5.

For F5 use the following additional observation. If
**all three pivots** 0,5,1 use their doubles, then no
such double can have a neighbor in R sharing a support.
Indeed on the path 4,0,5,1,6 both third-step chords are
marked, and all five letters are centers as they occur
as supports. The rank test of 1502 (also 1547), using
only those doubles and that one additional neighboring
site, applies even if the neighbor is a single. The
three flank lengths coincide by w, the common turn
angle β between partner rays satisfies 2D cos β=D+1,
and for ρ=D/(2 cos(β/2)), c=1−m/ρ, flank length h
and distance a from the relevant pivot to the neighbor,
the eight actual low lengths would satisfy

    m<a<ch<sqrt(m²+c h²)<h<2h cos β<cD<sqrt(m²+c)<1.

Its inequalities use D<1.155, valid here.

At t=3 F5 retains at least three whole leaf-partner
arcs, so r≥2. Attaining ten forces r=2 and l=5. The
two singles leave all three pivots using doubles.
In particular the 45 and 56 junctions are occupied.
The first side along arc 5 starting from 45 must be
absent from R by the rank observation, whether it ends
at a single or at 56. It touches only arc 5, not one
of those leaf-partner arcs. Thus r≥3, impossible.

At t=4 all arcs are whole. Every side in R must use
only arcs from 4,5,6. Thus |R|≤3 and l≥2. If pivots
0 and 1 both use doubles, arc 5 runs exactly between
their two targets, and its side is absent by the Share
test of 1547: the five letters 4,0,5,1,6 are distinct,
46 and 41 are not diameters. This test uses no mixed
edge at 5. Thus l=2 with precisely these pivots cannot
reach five. If l=3, at least two sides in R are needed
and arc 5 is again lost, so both arcs 4 and 6 must
individually supply sides in R. This contradicts the
rank observation at 45 or 56.

Finally suppose l=2 uses 5 and just one of 0,1. To
have three sides in R requires arcs 4,5,6 each to
supply a separate side. In particular both 45 and 56
are occupied. Their lengths as hull chords are equal:
on 4,0,5,1,6 the two marked third-step chords have
normalized squared lengths
3−2 cos u−2 cos v+2 cos(u+v) for successive partner
angles (u,v). This expression is symmetric and strictly
decreasing in either argument on (0,π/3)², as in 1490,
so the outer two partner angles agree. Therefore w
on both 45 and 56 equals m, and both pivots 0 and 1
necessarily use doubles. This contradicts l=2.

All strict-gap cases with active T are excluded.
