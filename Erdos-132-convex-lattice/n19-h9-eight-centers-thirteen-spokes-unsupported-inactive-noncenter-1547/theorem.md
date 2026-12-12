# Every unsupported row forces an inactive noncenter at thirteen spokes

**Theorem.** In an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 with nine strict hull
vertices, eight centers and thirteen spokes, if any
nonvertex is unsupported then the single noncenter
hull vertex T has no diameter partner.

By [1538](../n19-h9-eight-centers-weak-gap-at-most-three-junctions-1538/theorem.md)
and [1544](../n19-h9-eight-centers-thirteen-spokes-no-one-unsupported-1544/theorem.md)
the number t of unsupported nonvertices is then two or
three. This note excludes active T only. It leaves the
inactive cases and the fully supported weak gap open.

## Necessary assignments

Assume T active. Label the cyclic strict hull H=0,…,8
with centers C=0,…,7 and T=8. Normalize the second
length to one. In the diameter graph G every vertex
is active; N(i) denotes the partners of i. Use U for
the complete set of unit hull pairs (marks), of size
7 through 10. All distances between nonvertices are
low (below one); there are seven low lengths. The
supported nonvertices Y have size 10−t. In the
intersection of the unit disks at C they occupy
3+t junctions of consecutive center arcs and 7−2t
single sites on open arcs. The other t nonvertices
form Z. At a pivot (two partners in C), the length h
of the chord between these partners, called the flank,
is below one. Put

    w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4)

for diameter D. By 1538 we have the strict gap m<w(1)
for the minimum m.

Use the local graph and minimum rules of
[1502](../n19-h9-eight-centers-fourteen-spokes-no-three-unsupported-1502/theorem.md),
[1504](../n19-h9-eight-centers-fourteen-spokes-no-two-unsupported-1504/theorem.md)
and [1540](../n19-h9-eight-centers-thirteen-spokes-one-unsupported-inactive-noncenter-1540/theorem.md).
In detail:

* Disjoint diameters cross, no vertex has more than two
  center partners, and only T can be intermediate among
  diameter neighbors in radial order. Neither hull nor
  center sides are diameters. There are no diameter
  triangles or four-cycles. The diameter list gives
  D<1.155, hence m<.176 and D>1+.86m. Exclude the
  nine-cycle by
  [1546](../n19-h9-eight-centers-nine-cycle-at-most-thirteen-spokes-excluded-1546/theorem.md).
* For disjoint noncrossing high edges a mark and diameter
  require both diagonals to be diameters, two marks at
  least one. Only T may be an intermediate marked neighbor
  in the radial list of diameter and mark neighbors. A
  center with sole partner T must have all its mark
  neighbors, if any, in a common vacant junction pair,
  by the disk test in 1504. Eligible hinges are hull
  sides whose endpoints have identical singleton
  neighborhoods. There is at most one for active T with
  seven or more marks by
  [1537](../n19-h9-eight-centers-full-support-weak-gap-1537/theorem.md).
* At most six minimum edges touch Z if t=2, ten if t=3,
  including edges within Z. Indeed each member of Z has
  at most three minimum neighbors in H union Y by
  [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
  and two attaining three cannot be minimum neighbors
  by 1502. Each open hull chain of every diameter contains
  a center, and the angular argument there uses just a
  support per Y-neighbor, not that it is a double.
  With b members attaining three the bound is
  2t+b+binom(t,2)−binom(b,2).
* Write M,L,R for minimum edges within H, from H to Y,
  and within Y. Thus |M|+|L|+|R| is at least 14 or 10,
  respectively. M consists of eligible hinges. L is a
  matching, and each support of its target is a diameter
  partner of its source (leaf projection and four-cycle
  tests). In particular L is nonempty by the bounds on
  M and R, giving D≤1+m. A mixed pivot has w(h)≤m by
  distance to its two partner disks. An occupied pivot
  (its flank junction present in Y) has w(h)≥m, with
  equality necessary for a mixed edge, and then the
  junction is the only possible target. Conversely a
  double target requires its own pivot. If any occupied
  flank belongs to M, then m≤w(m); strict increase of w
  forces every mixed pivot to have flank in M and use
  its junction.
* R consists of polygon sides of Y. Apply exactly the
  two arc-span tests of 1540, without its count for L.
  There are now three or two vacant junctions. A side
  cannot cross two vacancies since every intervening
  center has a contact. A minimum side uses a normal
  turn below 90° from D+m<sqrt(2), so each partial
  chord has length at most m. Thus an arc with r singles
  needs a missing side among the r+1 touching it if its
  span exceeds (r+1)·2 asin(m/2). Call a partner
  loose if not a pivot. Require such a missing side
  for r=0 with a loose partner, or r=0 at an occupied
  pivot with a mixed pivot partner. At r=1 require it
  at an occupied pivot having two loose partners or a
  loose center partner and a mixed center pivot partner.
  These local span bounds use D<1.19656, D≤1+m, the
  strict gap and the w comparisons above. One missing
  side across a vacancy may pay for both arcs.
* In M union L union R paths spanning diameters require
  at least d edges and those spanning units at least
  d−1: use d=7 by the bounds above and d=8 when an
  occupied flank belongs to M, since then
  m≤w(m)≤(D−1)/sqrt(1−m²/4)<1.01(D−1).

## Three local tests without inactive-T assumptions

Denote by X the sources in L using doubles. All these
pivots have the same flank length h, since w(h)=m.
These tests concern only specified incidences, even if
other pivots also have a diameter to T.

**Share.** Two double targets sharing P, with sources
i,j and respective other supports A,B, cannot be joined
in R when A,i,P,j,B are distinct and AB,Aj are not
diameters. These last conditions are tested explicitly
rather than inferred from degrees. This is the local
calculation of
[1462](../n19-h9-nine-centers-fourteen-spokes-no-two-unsupported-1462/theorem.md):
if the targets were m apart, reflection of the two
length-h chords at P gives, for z=AB and u=sqrt(1−h²/4),

    ij=m(1+(m+z/2)/u),      D²−1 ≤ Ai²−Aj² = z·ij ≤ ij.

Indeed each source lies on the bisector of its two
supports at distance m from its target, regardless
of other partners. But (D²−1)/m=m+2u and u>sqrt(3)/2
give m+2u>1+(m+1/2)/u. All supporting letters are
centers, and the inequalities use AB,Aj≤1.

**Rank.** Take a simple diameter path V₀,…,V₄ whose
three internal vertices use doubles, with the path
neighbors exactly their supports, and at least one
third-step chord marked. Require also a side in R
joining any mixed double to a site sharing a support.
Apply the eight-length chain of 1502 with its extension
in 1504. The path has constant absolute turn π−β with
β=2 asin(h/(2D)), all turns of the same sign by
crossing, and h²=D(D−1) by the marked chord. The extra
length in the chain uses just the mixed double and its
shared-support neighbor. Writing a for the distance
from this mixed source to the neighbor, one has

    a²/m² = 2 + m sqrt(1−h²/4) ± h sqrt(1−m²/4).

The flank is the same length h even at a different
mixed double. As in 1502, for ρ=D/(2 cos(β/2)),
k=1−m/ρ the actual low lengths satisfy

    m<a<kh<sqrt(m²+kh²)<h<2h cos β<kD<sqrt(m²+k)<1.

The path endpoints and all three internal vertices are
centers (each is used as a support). No degree of an
outside vertex enters the chain. All its numerical
bounds use D<1.155 and w(h)=m.

**Turn.** Use only mixed vertices with exactly two
diameter partners, both centers. If adjacent such
pivots i,j both use doubles and their third-step
chord is marked, their common flank angle β satisfies
2D cos β=D+1. Indeed the third-step chord has length
D(2 cos β−1), by the same-turn calculation. All other
selected pivots have angles at most β by w. For a
second diameter path a,k,l,b with adjacent selected
pivots, the projections of a−k and l−b on the direction
l−k therefore sum to at least D+1, but their sum vector
is (a−b)+(l−k), of norm at most D+1 since ab is not
a diameter by exclusion of four-cycles. Hence ab is
marked and both angles equal β. The mixed edges must
attain the unique nearest junctions. This is the 1508
turn test with the indicated degree and partner checks
on the two internal vertices of each path.

## Two alternating paths

In either of the following cases, allow also reflection
i↦7−i modulo nine. Write edge sets as digit pairs.

1. G=03 04 14 15 25 26 37 38, U=05 13 16 24 27 36 48,
   and X meets both {0,1,2} and {4,5}. This is impossible
   by the unequal-angle calculation of 1540. Indeed on
   8,3,0,4,1,5,2,6 all third-step chords are marked, so
   the angles alternate 2x,2y,2x,2y,2x,2y. The sixth-step
   chords 82 and 36 have lengths 2DK sin x and 2DK sin y
   with the same positive K=1+2 cos(2x+2y). Since 82 is
   low and 36 marked, x<y. The indicated groups have
   flank angles 2y and 2x respectively, impossible for X.
2. G=03 04 15 16 26 27 37 38, U=05 14 17 25 28 36 48,
   and {1,3} is contained in X. On the diameter path
   8,3,7,2,6,1,5 the third-step chords 82,36,71,25 are
   all marked. Consecutive angles a,b between diameter
   rays are in (0,π/3); the normalized squared third-step
   chord is 3−2 cos a−2 cos b+2 cos(a+b), strictly
   decreasing in either variable by 1540. The signed
   path turns have a common sign by crossing. Thus the
   five angles alternate, in particular ∠837=∠615.
   But the actual flank at 3 is 07: in its fan the
   ray toward 8 lies strictly between those to 7 and 0.
   So ∠037>∠837, contradicting equal flank angles at
   the targeted pivots 3 and 1.

## Census

Run Python 3.10+ with assertions enabled:

    python3 -B scan.py | diff -u receipt.txt -

The diameter generator is that of 1540. Of the 149
active-T graphs the unique nine-edge graph is checked
to be the nine-cycle. For each other graph with at
most one eligible hinge choose all 5−t vacancies
allowing a complete mark set, then all 7−2t single
multisets (every center represented), hinge subsets,
mixed matchings and side sets meeting the budget.
Sites are numbered from 9 in center order, singles
before the outgoing junction. Apply spans, then for
each mark set test minimum paths against all diameters,
marks and spokes. Classify in the order given above.

| t | Trials | After spans | With marks after paths | Share | Rank | Turn | Unequal | Fan |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 802416 | 1684 | 80 | 50 | 4 | 26 | 0 | 0 |
| 3 | 786338 | 1098 | 1046 | 954 | 66 | 4 | 16 | 6 |

With --ledger, each classified trial prints t, G,
vacancies, single centers, U, M, L, R, d, test and
witness. The witnesses are the share path, rank path
plus mixed source and neighbor, both turn paths, or
the sign distinguishing identity from reflection.
No interval charts or unaudited inactive-T counts
are used.
