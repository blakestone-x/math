# Five hull second-distance pairs: four diameters excluded

**Claim.** In the nineteen-point exactly-nine-distance counterexample
branch with six strict hull vertices and five hull second-distance
pairs, four diameter pairs are impossible. By the
[mask reduction](../n19-h6-five-hull-masks-1223/theorem.md), only
the three-diameter mask remains for this branch. This argument does
not settle that mask.

## Setting

Use the mask reduction and its contact facts. Label the strict hull
counterclockwise 0 through 5. The largest distance D occurs on
03,14,25,35; scale the second distance to 1, attained on the hull
at 02,04,13,15,24. The six sides all have length strictly below 1.
There are at most seven distinct squared lengths below 1.

Each hull center needs a nonextreme site at unit distance. Each
nonextreme site has at most two such contacts, and at a double
contact it is the inward unit-circle intersection J_i for some
adjacent centers i and i+1 (indices modulo six). At least two
different junctions are occupied, since the thirteen nonextremes
have to supply at least fifteen unit contacts. All other
nonextreme-to-hull distances and all distances among nonextremes
are below 1. The reflection of labels i -> 2-i (modulo six)
preserves the mask and swaps the junctions in the pairs 0,1;
2,5; 3,4. We may reflect the plane and relabel so a first occupied
junction has index j in {0,2,3}. This does not assume a reflection
symmetry of any realization.

Use coordinates (u,v) representing (u,sqrt(3) v) in the Euclidean
plane. Put hull vertices 4,0,2 at (0,0),(1,0),(1/2,1/2)
respectively and vertex 1 at (x,y). Then
```
 k = D^2 = x^2+3y^2,    p = k+1-2x,    q = k+1-x-3y,
 g = k-1,               F = k p q - g^2 = 0.
 3 = g (x-1,y)/p,       5 = g (x-1/2,y-1/2)/q.
```
These are the inversion formulas of the mask reduction, with F=0
from the diameter 35. In particular p and q are nonzero squared
sides below 1. The ray from 4 to 1 lies strictly between those to
0 and 2, so 0<y<x, and p<1 implies x<2.

## Exact projection of one occupied junction

Take ten lower squared lengths: all six sides, followed by the four
squared distances of J_j to the remaining hull centers. The equality
graph on these ten slots has rank (ten minus number of components)
at least three. We obtain necessary univariate polynomials for x
and y separately as follows.

For consecutive centers (a,b),(c,d) with squared separation s,
write
```
 P=((a+c)/2,(b+d)/2),    T=(3(b-d),c-a),
 r=(1/s-1/4)/3,          J_j=P+sqrt(r) T.
```
Indeed T is the left perpendicular multiplied by sqrt(3), and
the inward choice is forced by strict hull order and membership in
the hull. Thus each of the ten squared lengths has form U+sqrt(r) V
with U,V rational functions of x,y. For a junction radius to center
Z use U=|P-Z|^2+1-s/4 and V=2<P-Z,T>, in the scaled metric.
Every denominator is nonzero in a realization.

For each pair of slots write u,v for the differences in U,V. Its
equality requires the numerator of u^2-r v^2 to vanish (use u
when v vanishes identically). Put any identically zero numerator's
edge in the unconditional list. For each other numerator factor it
over the rationals, retaining the edge on each nonconstant factor G.
In the x projection, factor the resultant in y of F and G, putting
the edge on every irreducible univariate factor of that resultant.
The checker verifies all these resultants are nonzero. Do the same
with x and y interchanged.

Why is this sufficient as a filter? The unconditional edges have
rank less than three. Any actual solution must therefore have a
nontrivial vanishing G, so its x and y are algebraic. For every
actual equality not in the unconditional list, the minimal
polynomial of the actual x divides at least one resulting x
polynomial for that edge, and likewise for y. Therefore in each
projection one irreducible factor, including the unconditional
edges in its graph, must carry rank at least three. False equalities
from squaring and extra resultant roots only enlarge the search.

## Two junctions and one further contact

Isolate every qualified real root in [0,2] separately in each
coordinate, then take all Cartesian products. Test F, the stated
coordinate inequalities, strict counterclockwise orientation and
side lengths. Reconstruct the inward junction, require its other
four hull distances below 1 and test the bound of seven lower ranks.
For every surviving box test every second junction index i different
from j, adding its other four hull radii and the inter-junction
distance to the same lower palette. The exact replay gives:
```
 j    qualified x,y factors    one-junction boxes    second index (boxes)
 0           9,10                      3                   1 (1)
 2           8, 7                      1                   none
 3          11,12                      4                   4 (1)
```
The two remaining boxes each supply seven pairwise disjoint
intervals of lower squared lengths. In any realization these
representatives exhaust all seven possible lower ranks. Choose the
first hull center A in label order outside the two junction pairs.
A nonextreme site Q at unit distance from A must exist. For the
first two other hull centers C,E, assign their squared distances to
Q from the seven representatives or 1, allowing repetition. Each of
the 64 ordered assignments determines Q by the two equations
```
 2 <Q-A, Z-A> = 1+|Z-A|^2-|Q-Z|^2,    Z=C,E.
```
The determinant is nonzero by strict convexity. Check |Q-A|^2=1
and require every squared distance to H to belong to this palette
including 1. No assignment survives in either box, a contradiction.

## Reproduction

Run `python3 verify.py` with assertions enabled and SymPy 1.14.
The checker is standalone. It uses rational functions and exact
resultants followed by rational root isolation to width at most
10^(-35). For geometric checks it returns to ordinary Euclidean
coordinates, enclosing square roots outward by integer-square-root
bounds with mesh 10^(-25). Ordering closed intervals by right
endpoint and selecting the next interval only when its left
endpoint strictly exceeds the previous selected right endpoint
gives a lower bound on distinct values. A failed comparison removes
a box only on a certified violation; overlaps are not asserted to
be equalities. All interval denominators are checked to exclude
zero. See `receipt.txt` for the exact replay.

