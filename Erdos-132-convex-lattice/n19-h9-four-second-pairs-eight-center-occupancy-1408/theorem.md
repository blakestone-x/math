# Four marks at eight centers force one unsupported site and one vacancy

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices.
Suppose exactly four hull pairs have the second-largest length and
exactly eight hull vertices have contacts at that length to the ten
other sites. Then there are exactly sixteen such contacts, exactly
one unsupported site and exactly seven occupied junctions. Some
diameter pivot has an occupied flank.

This is a necessary reduction. The one-unsupported, seven-junction
case is not excluded.

## Occupancy and notation

Normalize the second-largest length to one. Use cyclic hull labels
0 through 8; the centers C={0,...,7} have spokes (unit contacts
to the ten off-hull sites), and T=8 does not. A unit hull pair is
a mark. The diameter D is rare and each lower distance is required
on at least twenty pairs. Write m for the minimum. In particular
there are seven lengths below one, called low.

Let s count spokes, t count unsupported off-hull sites, Y be the
supported off-hull sites, and j count occupied junctions. Each
center contributes a positive short arc in cyclic center order on
the intersection of the eight closed unit disks. Each member of Y
is on one open arc (a single) or at a junction of two consecutive
arcs, with precisely the indicated supports. All distances within
the ten off-hull sites are low. These local facts of the
[endpoint argument](../n19-h9-two-second-pair-endpoint-reduction-1329/theorem.md)
require neither a specified number of singles nor full support.
In particular s=10−t+j≥16 and j≤min(8,10−t).
The [six-junction exclusion](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-excluded-1404/theorem.md)
leaves just
```
 s   t   j   singles
16   1   7      2
16   2   8      0
17   0   7      3
17   1   8      1
18   0   8      2.
```

Denote the diameter graph by G, its neighborhoods by N(i), its
nonisolated hull vertices by A and its pivots by B. A pivot here
means a hull vertex with exactly two diameter neighbors in C;
the two neighbors form its flank. We use the local setup of the
[eight-center line-packing proof](../n19-h9-sixteen-spoke-eight-center-two-vacancy-1396/theorem.md):
all centers are in A; disjoint diameters cross; a diameter fan
has at most two center partners and any intermediate partner
must be T. Each flank consists of consecutive centers, at distance
strictly less than one, and no center side is a diameter. In
particular the flank length bound applies even across T: that
argument counts center partners on the hull, not occupied arcs.
These facts use no full-support hypothesis.

## An occupied flank is necessary

Suppose no flank junction is occupied. Retain seven occupied
junctions, ignoring one if there are eight. Thus all flanks lie
among the one omitted center pair. We make no assumption of a site
at that pair, nor that an ignored junction is absent.

The checker generates mutually meeting or crossing diameter edges
in increasing order with the center and fan conditions above. For
each eligible graph and omitted pair, choose four nondiameter edges
as marks. Use the diagonal and fan conditions of the
[75-label proof](../n19-h9-four-second-pairs-sixteen-spoke-eight-center-75-labels-1399/theorem.md):
a disjoint noncrossing diameter and mark require two diameter
diagonals, two such marks at least one. A marked intermediate
neighbor in a radial diameter-plus-mark list must be T. The two
disk tests there apply as well:

* If T is inactive and has at least two marks, it must have just
  two, to the endpoints of a junction not retained.
* If N(i)={T}, all marks incident with i must have their other
  ends in one nonretained junction pair, unless there are no marks
  incident with i.

The second test follows because i lies in the intersection but
outside T's unit disk; every arc with both endpoints retained lies
inside that disk. A double contact at i cannot be an occupied
junction. Ignoring one junction only weakens these restrictions.

There are 32 graph-omission pairs and 2,819 eligible labels.
The local certificates below exclude all. The checker will also
use a second list later, with **all eight** junctions retained:
T inactive and two disjoint four-vertex paths on C. This property
is tested by requiring every center to have exactly one neighbor
of degree two. Indeed the induced graph on C then consists of
adjacent degree-two pairs, each with one leaf at each end. Here
there are eight graphs and 360 eligible labels.

| List | single | joint | armQ | armP | wing | flip | opposed |
|---|---:|---:|---:|---:|---:|---:|---:|
| no occupied flank | 2,524 | 254 | 15 | 2 | 2 | 0 | 22 |
| two four-vertex paths | 248 | 24 | 76 | 0 | 0 | 12 | 0 |

### Local certificates and how to audit the transfer

The `--ledger` output records list, diameter pairs, omitted pair
(or dash), marks, test, word and extra occupied pair. Read the
edge strings two digits at a time. For either orientation the
checker requires the exact mark and diameter pattern on the word.
Every additional junction has its other center outside the word.
The letter order in geometric tests can be reversed by reflection.
In every test B,P,F,Q are in cyclic hull order, BF=PQ=D, BQ=1.
The following are the only additional high pairs within each
word, and all required junctions are explicitly retained:

* `single`: ABPFQ with possible AF mark, PF low. AB,BP,FQ plus
  the junction beyond P or before F. Use the single test of
  [1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md),
  **not** its full-pair perimeter test.
* `armQ`, `armP`: BPFQX with X between P and F, BX=D and PF=1.
  BP,FQ plus the junction beyond Q or P respectively. Use the arm
  tests as in
  [1386](../n19-h9-four-second-pair-nine-center-reduction-1386/theorem.md).
* `joint`: BPFQAU with A,B,P,U consecutive centers, PF=1 and
  at most one extra mark AF or UQ. AB,BP,PU plus the continuation
  before A or beyond U. `wing`: BPFQXR with X between P and F,
  BX=D, PF=1 and possible RP mark. FQ,QR plus the continuation
  beyond R. Use the two tests of
  [1374](../n19-h9-three-second-pair-eight-center-complete-1374/theorem.md).
  A corner without required spokes may be T; all its distances
  to selected off-hull sites are then low.
* `flip`: BPUFQ with possible UQ mark and PF low. BP,PU,FQ and
  the preceding junction into F. Use the **unrestricted** flip
  search in 1399, not the version assuming D²−1<1/6.
* `opposed`: ABPFQ with PF=1 and possible AF mark. AB,BP,FQ
  plus a continuation before A, beyond P, before F or beyond Q.
  Use the **match-opposed** search in 1399. The checker verifies
  four disjoint diameters with no other diameter on their eight
  endpoints. Their line directions are separated by at least
  2 acos(1/D): orient to the smaller angle and bound the length
  of the vector sum by two cross lengths at most one. Packing
  modulo π gives D²−1≤3−2 sqrt(2)<43/250, exactly the required
  clip. These eight endpoints need not be the eight centers.

All the cited tests use only their prescribed contacts, hull
incidences and the same seven-low-length budget. None requires
the other sites to be supported or the convex layer to have ten
vertices. In particular no extra mark has been erased.

## The consequences of an occupied flank

At a pivot with flank length x the distance to its occupied
junction equals
```
 w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4).
```
Thus m≤w(x)<w(1) and p=D²−1>m²+sqrt(3)m. We use two further
consequences of earlier work with their scope made explicit.

* For t=0 the strict-cone contradiction of 1396 applies directly.
  Its perimeter and minimum count use ten supported sites, including
  all actual singles and junctions. The proof that at least one
  supported-layer side is lost uses no number of singles. The
  remaining cases use **at most four** singles: the six-leaf
  deficits only increase with fewer, the degree-three case with
  a leaf as third neighbor needs at least five, and the last
  degree-three case already needs four. With two or three singles
  this last case fails before the final junction argument.
* For t=1,j=8 we use the occupied-flank part of the
  [one-unsupported ledger](../n19-h9-three-second-pair-eight-center-one-unsupported-excluded-1372/theorem.md).
  The three-mark assumption there was used for graphs without
  pivots, replaced here by our four-mark enumeration. Its other
  211 graphs, the single position, eight junctions, mixed minima,
  lost sides and unsupported-site bound are unchanged. The
  50,968 active-T and 18,564 inactive-T ledgers there bound the
  total before counting unsupported-to-active and unsupported-to-Y
  pairs by fifteen. Those remaining pairs number at most four.

It remains to exclude t=2,j=8. In this case Y consists of the
eight junctions alone. Call the unsupported sites Z₁,Z₂. The line
packing in 1372 uses only the 211 graphs with B nonempty: each
has four disjoint edges or three inducing no further edges among
their six ends, giving D<1.18 and m<w(1)<.21.

## A shared minimum forces a diameter between the partners

Fix Z in {Z₁,Z₂}. In this section count only minimum neighbors
of Z in A or Y. There are at most four by the angular lemma
of 1372; its proof looks only at a selected set of rays, not
at the remaining sites. We sharpen the equality condition.

For V in A at distance m from Z choose any diameter partner R.
For a Y-neighbor choose a supporting center R. Write q_R=Z−R.
For active neighbors |q_R|≥D−m>1−.14m>.97 and the ray from
Z is within 30 degrees of q_R. For Y-neighbors |q_R|≥1−m>.79.
All these facts follow by the cosine law and p>m²+sqrt(3)m.
Two such vectors make an angle below 100 degrees, acute if one
is for an active neighbor, by the same numerical bounds as 1372.

**Four neighbors require at least two active ones.** If all
four are in Y, each q_R points into the angular cell of its
neighbor: that ray is nearest in angle among the four since it
is farthest from R. The vectors all fit in an arc shorter than
100 degrees by their pairwise bound (lift within 100 degrees of
one vector on either side). But the four cells between successive
midpoints have width at least 60 degrees by minimum separation;
meeting all four requires traversing at least two complete cells.
If just one is active with partner R, the other three rays lie
within 100 degrees of −q_R by the unit-disk calculation of 1372:
their cosines against that direction are at least
`(|q_R|²+m²−1)/(2m|q_R|)>−.14/.97`. In that interval the middle
ray's two angular midpoints with the others lie within 70 degrees
of −q_R, by 60-degree separation. Its support vector must lie
between them since this middle site is farthest for its center
among the three. That contradicts acuteness with q_R.

**Partner rule.** Let i,j in A both have distance m to Z, with
unit rays u,v from Z. Choose arbitrary diameter partners R,S
of i,j respectively. The open 30-degree cones prohibit either
partner being common. Hence Rj,Si≤1. Subtracting the squared
distances to R and to S yields
```
       p ≤ m (q_R−q_S)·(u−v).
```
We claim RS=D. Otherwise RS≤1. Let γ be the angle between q_R
and q_S, and let a=1−.14m>.97. By expanding |q_R−q_S|²,
```
          sin(γ/2) ≤ 1/(2a) = z.
```
The angle of u,v is at most γ+60 degrees, below 180. Thus
```
 |u−v| ≤ 2 sin(30°+asin z)
       = sqrt(1−z²)+sqrt(3)z
       ≤ sqrt(3)+sqrt(3)(z−1/2) < sqrt(3)+m,
```
since z−1/2=.14m/(2a). This contradicts p>m²+sqrt(3)m in
the displayed dot-product bound. As R,S were arbitrary, **every**
pair of partners across N(i),N(j) must be a diameter.

## Two unsupported sites: final minimum ledger

The local strict-cone and regular-side rules of 1372 apply here
with all eight centers regular, because both endpoints of each
arc are occupied and there are no singles. To specify the full
calculation:

1. Take every subset M of hull sides with identical singleton
   diameter neighborhoods as the putative minimum pairs within A.
   For each i in A outside B, count a possible minimum to Y if
   two consecutive centers c satisfy the support condition
   ```
   c≠i,   ic not in M,    c in N(i) union N(v) for every v in N(i).
   ```
   Here **each** of the two centers must pass every condition.
   Call this overcounted set of vertices L.
2. Take every possible set U of pivots with a minimum to Y.
   If some pivot has a flank in M, restrict U to pivots with
   flanks in M: the occupied junction gives w(m)≥m, so any
   larger flank has minimum disk distance strictly above m.
3. Within Y each minimum is a polygon side by the normal test
   in 1372, since D+m<sqrt(3). A center i loses the side on
   its arc if it has a partner outside B, or if i belongs to B
   and has a partner in U. These are exactly the regular endpoint
   and short-turn losses of 1372. They use only the two occupied
   endpoints per arc, the diameter graph and the strict cone.
   Let b be the number of distinct such centers.
4. An inactive T contributes at most three minima in total by
   60-degree separation in its inward open semicircle. Thus
   before the unsupported pairs the bound is
   ```
        |M|+|L|+|U|+8−b+3 [T inactive].
   ```
   This includes any pair from an inactive T to either Z.
5. Add seven for Z₁Z₂ and up to three neighbors of each Z
   among A and Y. To earn one extra credit require a pair i,j
   in A minus U passing the partner rule. To earn two require
   two vertex-disjoint such pairs: an active vertex can have
   only one off-hull minimum by its open cone. Vertices in L are
   left available, a harmless overcount.

On 3,190 active-T ledgers the score never exceeds nineteen.
Of 1,252 inactive-T ledgers only eight reach twenty, one each on
the eight graphs of two four-vertex paths already excluded above.
The minimum would have to occur at least twenty times, so this
eliminates t=2. The only remaining occupancy is as stated.

Use Python 3.10+ with assertions enabled:
```sh
python3 verify.py | diff -u receipt.txt -
python3 verify.py --ledger > ledger.txt
```
The new checker performs the four-mark enumeration, chart
selection, packing checks for opposed and the two-unsupported
ledger. The cited geometric interval searches and one-unsupported
ledger are dependencies, not recomputed in these counts.
