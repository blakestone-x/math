# Sixteen spokes with one sterile hull vertex

**Theorem (reduction).** Suppose a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 has seven strict hull vertices H, all
diameter-active. Let e be the number of second-distance pairs in H,
with e=4 or 5. Assume exactly sixteen second-distance spokes from H to
the remaining sites I and exactly one sterile hull vertex (no spoke).
Then:

* All twelve sites of I are strictly convex and supported. Exactly
  four are smooth, and the other eight are precisely the sites
  incident to an inner diameter.
* Exactly four junctions are occupied. At **each** occupied junction
  its two supporting centers have no common diameter partner.
* Under the labeling and tests below, at most 827 rows remain for e=4,
  and 290 for e=5. These are necessary incidence conditions, not a
  sufficiency statement.

This covers the entire one-sterile e=4 stratum by the
[spoke bound](../n19-h7-spoke-bound-1234/theorem.md). It does not
treat fifteen spokes at e=5, or the no-sterile strata.

## Geometry and inner diameter graph

Normalize the diameter to one. Write d for the second-largest length,
R for the diameter of I, t for the unsupported count in I, j for the
occupied junction count, and m for the number of nonvertices of I
relative to its own convex hull. The six nonsterile centers have six
positive contact arcs of angle less than pi on their common radius-d
disk intersection. Their cyclic order is that of the six centers.
Use the definitions and elementary facts of the spoke bound: each
supported site is strict in I, each double is a junction, each smooth
site is a single contact with occupied flanks on its own closed arc,
and neither smooth sites nor nonvertices of I meet R-pairs. We have
```
  16 = 12-t+j,    j<=6,    m<=t<=2,    smooth count >=16-12=4.
```
Thus I has at least ten strict sites. It determines all seven lower
lengths by the nine-set circle argument of the
[three-pair reduction](../n19-h7-three-pair-strata-1243/theorem.md):
otherwise every strict nine-subset is cocircular by Lemma A there,
and a common triple forces ten on a circle. That argument does not
use the value of e. Hence R is third-largest.

If two contacts of a center have a common R-neighbor, call the center
good. By the [two-pair projection](../n19-h7-two-pair-alignments-1237/theorem.md)
a good center has no d-neighbor among the nonsterile centers, and
every nonsterile diameter partner contacts that common R-neighbor.
Here one must allow the sterile vertex as an exception. There are
at most three good centers: with four, at most one d-pair could
avoid the sterile vertex. And at most two d-pairs touch the sterile
vertex by the [fan lemma](../n19-h6-diameter-fan-1198/theorem.md),
since an internal d-entry at that vertex would also be sterile.

Choose four smooth sites S and consider the R-graph on the remaining
8-m strict sites. Disjoint edges cross. On b=6,7,8 cyclic labels
enumerate all such graphs as in the two-pair reduction. Whenever
there is an independent (b-3)-set, there is one for which at least
two of the three remaining vertices have at most two neighbors in
it. This is checked by the imported incidence enumeration; for b=6
two triples would already have at least two common neighbors. Take
this independent set together with S and the m nonvertices. It gives
a nine-set omitting R, with all nonvertices included, at least seven
strict sites, and the required two outside extensions. This contradicts
the **nine-site test allowing two inner nonvertices** in the
three-pair reduction. Its hypotheses concern only the inner palette,
strictness, the extension counts and the ten-circle cap.

All six-label graphs have the indicated independent set. On seven
labels only the step-three cycle remains, and on eight labels any
remaining isolate leaves that cycle after deletion. Both cycle
alternatives are impossible. The cycle gets at least ten contacts:
of sixteen, S takes four and the isolate or nonvertex at most two.
Each center has at most two cycle contacts, necessarily consecutive
in cycle-site order by the short-arc cap argument in the two-pair
analysis. Such a pair has a common R-neighbor. Thus at least four of
six centers are good, impossible.

Consequently m=0 and the eight sites B outside S are R-active. Each
of the six nonsterile centers has exactly two B-contacts by the same
cap argument and the remaining twelve spokes. They are consecutive
in B and the same pair cannot occur twice. Therefore these pairs
occupy six of the eight cyclic gaps of B. At most one B-site can be
missed, so t<=1. The shared endpoints are exactly the occupied
junctions: doubles cannot be smooth and there are no other contacts.

## Labeled incidence tests

Write H_6 for the sterile vertex, H_0,...,H_5 for the others in cyclic
order. Label B_0,...,B_7 cyclically so that H_0 contacts B_0,B_1 in
order. This labeling follows the cyclic arc order: supported sites
are on the boundary of the disk intersection, their cyclic order
persists in the strict hull of I, and a missing strict B-site can
occur only between lists by the cap argument. Choose two missing
gaps among those starting at 1,...,7 and assign the six remaining
gaps in order to H_0 through H_5.

Take the 81 isolate-free inner graphs of the two-pair analysis.
Independently enumerate four through seven hull diameter pairs, all
degrees one through three by activity and the fan lemma. Require
disjoint diameters to cross. Add e hull d-pairs and use the diagonal
sum tests: noncrossing disjoint diameter and d sides force both
diagonals to be diameters, two such d sides force at least one.
In each center's angular list require every interior diameter among
diameters and every d-entry internal among the two top lengths
to have the sterile vertex as its other end. This leaves 452 and
167 outer masks for e=4 and 5, respectively.

Require the good-center restrictions above **only** against
nonsterile partners. Also apply the two-pair diameter transfer:
an R-edge forces a diameter between both outgoing centers where
they exist, and likewise for both incoming centers. Its proof
uses only the two specified contacts at each end and the fact
that the other B-sites lie on the center side of the flank chord;
no site is assumed at the missing gaps. The 81 inner masks have
no R-edge on a side of B.

## Averaging at a junction

Suppose a junction X is occupied and its two centers A,F have a
common diameter partner P. Choose any R-neighbor Y of X. The two
gaps of B incident with X account for both centers, so Y contacts
neither A nor F as no R-edge is a side. Thus AY,FY<=R.

Put P at zero and A,F=(cos u,±sin u). The checker verifies AF<1
at every tested junction, so 0<u<pi/6. We have d>1/2 since I lies within d of both
ends of a diameter. Intersecting the two radius-d circles gives
X=(w,0), where
```
 w=cos u-sqrt(d²-sin²u)>0.
```
Indeed the other root exceeds d: if d<=cos u this is immediate,
and otherwise squaring reduces it to 2d cos u>1, which holds
since d>cos u>=sqrt(3)/2. In particular w<=d.

Let y be the horizontal coordinate of Y. Averaging AY²,FY²<=XY²
gives
```
 2y(cos u-w) >= 1-w².
```
Since 0<cos u-w<1-w this yields 2y>1+w. Therefore
```
 |PY|²-R² = w(2y-w) > w.
```
This forces PY=d; in particular P is nonsterile. Since
1-d²=2w cos u-w², we also have 1-R²>2w-w² and R<1-w.
A third diameter partner of P would have distance at least 1-w
from X, hence d, contradicting the two-spoke bound. The checker
rejects any failure of these forced incidence conditions.

## The minimum count

Whenever such a common partner exists, write mu for the minimum
distance. Then mu<=w, d²-R²>mu, 1-R>mu. We give the count in detail
because there can be an unsupported site and a sterile vertex here.

**Within I.** For two supported sites at distance mu the support
sets are nested. Otherwise, taking U,V exclusive to opposite
ends S,T gives
```
 2(d²-R²) <= US²+VT²-UT²-VS²
           = 2(U-V) · (T-S) <= 2 mu,
```
a contradiction. They thus share a center. Only consecutive
contacts on a short arc can be at minimum distance. This counts
at most 16-6=10 minimum pairs between supported sites.

**Unsupported site.** If t=1 let T be that site, necessarily
R-active. Fix C in I at distance R from T and place T at zero.
If TS=mu with S supported by U set p=S/mu and q=C/R. We have
```
 2 mu p · U = mu²+|U|²-d² < mu²-mu,
```
since |U|<=R. As R<1-mu the angle between p and U exceeds
120 degrees. The strict twelve-site hull has perimeter at least
12 mu and at most pi R (integrate projection widths over a half
turn: twice each width is the sum of projected absolute edge
lengths). Thus mu<=pi R/12<R/3. We also have d<=R+mu. Hence
```
 2R q · U >= R²+(d-mu)²-d² >= R²-2R mu-mu² > 0,
```
using |C-U|<=d and |U|>=d-mu. It follows that the angle between
p and q exceeds 30 degrees, and it is below 90 degrees by CS<=R.
At most one such p lies on each side of q, since minimum neighbors
of T subtend angles of at least 60 degrees. This adds at most two
minimum pairs.

**Pairs touching H.** Each H vertex contributes at most one
ordinary minimum neighbor, meaning either a site of I or another
hull vertex without a shared diameter partner. Indeed for a
fixed diameter partner V of U any such minimum neighbor Z has
VZ>=1-mu>R but VZ is not one, so VZ=d. As in the
[two-pair minimum proof](../n19-h7-two-pair-closed-1247/theorem.md),
the angle VUZ is at most u. To check this without assuming AF<d,
we have w<sqrt(1-d²) since w is the smaller of the two distinct
positive circle roots whose product is 1-d². Thus
(1+mu²-d²)/(2 mu) decreases up to w, where it is cos u. Two
such neighbors would be at distance at most 2 mu sin u<mu.

Any hull-hull minimum pair must involve H_6. In fact the same
exclusive-contact inequality as inside I forces nested spoke
sets, this time with the exclusive sites in I. Two nonsterile
vertices each have at least two contacts but share at most one
occupied junction, making nesting impossible. Therefore a
diameter neighbor of H_6 cannot have an ordinary minimum pair:
it cannot have one in I since H_6 is sterile, and cannot be at
minimum distance from H_6 itself. Ordinary pairs jointly number
at most 7-deg_D(H_6).

For a minimum pair H_i,H_6 with a shared diameter partner, every
diameter neighbor of either endpoint is at distance at least
1-mu>R from the other endpoint, hence joined to it at one or d.
Count every candidate satisfying this necessary condition. The
checker verifies on the remaining common-partner rows that adding
these candidates to the ordinary bound gives at most nine pairs
when t=0 and at most seven when t=1. In either case the total is
at most nineteen, impossible since the minimum occurs at least
twenty times.

## Replay

Run `python3 verify.py` in the repository with assertions enabled,
Python 3.10+. It imports the earlier two-pair incidence checker;
the initial lines in `receipt.txt` are that import. The flag
`--ledger` lists every aligned row and its rejection stage or
survival. There is no quotient beyond the stated labeling.
```
 e  t   aligned   averaging   minimum   kept
 4  0     4542       1939       1776    827
 4  1      465        273        192      0
 5  0     1611        727        594    290
 5  1      145         87         58      0
```
Thus all survivors have t=0, j=4 and no common diameter partner
at any occupied junction. No claim of realizability is made.

