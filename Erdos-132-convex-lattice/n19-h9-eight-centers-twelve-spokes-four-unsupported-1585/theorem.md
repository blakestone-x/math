# Reciprocal mixed pairs and the exposed junction angle

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices, eight centers and twelve spokes, exactly
four nonvertices must be unsupported.

By [1581](../n19-h9-eight-centers-twelve-spokes-two-marks-1581/theorem.md)
the noncenter hull vertex T is inactive in the diameter
graph and doubly marked. By
[1576](../n19-h9-eight-centers-twelve-spokes-support-1576/theorem.md)
there are three or four unsupported sites. The present
proof excludes three, not four.

## Data and local minimum rules

Assume three. Use cyclic labels 0,…,8 for the strict hull,
C=0,…,7 for the centers, T=8, diameter graph G with
neighborhoods N and complete set U of 8–10 marks. Normalize
the second length to one, so marks are unit hull pairs
and spokes unit pairs from the hull to nonvertices.
The seven supported nonvertices occupy five junctions
and two single positions on the intersection K of the
unit disks centered at C. Insert T at its own junction
to form the boundary polygon I: **six junctions and two
singles**. All mutual distances in I are low (below one),
as are all distances from I to nonsupporting centers.
Every center has a contact other than T.

Write D for diameter, m for minimum,
p=D²−1 and w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
Use the minimum budget and local rules of 1576.
At least ten minimum edges remain after removing
the three unsupported sites, since at most ten meet
them even counting minimum pairs to T. These remaining
edges are M within C, L from C to I, R within I.
Here M consists of at most two eligible hinges (hull
sides with identical singleton diameter neighborhoods),
L is a matching and R uses only polygon sides. A source
i of L is called mixed and its target is denoted by Xᵢ.
Every support of Xᵢ belongs to N(i). These rules apply
to the marked T by the insertion argument cited in 1576.

The strict gap m<w(1) holds, so p>m²+sqrt(3)m,
D>1+.86m and m<.176 by the broad bound D<1.155.
The eight sides of I cannot all have length m: use
the enclosing-disk and normal-turn proof of
[1553](../n19-h9-eight-centers-thirteen-spokes-three-unsupported-one-noncenter-mark-1553/theorem.md),
which needs only eight boundary contacts on K, one
support for each, and these D,m bounds. In detail K
contains a disk of radius r=1−D/sqrt(3)>.33. If all
sides are minimum, the short turns between chosen
support normals cover the circle. The midpoint of each
side has projection at least r−m/2 from the disk center
along both normals and every intermediate direction.
Thus I contains the disk of radius r−m/2, impossible
since 2π(r−m/2)>8m. The inequality uses m<.176.
Consequently L is nonempty, giving D≤1+m, and
D<1.144 by the inactive direction bound of 1576.

A pivot is a degree-two vertex of G; its flank is
its two partners, a consecutive center pair. An occupied
pivot has that junction in I. It satisfies w(h)≥m for
flank length h, while a mixed pivot satisfies w(h)≤m.
A pivot both occupied and mixed uses that junction,
called a mixed double. All mixed doubles have common
flank length h by w(h)=m and strict increase.

## Two local obstructions

**Reciprocal pairs.** Suppose i,j,a,b are four different
mixed sources, Xᵢ supported by a, Xⱼ by b, Xₐ by i and
X_b by j. Require ib,ja not diameters. Then Xᵢ,Xⱼ cannot
be minimum neighbors if Xₐ,X_b have a two-step minimum
path between them.

Indeed write u=ij, v=ab. The alleged paths give
u≤3m and v≤4m by triangle inequalities. Since ia=jb=D,
the four-point identity gives

    p ≤ (ia²+jb²−ib²−ja²)/2 = (i−j)·(b−a) ≤ uv.

Using positions as vectors, the projection P=a+(i−a)/D
satisfies D|P−Xᵢ|²=m²−(D−1)²<m²/4 by the strict gap.
Thus i=D Xᵢ−(D−1)a plus an error of norm below
sqrt(D)m/2. Apply this at all four targets, retaining
the correction for distinct supporting centers:

    u < (D+sqrt(D))m + (D−1)v < 2.79m,
    v < (2D+sqrt(D))m + (D−1)u < 3.79m.

Here D<1.144, sqrt(D)<1.07 and we used the crude
bounds first. But (2.79·3.79−1)·.176<sqrt(3),
contradicting p>m²+sqrt(3)m.

**Exposed junction.** Suppose both sides of I at T are
minimum and its two neighbors X,Y are mixed targets,
each sharing a support with T. Then **no mixed double**
can be reached from T in at most three minimum sides.

Use degrees for the angles in this proof. T is not
itself a mixed double: the nearest junction to its pivot
would be strictly inside the triangle of the pivot and
the two supporting centers, contrary to extremality.
Indeed its distance from the flank midpoint on the pivot
side is positive and smaller than the pivot's. Take
a shortest path of k=1,2 or 3 minimum sides from T to
a mixed double. Set

    δ=2 asin(m/2)<11°,     φ=asin(h/2)<30°,

with h the common mixed-double flank. The first inequality
follows, for example, from sin(5.5°)>.088 by the cubic
sine bound. Write A,B for the two supports of T in arc
order, X on arc A before T, Y on arc B after it. Indeed
the shared supports occur on the two different arcs by
the consecutive boundary order. Their normals at T
make a positive turn β=2 asin(AB/2)≤60°, since consecutive
centers are not diameter partners.

The total forward turn of normals on the k-side path
(including the entire endpoint jumps) is at least

    β + kδ + 2φ.

Each side on a single arc contributes δ. If it crosses
a vacancy the jump alone is at least δ by the center
separation m. The final mixed junction contributes 2φ.
To upper-bound the sum, any two endpoint support normals
at any of the path sites differ in norm by at most D+km,
by subtracting their centers and using the path. For
k=1,2,3 respectively these bounds are below

    sqrt(2),   2 sin(52.5°),   sqrt(3),

using D<1.144 and m<.176 (for the middle use
sin(52.5°)>sin(50°)>.75 by the elementary cubic
bound at 50°). Thus the normals lie in a common sector
of width below 90°,105°,120° respectively. Indeed if all
pairwise angular distances are below b≤120°, lift about
one direction: the total span is below 2b≤360°−b, so
the extreme difference is below b. The consecutive jumps
and side turns in this sector have their actual forward
order, reversing orientation if needed. Each junction
jump is shorter than 180°. Each minimum side traces
the short turn between its support normals: their
difference in norm is at most D+m<sqrt(2), and any
intervening site along the short turn would subtend
the minimum chord at more than 90°, by the tangent
sector argument of 1573. The short turn therefore
cannot run the other way around the polygon. This also
covers partial arcs at a vacancy. Hence

    β+2φ+kδ < 90°,105°,120°  respectively,
    β+φ+3δ/2 < 90°.

For the second line take half the first bound plus
β/2+(3−k)δ/2, using β≤60°.

Let i,j be the mixed sources of X,Y respectively.
The vector i−X makes an angle φ with X−A:
its unit projection on that normal is
(D²−1−m²)/(2m)=sqrt(1−h²/4). The same holds for
j−Y at B. The angle between XT and the outward
normal X−A equals 90°+δ/2, so the angle between
XT and Xi is at most 90°+δ/2+φ. The triangle TXi
has TX=Xi=m; hence

    angle XTi ≥ 45°−δ/4−φ/2,

and similarly for YTj. Both deviations are outward.
Explicitly, in counterclockwise order let the normal
at T from A have argument zero, that from B argument
β. Then TX has argument −90°−δ/2, and i−X has
argument −δ±φ, strictly counterclockwise from TX
by less than 180°. Thus Ti is counterclockwise from
TX; analogously Tj is clockwise from TY, of argument
β+90°+δ/2. The counterclockwise span Tj,TY,TX,Ti
is consequently at least

    180°−β−δ + 2(45°−δ/4−φ/2)
      = 270°−β−3δ/2−φ > 180°.

It is below 360° since both deviations are below
90°. All three successive gaps are below 180° and
so is the remaining gap. These four rays cannot
lie in an open semicircle, contradicting that T is
a strict hull vertex. This proves the obstruction.

## Exact incidence replay

Use Python 3.10+ with assertions enabled:

    python3 -B scan.py | diff -u receipt.txt -

The scan combines the occupancy counting of 1576
with the local tests of
[1555](../n19-h9-eight-centers-thirteen-spokes-three-unsupported-two-patterns-1555/theorem.md).
Here the number of contacts of each type in I
is the same as in 1555 but **T is a junction, not
a single**. Generate all 65 inactive-T graphs, then
all 8–10 marks passing the diagonal and radial rules
with T doubly marked to consecutive centers. Select
two vacant junctions and two single centers with
repetition allowed. Require each center represented,
the marked pair of T occupied and its two centers
to have other contacts. Label sites from 9 in arc
order, singles before the outgoing junction; T has
only its junction index in the minimum graph.

Take all eligible hinge subsets M, allowed mixed
matchings L and side sets R meeting the budget.

* Use the occupied and mixed tests of 1576. If an
  occupied flank belongs to M every mixed pivot's
  flank is in M by strict increase of w. Use the
  three side bans there: shared-support mixed targets
  when both are doubles or one is double and the
  shared support is an occupied pivot; and targets
  of a minimum hinge when a mixed pivot's flank is
  outside M. Use both span losses there (zero or
  one single). Their hypotheses are the same strict
  gap, D≤1+m, broad bounds and all centers represented.
  Require minimum paths to have at least eight steps
  across diameters, seven across units, raising both
  by one for profile (2,3,3) with occupied flank in M.
  With one polygon side missing not every center can
  be matched, by the middle of the polygon path as
  in 1576.
* Apply the Hinge, Opposite and Turn tests of 1576,
  Rank of 1553, the eight-vertex regular path, and
  the armP, armQ, single and wing tests of 1555.
  All require only the indicated centers, actual
  contact sites and local marks or minimum edges.
  The path with all third and sixth chords marked
  has at least four ordinary regular-neighbor
  junctions as in 1581. No call uses T as a measured
  center, and its junction is low to every other
  I site and nonsupporting center. No earlier
  perimeter estimate is needed.
* Use the angle-order test of 1555, not its
  single-location test. It compares pivot angles
  to the common mixed-double angle by w; a marked
  third-step chord gives equality between one
  angle and the decreasing threshold of its
  neighbor, a low chord gives strict inequality.
  Reject strict cycles in the resulting order.
  Then apply the two new obstructions.
* The last calls check exactly the ordered path
  hypotheses of 1555. The missing third-step
  chord V₁V₄ with V₁,V₄,V₆ using doubles and the
  missing sixth chord V₀V₆ with an even pivot
  using a double and an odd pivot occupied are
  excluded there by angle comparison. For P35 and
  P44 check both oriented paths, the six center
  marks and the required mixed doubles exactly as
  in 1555. The charts of
  [1558](../n19-h9-eight-centers-thirteen-spokes-full-support-required-1558/theorem.md)
  use only these patterns, 1/128≤m<w(1) and
  1+1/160<D<1.144, not a single at T.

There are 2,972,216 trials after the side bans,
59,372 after spans, 33,694 after initial paths
(diameters and contacts), and 36,606 assignments
with marks after also testing center marks.

| Test | Rejections |
|---|---:|
| Hinge, Opposite | 17206, 7688 |
| Turn, Rank, regular path | 3467, 2764, 288 |
| armP, armQ, single, wing | 2158, 1233, 10, 28 |
| Order | 1264 |
| Reciprocal, exposed | 136, 186 |
| Missing third, sixth | 4, 12 |
| P35, P44 | 76, 86 |

With --ledger each final row gives q,G,U,vacancies,
singles,M,L,R,path threshold and witness. For reciprocal
the witness is i,j,a,b and the intermediate polygon site;
for exposed, T's index, k and the mixed double's source.
All calls close. This leaves the four-unsupported case.
