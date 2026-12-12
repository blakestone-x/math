# Five hull second-distance pairs: the sixteen-label lift

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with seven strict hull vertices H,
all diameter-active and each with a spoke to the twelve remaining
sites I. A spoke is a pair at the second-largest length. Suppose
exactly five pairs in H have that length. Let n count spokes and
m count nonvertices in I relative to its own hull.

* At n=16, at most **six** labeled rows survive. Up to cyclic
  relabeling and reversal the hull diameter and second-length
  graphs are
  `G=03 04 15 26`, `M=02 14 16 25 36`.
  The diameter partners 3,4 of center 0 share no spoke contact.
* At (n,m)=(15,1) at most **eight** rows survive. These are
  the same six labels with a changed smooth count and two
  additional labels. In the two additional labels there are
  two unsupported sites.

The first claim uses the [hereditary lift](../n19-h7-shorter-spoke-hereditary-lift-1291/theorem.md),
which gives m=0 at n=16. We do not settle realizability, or
treat (n,m)=(15,0).

## Joint incidence search

Set the second length to 1 and use the notation and inner
arguments of the hereditary lift. Write D for the diameter, R
for the diameter of I, t for the number of unsupported sites,
s for the smooth contacts and j for the occupied junctions.
Here m<=1, so at least eleven inner sites are strict and I
determines all seven lower lengths, making R third-largest.
Each supported site is strict; a smooth site is a single
contact between two others on its center's arc. Neither smooth
sites nor nonvertices meet R-edges.

Now n+m=16. Put u=t−m. Since n=12−t+j and j<=7, we have
0<=u<=3 and j=4+u. The occupied lists leave at most fourteen
contacts after smooth deletion, hence s>=2−m. Also s<=4−m.
Indeed if there were 5−m smooth sites, choose that many.
As in the hereditary lift the remaining seven strict sites
must form the step-three R-cycle by the qualifying independent
four-set test. They receive eleven spokes, at most two per
center. At least four centers then have two cycle contacts
and are good, so can carry no marked hull pair. Three remaining
centers cannot carry five such pairs.

Delete all smooth sites and all nonvertices, leaving b=12−s−m
equal to 8, 9 or 10. As in the
[three-pair incidence argument](../n19-h7-three-pair-strata-1243/theorem.md),
enumerate the R-graph E on these cyclic labels by requiring
disjoint edges to cross. Discard E when a three-set of labels
covers every edge and two or more of those three each have at
most two neighbors outside the three-set. The complementary
independent set, all smooth sites and all nonvertices give a
forbidden nine-set, with at least eight strict sites and two
qualified extensions. Graphs with at most three edges always
fail: take a cover of size three by choosing an endpoint per
edge and padding, and at most one vertex can have three neighbors
outside. The recursion in `graphs` keeps the still possible
three-covers in a bit set, retaining every graph not rejected
by this test.

The seven lists after smooth deletion have length one or two,
and their lengths sum to n−s=b+4. Choose the 10−b singletons,
storing each twice, and the 4+u shared boundaries, rejecting
a singleton shared at both ends. Fix the first contact of
center 0 to have label 0. Every distinct successive endpoint
event advances by one plus any skipped labels, including the
wrap; distribute u skips over the b−u increments. These are
the unsupported strict sites. A skip inside a list must be
R-inactive by the open-cap argument in the three-pair proof.
As before, omitted smooth contacts are not moved or replaced;
the enumeration only identifies the endpoint parameters.

Enumerate the outer (G,M) masks as in the
[shorter-spoke reduction](../n19-h7-active-shorter-spoke-nonvertices-1281/theorem.md).
Use four through seven pairwise incident-or-crossing diameters
with every degree one or two. Add five unit edges with each
unit entry first or last in its top-two fan. For disjoint
noncrossing diameter and unit sides require both diagonals
diameters; for two unit sides at least one. There are 161
masks, giving 16 representatives under cyclic shifts and
reflection. Use every contact pattern with each representative:
the orientation is taken compatibly in both cyclic orders,
without further quotient.

Apply the same-start and same-end transfers from R to D on
two-site lists when neither list contains the opposite endpoint.
Apply the [directional flank test](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md):
for a marked neighbor preceding all diameter partners, each
R-neighbor of the first contact must contact that marked neighbor;
use the last contact when following all partners. Skip singleton
lists as sources. Both rules are valid with intervening inactive
sites. At each two-site list with a common R-neighbor require
no marked hull pair at that center and every diameter partner
to contact that neighbor. R-active sites are always listed if
they contact a center, so absence from a list certifies a
noncontact for such a site.

## Local geometry

Use the [hereditary lift's local exclusions](../n19-h7-shorter-spoke-hereditary-lift-1291/theorem.md)
and the [seven-rank chains](../n19-h7-three-pair-seven-rank-chains-1290/theorem.md).
In order:

1. For distinct hull P,B,Q,F and inner X,Y with
   `PQ=BF=D, PX=BX=QY=FY=1, XY=R, BP,FQ<=R, PF,BQ<=1`,
   count the marks among PF,BQ. Two marks (full) cannot coexist
   with a zero- or one-mark instance.
2. With at least one marked leg somewhere, exclude an opposed
   pair of junctions and then a two-sided fork. In local letters
   these are respectively
   `AP=PQ=QB=D, AQ,PB<1, AX=QX=PY=BY=1, XY=R`,
   and `PA=PF=D, PC=AX=FY=1, CX=CY=R` with
   `AC,FC,FX,AY,PX,PY<=R`. The opposed test takes degree-two
   P,Q; the fork's noncontacts are all at R-active sites.
3. For a full instance, exclude a further hull A and inner Z
   with `BA=D, AZ=FZ=1, FA,AQ,AY<=R` and P,A on the same
   side of BF. The direct seven-rank chains require only this
   local configuration. Then test two full instances with a
   shared diagonal as in the directional flank reference,
   checking all top pairs on the ten sites and opposite sides.

No unsupported-site count or smooth allocation enters these
local proofs. In the checker `n` in the pattern routines denotes
b, and their `t` denotes u. Counts after the incidence tests,
with subsequent rejections in order, are
```
 b   E graphs  patterns   input  mixed opposed fork chain shared  left
 8         89     1,239      42      6       6    3    14      9     4
 9      1,360     1,183     132     12      11   16    47     39     7
10     12,098       560     145      6       5   15    80     32     7
```
All eighteen remaining rows contain a full instance and u<=1.
Six have no degree-two center with a shared contact at its two
diameter partners. The checker verifies the hull masks in the
theorem on these six. Call the other twelve occupied: ten at
u=0 and two at u=1.

## Excluding occupied rows with at most one unsupported site

This argument covers all twelve at n=16 and the ten with u=0
at (n,m)=(15,1). Retain both occupied u=1 rows in the latter
case, since t=2 there.

Let μ be the minimum, which must occur at least twenty times.
Use the [sixteen-spoke perimeter bounds](../n19-h7-four-pair-sixteen-strict-1296/theorem.md)
with their precise geometric hypotheses. A full instance gives
```
  p=D²−1=ab<3/4,    Δ=1−R²,    Δ>Rp/2,   Δ>p²/2,
```
where a,b here denote the two trapezoid base lengths. Pick an
occupied center S with partners U,V at distance h<=R sharing
contact J. The checker verifies that UV is a shared boundary.
As in that proof
```
 μ <= w=SJ=p/(sqrt(1+p−h²/4)+sqrt(1−h²/4)) < p/sqrt(3) < D−R.
```
There are at least eleven supported sites. The supporting-normal
bound applies to their own polygon: a minimum pair among them
is consecutive in that polygon, since μ<=πR/11. If there is one
unsupported site, it has at most three minimum neighbors among
them by the circular Voronoi argument there. The argument only
uses the supporting unit circles, μ<=πR/11 and the full bounds
giving 1−μ>D/sqrt(3); it does not require the unsupported site
to be a nonvertex. Its distances to all hull centers are <=R,
so it has no mixed minimum by D−μ>R. In particular when the
unsupported site is strict, it is omitted from the polygon here.

For each hull center i the checker chooses a diameter neighbor
d_i. Every hull pair ij except UV has d_i not a diameter neighbor
of j or the reversed property. A minimum pair meeting H, other
than UV, can therefore be charged to a hull endpoint i with the
other site at most 1 from d_i. This also covers mixed pairs.
At most one charge fits at i by the cone argument in the
perimeter proof: the angle there has cosine at least
`(p+μ²)/(2Dμ)>=(p+w²)/(2Dw)`, so the half-angle is less than
30 degrees. Thus there are at most seven such pairs besides UV.

At each of the 3−u unshared boundaries the checker verifies
distance <=R between the adjacent centers and absence of the
opposite contacts. There is no omitted double contact. As in
the perimeter proof, if an unshared side of the supported polygon
is minimum then its two centers have distance at least
2κ where κ=Δ/(2μ). At a shared junction, each adjacent step
along a nonsingleton list, if minimum, similarly forces distance
at least κ between the centers. These are the exclusive-contact
inequalities of that proof. They use actual consecutive
contacts, including intermediate smooth sites where present.

If h=μ, then μ<p/2 as in that proof, so no unshared side
is minimum (2κ>R). At least one step along U or V from J
exists by the list check and is not minimum either, since
Δ>2μ². This loses at least three supported sides. Even when
t=1 the total is at most 11−3+3+8=19; at t=0 at most
12−3+8=17. Thus this exception cannot suffice.

Otherwise at t=0 the bound 12+7=19 suffices. At t=1 at most
one of eleven supported sides can fail to be minimum. Every
shared boundary has a nonsingleton list on at least one side.
For each center i at most one such boundary has i as its
**only** nonsingleton list, as checked. Consequently when
the sole missing minimum step is within a list, at most one
shared boundary may fail to force the cost κ. When it is
unshared all shared boundaries force that cost.

* At u=0, if two of the three unshared sides are minimum, the
  four shared sides all pay, costing at least 8κ in hull
  perimeter. If three, at least three shared sides pay, for
  at least 9κ.
* At u=1, if both unshared sides are minimum then at least
  four shared sides pay, for at least 8κ. If only one, all
  five shared sides pay. Both bases are shared by the row
  check, so p>=κ². Counting UV separately gives at least
  6κ+h.

In all cases 2κ<=R, since at least one unshared side is
minimum. The exact 75-bin inequalities of the perimeter proof
apply unchanged: 8κ>πD, and 6κ+h>πD when p>=κ². This contradicts
the perimeter bound and completes the exclusions.

## Replay

Run `python3 verify.py` with assertions enabled (Python 3.10+).
Use `--ledger` for all 319 incidence rows, configurations by
mark count and local witnesses, or `--residual` for the six
vacant and two u=1 occupied rows before summaries. The occupied
witness lists the degree-two center and partners followed by
the chosen diameter neighbor at every center. Earlier exact
geometry, interval and circle certificates are inherited.
