# Exclusion of a four-vertex path plus an edge on six centers

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132 with nine strict hull vertices and six
second-length spoke centers, the diameter graph induced by those
centers cannot be P₄ plus P₂. No spoke count is prescribed. The proof
does not treat other induced graphs.

## Last incidence family

Use [1511](../n19-h9-six-centers-p4-edge-exactly-three-center-marks-1511/theorem.md)
for exactly three center marks and
[1507](../n19-h9-six-centers-p4-edge-at-most-two-junctions-1507/theorem.md)
for at most two occupied junctions. Normalize the second length to one,
with diameter D<6/5, p=D²−1 and minimum m in [1/128,1/2]. The seven
low lengths (below one) satisfy the factor-two bound through one.
**No weak or strict diameter-gap inequality is imposed.**

The nine strict hull vertices H consist of centers C numbered 0,...,5
in counterclockwise order with diameter pairs 02,03,14,25, and three
noncenters V. Write I for the ten other sites. A unit H-pair is a mark,
a unit H-to-I pair a spoke. All I-pairs are low. Of the unit-disk
junctions X_i of centers i,i+1 modulo six let j be the count occupied
by sites of I; the rest are gaps. The e hull marks satisfy e≥10−j.

Repeat the census of 1511, now taking exactly three marks among
04,13,15,24,35. Place center 0 first, choose the V positions,
enumerate all additional diameters with disjoint diameters crossing
and no center intermediate in a diameter fan. Require both diameter
diagonals for disjoint noncrossing mark versus diameter, at least
one for disjoint noncrossing marks. Try every e≥8 with all
max(0,10−e)≤j≤2 and all gap sets. Every noncenter outside the
open gap chains has only diameter partners with two center diameter
partners and marked neighbors with at least one. Every noncenter
lacking a center diameter partner and marked to two or more centers
is an extra junction, a gap with exactly its two center contacts.

As in 1511 use all occupied junctions and a largest subset of extra
junctions pairwise low, checking both marks and diameters. Distances
to nonincident centers, and all mutual distances, are low since extra
junctions have no spokes. Of 10,848 assignments:

* In 10,840 we can measure **two** such junctions including **all**
  occupied ones. If necessary omit surplus extra junctions only.
* The last eight have j=1, e=9, center marks 13,15,35 and occupied
  index 2,3,4 or 5. There is a noncenter Y between centers 0 and 1
  with sole center diameter partner 3 and center marks precisely to
  2 and 4. The checker also verifies the reflected counterpart in
  slot 1 to 2, not needed in the charts.

## Charts and the sparse reflection

We use the six center charts in the **Coordinates** section of
1507, not its measured-triple table or weak-gap assumption. The
coordinates use only the diameter graph on C, center order, three
specified marks, remaining center pairs low and the general length
bounds above. Reflection i↦2−i (junction index i↦1−i) reduces
the ten triples of marks to the six rows below. In the first group
test all fifteen measurement pairs in each row. In the second
group use the original order, mode 5 and the four indicated single
indices.
```
 mode    marks         free parameters as in 1507
   0    04 13 15       q=01, r=34, half-angle sine at 102
   1    04 13 24       q=01, r=34, 05/(2D)
   2    04 13 35       q=01, r=34, 23/(2D)
   3    04 15 35       D, 05, half-angle sine at 051
   4    04 24 35       D, 23/(2D), b
   5    13 15 35       D, b, k
```
Use exactly the center formulas, parameter intervals and coordinate
clips there. In particular in mode 5,
```
   P₅=(0,0), P₂=(D,0), P₃=(1−2b²,2b sqrt(1−b²)).
```
In the second group (`sparse=1`) Y lies on the same side of 23 as
P₅ and their distances to 2,3 are swapped (1,D) versus (D,1).
Reflect P₅ across the perpendicular bisector of 23:
```
   f=|P₂−P₃|²=(D−1)²+4Db²,     Y=(P₂−P₃)p/f.
```
Indeed the reflection displacement from P₅ toward P₂ parallel to
P₂−P₃ is p/sqrt(f). Check Y's stated center incidences and list
its three other center squares as low. Its distance to the sole
measurement is low since the latter is occupied and Y has no spoke.

Use left unit junctions on directed consecutive center baselines,
with the simplified X₀,X₃ formulas of 1507 for modes 0–2.
Since both pivot indices are now allowed, at X₂ or X₅ use the
equivalent bisector of
[1494](../n19-h9-six-centers-p4-edge-at-most-three-junctions-1494/theorem.md).
For endpoints A,B and their common diameter pivot P (respectively
P₀ or P₂), set
```
   f=|A−B|²/4,    l=sqrt(D²−f),    w=p/(l+sqrt(1−f)),
   X=P+(A+B−2P) w/(2l).
```
The other intersection is farther than one from P. Clip f to
[0,1/4] and w to [1/128,1], since a measurement is a site distinct
from P and low to it.

## Contact and seven-rank certificate

Require all three center marks to include length one. List the eight
low center squares, four nonincident center squares per measurement
and the mutual square when testing a pair. Include the Y entries
just described only in the sparse case. At the last primary depth,
for each center i not incident to any measurement apply the single
test of 1511. It must have a spoke ending on a single S since the
measurements include every occupied junction. Test
```
              S=P_i+(±sqrt(1−y²),y),       −1≤y≤1.
```
Distances to the five other centers and all measurements are low.
Append only those squares to the current list, separately for each
required i, and test both signs, subdividing y by closed bisection
down to depth thirteen. Failure of both signs for one i discards
that mask. No other constraint on S is needed. The list uses at
most 8+9+4+7=28 of the 48 slots.

Use the 1511 rank rule before measuring junctions, after including
each mask, and for every single subinterval. Clip low squares to
[1/128²,1]. Starting from the least of 1/4 and listed upper endpoints,
six times replace by the least of one, four times the bound and
listed upper endpoints whose intervals start above the bound.
The result bounds the seventh squared rank and must reach 1/4 and
every listed lower endpoint. Pass every surviving mask to all child
boxes. Use dyadic step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative part.
Bisect all three parameters at once, rounding initial endpoints out,
using closed children from depth zero through twelve.

Run with Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 29,264,214 primary leaves close. This excludes the last three-mark
family and hence the induced graph in the theorem.
