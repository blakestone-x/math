# Seventeen spokes: a directional test and the shared-diagonal obstruction

**Theorem.** In a nineteen-point exactly-nine-distance counterexample
to Erdős–Pach #132 suppose all seven strict hull vertices H are
diameter-active, and all seven have spokes at the second-largest
distance d to the twelve remaining sites I. Suppose there are
exactly seventeen spokes and e=4 or 5 pairs at d inside H.

Then **e=5 is impossible**. For e=4 all twelve sites of I are
supported and strict in I, and at most 297 labeled incidence rows
remain under the tests below. Every such row contains at least
one of the marked trapezoids defined below. These are necessary
data, not realized shapes.

## Lifting three marks

Use the notation of the [three-pair reduction](../n19-h7-three-pair-strata-1243/theorem.md)
and [seventeen-spoke witness](../n19-h7-three-pair-full-support-1249/theorem.md).
Write D for the diameter and R for the diameter of I. We justify
why **every triple** of actual hull d-pairs occurs among the
6,480 surviving rows there, with the same remaining labels.

* The inner arguments for seventeen spokes use seven nonsterile
  centers, at most two spokes at each inner site, the circle cap
  and the palette bound. These hold unchanged. The argument
  excluding five good centers uses at least three hull d-pairs.
  The degree, crossing, fan and diagonal conditions remain
  necessary when retaining only three marks. In particular a
  good center has no d-neighbor, and each of its D-partners must
  have the indicated contact. The contact lists, cap restrictions,
  and transfer of R-edges to D-edges do not depend on which
  hull d-pairs we record. Thus the seventeen-spoke enumeration
  in the three-pair reduction applies to every triple. In
  particular R is third-largest.
* The witness proof requires strict flanks: if a center has
  two D-partners their mutual distance must be below d. The
  linked checker asserts that it is neither D nor marked d
  on **all** enumerated seventeen-spoke rows, before rejecting
  witnesses. If it were d, take a triple containing it to get
  a contradiction. The witness and subsequent minimum count
  use the actual spokes, strict flanks, diameter graph, inner
  data, and multiplicity at least twenty for the minimum,
  not absence of further d-pairs. Hence every triple survives
  in the same labeling. In particular I is fully supported
  and strictly convex in I.

Write B for the nonsmooth sites of I, in cyclic order. A smooth
site is a single contact between two other occupied sites on
its own arc. All R-pairs lie in B. The list at each center after
removing smooth sites is its ordered first and last contacts,
or a singleton recorded twice. As there, take the singleton
center as H_0 if present, fix B_0 at the first contact of H_0,
and use compatible cyclic orientations for centers and lists.
Group the 6,480 rows by lists C, inner R-graph E and hull
D-graph G. Form each e-set M of marks for which every triple
is present in the group. This necessary test gives 4,525
rows for e=4 and 1,700 for e=5.

## The directional flank test

For a marked pair A,L of hull centers the ray AL comes either
before all D-partners or after all of them in the interior angle
at A by the [fan lemma](../n19-h6-diameter-fan-1198/theorem.md).
Take the order starting at the ray to the next hull vertex
and ending at the preceding one. At a fixed center, the order
of the contacts on the disk-intersection boundary is the same
angular order: each boundary arc is traversed in the positive
orientation of its supporting disk when the hull order is
positive, and all rays are in this angle of width below pi.

Suppose L comes first. Then **every** spoke ray from A comes
after AL. Otherwise take a spoke LQ and a D-partner P of A.
On ray AP the radius-d point is within d of Q, since it lies
on segment AP whose two ends are within d of Q. The earlier
spoke at A ends within R of Q. Thus L would lie on the open
short arc between two radius-d points within d of Q, forcing
LQ<d. A coincident spoke ray would identify L with its inner
endpoint. The same argument works in reverse if L comes last.
Here we used the short-arc inequality: on the radius-d circle
about A the constraint of distance at most r<=d to Q different
from A is
```
 (Q−A) · (X−A) >= (|Q−A|²+d²−r²)/2 > 0.
```
Between distinct admissible points on their short arc this
inequality is strict.

For two distinct list endpoints X,Y at A, if L comes first,
then every R-neighbor Z of X **must contact L**. Indeed X
is strictly between L and Y on the short arc, and YZ<=R.
If LZ were at most R we would have XZ<R. Thus LZ=d and Z
is a listed endpoint because it meets an R-pair. If L comes
last apply this rule at Y. Test both directions of each mark.
We never test a singleton as the two-endpoint list, but it
can be the receiving list. Nothing is assumed at an unoccupied
junction. This leaves 489 and 48 rows respectively.

## Two trapezoids

Normalize d=1 for the rest of the proof, so D>1 and R<1.
Call A,B,C,F with X,Y a marked trapezoid if
```
 AC=BF=D,     AF=BC=1,    AX=BX=CY=FY=1,    XY=R,
```
where A,B,C,F are distinct hull vertices and X,Y are inner
sites. The equal diagonals cross; the line through X and Y
is the perpendicular bisector of AB and of CF, as follows
also from the coordinates below.

The forbidden overlap consists of this trapezoid and another
P,B,Q,F with Z,W in place of X,Y. Require six distinct hull
sites and four distinct inner sites, with A,P opposite across
BF. Require the displayed D and 1 pairs in the two lists to
be the **only** such pairs among the ten sites. All other
distances are at most R. The checker tests these hypotheses
directly; in particular it does not infer a lower length merely
from omission of a mark in one three-mark subrow.

### Congruence at fixed D and R

Set a=AB, b=CF, both in (0,1), and take B=(0,0), F=(D,0).
Reflect to put A above BF, so C lies below. To see the two base directions agree, reflect across the
perpendicular bisector of AB. It sends C to F since the two
radii to A,B are exchanged, and C,F lie on the same side of
AB (AC crosses BF). Hence AB and CF are parallel with common
bisector. In coordinates for a unit vector e along BA, write
A=a e and C=F−b e. Both perpendicular bisectors coincide, so
F · e=(a+b)/2. Thus
```
 D²=1+ab,  h=(a+b)/(2D),  k=sqrt(1−h²),
 e=(h,k),  f=(k,−h),  L=Dk=sqrt(1−(a−b)²/4).
```
With l_u=sqrt(1−u²/4), the two junctions are
```
 X=(a/2)e + l_a f,       Y=F−(b/2)e − l_b f.
```
The other sign at X places it at distance at least L+l_a>1
from F, forbidden for an inner site. Likewise at Y use B.
Therefore R=l_a+l_b−L.

Put p=ab/4, fixed by D. Then
```
 v=l_a l_b=sqrt(L²−2p+p²),     S=l_a+l_b=sqrt(1+L²−2p+2v).
```
At fixed p the function S−L has derivative
`(L+L/v)/S − 1`, strictly positive since
```
 (L+L/v)²−S² = (L²−v²)(1+2v)/v² + 2p > 0.
```
All radicals remain positive between any two admissible values
of L by monotonicity of the radicands. Thus R fixes L, hence
the difference in absolute value and the product of a,b.
The unordered base lengths of the two trapezoids are identical.

Interchange B,F and the associated labels on **both** trapezoids
if necessary so a<=b. The second trapezoid is obtained by the
same formulas with base lengths (a,b) or (b,a), followed by
reflection across BF. This accounts for both assignments,
since P is opposite A across BF.

### Exact rank obstruction

We give the details of the two-variable interval proof in
`ranks.py`. It proves the ten sites require at least eight
lengths below 1 or violate the upper bound R. Only seven such
lengths exist.

Write x=a/b, z=b², H=(1+x)/(2D), so h=bH. For a pair of
coefficients u=(u1,u2) use the linear map
`[u]=(z u1,b u2)` and the product
`<u,v>=z u1 v1+u2 v2`, so that `|[u]|²=z<u,u>`.
Store sites near B by their coefficients and sites near F
by the coefficients of their offsets **subtracted** from F.
Define
```
 e0=(H,k),     n(t)=(H/2+t k, k/2−z t H),
 y=n((2−x)/(4(L+l_b))),    w=n((2x−1)/(4(L+l_a))).
```
These follow by rationalizing L−l_b and L−l_a. With bar
denoting negation of the second component, the coefficient
table is
```
 near B:   B=0   A=x e0   Y=x y      near F:   F=0   C=e0   X=w
 same:           P=bar A  W=bar Y              Q=bar C   Z=bar X
 swapped:        P=bar C  W=bar X              Q=bar A   Z=bar Y.
```
For a same-side pair the normalized squared distance is
`N=distance²/z=<u−v,u−v>`. For an opposite-side pair put
`(s,t)=u+v`; the normalized deficit is
`T=(1−distance²)/z=2Ds−x−z s²−t²`.
The checker uses these pairs:
```
 N: AB BY YW AW AP CF XF XZ CZ CQ
 T: AQ CP AZ PX CW QY XW ZY XY
```
All must have length at most R=XY. Check the ceiling and
then seek eight disjoint intervals of squared distances,
greedily taking the lowest upper endpoint and skipping all
intervals meeting or preceding it. If the N block is strictly
below the T block in actual distances, count separately
in the normalized coordinates. Since z>0, disjointness at
either scale certifies distinctness.

Near x=0 the checker also tries the following strict chains.
For the same assignment:
```
 BY < AB < AW < AP < XF < CF < CZ < CQ.
```
The first four are compared after canceling the common
positive factor x² in normalized squares. For the swapped
assignment:
```
 BY < AB < BW < YW < AW < CF < AP
```
together with AP<R or AW<XW<CF. Here BW=XF. Cancel x²
for the first comparison and use the following expressions
for three successive differences of normalized squares
after division by x (write ||u||²=<u,u>):
```
 YW vs BW:  x ||y||² − 2<y,W>
 AW vs YW:  x (1−||y||²) − 2<e0−y,W>
 AP vs CF:  x − 2<e0,P>.
```
The checker requires strict positivity and also checks all
the other comparisons; these chains are not assumed universal.

Subdivide the closed unit square in x,b into four equal
rectangles whenever no test yet succeeds. Boundary values
zero are included in the interval bounds only; the cancellations
use the actual positive variables. Endpoints are integer
multiples of 2^(-40), with outward rounding, reciprocal
only at certified positive denominators, and integer square
root bounds using nonnegativity of true radicands. Depth
nine suffices. The same assignment uses 307 leaves, the
swapped one 721, with no unresolved rectangle.

## Counts and replay

```
 e    lifted    after flanks    shared diagonal    left
 4     4,525          489             192          297
 5     1,700           48              48            0
```
Of the 297, 234 have one marked trapezoid and 63 have two
without a shared diagonal. No claim is made about realizability
or about fewer than seventeen spokes.

Use Python 3.10+ with assertions enabled:
```sh
python3 ../n19-h7-three-pair-full-support-1249/verify.py --residual > rows.txt
python3 lift.py rows.txt
python3 ranks.py
```
The lift checks the digest of the 6,480 rows against the linked
receipt. Add `--ledger` for post-flank rows and the selected
overlap (A,B,C,F,P,Q,X,Y,Z,W), or `--residual` for only
retained rows before summaries. The earlier classification
and exact circle computations are inherited.

