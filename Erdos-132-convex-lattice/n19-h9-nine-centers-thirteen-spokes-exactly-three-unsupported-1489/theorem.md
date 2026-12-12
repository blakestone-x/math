# Thirteen spokes at nine centers exclude two unsupported sites

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, suppose all nine strict hull vertices are
centers at the second-largest distance and thirteen spokes occur.
Exactly two unsupported sites are impossible.

This argument does not exclude three unsupported sites, and makes
no assertion for lower spoke counts.

## Minimum count and support rules

Normalize the second-largest length to one. Write H for the nine
strict hull vertices, D for the diameter, m for the minimum and
```
       w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4).
```
A unit pair in H is a mark; a unit pair from H to a site outside H
is a spoke. Each center has a spoke. By
[1482](../n19-h9-nine-centers-weak-gap-at-most-two-junctions-1482/theorem.md),
there are at least seven marks and the strict gap m<w(1) holds.

Suppose exactly two of the ten sites outside H are unsupported,
meaning they have no spokes. The eight supported sites Y lie in
strictly convex order on the boundary of the intersection of the
nine closed unit disks at H. Its positive short arcs occur in center
order. By the spoke count, five sites occupy junctions between
successive arcs, with exactly those two supports, and three are
singles on the open arcs. Each center supports some member of Y.

Use the local geometry of
[1458](../n19-h9-nine-centers-fourteen-spokes-no-one-unsupported-1458/theorem.md)
and [1462](../n19-h9-nine-centers-fourteen-spokes-no-two-unsupported-1462/theorem.md),
not their spoke counts. The diameter graph G on H has degrees
one or two, disjoint edges crossing, no triangle or four-cycle,
and no hull side as an edge. Each degree-two vertex, or pivot, has
two consecutive partners; their pair is its flank, of length below
one. Let X consist of pivots with occupied flank junctions. The two
cyclic graphs of three isolated three-vertex paths allow only six
marks by the diameter-diagonal test in 1458, so are excluded.
Consequently at most one isolated three-vertex path occurs, and
four disjoint diameters induce at most seven diameter edges.
By the sparse-four estimate of 1458 and 1462,
```
                D<1.143,    m<.163,    D/m>7.
```

Write M,L,R for the minimum pairs within H, from H to Y and
within Y respectively. Put k=|M| and r=8−|R|. The strict-gap
minimum rules quoted in 1462 give the following.

* M uses only hinges, the leaf pairs of isolated three-vertex
  paths, so k≤1. R uses only sides of Y. L is a matching.
* Call a hull vertex matched if it occurs in L. For iW in L
  with i in H, every support of W is a diameter partner of i.
  Thus a matched leaf uses a single. A junction used by L must
  be the flank junction of its matched pivot.
* Each unsupported site has at most three minimum neighbors
  in H union Y. Here the hypotheses of
  [1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
  hold: the gap is strict, D<1.2, G has no triangle or four-cycle
  and both open hull chains of each diameter contain centers.

At a pivot of flank length h all sites in Y are at least w(h)
away, by bisector projection onto the two partner disks. Equality
occurs only at their nearer junction. If the flank is occupied
that junction is present, so a matched pivot in X must use it and
w(h)=m. If an occupied flank is in M then w(m)≥m: any matched
pivot must then have a minimum flank and use its occupied junction,
by strict increase of w.

At most seven minimum edges touch the two unsupported sites, even
counting the pair between them. Twenty minimum pairs are needed, so
```
             k+|L|+|R|≥13,        |L|≥5+r−k.
```
For iW in L any spoke iZ requires W and Z at least six steps
apart along minimum sides of Y if connected by such sides:
otherwise 1≤6m is impossible. Thus r=0 is impossible. For r=1
number the path 0 through 7. Only positions 0,1,6,7 can be at
least six steps from another position, while |L|≥5. Therefore
r≥2, k+|L|≥7 and |L|≥6. In particular X is nonempty since
there are only three singles.

## Two incompatible bounds on a mixed flank

We show that the following two features cannot coexist.

1. Two matched pivots are adjacent in G.
2. A matched pivot V in X has flank AB, with A and B both
   matched and their partners U and W in Y joined by an edge
   of R. Thus A,U,W,B form a three-step minimum path.

The pivots in 1 need not include V. Put h=AB. Since w(h)=m
and every matched pivot has disk distance at most m, every
matched pivot has flank length at most h. Its turn (angle
between its diameter rays) is at most β=2 asin(h/(2D)).

Take the three-edge diameter path through the adjacent matched
pivots of 1. The outer two diameters are disjoint by absence
of triangles. Their smaller line angle γ is at most 2β, by
the triangle inequality on directions modulo π. Orient their
vectors to this angle. Their sum has norm 2D cos(γ/2) and can
be written as a sum of two opposite sides of the quadrilateral;
at most one of those sides is a diameter by crossing. Hence
```
       2D cos β ≤ D+1,        h² ≥ D(D−1).
```
Rationalizing w(h), and using
`sqrt(D²−h²/4)≥D sqrt(1−h²/4)`, gives
```
       m=w(h) ≤ (D−1)/sqrt(1−h²/4),
       (h/m)² ≥ (1−h²/4) D/(D−1)
               > (3/4)(1143/143) > (17/7)².
```

On the other hand, the three-step path gives h≤3m. Project
it in the direction from A to B. The unit ray AV has component
h/(2D) in this direction since AV=BV=D. The ray AU makes angle
below 30° with AV by the mixed minimum bound of 1434 (use
UV≤1 and the strict gap). Thus the component of the unit ray
AU is at most h/(2D)+1/2: resolve it along AV and perpendicular
to AV, bounding the perpendicular contribution by sin(30°).
Likewise the unit ray BW has component at most h/(2D)+1/2 in
the direction from B to A. This bounds the forward component
of WB, the last step. Allow the full length m for UW. Therefore
```
             h/m ≤ 2+h/D ≤ 2+3m/D < 17/7,
```
contradicting the first bound.

## Side losses used in the enumeration

A side between two junctions used by L that share a supporting
center is longer than m, by the shared-center lemma of 1462.
It uses only those two actual junctions and their mixed minima.

For a center i with no single on its arc, the entire arc lies
on the boundary portion for one side of Y. Disallow this side
from R in either case:

* i has a diameter partner of degree one;
* i belongs to X and has a diameter partner in X matched by L.

These are the first two arc losses of
[1466](../n19-h9-nine-centers-fourteen-spokes-no-three-unsupported-1466/theorem.md),
with the second restricted to a partner using its own junction.
To justify the transfer in the presence of singles elsewhere,
suppose the side has length m. Choose supporting unit normals
at its two ends. They differ by at most D+m<sqrt(2), so the
shorter normal turn is below 90°. This turn must trace the
portion without an intervening Y-site: an intervening site would
subtend the minimum chord at more than 90°. All piece chords
project along directions in that acute sector rotated by 90°,
so each has length at most m, including the full arc chord at i.
The endpoint margin bound in 1466 makes this impossible in the
first case. In the second, unless the first applies, both diameter
partners are pivots and the short-turn estimate there bounds i's
turn strictly below acos((D+1)/(2D)). The matched partner has
turn no larger: its flank has w equal to m while i's occupied
flank has w at least m. This contradicts the outer-diameter
angle bound of the preceding section. None of these losses uses
a single count on any other arc.

## Exact replay

Use Python 3.10+ with assertions enabled:
```sh
python3 -B ledger.py | diff -u receipt.txt -
python3 -B ledger.py --ledger > details.txt
```
The verifier adapts 1462. Generate graphs in increasing edge
order with the degree and crossing rules, retaining the least
dihedral label. Skip the two three-path graphs. Try all four
vacancies with X nonempty and all multisets of three single
centers. Label sites of Y from 9 through 16 in cyclic order,
putting singles on each arc before its outgoing junction.
Only layouts using every center are retained. Try every subset
M of the hinges, and every matching L allowed by the support
and occupied-flank rules, pruning only when k+|L| cannot
reach seven. Try every R on the uncharged sides with
`13−k−|L|≤|R|≤6`. In M union L union R check that diameter
endpoints have shortest path at least eight steps and spoke
endpoints at least seven, using the metric bounds above.

The 1,312 graph-vacancy choices yield 65,098 layouts including
M and 3,545 trials including L,R. Exactly 680 pass the path
test. In each of these the verifier exhibits both incompatible
features 1 and 2. Optional witness rows give G, M (read in
pairs), the ordered support labels (2i for a single at i,
2i+1 for the junction following i), L, R, an adjacent pair
of matched pivots, and V. No mark enumeration, support beyond
the eight sites, or new numerical boxes are required.
