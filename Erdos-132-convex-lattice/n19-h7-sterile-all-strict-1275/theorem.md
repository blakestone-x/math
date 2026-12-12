# Fifteen spokes, a sterile center and twelve strict inner sites

**Theorem.** Suppose a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 has seven strict hull vertices
H, all diameter-active. Let the number of pairs at the second
length d be five inside H and fifteen between H and the other
twelve sites I. Assume one sterile hull vertex U (no d-spoke).
Then I cannot be in strictly convex position.

The proof treats the stratum of **zero** inner nonvertices.
It does not address seven-hull sectors with no sterile vertex.

## Setup

Suppose all sites of I are strict in I. Write D for the full
diameter and R for the diameter of I. By the circle argument of
the [three-pair reduction](../n19-h7-three-pair-strata-1243/theorem.md)
I uses all seven lower lengths. In particular R is third-largest.
All distances from U to I are at most R by sterility, so
`J = I union {U}` is a thirteen-site set of diameter R with only
seven lengths.

Use the [spoke bound](../n19-h7-spoke-bound-1234/theorem.md).
There are six nonsterile centers with short contact arcs in cyclic
order, t unsupported sites and 3+t occupied junctions, with t<=3.
Let S be **all** smooth sites (single contacts flanked on both
sides on their own closed arc). There are s>=15−12=3 of them;
none meets an R-edge in J. Indeed the two flanks are within R
of any site of J and the short-arc constraint gives strict
inequality in between. In general, on a radius-d circle centered
at A, the constraint of distance at most r<=d to Z different
from A is
```
  (Z−A) · (X−A) >= (|Z−A|² + d² − r²)/2 > 0.
```
If two distinct points satisfy this, the open short arc between
them satisfies it strictly.

As in the [one-sterile analysis](../n19-h7-sterile-sixteen-spokes-1250/theorem.md),
a good center (two contacts with a common R-neighbor in I)
has no nonsterile d-partner in H, and every nonsterile D-partner
contacts that neighbor. There are at most three good centers:
with four, only one pair of nonsterile centers could have length
d, and at most two such pairs touch U by the fan lemma. If
s>=5, the five-smooth argument of the spoke bound gives the
step-three R-cycle on the other seven sites after selecting five.
These seven receive ten spokes, with at most two per center,
and every center receiving two is good. This forces at least
four good centers, impossible.

Put B=I minus S. Its size b is eight or nine.

## One outside witness suffices

Let K be an independent eight-set for the R-graph of I and
suppose at least one site Y of I outside K has just one
R-neighbor in K. Then **U has an R-neighbor in K**.

Otherwise W=K union {U} uses at most six lengths, all below R.
Here U is strict in W, and deleting it exposes eight strictly
convex sites. We use the exact computations of the
[swap test](../n19-h7-three-pair-smooth-placements-1260/theorem.md).
If W has six lengths, Y has seven old distances and one
strictly larger distance to K, and K with Y is strictly convex.
The six-length part of that test excludes even one such Y,
without testing YU. For fewer lengths the same deletion test
makes W circular. Apply Lemma B of the
[nine-site analysis](../n19-h6-four-hull-cycle-1216/theorem.md)
on **J**. Its grid argument needs thirteen sites using at most
seven lengths and the global [ten-circle cap](../n19-nine-circle10-1022/theorem.md).
Among four extra sites at least three are noncentral; it does
not need U to be nonextreme, or the thirteen sites to be
strictly convex. This too is impossible.

## Inserting U in the inner order

Enumerate R-graphs E on the cyclically ordered B, adding edges
in increasing order and retaining later edges meeting or crossing
all previous ones. These are all possibilities since disjoint
diameters cross. Discard any graph with an independent (b−3)-set
T and at least two of the three other vertices each having at most
two neighbors in T. Indeed T union S gives an impossible nine-set
by the nine-site test in the three-pair reduction.

Every R-active site remains strict in J since it is a diameter
endpoint. This includes any B-site at distance R from U, even
when isolated in E. The strict sites of J other than U are in
their old cyclic order. Thus one can insert U in the B order,
immediately after some B_g, compatibly with all these sites:
labels of any vertices lost upon adjoining U can simply be
retained in the list in their former order on either side of
the insertion. We use cyclic tests only on vertices guaranteed
to be strict in J.

For each gap g, collect all possible R-neighbors v of U. Require
that Uv cross every nonincident edge ij of E. For i<j this says
that exactly one of i<v<j and i<=g<j holds. Discard g if there
is an independent (b−4)-set T among B avoiding all candidates,
with at least one remaining B-site having just one neighbor in
T. Indeed K=T union S contradicts the preceding witness test.
This leaves 8 and 766 inner graphs having some retained gap
on eight and nine labels, respectively.

## Alignments before angular tests

Write U=H_6. Take the 167 outer masks from the one-sterile
analysis, using only activity, fan and diagonal restrictions.
After deleting the smooth sites each center's list consists
of its first and last contact or just a singleton. There are
15−s entries: hence one singleton when b=8, none when b=9.
Label the first contact of H_0 by B_0. As in the three-pair
reduction, the supported sites occur in arc order also in
the cyclic order on B. Use the following exact choices:

1. Choose the singleton center if applicable. For t=0 through 3
   choose the 3+t shared boundaries among the six cyclic center
   boundaries. A singleton cannot be shared on both sides.
2. At a shared boundary identify the end with the following start.
   All other successive distinct events, including the cyclic wrap,
   advance by one label plus the number of unsupported sites
   inserted there. Distribute t extra units in every way over
   the b−t advances. This gives 726 and 364 patterns respectively.
3. Within a two-site list any skipped sites must be R-inactive
   in I by the open-cap test of the three-pair reduction.
   Apply the good-center restrictions above. Transfer any R-edge
   between starts of two-site lists to a D-edge between their
   centers, and similarly for ends, skipping cases in which one
   list contains both ends of the R-edge. The proof in the
   three-pair reduction allows skipped inactive sites and
   requires only those specific lists.

Count a row by the inner graph, contact pattern and outer mask,
**not** by the choice of surviving insertion gap. No eight-label
row survives. On nine labels there are 58,296 rows. The next
two arguments eliminate them.

## A directional test at the inserted site

Let A be a nonsterile center with AU>=d. Let X,Y be the start
and end of its contact list. The checker verifies XY is not
an R-edge in every such use. If XC=R in I then **U is inserted
between X and C in the forward cyclic direction**. Likewise
if YC=R then U is inserted between C and Y. These statements
involve only U and the two endpoints of an R-edge.

For the first assertion take X=(0,0), C=(R,0) and Y above
the line XC, reflecting if necessary. Indeed C is not Y and
cannot be skipped inside the list, so the cyclic order is X,Y,C.
The point C is on the center side of XY by the open-cap argument.
Consequently A lies strictly below XC by the coordinate calculation
in the diameter transfer. Explicitly for Y=(u,v), v>0, we have
0<|Y|²<=2Ru and A=Y/2+w(v,−u), w>0; d>R gives w>v/(2u).

On ray AU take P at distance d from A. Then CP<=CU<=R,
since AC<=d and distance to C increases strictly along this
ray beyond radius d. Ray AX cannot lie strictly between AU
and AY, since X would then be on the open short arc PY and
have distance below R to C. All these rays lie in the hull
angle at A, less than pi. Nor can AX coincide with AU: if
AU=d this identifies X with U, and otherwise CU>CX.
Hence U and Y are on the same open side of AX.

But the cosine law gives
```
 cos(angle AXU) <= UX/(2d) <= R/(2d) <= cos(angle AXC)
```
using AU>=d and AC<=d. Since A is below XC with positive
horizontal coordinate, and Y above XC with positive horizontal
coordinate, C and Y are on the same side of AX. A ray XU
on that side but below XC would make a strictly smaller angle
with XA than XC does. Collinearity with XC is also impossible
since U,X,C are strict in J. Thus U is above XC, proving the
claimed insertion. Reversing the list proves the end assertion.

The checker keeps a gap only if it meets all these requirements.
Now 142 rows remain, 71 on each outer mask:
```
         D                d
  03 14 25 26      02 04 13 15 24
  03 14 25 36      04 13 15 24 35
```

## Bracketing by two nonsterile d-neighbors

Suppose center A has two nonsterile d-neighbors L,F in H
with a D-partner P angularly between them. Then **every**
d-contact X in I at A lies on the open short arc LF about A.
Indeed if AX were beyond AL away from AP, take a spoke from
L to Q in I. Both X and the radius-d point on AP are within
d of Q: the latter is on segment AP whose endpoints are
within d of Q. The short-arc inequality would give LQ<d.
Equality of rays AX and AL would identify X with L. The
same argument applies at F, proving the assertion.

Thus for any R-neighbor C of X in I, at least one of L,F
contacts C. Otherwise both LC,FC<=R, giving XC<R by the
short-arc inequality again. In particular any such C is in
the endpoint list of L or F, since it is not smooth.

On each of the last 142 rows the checker finds a center A
with the specified two flanks, a contact X and an R-neighbor
C violating this requirement. No assumption of regularity,
nor any lower distance assignment, is used.

## Replay

Run `python3 closure.py` with assertions enabled, Python 3.10+,
in the repository. The first lines of `receipt.txt` come from
the imported one-sterile checker. The flag `--ledger` lists
the 142 rows with t, endpoint lists, R-edges, D-edges, d-edges,
surviving gap indices and the rejecting tuple (A,L,F,X,C).
The first three entries of that tuple are H indices, the
last two are B indices. The witness test inherits the exact
nine-site and swap computations cited above.


## Corollary: no sterile seven-hull center

In the nineteen-point exactly-nine-distance problem, any
counterexample with seven strict hull vertices must have a spoke
at every hull vertex. To see this, apply the
[spoke bound](../n19-h7-spoke-bound-1234/theorem.md), including its
prerequisites of diameter activity and at most five hull pairs
at distance d. A sterile vertex requires e=4 or e=5 and at
most sixteen spokes. The
[sixteen-spoke exclusion](../n19-h7-sterile-sixteen-spokes-closed-1261/theorem.md)
then forces e=5 and fifteen spokes. There are at least nine
strict inner sites, since fifteen spokes with maximum two per
site and at most six occupied junctions require at least nine
supported sites. Batches
[1267](../n19-h7-sterile-fifteen-spoke-three-nonstrict-1267/theorem.md)
and [1271](../n19-h7-sterile-fifteen-spoke-one-two-nonstrict-1271/theorem.md)
exclude three, one and two inner nonvertices. The theorem above
excludes zero, completing the sterile-center obstruction.
