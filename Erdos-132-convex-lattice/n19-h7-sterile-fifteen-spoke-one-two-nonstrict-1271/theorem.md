# Fifteen spokes with a sterile center: excluding one or two inner nonvertices

**Theorem.** Suppose a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 has seven strict hull vertices
H, all diameter-active. Exactly five pairs in H and fifteen
spokes from H to the other twelve sites I have the second-largest
length d. Assume one sterile hull vertex U (no spoke). Then the
number m of nonvertices in I relative to its own convex hull
is neither one nor two.

## Reduction to eight active sites

Assume m=1 or 2. Use the [spoke bound](../n19-h7-spoke-bound-1234/theorem.md)
and [one-sterile analysis](../n19-h7-sterile-sixteen-spokes-1250/theorem.md).
Write D for the diameter and R for the diameter of I.
At least ten sites of I are strict. Hence I determines all seven
lower lengths by the nine-site circle argument of the
[three-pair reduction](../n19-h7-three-pair-strata-1243/theorem.md),
and R is the third-largest length. Each of the six nonsterile
centers has a short arc. There are at least 15−12=3 smooth sites:
these are single contacts with occupied flanks on both sides
on their own arc. No smooth site or nonvertex meets an R-pair.

Select three smooth sites S. Write B for the remaining b=9−m
strict sites of I. The R-graph on B has disjoint edges crossing.
By the enumeration in the three-pair reduction, if there is
an independent (b−3)-set then one can be chosen so that at least
two of the three remaining sites have at most two R-neighbors
in it. Adjoining S and all m nonvertices gives a nine-site
set omitting R, with at least seven strict sites and the required
qualified extensions, impossible by the nine-site test there.

For b=7 this leaves only the step-three cycle. For b=8 an
isolate would again leave that cycle on seven sites. Either
cycle receives at least 15−3−2=10 spokes: the three smooth
sites take one each, nonvertices none and the possible isolate
at most two. Each center has at most two cycle contacts and
a pair must be consecutive in the cyclic order by the short-arc
cap argument. Such a pair shares an R-neighbor. Thus at least
four centers are good. By the one-sterile analysis each good
center has no nonsterile d-neighbor, and U has at most two
hull d-neighbors by the fan lemma. This would allow at most
three hull d-pairs, not five.

So m=1. Denote the nonvertex by N. All eight sites B are
R-active, each of six centers has exactly two B-contacts
(there are twelve such spokes), and these pairs are distinct
and consecutive in B by the same cap and uniqueness arguments.

## Incidence and three exceptional rows

Use the labeling of the one-sterile analysis: U=H_6 and
H_0 through H_5 are the six other centers in order, assigned
six consecutive-site pairs in cyclic order on B starting
with 01 at H_0. Two of the other seven gaps are omitted.
The contact data on B are exactly of the earlier combinatorial
form. Here N is unsupported, and there may be another
unsupported site in B. We use only the earlier **initial**
tests: the 81 isolate-free inner masks, 167 outer masks for
five hull d-pairs, good-center restrictions against nonsterile
partners and diameter transfers between existing incoming
or outgoing contacts. These tests require only the indicated
contact lists, activity, strictness of B and the palette.
In particular we do **not** use the sixteen-spoke minimum count.

The checker gives 1,756 rows split by R-edge count as follows:
```
     four      five       six
    1,154       599         3
```
Each contains the opposite matching 04 15 26 37. With five edges
the extra edge is of cyclic step three. The three six-edge rows
are excluded as follows:

* With gaps 1 and 6 omitted (gap i starts at B_i), H_2 and H_3
  share contact B_4 and have common D-partner U. Their separation
  is less than D. The R-neighbor B_0 of B_4 contacts neither
  center. By the **averaging at a junction** calculation in the
  one-sterile analysis this forces UB_0=d, impossible. Only the
  two radius-d circles and the bounds H_2 B_0,H_3 B_0<=R enter
  that calculation.
* In both others gaps 3 and 7 are omitted. Apply the
  [path-order lemma](../n19-h7-two-pair-path-order-1245/theorem.md)
  on the hull diameter path 3,0,4,1,5. The three flanks 34,01,45
  are strictly below d, with occupied junctions B_5,B_1,B_6.
  Their successive separations both equal R, and both three-edge
  chords are at most d. Thus those chords must be equal. Yet
  13 is strictly below d and 05 equals d.

## A maximizing transversal

All U-to-I distances are at most R by sterility. The distances
to S are strictly below R, because the two flanks of each
smooth site are within R of U, and the radius-R constraint
on the supporting radius-d circle cuts a short arc with strict
inequality between those flanks. Also UN<R by strict convexity
of the disk about U and nonextremality of N.

Each B-site is still strict in I union {U}: it is an endpoint of
a diameter R in that set. Insert U after B_g in the cyclic order
on B union {U}. For UB_i=R the edge would have to cross the three
opposite matching edges disjoint from it, so there must be at
least three B-sites on each side. Thus i=g+4 or g+5 modulo eight.

Take a family of independent transversals T of the opposite
matching containing B_g and B_(g+1), thus avoiding both possible
R-neighbors of U. The family is nonempty. Indeed the two endpoints
of an extra edge cannot be forced together since its cyclic step
is three; if needed avoid an undecided endpoint by taking its
mate. At every member one can swap at least one selected site
z for its mate Y and stay in the family: there are two free
pairs and at most one flip can complete the extra edge from an
independent choice. Also at least three of the four outside
B-sites each have a **unique** R-neighbor in T, necessarily
their matching mate. These neighbors are distinct.

Choose T maximizing the number k of lengths of
```
               W = T union S union {N,U}.
```
All nine sites use at most six lengths, strictly below R. The
five sites T union {U} are strict in W, and on deleting U,N
the remaining seven are strictly convex. For a swappable z
the mate Y has only old distances to W minus z if k=6, by
exhaustion, or if deletion of z preserves k, by maximality.
The second condition is checked on all admissible labels with
k<6 below. In particular YU must then be old. In every case
Yz=R exceeds the old maximum, and the seven sites together
with Y must be strictly convex in I.

## Two-stage exact test

Use the [Amit–Claude v3](https://hexagonmath.org/pdf/2610.00534v3)
nine-site classification, Section 8.2 and Proposition 18, and
[g7-v3 tables](https://github.com/alonamit1729/planar-distance-sets/tree/g7-v3/seven-distances).
Completeness is inherited. Neither flexible pattern has a
strictly convex seven-subset: 124 by the diagonal test of
[batch 1216](../n19-h6-four-hull-cycle-1216/theorem.md), and
520 by its three disjoint collinear triples.

The checker `mates.py` adapts the exact predicates of the
[swap test](../n19-h7-three-pair-smooth-placements-1260/theorem.md).
On each rigid root label try every ordered deletion pair U,N
such that U is strict in W, the remaining seven are strictly
convex and at least four of them were strict in W. Out of 814
labels three have nonpositive lengths and 636 fail this test.
There are 6,708 admissible deletion pairs. For each possible
strict z among the remaining seven, verify that if k<6 then
deleting z preserves k.

First test a swappable endpoint z. Use as anchors the first
three strict vertices of W other than z. Try all k³ assigned
old squared radii r,s,t. An assignment already realized by a
member of W is impossible by uniqueness. For anchors i,j,l,
writing D_ab for squared distances, set
```
 A=D_ij, B=D_il, U0=A+B−D_jl, det=4AB−U0²,
 p=A+r−s, q=B+r−t, M=2Bp−U0 q, L=2Aq−U0 p.
```
Require Mp+Lq=2r det. The proposed squared distance to x
multiplied by det, with v=D_ix, is
```
 (r+v)det − M(A+v−D_jx) − L(B+v−D_lx).
```
Require positivity and overlap with a scaled old length
for x other than z. For z require a possible value strictly
above the old maximum, rejecting also when the difference
from that maximum vanishes modulo the defining polynomial.
Require the remaining seven with Y to pass strict support
in the twice-dot-product map along ij,il where Y maps to
(p,q). Root intervals of width at most 10^(-35), outward
bounds at integer scale divisible by 10^21, polynomial
collinearity tests, and certified orientation signs are
as in the swap test. In the proposed extension reject only
certified collinearity or the absence of a possible supporting
line through some site and another site.

Nine assignment/deletion visits survive the first test, all
with six lengths, on zero-based patterns 141,471,497,546,609.
Now for **each** strict z of W among the remaining seven, test
an outside matching mate with exactly one R-neighbor z in T.
Its distance to U is unrestricted in this second test; all
other distances to W except that to z must be old by k=6.
Use the first three of the seven excluding z as noncollinear
anchors and repeat the same checks, skipping U entirely.
At most one index z survives in each visit, fewer than the
three required. This excludes m=1 and proves the theorem.

## Replay and scope

Run with Python 3.10+, assertions enabled and SymPy 1.14:
```sh
python3 check.py
base=https://raw.githubusercontent.com/alonamit1729/planar-distance-sets/g7-v3/seven-distances
curl -fsS "$base/certificates/L9.json" -o L9.json
curl -fsS "$base/fifteen/solutions9.json" -o solutions9.json
python3 mates.py
```
The initial lines of `receipt.txt` come from the imported
earlier checker. This proof addresses m=1,2 only and is
independent of the three-nonvertex case.

