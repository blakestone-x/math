# Three hull marks force a missing inner contact

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132, suppose there are
eight strict hull vertices H, all diameter-active, and exactly
three hull pairs at the second length. Then at least one of the
eleven other sites I has no contact to H at that length.

Normalize the second length to one, let D be the diameter and
m the minimum. By [1389](../n19-h8-three-second-pair-seventeen-spoke-nonmatching-eight-center-excluded-1389/theorem.md)
and this theorem, with c the number of hull centers having
unit contacts to I, t the number of I-sites without contacts,
and j the occupied junction count, the only remaining rows are
```
                  (c,t,j) = (7,1,7), (8,1,7), (8,2,8).
```
We do not exclude these rows, larger mark counts or the
nineteen-point case overall.

## A single six-center pattern

Suppose every I-site has a contact. Apply the
[six-center reduction](../n19-h8-three-second-pairs-fully-supported-12-labels-1401/theorem.md), including its strict gap.
All six junctions of the unit disks at the six centers C
are occupied. In each of the three remaining labeled graphs
use this dictionary, reversing orientation when needed:
```
       omitted vertices     diameter edges        A B P F G U
            0,1           04 14 24 35 36 47       2 3 4 5 6 7
            0,1           05 15 25 36 46 57       7 6 5 4 3 2
            0,3           05 15 26 36 46 57       4 5 6 7 1 2
```
Thus A,B,P,F,G,U are cyclically ordered, with AP=PU=BF=BG=D.
In each line the four possible mark triples are precisely
the choices of three among AF,BP,BU,PG, by substitution
in the reduction's receipt. Every other pair in C is low,
meaning below one. There are at most four hull minima by the hinge rule of the
reduction: there are six
leaves split into two sets around their respective pivots,
so at most four consecutive same-pivot leaf pairs. The strict
cone and inner normal arguments of the reduction (before the
specialization to other paths) give at most eleven minima
within I and at most one mixed minimum per hull vertex.
Hence there is a mixed minimum iY since at least twenty minima
are required. A diameter partner of i has distance at most one
to Y, so
```
       D−1 ≤ m < 2/7,     m ≤ 1.16(D−1).
```
The last inequality follows from D²−1>m²+sqrt(3)m by
substitution of 1.16(D−1) on the right. By the
[factor-two bound](../n19-h7-four-pair-final-full-flanks-1318/theorem.md)
the seven low lengths are in [1/128,1), with ratio between
successive lengths at most two, including the step to one.

## Three charts

Take counterclockwise orientation, B=(0,0), P=(x,0).
Write a=BA, f=PF, u=BU, g=PG. We have a<u and f<g
by the strict radial orders at P and B: the rays to A,U
lie in increasing angular distance from PB on their common
side, at the same radius D, and similarly for F,G from BP.
The following charts have three parameters D,a,v:
```
    chart   missing mark     v         fixed values
      0         AF           f         x=u=g=1
      1         BP           x         u=g=1
      2         BU           u         x=g=1.
```
The missing PG case becomes chart 2 by swapping A with F,
B with P and U with G, then reflecting. Define
```
     X(t) = (t²−D²+x²)/(2x),
     V(t) = (X(t),sqrt(t²−X(t)²)),     R(X,Y)=(x−X,Y).
```
Then A=V(a), U=V(u), G=R(V(g)); chart 0 has F=R(V(f)).
The positive square roots are forced by strict hull order.
For charts 1 and 2, let J rotate counterclockwise by π/2.
The equations BF=D, AF=1 and the negative determinant of
the vectors BA,BF give
```
   h=(D²+a²−1)/(2a),      F = h(A/a)−sqrt(D²−h²) J(A/a).
```
Use f=|F−P|. When u=g=1, UG=(D²−1)/x by the coordinates.

For each successive directed center pair W,Z, including U,A,
let t=WZ. Its occupied junction is
```
      W + (Z−W)/2 + sqrt(1−t²/4) J((Z−W)/t).
```
Indeed it is on the interior side. For the opposite choice
all centers would lie in the unit disk at that junction on
the small-cap side of the chord WZ. The cap has diameter
t≤1 (its minor arc has largest chord WZ, and the cap is the
convex hull of that arc), contrary to the center diameters.

## Certificate

The checker starts each chart on
`[1,1+2/7] × [1/128,1] × [1/128,1]` with outward rounding.
It requires positive orientation for every ordered center
triple and intersects component intervals with known bounds:
the vector V has norm at most one, unit-vector components
have absolute value at most one, 0≤h≤D, and the nonnegative
radicand D²−h² is at most two. All denominators use positive
lengths. Besides m² itself, the following squared lengths
are low:
* the eight low center pairs (BA,PF, the missing mark,
  AG,FU,UG,FG,AU);
* the 24 pairs between a junction and a center other than
  its two supports, by the two-contact bound;
* the 15 pairs between junctions, since these are in I.

Each interval is intersected with
`[max(1/128²,(D−1)²),1]`, using the lower endpoint for
the variable bound. For m² the upper bound is
`[1.16(D−1)]²` rounded up. The 48 resulting intervals
must be hit by the seven squared low levels. Sort by
increasing right endpoint, greedily taking each interval
strictly to the right of the previous selection. The q-th
selected interval must contain a level of rank at least q,
hence has right endpoint at least 4^{−(8−q)} by comparison
with the unit length. In reverse, sort by decreasing left
endpoint and greedily take strictly separated intervals to
the left. The z-th then has rank at most 8−z and left endpoint
at most 4^{7−z} times the upper bound for m². Both scans
reject a count above seven. These are necessary conditions;
no optimality assumption on the greedy order is needed.

Bisect D,a,v cyclically to at most twelve cuts per coordinate
on each branch, including both copies of the midpoint.
The checker uses integer endpoints scaled by 2^34, 128-bit
products, outward division via positive reciprocal and integer
correction of square-root seeds. The receipt counts rejected
leaves in order: range/order, orientation, rank, then unresolved.
All three unresolved counts are zero.

Run with assertions enabled:
```sh
g++ -std=c++20 -O3 cover.cpp -o cover
./cover | diff -u receipt.txt -
```
This eliminates all twelve rows without any further conditions
on the omitted vertices or the five singles.

