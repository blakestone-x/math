# Eight active hull vertices, three marks: a missing center or a missing inner contact

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting for Erdős–Pach #132 let H be the eight
strict hull vertices, all diameter-active, with exactly three
pairs at the second length. Normalize that length to 1 and
call those pairs marks. A spoke is a unit pair between H and
the eleven other sites I. Write c for the number of hull
centers having spokes and t for the number of I-sites without
spokes. Then **c=8, t=0 is impossible.**

With j the number of occupied junctions among the c centers,
the remaining necessary occupancies after this test are
```
           t      j         c
           0      6        6,7
           1      7        7,8
           2      8         8.
```
These are not realizability claims. We do not exclude these
rows or more than three marks.

## Occupancy and the diameter graph

By [1376](../n19-h8-eighteen-spokes-excluded-1376/theorem.md)
there are seventeen spokes. By
[1384](../n19-h8-three-second-pair-seventeen-spoke-matching-excluded-1384/theorem.md)
the diameters do not form a matching. Write D>1 for the
diameter, m for the minimum, and p=D²−1. All distances to I
are at most one; those within I are below one (called low).
Every length except D occurs at least twenty times. The
[contact argument](../n19-h8-at-least-three-second-pairs-1375/theorem.md)
applies unchanged: at most two spokes per I-site imply
j=6+t double contacts, so t≤2 and j≤c≤8. Indeed at least
three centers are needed, I is noncollinear, and the unit
disk intersection K at the c centers has positive short
arcs in cyclic center order, with double contacts at distinct
junctions. When j=c the same argument of 1375, as in
[1379](../n19-h9-at-least-four-second-pairs-1379/theorem.md),
forces each hull vertex to have a diameter partner among
the centers: otherwise it belongs to K and thus to every
other unit disk at H by endpoint containment.

Here are graph restrictions valid before specializing t.
Disjoint diameters cross. At a vertex of degree d≥3 the
d−2 intermediate partners in angular order have no spoke by
the [fan bound](../n19-h6-diameter-fan-1198/theorem.md);
each is a leaf since no edge from it to another vertex can
meet or cross the two extreme arms simultaneously. Thus
```
             sum over H of max(degree−2,0) ≤ 8−c.
```
Any cycle has odd length. For a fixed cycle edge, the
remaining cycle vertices alternate sides of its line by
crossing, with the first and last on the same side since
the two edges back to the fixed edge's ends cross. No edge
disjoint from the cycle can cross every cycle edge by
odd parity, and no chord is possible as it would give an
even cycle. An outside vertex can meet the cycle only as
a leaf: two neighbors there would give an even cycle using
the even subpath between them. All vertices are active,
so the graph is a forest or a cycle with leaves. In the
latter case the number of leaves is at most 8−c≤2, hence
the only possible cycle has length seven with one leaf.
In particular for c=8 the graph is a disjoint union of
paths of orders at least two. No cycle exclusion for the
smaller center counts is presumed.

## Eight centers and full support

Assume henceforth c=8, t=0. There are six occupied junctions
and five singles; all eleven sites in I are strict vertices
in boundary order. Their perimeter bound gives m<π/11<2/7.
By the hull-side arguments of
[1355](../n19-h8-eight-active-nineteen-spoke-matching-1355/theorem.md),
no hull side equals D or 1. Each degree-two vertex (a pivot)
has consecutive partners; their pair is its flank. Distinct
pivots have distinct flanks since the graph has no four-cycle.

### A strict gap forces a perimeter contradiction

Suppose
```
                     p>sqrt(3)m+m².                         (1)
```
We use the strict-cone conclusions of
[1371](../n19-h9-three-second-pair-eight-center-full-support-reduction-1371/theorem.md)
and [1355](../n19-h8-eight-active-nineteen-spoke-matching-1355/theorem.md).
For clarity, these are the local conclusions under (1), not
the assignment counts or a complete-occupancy hypothesis.
The estimates require m<.315, no diameter triangle or four-cycle
and the disk distance bounds above.

* A minimum within H joins consecutive vertices with identical
  singleton diameter neighborhoods. This is the radius-D normal
  test and exclusive-partner argument; it does not require the
  corresponding junction occupied. Thus each is the two ends
  of a three-vertex path.
* A hull vertex has at most one mixed minimum to I by the open
  30-degree cone at a diameter. Two vertices sharing a partner
  cannot use the same I-site, by the corresponding cone at that
  site.
* For an endpoint A with partner P and mixed minimum Y, the
  only possible supports of Y are P or P's other diameter
  neighbor. This is the projection margin test of 1355; both
  cannot be supports since they are at D, not a hull side.
  In a three-vertex path whose ends are at m, only P can
  support Y since the other end is within 2m<1.

There are at most two hull minima. Without mixed minima,
three minimum neighbors per vertex in strict convex position
allow at most sixteen inside I and we are done. Otherwise
D≤1+m, so supporting unit normals at an inner minimum differ
by at most D+m<sqrt(3); the
[normal test of 1325](../n19-h9-at-least-two-second-pairs-1325/theorem.md)
restricts inner minima to eleven slots between consecutive
I-sites. Thus there must be a hull minimum. If exactly one,
all eleven slots are minima by 1+8+11=20. If two, the path
orders are 3,3,2. All six endpoints need separate singles
to have mixed minima: each triple uses only its own middle
center with distinct sites, and the isolated edge uses its
opposite centers. There are just five singles, so all
eleven slots again have length m by 2+7+11=20.

The path orders are now either 3,3,2 or 3,5. In each case
choose three edges inducing a matching: one per component
in the first case, the outer two edges of the five-vertex
path and one edge of the triple in the second. Two of these
three unoriented directions differ by at most π/3. Orient
them accordingly. Their vector sum has norm at least
sqrt(3)D, and is the sum of two cross-endpoint vectors
of lengths at most 1, since the matching is induced.
Thus D≤2/sqrt(3), and (1) yields
```
              m < sqrt(13/12)−sqrt(3)/2 < .176.
```

Write b(x)=2 asin(x/2). The total turning of K gives its
perimeter as
```
             per(K) = 2π − sum over H sides UV of b(UV)
                    ≥ 2π − π²D/3 > 2.47.
```
Indeed every circular arc has radius one, and the angle between
successive outward normals at a junction is b(UV). Also
b(x)≤πx/3 on [0,1] by convexity, and per(H)≤πD by integrating
widths.

Each I-slot now has chord m. Nine of these have no intervening
junction and thus length b(m) on the boundary. Each of the two
vacancies lies in a separate remaining slot, since even an arc
between two missing junctions must have a spoke. For such a
slot X,Y with intervening junction E between centers U,V,
choose outward normals X−U,Y−V. Their difference is at most
m+UV<sqrt(2). The sharper version of the normal test in
[1357](../n19-h8-eight-active-nineteen-spokes-excluded-1357/theorem.md)
puts one boundary chain strictly inside the circle on diameter
XY, endpoints excepted: the two supporting tangents bound the
sum of the base angles at X,Y by less than 90 degrees. That
chain cannot contain any other actual site since XY=m, so
it is precisely the one containing E. Therefore XE,YE<m and
the two arcs together contribute less than 2b(m). This gives
```
       per(K) < 13 b(m) ≤ 13m/sqrt(1−m²/4) < 2.31,
```
a contradiction.

### The remaining diameter and gap positions

Now p≤sqrt(3)m+m². If a pivot flank of length h<1 has an
occupied junction, the midpoint calculation of 1355 gives
```
 m ≤ sqrt(D²−h²/4)−sqrt(1−h²/4) < sqrt(D²−1/4)−sqrt(3)/2,
```
contrary to the last inequality on p. Every pivot therefore
uses a distinct vacant junction. Their number is positive by
the matching exclusion, even by degree sum, and at most two.
There are exactly two and hence five diameter edges.

Use cyclic indices 0 through 7. The verifier generates all
meeting-or-crossing graphs of five edges with degrees one
or two, up to rotation and reflection. For each, test every
triple of nondiameter pairs as marks. For two disjoint
noncrossing pairs, one a diameter and the other a mark,
require both diagonals at D; for two marks require at least
one diagonal at D. These are necessary by strict diagonal
sum. The resulting labeled counts, retaining stabilizer
duplicates of marks, are:

| Diameters | Vacant | Single | Full | Arm | Marked AP |
|---|---|---:|---:|---:|---:|
| 03 04 15 16 27 | 34 56 | 18 | 0 | 2 | 0 |
| 03 04 15 26 27 | 34 67 | 13 | 4 | 2 | 1 |
| 03 04 15 26 37 | 07 34 | 32 | 1 | 2 | 0 |

## Local tests and replay

The single and full tests use the precise incidence criteria
of [1367](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md),
also detailed in the [eight-hull transfer](../n19-h8-three-second-pair-seventeen-spoke-matching-reduction-1382/theorem.md).
No matching of the ambient graph was used for those local
certificates: the script checks the exact diameter and mark
pattern on the selected vertices, including the absence of
extra diameters. In a full witness the selected additional
center has only low distances to the corners, and all eight
centers are distinct. The perimeter test still works with
eleven supported sites, since at least as many polygon sides
as in 1367 remain outside the two disjoint chains. For an arm
witness, the word BPFQA has cyclic order B,P,A,F,Q; exactly
BF,PQ,BA are diameters and BQ,PF marks. The junctions BP,FQ
and the next QR are occupied with R outside the five letters.
This is armQ of 1367, namely the
[1347 wing](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md).

For the last label, marks 02,14,16, use
```
               A B P F Q = 2 1 0 5 4,       PT = 07.
```
The junctions 12,01,45,07 are all occupied. Among the five
centers only BF,PQ are diameters and exactly BQ,AP are marks.
Use the single-leg calculation of 1367 with two changes in
`marked.cpp`: at the A extension require the AP squared interval
to contain 1, replacing this entry by a duplicate BP for the
low-rank test; AF must now be low. At the final extension
require only the PT trial. The primary formulas and comparisons
use no distances from A, and the seven final low entries still
include the distance to A since T is outside the five-letter
set. All angle conventions, closed ranges, depths and exact
interval arithmetic are unchanged. As in 1367 the low levels
are in [1/128,1] with successive ratio at most two, and the
failure criterion uses impossibility of eight strictly ordered
low levels. The new extension has zero open boxes.

Run with Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 marked.cpp -o marked
(python3 verify.py && ./marked) | diff -u receipt.txt -
```
For the reused negative interval certificates use the linked
1367 single and full checks and 1347 wing check. The incidence
replay alone is not an interval exclusion.

