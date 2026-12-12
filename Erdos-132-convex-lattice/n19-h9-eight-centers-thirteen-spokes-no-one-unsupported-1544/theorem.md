# A ten-contact polygon after adjoining the noncenter

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict hull
vertices, eight centers and thirteen spokes, exactly **one**
unsupported nonvertex is impossible. This removes just the
one-unsupported row of
[1538](../n19-h9-eight-centers-weak-gap-at-most-three-junctions-1538/theorem.md).

Suppose that row occurs. By
[1540](../n19-h9-eight-centers-thirteen-spokes-one-unsupported-inactive-noncenter-1540/theorem.md)
the noncenter T=8 in cyclic strict hull H=0,…,8 is inactive.
Write C={0,…,7} for the centers, G for the diameter graph,
N for its neighborhoods. Normalize the second length to one.
There are seven low lengths in [1/128,1), diameter D, minimum m,
at least seven and at most ten unit hull pairs (marks). Write
Y for the nine supported nonvertices, Z for the unsupported
one, and I=Y union {T}. There are four occupied junctions of
successive center arcs among Y and five singles. Use the strict
gap of 1538:

    m < w(1),     w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).

The local geometry and initial bounds from
[1504](../n19-h9-eight-centers-fourteen-spokes-no-two-unsupported-1504/theorem.md)
and [1508](../n19-h9-eight-centers-fourteen-spokes-all-supported-1508/theorem.md)
apply: all centers are active, disjoint diameters cross, every
open hull chain of a diameter contains a center, there is no
diameter triangle or four-cycle, D<1.155 and m<.176. A pivot
is a vertex with two diameter partners; these are consecutive
centers and their chord (flank) has length below one. No vertex
has more partners since there can be no intermediate center
in a diameter fan. T belongs to the intersection K of the
eight center unit disks. All pairs of I are low since T
has no unit contact to a nonvertex.

## Minimum pairs and the direction bound

By [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md),
Z has at most three minimum neighbors even counting T. Among
the others, let M be the minimum pairs within C, L those from
C to I and R those within I. The local rules of 1504 and
1508 give:

* M consists of eligible hinges: hull sides with identical
  singleton diameter neighborhoods. There are at most two.
* L is a matching. The strict cone limits each center to one
  target; injectivity on Y follows from 1434 and at T by
  the inward-semicircle test of 1504.
* I is a strictly convex ten-site polygon, all minimum pairs
  in it being sides. This uses the nine exposed Y sites and
  global extremality of T, as in 1508, not that T is marked.

Consequently

    |M|+|L|+|R| ≥ 17.

Some mixed minimum goes to Y, so m≥D−1 by comparison with
a diameter partner.

We improve the common bound to **D<1.144**. The checker
below verifies on the 65 inactive-T graphs that G on C is
a union of paths with either all orders even or orders
(2,3,3) or (3,5). Orient two disjoint diameter vectors
to make their acute or right angle. Their sum is a sum of
two vectors joining opposite endpoints. If no diameter
connects the two pairs, both joining vectors have length
at most one; otherwise at most one can have length D,
by the absence of a four-cycle. Thus the unoriented line
angle is at least

    δ=2 acos(1/D)  without a connector,
    ε=2 acos((D+1)/(2D))  in general.

Suppose D≥1.144. Then δ>1.013 and ε>.712 radians by
cos x≥1−x²/2+x⁴/24−x⁶/720 at half these bounds.
Order the selected directions cyclically modulo π.
Each consecutive gap is at least its line angle.

* With all orders even, use a four-edge perfect matching.
  At most three other edges of G can connect pairs of
  these four edges. The gaps sum to at least δ+3ε>22/7.
* For (3,5) use both edges of the three-path and the first
  and last edges of the five-path. For (2,3,3) use both
  edges of one three-path and one edge of each remaining
  component. Only the two incident edges can fail the
  δ bound. Their line angle is at least m/D, by the
  flank chord at the pivot and angle below π/3. Thus
  the gaps sum to at least 3δ+(1−1/D)>22/7.

Both are impossible. Since w(1) increases with D and
D/w(1) decreases (differentiate), the bound at 1.144
gives 1/m>6 and D/m>7. Minimum paths must have at
least eight edges across a diameter, seven across a unit.

All ten polygon sides cannot be minimum: any matched center
has a contact within five steps of its target on the cycle,
giving at most six steps across a unit. Nor can nine sides
be minimum if all eight centers are matched. In the resulting
path indexed 0 to 9, at least one of positions 4,5 is in Y,
within five steps of the target of its support. Therefore
M is nonempty and |L|≥8−|M|.

## Promoting T to a contact

For every graph with an eligible hinge, the checker finds
**no** complete seven-to-ten-mark set leaving T unmarked.
The mark tests are the diagonal and radial rules of 1504:
disjoint noncrossing mark and diameter require both diagonals
to be diameters; two such marks require at least one. Only T
may be an intermediate mark neighbor in the ordered list of
diameter and mark neighbors at a vertex. If T has multiple
marks, they must be a consecutive center pair since T belongs
to K. No specific vacancy is required in this preliminary
test.

Thus T is a true site on the boundary of K. For q=1,2 marks
incident to T, I now has 3+q junction sites and 7−q singles,
with 5−q vacancies. These counts refer to I only: T does not
contribute a spoke to the original thirteen. Regard T as a
supported target, with its actual support set equal to its
mark partners. Each such center also has a contact in Y.

Here are the transferred rules used with this augmented set:

1. Every support of a mixed target is a diameter partner
   of its source. For Y this is the 1434 leaf and four-cycle
   argument; for T use the marked inactive insertion proof
   of 1508 (the projection and support tests use the center
   disks and a contact in Y for each intervening center).
   If a pivot has occupied flank, now including T, its
   only possible target is that junction. Indeed the
   nearest point of the two partner disks is unique and
   at distance w(h) for flank h. Hence w(h)≥m for occupied
   pivots and w(h)≤m for mixed pivots. If an occupied flank
   is in M, then m≤w(m), and any mixed pivot must have
   h=m and use its junction. In particular its flank lies
   in M.
2. When an occupied flank belongs to M and there are just
   two pivots in the graphs retained, the checker verifies
   profile (2,3,3). In this profile D<1.14 by the packing
   argument of
   [1537](../n19-h9-eight-centers-full-support-weak-gap-1537/theorem.md):
   select all five directions, with at least three gaps
   ≥δ and the other two ≥m/D. This only needs the two
   flank lengths at least m, not that both are minimum.
   Now m≤w(m)≤(D−1)/sqrt(1−m²/4)<1.01(D−1) by
   rationalization. Thus 1/m>7 and D/m>8, so require
   nine edges across a diameter and eight across a unit.
3. Use the local span tests of 1504 on I. The boundary
   portion between consecutive sites cannot cross two
   vacant junctions since every center has a contact.
   A minimum side traces a short normal turn below 90°
   by D+m<sqrt(2), so its constituent chords are at
   most m. An arc with r singles touches r+1 sides;
   a side crossing a vacancy touches both arcs. If all
   these sides were minimum the span would be at most
   (r+1)·2 asin(m/2). The inequalities of 1504 require
   at least one missing minimum side touching the arc
   at i in each of the following cases, calling a
   nonpivot partner loose:
   * r=0 and i has a loose partner, or r=0 and i is an
     occupied pivot with a pivot partner used by L;
   * r=1 and i is an occupied pivot with either two loose
     partners or a loose partner and a pivot partner
     used by L.

   These depend only on the local arc endpoints, the
   preceding w comparisons, D≤1+m, D<1.19656 and the
   strict gap. They count actual contacts on K whether
   in Y or at T; every supporting or partner center
   in these tests is in C.

## Replay and hinge certificates

Run Python 3.10+ with assertions enabled:

    python3 -B scan.py | diff -u receipt.txt -

Generate increasing diameter lists as in 1504, requiring
each center active, no more than two center partners per
vertex, the crossing rule and inactive T. Among the 65
graphs, 30 admit at least one eligible hinge. For each
q and each layout of I, label the sites 9 through 18 in
boundary order, with the singles at i before its outgoing
junction. T still has label 8 in hull masks but is now a
member of 9 through 18 in the minimum graph, **not** an
additional vertex. It suffices that a site has exactly
the required support set and its supports have other
contacts. No later test depends on which of several singles
at the same center is T.

For each compatible layout choose nonempty hinge subsets
M, mixed matchings L and side subsets R meeting the counts.
Apply spans and minimum path lengths in M union L union R,
first for diameters and all contacts in I, then also for
the marks within C. The 5,230,740 trials leave 1,373,668
after spans, 43,169 after the first path test and 4,570
assignments with full mark sets after the second.

Each remaining assignment has an ordered word UVQFP in
C, up to reflection, with precisely UQ, UF, VP diameters
and UP, VF marks among those letters. The QF junction X
is the target of U and QF=UX=m. There is a second
junction at UV (2,974 hinge calls) or FP (1,596 opposite
calls). These are exactly the hinge chart of 1504 and the
opposite chart of 1508. The two junction sites are distinct,
mutually low and low to every letter outside their respective
supports. This applies also if one is T; all five measured
hull letters are centers. The same bounds hold: m<.176,
p=D²−1<.335 and p=m²+2m sqrt(1−m²/4)>2m≥1/64.
Thus those exact charts exclude every call without any
new numerical search.

With --ledger the program prints G, marks, vacancies in I,
single centers, M, L, R, diameter path threshold, chart
and UVQFP. Edge strings use digit pairs. The ledger reports
necessary assignments, not realizable figures.
