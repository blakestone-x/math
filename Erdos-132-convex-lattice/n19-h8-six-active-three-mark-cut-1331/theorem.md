# Six active sites on eight hull vertices: the three-mark cut

**Theorem.** Assume X is a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with eight strict hull vertices
and exactly six diameter-active sites A. Write D>d for the two
largest lengths. The other two strict vertices U,V satisfy UV=d
by the [low-active reduction](../n19-h8-low-active-reduction-1323/theorem.md).
Let e count d-pairs in A, and let u,v count d-neighbors in A
of U,V respectively, choosing u<=v. Then

* **e+u>=3.**
* **Equality requires (e,u,v)=(2,1,2)** and leaves only the
  following two incidence patterns up to reflection, without
  claiming either is realizable.

Use cyclic hull order 0 through 7 with U=0, V=4. The diameters
are 15,26,37. The d-pairs among these eight vertices are
```
   04 03 14 47 25 36    or    04 03 14 47 27 36.
```
Write J=X minus A, W=J minus U. In equality all twelve sites
of W are strict in W and supported from A, i.e. at d from
at least one of its centers. Four are smooth singles and
the other eight, in cyclic order B_0,...,B_7 with B_0=V, have
diameter pairs precisely B_i B_{i+4}, i=0,1,2,3. The first and
last contacts from each center, as indices of B, are
```
 center        1   2   3   5   6   7
 endpoints    01  23  34  56  67  70.
```
No claim is made here for e+u>=4 or for eight active sites.

## Two layers and the spoke budget

The sole d-pair in J is UV: an inactive d-pair requires two
strict vertices. Every distance from A to J is at most d,
and u,v<=2 by the [inactive degree bound](../second-distance-local-degree2-1030/README.md).
Call a d-pair from A to W a contact; let f be their number,
and c the number of centers of A having a contact. Since d
occurs at least twenty times,
```
             f >= 19-e-u.
```
The centers A union {U} have exactly e+u internal d-pairs;
U has precisely one d-neighbor in W, namely V. Count its
contact **separately**: we will not assume W-sites have degree
two into seven centers. For example V could have three
contacts there.

Suppose e+u<=3, so f>=16. The six or fewer used centers
have at most two contacts per site of W. We need c>=3:
two distinct circles give at most two double contacts.
As in [1234](../n19-h7-spoke-bound-1234/theorem.md), the radius-d
disk intersection contains the noncollinear W, and every used
circle contributes a positive short arc in cyclic center order.
Triple contacts are absent in this six-center system. Let j
be the occupied junction count and t the unsupported count.
Then f=12−t+j, j<=c and t<=2. Supported sites are strict
in W. There are at least f−2c smooth singles, contacts flanked
on their own closed arc by two others. These never meet the
diameter R of W, by short-arc strictness since R<d.
Also V cannot be smooth: all flanks are within d of U,
so short-arc strictness would give UV<d.

There are at least ten strict sites in W, so W determines all
seven lower ranks: otherwise every nine strict sites would be
cocircular by [Lemma A](../n19-h6-four-hull-cycle-1216/theorem.md)
(the remaining sites give zero exceptions at six lengths).
Fixing three and varying the others violates the
[ten-circle cap](../n19-nine-circle10-1022/theorem.md).
Thus R is third-largest. Call a center good if two contacts
share a common R-neighbor. The
[projection lemma](../n19-h7-two-pair-alignments-1237/theorem.md)
applies against every other center having a W-contact, **including
U**: the proof uses only the bounds to W, all noncontact lengths
being at most R, and the existence of that other contact.
No such partner is at d from the good center; if it is a
D-partner it contacts the common R-neighbor.

If f>=2c+5, the five-smooth argument of 1234 gives five
smooth singles and a seven-cycle of R-pairs in W. This step
uses only the twelve-site geometry, t<=2, the lower palette
and the circle cap. Each center has at most two cycle contacts
and two make it good: they must be consecutive in cycle-site
order by the short-cap argument. Thus f=2c+5. As f>=16,
necessarily c=6 and f=17. All six are good, forcing e+u=0,
contrary to f>=19-e-u. Consequently c=6, f=16 and e+u=3.

## Four smooth sites and eight active endpoints

Choose four smooth sites. As in the inner graph part of 1237
and the [six-center reduction](../n19-h7-sterile-sixteen-spokes-1250/theorem.md),
the R-graph on the other 8−m strict sites, m<=2 the number
of nonvertices in W, cannot have an independent (5−m)-set.
Indeed choose one giving two qualifying extensions among
the three outside sites by the six-, seven- and eight-vertex
crossing checks there. Adjoin the four smooth sites and m
nonvertices to obtain the forbidden nine-set of the
[three-pair proof](../n19-h7-three-pair-strata-1243/theorem.md).
No number of internal d-pairs enters this part.

Thus m=0 with all remaining eight R-active, or a seven-cycle
remains with one further site T, possibly nonstrict. In the
cycle case the cycle receives at least 16−4−2=10 contacts,
so at least four centers are good. Only the two other centers
P,Q and U can then carry the three internal d-pairs of
A union {U}. They must form a d-triangle. The four good
centers can supply at most eight cycle contacts and P,Q at
most one each. Thus T is a double. Both its contacts must
be P,Q: a good center already contacts two cycle sites and
can contact T as a third **only if T is the middle contact**
(the middle of any three is R-inactive), impossible for a
double, which is a junction. So P,Q have common contacts
T and U. The two radius-d intersections for centers at distance
d are separated by sqrt(3)d, contradicting the diameter d of J.

We now have four smooth sites and eight R-active endpoints B.
The twelve remaining contacts after smooth deletion force each
center to take two distinct, consecutive B-sites, with no
repeated pair by the cap and uniqueness argument of 1237.
The two omitted gaps need not be adjacent. V is a B-site.

## Incidence search

Label the strict hull cyclically starting at U=0, allowing
every other position for V. Disjoint diameters cross, all
diameters cross UV, and there are three through five diameters:
the [inactive chord proof](../n19-nine-inactive-hull-1020/theorem.md)
makes the graph a forest. Record the three d-marks M on
C=A union {U} and every v-set of active neighbors of V
with u<=v<=2. Apply the strict diagonal tests to disjoint
noncrossing high pairs: two diameters impossible, a D,d pair
forces both diagonals D and a d,d pair at least one D.
All centers in C have W-contacts, so the
[fan test](../n19-h6-diameter-fan-1198/theorem.md) gives
maximum diameter degree two and each d-entry at an end of
its D,d list in C. The fan proof uses only the strictness of
the centers and the distance bounds from W, not any diameter
partner for U. There are 238 masks.

Use the 81 meeting-or-crossing inner graphs without an isolate
or an independent five-set on eight cyclic labels. None has
a side. Number the first endpoint of the first active center
zero, omit two of the gaps starting at 1 through 7 and assign
the six other gaps in order. Try every B-index for V with
the prescribed active contacts. In addition to the projection
rule apply:

* **Opposite sides.** Any contact AX with X in J other than U,V
  crosses UV. In the four-set both chords are diameters d, as
  all other lengths are at most d. Also each R-edge XY avoiding
  U,V crosses UV: in this four-set the cross distances are at
  most R, so X,Y are extreme by the farthest-point criterion,
  and noncrossing would contradict strict diagonal sums.
  Thus contacts at X determine its side, opposite their active
  centers, and two specified sides on such an R-edge must differ.
* **Transfer.** Two list starts joined at R force their
  centers to be D-partners, as do two ends. The transfer
  argument of 1243 applies: no side of B is an R-edge, so
  neither list contains the opposite site.
* **Directional ends.** At an active center with an incident
  d-mark, take the first list endpoint if the marked ray
  precedes all diameter partners and the last otherwise.
  Every R-neighbor of that endpoint must contact the opposite
  center of the mark, by [1276](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md).
  Use the common open semicircle cut of the
  [seven-active transfer](../n19-seven-active-transfer-1324/theorem.md),
  not a containment assumption. The opposite center needs
  only a W-contact, hence U is permitted as receiver with
  singleton list {V}. It is never used as a source.

This leaves 168 alignments. The checker finds **every B-site
supported** and u<=1 in all of them. The latter also rules
out e=1.

## Charging minimum pairs with one exceptional inactive pair

Normalize D=1. Let μ be the minimum; it must occur at least
twenty times. Since W is strict, 12μ<=πR by the perimeter
bound. Here d>1/2 since W cannot consist of the midpoint of a
diameter. Two tests below each give
```
             d²−R²>μ,      1−R>μ.                       (1)
```

Under (1) any minimum pair within A or within J has nested
supports in the other class (use **all** d-contacts across
A,J). Indeed exclusive contacts would give by differences
of squares 2(d²−R²)<=2μ times their separation, at most 2μ.
UV=d within J does not affect any cross-distance test.
No two centers can be minimum neighbors: even restricting to
W each has at least two contacts, and any two share at most
one W-contact by the positive arc description.

If u=1, all J-sites are supported. Supported minimum pairs
share a center and must be consecutive on its short arc,
counting at most (16+1)−6=11 inside J. Here the disks contain
all J, and arc order for counting minimum slots only needs
that the contacts of each fixed center lie on a short arc.
If u=0 there are at most 16−6=10 within W and at most three
more incident with U: it is globally strict and minimum rays
there have pairwise gaps of at least 60 degrees in an open
semicircle.

**Common partner (108 rows).** At a junction X between two
centers sharing a D-partner P, the checker verifies their
separation is below D and an R-neighbor Y of X contacts
neither center. The averaging calculation of 1250 applies:
in coordinates P=0, the centers at (cos θ,±sin θ), we have
0<θ<π/6. Since PX<=d the intersection X has first coordinate
w=cos θ−sqrt(d²−sin²θ)>0, second coordinate zero. Averaging
the two bounds to Y gives 2Y_x(cos θ−w)>=1−w², so
2Y_x>1+w and PY²−R²>w>=μ. Thus (1) holds, the second
inequality following from 1−d²=2w cos θ−w².
At every active center a minimum neighbor in J must be
at d from its diameter partner by (1). Hence the angle at
that center to the chosen diameter ray has cosine
(1+μ²−d²)/(2μ)>=cos θ because μ<=w<sqrt(1−d²).
There is at most one such neighbor by minimum angular
separation. This gives at most 13+6=19 pairs in total.

**Good center without common-partner junction (12 rows).**
The diameter graph here is a matching of three edges, checked
on the labels. Apply the [good-center gap and two-end bound](../n19-h7-sterile-good-center-exclusions-1251/theorem.md)
on W. Specifically, its good center has a diameter partner
contacting the common R-neighbor; the gap proof needs just
this geometry, d>1/2 and 12μ<=πR. It gives (1) and the
bound of two mixed minimum pairs into **W** per diameter, or
six total. It is important not to include U in that argument:
two minimum neighbors at opposite ends are compared at length
at most R. A minimum edge from U to A forces a d-edge from
U to the opposite end of its diameter by (1), so adds at most
u pairs by the matching. The totals are at most 13+6=19
when u=0 and 11+6+1=18 when u=1.

## The last matching tests

The other 48 labels all have the three-edge matching. We
apply only the **local** configurations from the following
seven-hull proofs, taking six distinct active centers when
six are needed. R is the third length. A low pair means at
most R. For an R-active site all its contacts to A occur
in the recorded lists, so all unrecorded distances to A
are low. This holds also when the R-active site is V.
The extra contact UV does not appear as an active-center
contact. No step assumes that X has only seven hull vertices.

* 24 labels contain both full and incomplete instances of
  [1279](../n19-h7-three-pair-junction-incompatibility-1279/theorem.md).
  The checker selects two diameters PQ,BF, joined by the
  R-pair of common contacts at P,B and Q,F. It requires low
  bases PB,QF and counts the unit marks BQ,PF. The geometric
  incompatibility needs no overlap between the instances.
* 2 full and 10 one-mark cases have an extra unit flank.
  The function `extra` verifies the entire local data of
  [1301](../n19-h7-three-pair-extra-flank-1301/theorem.md)
  and [1307](../n19-h7-three-pair-two-half-flanks-1307/theorem.md)
  respectively: the added diameter, side test, second R-edge,
  indicated spokes and low-pair lists. The local U,V symbols
  there are two further active centers, **not** our inactive
  pair. Only those six active sites, four W-sites, crossing
  and the common rank bounds enter these obstructions.
* 8 labels have the reversed wings of
  [1312](../n19-h7-three-pair-reversed-closed-1312/theorem.md).
  The checker requires the six-center cyclic order up to
  reversal, the exact induced two top graphs there, exact
  contacts on those four R-active sites to those centers,
  and the two R-edges with no others on those four sites.
  Again the geometric rank contradiction is local.

This leaves the four printed rows. Reflection of the hull
indices by i to −i modulo eight pairs the first with the
fourth and the second with the third, with the corresponding
reversal and reindexing of B. This gives the stated patterns.

Run `python3 verify.py` with assertions enabled for the
incidence search; `--ledger` adds every rejection witness.
A row lists A, its diameters, the three marks on A union {U},
the hull label of V, its active neighbors, its B-index,
the arc endpoints and the R-graph. Witness indices 1250
and 1251 indicate the two minimum arguments above; the
others give the cited local obstruction. The earlier
nine-site and local rank computations are inherited.

