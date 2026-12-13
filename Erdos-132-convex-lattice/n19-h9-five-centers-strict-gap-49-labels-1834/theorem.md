# Five centers and the strict gap: a square across a transition

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose the hull
has nine strict vertices, five of them have second-length
contacts to nonvertices, and the second length is one.
For diameter D and minimum m, the strict gap implies
```
      m²+√3 m < D²−1 < m²+2m√(1−m²/4).
```
That is, the new conclusion is the strict upper bound.
Only 49 of the 108 labels of
[1828](../n19-h9-five-centers-strict-gap-108-labels-1828/theorem.md)
can remain. They are necessary labels only. Neither this
narrow interval nor the weak-gap case is excluded here.

## The square obstruction

We use the following local configuration. On a unit circle
about a strict hull vertex P there are successive sites X,Y
at distance m. Two other sites A,B form a square A,B,Y,X
on their chord, with A and B on the side away from P. Write
```
    b=√(1−m²/4),     β=2 asin(m/2),     0<m<.225.
```
Thus we can set P=(0,0), X=(−m/2,b), Y=(m/2,b) and shift
X,Y vertically up by m to obtain A,B. Suppose we continue
from X,Y in chords of length m on the same short arc, then
turn at an actual junction R to another unit circle about
a distinct strict hull vertex Q with PQ≤1. Require both
QX,QY low (strictly below one). Assume at least
one further chord on the P arc up to R, then a chord of length
m beyond R on the Q arc, following the same convex boundary
of the intersection (so at R the outward normals turn by the
smaller angle). This is **impossible with seven low lengths**.

Indeed the first extra site on the P arc is
`T=(m(3−m²)/2,b(1−m²))`. The squared lengths divided by m²
for XY, AY, BT, XT, AT are, in strictly increasing order,
```
    1,  2,  2+2mb,  4b²,  1+4b²+2mb.                       (1)
```
If there is another m-step on that arc, to T′, add BT′, XT′,
AT′ with corresponding values
```
    1+4b²+2mb(3−m²),  (3−m²)²,  1+(3−m²)²+2mb(3−m²).
```
For these formulas XT′=(3−m²)m and the vertical drop from
Y to T′ is m²b(3−m²), by the chord and cosine differences
for angles β/2 and 5β/2 from the vertical. These values
continue (1) strictly: the first additional value is below
6.35, the next above 8, and the final one below 12. All
eight distances are below one.

Thus T=R. Let S be the next site on Q's arc. The turn from
YR to RS is β+2 asin(PQ/2), including the two half-chord
angles. Consequently
```
  √(2+2mb) < √3 b−m/2 ≤ YS/m < 2b.
```
Here b>.99 and m<.225 suffice for the strict lower comparison.
This inserts a sixth low length in (1). The two distances
QX,QY are low by hypothesis. Both are at least
1−2m>.55, whereas (1) gives lengths below
.225√5.45<.53. And QX,QY cannot agree: Q would lie on the
perpendicular bisector through P. On the side behind P it
would contradict extremality of P, and between P and the
chord it would contradict its own extremality. Between the
chord midpoint and unit radius either distance is at most
√(m²/4+(1−b)²)<m. This gives eight low lengths again.

## Using the minimum budget

Use 1828 throughout. The eight active vertices are the
diameter endpoints. In this section A denotes their set,
Z the singleton inactive hull set. G denotes the diameter
edges and N(i) the partners of i. The five centers C in
their run order have four actual double contacts, occupying
the four linear adjacencies. V is this set of pairs together
with the two supports of Z if it has two. Write U for the
unique unsupported nonvertex, Y for the nine supported ones,
```
    F={i in A : N(i)∩C empty},  A′=A−F,   J=Y∪F∪Z .
```
The symbol b below reverts to the budget variable of 1828.
We have D<6/5, m<.225. A hinge is a hull side whose endpoints
have identical singleton partner sets. Write L for the hinges
in A′, L₀ for its minimal ones, h for the number of hinges in
F, and δ=|F|−h for F nonempty, −1 otherwise.

Suppose for contradiction that
```
    w(m)≥m,      w(x)=√(D²−x²/4)−√(1−x²/4).                 (2)
```
Use the 89 labels of 1828 allowing this (big or both).
A mixed minimum means one from an active vertex to Y, U
or Z. As proved there, under (2) a pivot (at least two
partners) can have such a minimum only when it has exactly
two partners both leaves, whose pair is in V, and the mixed
end is the junction of these very partners. This holds also
if the pivot lies in F, since the partner-disk projection
uses no center assumption. Let M be the set of pivots in A′
failing the partner test. In the possible-minimum test of
1828 for Z with F, retain a pivot only if it has precisely
two partners both leaves and exactly these two mark neighbors
at Z. Let v be one if any candidate in F remains, zero
otherwise. Then by 1828
```
   (|L|−|L₀|)+(a−|M|)+b+r ≤ |L|+v−δ−|M| = slack,             (3)
```
where a counts vertices of A′ without mixed minimum, b is
three minus the number of minimum neighbors of U in J, and
r counts nonminimal J-sides not touching F. All four terms
on the left are nonnegative. Any use of U by A′ gives b≥1.

In fact U can serve only one active vertex under (2).
For a user i and any partner P, let q=U−P, ρ=|q| and
d=√(1−m²/4). Then 1≥ρ≥D−m≥d>.99. The ray Ui makes
angle at most asin(m/2) with q since its cosine is
`(D²−ρ²−m²)/(2ρm)≥d`. A pivot cannot use U since U
has no unit support. Two leaf users of the same partner
are impossible by the 60° minimum separation. With distinct
partners P,Q the second user's ray makes an obtuse angle
with q since its endpoint is within one of P and
ρ²+m²>1. But U−P and U−Q have cosine at least
`1−D²/(2·.99²)>.26>m/2`. Even adding asin(m/2) to their
angle cannot reach 90°.

## From a minimum hinge to the square

In two labels (3) has negative slack. In the 87 remaining
ones the checker verifies |L|=2, and every hinge in L has
the following property. Its common partner P is a center
with an occupied transition PQ from the four linear
adjacencies such that PQ≤1 and Q has both transitions
occupied in V. Every label has at least one mark at Z.

Suppose r=0 and such a hinge in L₀ has both mixed ends
in Y. Those ends are singles at P by the support test of
1828. By the leaf-pair lemma of
[1805](../n19-h9-six-centers-p4-one-unsupported-excluded-1805/theorem.md)
as applied in 1828, they form a J-side and it must be
minimal. Its equality argument gives precisely a square
of the kind above: the hinge at height √(D²−m²/4) has both
mixed ends directly below it, on the unit circle at P.

To see that the continuation in the square obstruction is
present, use the intersection K of all active unit disks
in 1828. All Y and Z lie on its boundary by their actual
supports, and F is outside K by diameter partners. On a
center arc, consecutive sites of Y∪Z along that arc give
a side of J. Indeed the circular cap between them lies
in K, being the convex hull of its boundary arc. And all
of J lies in this center disk, so no F can intervene or
even lie on the chord. In particular the two mixed ends
are consecutive on the short arc (their distance is m).
Read them toward PQ, reflecting if necessary. There is
at least one more chord to its actual junction. At Q
the next transition is also occupied, so there is a
further chord on the Q arc. All these chords are minimal
since r=0. The two central singles are low to Q. This
contradicts the square obstruction.

In 77 labels slack is zero. Then r=b=0, every hinge of L
is minimal, and both its ends have mixed minima (neither is
a pivot). They cannot use Z by 1828, or U since b=0. The
preceding contradiction applies.

## The single spare charge

The last ten labels have slack one. The checker verifies
that A′−M consists of six or seven leaves, none allowed to
use Z, each with only its diameter partner as possible
support of a mixed end in Y. Thus a leaf using Y requires
a single. Distinct leaves require distinct singles: sharing
forces a common partner, then the strict 30° cone at the
mixed end contradicts minimum ray separation. There are
only five singles. At most one leaf can fail to use one,
since each missing mixed end costs one a−|M| and use of
U costs b≥1 and can serve just one. This rules out the
seven labels with seven leaves.

In the final three labels with six leaves we must have
r=0 and L=L₀ by (3). The preceding square argument finishes
unless the one exceptional leaf belongs to both hinges.
In this case three successive leaves on their common
partner's diameter fan have both successive separations m.
Their outer two leaves have mixed ends on its unit arc.

Put θ=2 asin(m/(2D)), β=2 asin(m/2). The outer leaf
rays have separation 2θ by strict hull order. Each mixed
ray turns from its leaf ray by at most (β−θ)/2. Indeed
at D=√(1+m²+2m√(1−m²/4)) the angle is exactly this by the square
construction, and for larger D the cosine
`(D²+1−m²)/(2D)` increases while θ decreases. Thus the
two mixed ends on the unit arc have angular separation
between 3θ−β and θ+β. Both bounds are strictly between
β and 2β since
```
       1 > θ/β ≥ √(1−m²/4)/D > 2/3.
```
The ratio bound follows by integrating the derivative
of asin. So the two ends cannot have any intervening site
on that arc, but their distance exceeds m. This contradicts
r=0 by the same cap argument.

We have ruled out (2), equivalently proved the asserted
upper bound on D²−1. The surviving count is 19 small-only
plus 30 that previously allowed both regimes.

## Replay

Use Python 3 with assertions enabled, keeping the sibling
1828 directory alongside this one:
```sh
python3 -B verify.py | diff -u replay.txt -
```
The checker loads the previous census, does not rely on a
saved ledger, and checks the new bracket and leaf conditions.
Use `--ledger` for surviving diameter pairs, marks, center
run and occupied pairs.
