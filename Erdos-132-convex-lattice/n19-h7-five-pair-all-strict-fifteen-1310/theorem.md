# Five hull second-distance pairs: vacancy of all diameter-partner junctions

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132, suppose the seven strict hull vertices H are
all diameter-active and each supports at least one spoke to the
remaining twelve sites I. Spokes have the second-largest length.
Assume exactly five pairs in H have that length, there are fifteen
spokes, and all twelve sites of I are strict vertices in I.

* No two diameter partners of a common hull center share a spoke
  contact.
* At most two inner sites are unsupported. Each unsupported site
  is active at the inner diameter.
* At most 290 labeled incidences survive; 288 contain a full marked
  trapezoid.

These are necessary conditions, not realizations. We start this
case afresh, not from the rows for fifteen spokes with a nonvertex.

## Label search

Normalize the second length to 1; write D for the diameter, R
for the diameter of I and μ for the minimum distance. R is the
third-largest length by the same inner nine-site argument as
in the [sixteen-label lift](../n19-h7-five-pair-sixteen-and-fifteen-reduction-1298/theorem.md),
since all twelve inner sites are strict. All hull-inner distances
are at most 1. A counterexample must have at least twenty minimum
pairs.

Use its geometry and tests with the following changes. Write
t for the unsupported count, s for the smooth count, j for the
occupied boundaries between successive center lists. Then
```
  j=3+t,    t<=4,    s>=1.
```
Each smooth site is a single contact between two others on one
arc and is R-inactive. If s>=5, select five such sites. The
same independent-set test as in the sixteen-label lift forces
the other seven sites to be the step-three R-cycle. They
receive ten spokes. Each center has at most two cycle contacts
and two make it good (no marked hull partner), so at least
three centers are good. The other four could support at most
four marked hull pairs: at every vertex each such ray must
be first or last in the diameter and unit fan, by the
[fan theorem](../n19-h6-diameter-fan-1198/theorem.md). Thus s<=4.

Delete the smooth sites and enumerate on b=12−s cyclic labels,
8<=b<=11. As before enumerate all crossing-compatible R-graphs
E, deleting those with a three-vertex cover in which at least
two covering vertices each have at most two neighbors outside
the cover. The remaining nine-site set after removing the cover
from I is forbidden in that event. The recursion keeps all
three-covers still meeting the edges by a bit set. Graphs of
at most three edges always have a qualifying cover as before.

The endpoint lists C have total 15−s=b+3 entries, hence
11−b singletons stored twice. Choose their locations and the
3+t shared boundaries, not permitting a singleton shared on
both sides. Label the first contact of center 0 by 0 and
distribute t skips among the b−t distinct cyclic increments,
including the wrap. A skip inside a list cannot be R-active
by the short-arc cap. The compatible cyclic order and these
rules include every possibility; there is no separate quotient
of contact patterns.

Use the 16 dihedral representatives of the 161 outer masks
(G,M) for the diameter and hull unit graphs. Apply the same
directional flank test, same-start and same-end transfers, and
good-center restrictions of the sixteen-label lift. These tests
use the same top lengths, nonsterility and both list endpoints,
not a sixteenth spoke. The checker indexes graphs by edges
to remove every graph using any forbidden pair.

Next use the lift's local exclusions in order: mixed full and
incomplete instances; opposed junctions or a two-sided fork
in the presence of a marked leg; seven-rank chains; and
the shared-diagonal obstruction with all required distances
checked. Finally apply the
[three-junction obstruction](../n19-h7-five-pair-three-junction-closure-1305/theorem.md).
The checker explicitly finds its six distinct hull and three
distinct inner sites, the opposite-side condition and the
listed pairs. A full instance throughout means four distinct
hull vertices P,B,Q,F with inner X,Y satisfying
```
  PQ=BF=D,   PF=BQ=PX=BX=QY=FY=1,   BP,FQ<=R,   XY=R.
```
Every local obstruction uses only the prescribed site data and
the palette bound. In particular no shared-diagonal row is
rejected when its extra hull markings preclude the required
low lengths unless a different valid witness is found.

## A normal bound of two radii

For the remaining rows call a degree-two center S **occupied**
when its diameter partners A,F have a common contact J, and
vacant otherwise. If none is occupied we retain the row. We
prove that an occupied center is impossible on every other row.
On those rows the checker verifies AF<1 for every occupied
center. It also finds two disjoint diameters with all four
cross-pairs at most 1. Hence D<=sqrt(2) by Ptolemy and crossing.

Call an inner site covered if it has a spoke or meets an R-edge.
If **every** site is covered there are at most twelve minimum
pairs inside I. Indeed 12μ<=πR by the perimeter bound. At a
minimum pair X,Y choose disks through each site containing
I: at a supported site take the unit disk about a supporting
hull vertex, otherwise the radius-R disk about an R-neighbor.
The two outward radius vectors make an angle less than 120
degrees in all cases:

* With two unit disks the difference of vectors has norm
  at most D+μ<=sqrt(2)+π/12<sqrt(3).
* With two radius-R disks it is at most R+μ<sqrt(3) R.
* With one of each it is at most 1+μ<1+R/2<sqrt(1+R+R²)
  since the two disk centers are at distance at most 1.

By the [supporting-normal argument](../n19-h7-four-pair-seventeen-closed-1292/theorem.md),
XY is an inner hull side. That argument uses only the directions,
not equality of the radii: the normals have strictly opposite
projections along XY since each disk contains both endpoints.
On the side of XY facing their smaller angular interval, a
third site would give base angles summing to less than 120
degrees by the two supporting half-planes. This contradicts
XY being a shortest side of that triangle.

## Charging minimum neighbors

Put p=D²−1 and Δ=1−R². At an occupied S with h=AF<1, the
junction J gives
```
 μ <= w=SJ=p/(sqrt(1+p−h²/4)+sqrt(1−h²/4)),    w²<p.
```
The two offsets have the same sign as SJ<=1.
At a hull vertex i fix **any** diameter partner v. Among
minimum neighbors Z of i with vZ<=1 there is at most one.
Indeed by the [single-cone proof](../n19-h7-three-pair-nearest-neighbor-cones-1293/theorem.md)
```
 cos(angle viZ)>=(p+μ²)/(2Dμ)>=(p+w²)/(2Dw).
```
The last expression is the cosine of the acute angle ASJ,
whose sine is h/(2D)<1/2. The cone therefore has half-angle
less than 30 degrees, proving the assertion.

For a **single charge map** choose a diameter partner f(i)
at every hull vertex. Require for every hull pair ij except
possibly AF that f(i) is not a diameter neighbor of j or
the reverse holds. This suffices to charge all minimum pairs
meeting H, except possibly AF, to a hull endpoint whose cone
contains the other site. Mixed pairs always fit. Hence there
are at most seven such pairs besides AF.

On 543 covered rows the checker finds such a map and verifies
that one of A,F, say A, has distinct successive list endpoints
with no unsupported skip inside. It also verifies one of the
following bounds, possibly using a different occupied center.

1. A full instance gives Δ>p²/2 as in the
   [sixteen-spoke perimeter argument](../n19-h7-four-pair-sixteen-strict-1296/theorem.md).
2. At an occupied center S' with its own partners and junction
   J', there is an R-neighbor Y of J' absent from both partner
   lists. Since Y meets an R-edge these are true noncontacts.
   The [junction witness calculation](../n19-h7-three-pair-full-support-1249/theorem.md)
   forces S'Y=1 and Δ>D·S'J'>=Dμ. The factor D restores
   units from diameter-one normalization. Explicitly, in the
   normalized coordinates of that proof the difference of
   the squared distances to S' and J' exceeds S'J'/D; then
   multiply by D².

If AF is not minimum, twelve plus seven suffices. If h=μ then
μ<p/2: writing m=sqrt(1−μ²/4) gives p=w(2m+w) and
2m+w>=2m+μ>2. In either bound above, Δ>2μ² since μ<1/2.
The actual next contact K along A's arc from J is consecutive
to J in I, including the possibility of a smooth step. F does
not also contact K. Hence
```
 Δ <= FJ²−FK²−AJ²+AK² <= 2μ |J−K|.
```
This loses a side and leaves at most 11+7+1=19 pairs.

## Multiple cones and the tight flank

The next 94 covered rows have a full instance. As in the
perimeter argument,
```
 μ<=w<p/sqrt(3)<D−R.
```
Thus a minimum neighbor in I of any hull center i must be at
distance 1 from every diameter partner of i. No vacant
degree-two center can have a mixed minimum. Any hull minimum
pair ij must also have every diameter neighbor of i joined
to j at length D or 1, and conversely.

The checker `best` enumerates subsets of possible hull minimum
pairs subject to these containments, excluding pairs in G or
M. For each vertex i and **each** diameter neighbor v, count
the selected neighbors of i not joined to v at D. Two in one
cone are impossible, so prune that subset and its supersets.
If the count is one for any v, no mixed minimum can occur at
i. Otherwise allow one mixed minimum unless i is vacant of
degree two. Maximizing the sum of selected hull edges and
mixed allowances gives at most seven in each row.

On three further covered rows use a single charge map first.
As otherwise the total is at most nineteen, its exceptional
pair AF must have h=μ. This time no gap bound is needed.
For **any** degree-two center i with partners at separation k,
a mixed minimum neighbor would lie in both partner unit disks.
The distance from i to their intersection is
```
 w(k)=sqrt(1+p−k²/4)−sqrt(1−k²/4).
```
Indeed in coordinates centered at the partner midpoint, the
projection of the lens along the bisector toward i is uniquely
maximized at the near circle intersection. This follows also
by adding the two squared disk inequalities, with equality
only there. Here k<=D<=sqrt(2). By rationalization w(k)
increases with k. Since k>=μ,
```
                 μ >= w(k) >= w(μ) >= μ,
```
the last bound using the actual occupied junction J. Thus the
mixed minimum neighbor must be the common contact; again no
vacant degree-two center can have one. Apply `best` without
requiring the neighborhood containments. Even with this
relaxation it gives at most seven pairs meeting H. All 97
rows of these two tests are therefore impossible.

## A single uncovered site

In the remaining 91 occupied rows, t=1 and the single unsupported
site is uncovered. Each has a full instance, an occupied S
and a single charge map with exception AF. Apply the same
Voronoi and perimeter bounds as in the sixteen-label lift.
There are eleven supported sites. Among them minimum pairs are
consecutive in their own polygon. The unsupported site can
have at most three minimum neighbors among these sites, by the
closed-cell Voronoi argument using
`1−μ>D/sqrt(3)` from the full instance. It need not be a
nonvertex. Thus we count in the polygon **after removing**
that site.

There are three unshared boundaries. At each the two centers
are at most R apart and the endpoints each lack the opposite
contact, as checked. When h=μ we have μ<p/2 and Δ>Rp/2.
The exclusive-contact inequality of the perimeter proof shows
each unshared supported side has length at least Δ/R>μ.
Hence at most 8+3+8=19 minimum pairs.

Otherwise at most seven minimum pairs meet H, so at least ten
of the eleven supported sides must be minimum. Put
κ=Δ/(2μ). Every unshared minimum costs at least 2κ in the
corresponding hull side. Each shared boundary costs at least
κ if the first step along either incident nonsingleton list
is minimum. These are the same exclusive-contact inequalities
used in the sixteen-label lift. Each of four shared boundaries
has at least one nonsingleton list. The checker verifies that
no list is the only nonsingleton at two boundaries. Thus if
two unshared sides are minimum, all four shared boundaries pay;
if three, at least three shared boundaries pay. The perimeter
of H is at least 8κ, and 2κ<=R. The 75-bin bound of the linked
perimeter argument then gives 8κ>πD, impossible.

## Replay and counts

```
 b   R-graphs   patterns   incidence   after local tests   residual
 8         89      4,704         332                 160         30
 9      1,360      6,720       1,408                 396        100
10     12,098      5,733       2,173                 335        115
11     79,674      2,380       1,399                 130         45
```
The last column consists entirely of vacant rows (no occupied
diameter center), with all inner sites covered. Of those,
82 have t=0, 160 have t=1 and 48 have t=2. Only two of the
t=0 labels lack a full instance.

Run `python3 verify.py` with assertions enabled, Python 3.10+.
Use `--ledger` for the full incidence rows and decisions or
`--residual` for retained rows before the corresponding summaries.
The checker indexes its pattern data by n=b. The exact rank,
circle and interval certificates in the cited reductions are
inherited.
