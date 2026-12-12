# Seven active hull vertices: four diameters and six hull second-distance pairs excluded

**Claim.** In the nineteen-point exactly-nine-distance
counterexample branch with seven strict hull vertices, all
diameter-active, the following cyclic labeling of the hull H
is impossible:
```
 diameter D:             03 04 15 26
 second distance d:      02 05 14 16 25 36.
```
This is the remaining mask of the [high-count reduction](../n19-h7-high-second-distance-1231/theorem.md).
Together these arguments give at most five hull d-pairs under
the stated hypotheses. No exclusion of lower counts is intended.

## Necessary contacts

Normalize d=1. Among the twelve nonextreme sites I, distances
are strictly below 1 and distances to H are at most 1, by the
farthest-point criterion. There are at most seven lower distances.
A site of I has at most two unit contacts by the
[local degree theorem](../second-distance-local-degree2-1030/README.md).
At least two distinct sites of I have two contacts each: there
must be at least 20-6=14 contacts since the diameter is rare.
Call such a site a double. Call a hull vertex sterile if it has
no unit neighbor in I. Two sterile vertices cannot be at distance
below 1, or the other five hull vertices would contradict the
[cover theorem](../n19-nine-core14-unrestricted-1024/README.md).

## Two rational parameters suffice

Use coordinates (u,v) to mean (u,sqrt(3) v) in the ordinary
plane. By reflecting if needed take the hull counterclockwise.
Write A,V,C,R,U,B,W for vertices 0 through 6 respectively. The
unit equilateral triangle 025 lets us set
```
 B=(0,0),  A=(1,0),  C=(1/2,1/2),  V=(x,y).
 k=D²=x²+3y²,   g=k-1,   p=k+1-2x,   q=k+1-x-3y.
```
The remaining vertices are
```
 U = g (V-A)/p,      W = g (V-C)/q,
 R = C + g (W-A)/|W-A|².
```
Indeed for |a|=1, |v|=D the circles centered at a,v with
respective radii D,1 intersect at a+v and g(v-a)/|v-a|².
This follows by substitution, and the points are different
when a,v are independent. For U and W apply this at origin B
with v=V and a=A,C respectively. For R apply it at origin C
with v=W-C and a=A-C, using 26=D,02=1,03=D,36=1.
In each case the vectors are independent by strict convexity
and the sum choice would make disjoint diameters parallel,
contradicting crossing. In particular, 13 is **not** set equal
to 1; it is one of the lower distances.

Deleting 3 leaves the same six-center coordinates as in the
[three-diameter calculation](../n19-h6-complete-1226/theorem.md).
Here are all strict restrictions needed from those coordinates.
The ray BV lies strictly between BA and BC, hence 0<y<x.
We have 0<p,q<1, so x<2. The orientations AVC, ABW, CUB
give x+y>1, 2y<1 and x-y<1 respectively. Also |U-W|<1
and |U-W|²=g²/(pq) by inversion. Thus
```
  0 < p q - g² = -3(x+y-1)(k-x-y).
```
Consequently k-x-y and k-3x-3y+2 are negative, and 1<k<4.
These signs, p-1=k-2x and q-1=k-x-3y justify every deletion
in the blocked-factor list below.

## Coincidences of eleven lower hull distances

Take the squared lengths in the following order (slots 0 to 10):
```
  01 06 12 13 23 24 34 35 45 46 56.
```
All are rational functions of x,y with nonvanishing denominators.
The graph joining slots with equal values must have rank at least
four, where rank means eleven minus number of connected components
including isolates. Factor the 55 difference numerators over the
rationals; none is identically zero. Associate to each factor F
the edge set E(F) of comparisons carrying it, ignoring factors
proved nonzero by the strict restrictions. The checker finds
only one factor with rank at least four:
```
                    x+3y-2.
```

Outside that line use the eight slots remaining after removing
indices 3,6,9. At least two of the eight agree. Among their
comparisons there are 19 possible vanishing factors F other
than the line. Fix one as anchor. Some distinct factor G from
the full list must vanish as well, since E(F) has rank below
four. Project onto x: for each G take the resultant with F
eliminating y. Both-polynomials-in-x cases are coprime and
cannot give a joint root; all other resultants are nonzero.
Put E(G) on each irreducible univariate resultant factor.
For a genuine solution the minimal polynomial of its x must
occur on the projection for **every** vanishing G other than
F. Thus at least one x factor, together with E(F), must carry
rank at least four. Repeat interchanging x,y. Isolate all
eligible roots in [0,2] in both coordinates and test their
Cartesian products. Retaining inconsistent pairs is harmless.

This gives 5,791 box visits across the 19 anchors. After
checking F, the strict constraints, orientations of all hull
triples, and the lower lengths, 22 visits remain. Neither unit
circle intersection for any of the 21 pairs of centers survives
the double test below on any of these visits.

## The exceptional line

Put x=2-3y. The inequality k-x-y<0 now gives 1/3<y<1/2.
Reflection of the labels i -> -i modulo seven is an actual
symmetry of this hull: all pair-distance identities are checked
as rational functions. There are six symbolically distinct lower
squared lengths here; special values could have fewer.

Every triple has circumradius below 1 on this open interval.
For squared side lengths p',q',r' and determinant delta of two
edge vectors in our (u,v) coordinates, the test is
```
            12 delta² - p'q'r' > 0.
```
For each of the 35 triples multiply the rational numerator by
its denominator (equivalently clear with the squared denominator).
Remove powers of 3y-1 and 1-2y, both positive. Check by exact
root counting that the residual has no root in [1/3,1/2] and
is positive at 2/5.

Hence a double must have consecutive centers. Otherwise a hull
vertex on the opposite side of their chord from the double
lies in the short circular cap of its unit disk, since the whole
hull is in that disk. The chord is shorter than 2. From the
vertex it subtends at least the obtuse inscribed angle of the
short arc, forcing a circumradius at least 1, a contradiction.
On each hull side only the inward intersection is available.
Two doubles therefore force at least one on a side other than
34. By reflection we may take this side to be 01,12 or 23.

For centers (a,b),(c,e) at squared separation h, the inward
intersection is
```
 P+sqrt(r) T,  P=((a+c)/2,(b+e)/2),  T=(3(b-e),c-a),
 r=(1/h-1/4)/3.
```
Its squared radius to center Z is
|P-Z|²+1-h/4+2 sqrt(r)<P-Z,T> in the scaled metric.
Take the six lower hull expressions and the first two other
squared radii in increasing center order. Some two of these
eight slots agree. For each comparison with difference
u+v sqrt(r), take the numerator of u²-r v². The checker verifies
that all 28 are nonzero polynomials for each of the three sides.
Every possible y is therefore among roots of the collected
numerator factors. There are 46 factors and 17 root visits in
range.

## Double and further-contact tests

In all geometric tests use both circle intersections for every
center pair, even on the exceptional line. For a double the
five other radii are strictly below 1 and their squares together
with the lower hull entries give at most seven distinct values.
For two doubles the mutual distance too is below 1; test the
same rank bound on the combined list. The 17 line visits yield
five individual double candidates and two paired visits. In each
paired visit seven disjoint intervals of lower squared lengths
are present, exhausting the lower palette.

For each hull vertex A' outside the two supporting pairs, try
a unit neighbor Q in I. Its squared distances to the first two
other centers in label order must lie among those seven values
or 1. Each of the 64 ordered assignments determines Q by
subtracting circle equations: for either of those centers Z,
```
   2 <Q-A',Z-A'> = 1+|Z-A'|²-|Q-Z|².
```
Check the unit condition, upper bounds 1 to H and both doubles,
and at most eight values in those squared lengths together
with the seven old representatives and 1. The first paired
visit forces 2,3,4,5 sterile and the second forces 0,1,6
sterile. In each case two sterile vertices are at distance
below 1, contradicting the cover bound.

## Reproduction

Run `python3 verify.py` with assertions enabled and SymPy 1.14;
see `receipt.txt`. Polynomial real roots are isolated with
rational endpoints to width at most 10^(-35). A projected
coordinate pair with x²=3/4 and y²=1/12 certified by its
factors is skipped since k=1. To test F on a box in [0,2]^2,
compare its absolute value at the lower left corner with the
sum of the two widths times
sum |c| (a+b) 2^(a+b) over monomials c x^a y^b, a bound for
either partial derivative. Geometry uses rational interval
arithmetic in ordinary coordinates with outward square-root
bounds on a 10^(-25) mesh. Denominators are checked away from
zero. Sorting closed intervals by right endpoint and taking
the next only if its left endpoint strictly exceeds the
previous selected right endpoint certifies a lower bound on
distinct values. Overlap never serves as proof of equality.

