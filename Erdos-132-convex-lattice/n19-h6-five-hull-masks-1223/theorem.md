# Five hull second-distance pairs: three masks and the heptagon exclusion

**Claim.** In the nineteen-point exactly-nine-distance counterexample
branch with six strict hull vertices and five hull second-distance
pairs, the diameter count must be three or four. There is a single
cyclic mask for each count up to rotation, with explicit parameters
given below. This does not eliminate either of these two masks.

## Incidences and masks

Scale the second-largest distance d to 1, and write D>1 for the
diameter. Label the strict hull H counterclockwise 0 through 5.
By the [fan theorem](../n19-h6-diameter-fan-1198/theorem.md), all
six vertices have a nonextreme neighbor at distance 1. The diameter
graph is a path forest with no isolates and three through five edges.
At each center the hull 1-neighbors must be extreme entries in the
angular list of hull D,1-neighbors.

The checker enumerates the diameter and 1 masks from the 15 pairs.
Disjoint diameters must cross. Noncrossing disjoint D,1 edges force both
diagonals of their quadrilateral to equal D; for noncrossing disjoint
1,1 edges at least one diagonal is D. These tests use the strict
diagonal-sum inequality. The surviving masks are exactly six rotations
of each row (ij abbreviates a pair of labels):
```
  diameter pairs          hull pairs of length 1
  03 14 25                02 04 13 15 24
  03 14 25 35             02 04 13 15 24
  02 03 13 14 25          04 12 15 24 35
```
These are necessary masks, not existence assertions.

The [cyclic contact theorem](../n19-nine-h6-cyclic-spokes-1031/README.md)
shows that the thirteen nonextreme sites have zero, one, or two
contacts at length 1 to H. Each double contact is a junction of
adjacent hull centers, with at most one per hull side. All distances
between nonextremes are strictly below 1 and their distances to H
are at most 1. At least 15 contacts are needed since D is rare and
only five hull pairs have length 1. Hence at least two junctions
and at least three single contacts must occur.

## The last row forces a regular heptagon minus a vertex

Put 1=(-1/2,0) and 2=(1/2,0) with all other vertices above this line.
From 14=25=D and 24=15=1, vertices 4 and 5 are (k,l) and (-k,l),
where k=(D²-1)/2 and l>0, l²=D²-D⁴/4.
Reflection across the vertical axis then exchanges 0 and 3: the
circles specified by 02=D and 04=1 map to those given by 31=D and
35=1. The correct intersection is unique by convexity: 0 and 1
are on the same side of line 24, and 3 and 2 on the same side of 15.
Since 03=D and by the cyclic order,
```
   0=(-D/2,h),  3=(D/2,h),   h>0,  h²=D²-(D+1)²/4.
```
Squaring the identity 2hl=(D/2+k)²+h²+l²-1 from 04=1 gives
```
  (D-1)(D²+D+1)(D³+D²-2D-1)=0.
```
The cubic has a unique root above 1 by monotonicity and its signs
at 1 and 2. This determines all the coordinates uniquely. A regular
heptagon with the vertex between 1 and 2 omitted, scaled to unit
step-two chord, realizes exactly those equalities by counting steps.
It therefore is the forced hull. Let M denote the missing grid site,
O the circumcenter.

## An ordinary occupied junction allows at most two singles

Write Ji for the junction of i and i+1 modulo six. At an occupied
junction the inward intersection of the unit circles must be used:
the site belongs to the convex hull and the two intersections are on
opposite sides of the center line. By reflection, the four ordinary
junctions J0,J2,J3,J5 reduce to J0 and J3. Fix one of those two
representatives J as occupied.

The lower squared lengths (strictly below 1) supplied by H and J
form a set L of size four. This is checked exactly below. Suppose Q
is a single contact with center A in H. At most seven lower squared
lengths are available in the entire configuration.

**No reflection symmetry.** If the six Q-to-H distances are distinct,
five are below 1. At least two distinct ones must already occur in L.
Choose every pair of other centers and ordered pair of distinct
members of L. Together with |Q-A|=1, these assignments determine Q
uniquely by subtracting circle equations. No assignment survives the
unit-distance condition, distinctness, and seven-rank budget, even
including only H, J and Q.

For reproducibility, the exact arithmetic uses coordinates (x,y)
representing (x,hy) in the ordinary plane. Write g=h², u=D²-D and
b=sqrt((4-u)/(4ug)). Here u is the short hull side squared. The
ordinary junction for consecutive vertices (a,v),(c,w) is
```
   ((a+c)/2 - g b (w-v), (v+w)/2 + b (c-a)).
```
The checker verifies from the cubic and 4ugb²=4-u by polynomial
reduction that
```
    7b⁶-147b⁴+770b²+13=0,   419D=1484b²-133b⁴-730.
```
The sextic is irreducible over the rationals. Thus one abstract
number field suffices for equality tests, with no choice of embedding
needed. The scaled height l/h follows from the unsquared equation for
2hl. Distinctness of the four lower values and their being below 1
are also checked by rational intervals in the actual embedding.
The generic test only uses equality, counting every necessary lower
value, including QJ.

**Reflection symmetry.** If two distances from Q to H agree, Q is on a
reflection axis of the regular heptagon. The reflection fixes Q and
therefore maps A either to A itself or to M, since Q has only one
unit contact in H. In the first case Q must be the point one unit from
A toward O; the other point is outside the circumdisk. In the second
case Q is one of the two unit-circle intersections about A and M.

The interval checker takes all three choices for each A and tests the
other five hull distances and QJ, which must all be below 1, and the
lower-rank budget. For both J0 and J3 at most two positions remain,
one each for centers 1 and 2. This contradicts the required three
single contacts whenever an ordinary junction occurs.

## Both exceptional junctions

The remaining possibility requires J1 and J4 together. These and H
already supply six distinct lower squared lengths. Representatives
are the squared lengths of 01, J1-to-0, J1-to-4, J4-to-0, J4-to-1,
and J1-to-J4. Reflection across the vertical axis covers all other
lower pairs, and intervals certify the six values are distinct.

A single-contact Q is not O, since O has equal distances to all
vertices of H. Among its five lower hull distances at most one new
value is available, which can occur at most twice by circle
intersection. Thus at least three are old; two suffice. For each
center and each pair of other centers, assign either identical or
different old squared lengths. Subtraction with the prescribed
unit radius gives 6 times 10 times 6² = 2160 trials. None survives
the radius, strict lower-length, and seven-rank checks. This proves
the five-diameter exclusion.

The interval calculations start with a rational isolating interval
of width at most 10^(-30) for D. The two-circle intersections use
the midpoint plus or minus the counterclockwise perpendicular to
the center difference times sqrt(1/squared_length-1/4). The checker
uses rational endpoints and outward integer-square-root bounds.
Selecting disjoint intervals by increasing right endpoint supplies
a certified lower bound on the number of distinct lengths. Any
unresolved equality is allowed, not used to remove a trial.

## Explicit parameters for the other two rows

Write A=0, B=4, C=2 and A'=3, B'=1, C'=5 (vertex labels). In both
rows ABC is equilateral of side 1. Translate B to the origin and let
A=a, C=c, B'=v, with |v|=D. Put g0=D²-1. Then
```
     A'=g0 (v-a)/|v-a|²,     C'=g0 (v-c)/|v-c|².
```
Indeed, the circles about a and v of radii D and 1 intersect at a+v
and its reflection across the line av. The choice a+v makes AA' and
BB' parallel disjoint diameters (a and v are independent by strict
convexity of the three hull vertices B,A,B'), impossible. The reflected
choice is the displayed one. The same applies at c. Inversion gives
```
     |A'-C'| = g0 / (|v-a| |v-c|).
```
This is strictly below 1 in the three-diameter row, and equals D in
the four-diameter row. These formulas leave two real parameters in
the former mask and an additional equation on them in the latter.

Run `python3 verify.py` with assertions enabled and SymPy 1.14.
The finite mask, field and interval checks are recorded in
`receipt.txt`. The inversion formulas are analytic reductions.
