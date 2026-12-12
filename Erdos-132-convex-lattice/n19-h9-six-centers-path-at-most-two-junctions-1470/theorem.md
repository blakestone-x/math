# Three retained junctions: one unmeasured rank is enough

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, take nine strict hull vertices H, six
second-length spoke centers C and ten sites I outside H. If the
diameter graph induced on C is a path P₆, **at most two junctions**
of the six center disks are occupied. In particular there are at most
twelve spokes and at least eight second-length hull pairs. This does
not exclude the path with two or fewer occupied junctions or address
other induced graphs.

## Three measured sites

Use the labeling and geometry of
[1467](../n19-h9-six-centers-path-at-most-three-junctions-1467/theorem.md)
and the local chart of
[1465](../n19-h9-six-centers-one-vacancy-p6-all-spokes-excluded-1465/theorem.md).
Write D for the diameter, one for the second length, m for the
minimum. The centers in cyclic order 0,...,5 have diameter pairs
02,03,13,14,25. Distances touching I are at most one; I-pairs are
strictly below one. Each occupied junction X_i has exactly two unit
contacts, at centers i and i+1 modulo six.

Suppose at least three junctions occupied and retain any three.
The omitted set (not necessarily all vacant) has mask the sum of
2^i over the omitted indices. With reflection i↦2−i on junctions,
these rows cover all twenty sets:
```
 omitted    145 245 045 345 135 125 014 015 025 024 035 012
 mask        50  52  49  56  42  38  19  35  37  21  41   7
 reflected  134 034 234 345 135 013 124 123 023 024 235 012
```
At least one of X₀,X₂,X₃,X₅ is retained. Thus the pivot argument
of 1467 still gives m≤1/2 and m≤50(D−1)/43; D≤sqrt(2) and the
factor-two bound m≥1/128 are independent of which junctions are
retained.

Use precisely the primary D,a,q,c and sixth-center z charts and
junction formulas of 1465. As in 1467, use only retained junctions
in every construction and comparison. Positions 0,...,4 and 9
are centers, 5,6,7,8,10,11 are X₀,X₁,X₂,X₃,X₅,X₄. There are at
most 25 low squared intervals: 36 pairs minus five diameters and
six contacts, with nondiameter center pairs listed only when their
upper endpoints are below one. Apply the same seven-rank test and
the greedy selection of strictly disjoint increasing intervals
as in 1465. The seven-interval cell test now requires at least
**seven** surviving cells for the seven unmeasured sites of I.

## New test with only six separated intervals

Suppose the greedy selection finds six strictly separated low
intervals but cannot select a seventh. Each interval represents
one measured squared distance. In a fixed realization these are
six distinct low values; call them and the value one **known**.
There is exactly one other low squared value u, called missing.
It is immaterial whether it happens to lie in one of the selected
intervals. The designation is by the actual measured values, not
by membership in their enclosures.

Use the noncollinear first three centers as anchors. Count cells
for each unmeasured site Y by the following exhaustive rule.

* If its distances to 0,1 both have known squares, use that
  ordered base. If not, but at least two of the three squares
  are known, use the known base 1,2 or 2,0, requiring the third
  square to be missing. With cyclic base A,B and third anchor P,
  let h=|B−A|, d=(B−A)/h and e the positive quarter-turn of d.
  For every ordered choice r,l of known squared values use
  ```
    x=(h²+r−l)/(2h),    Y=A+x d ± sqrt(r−x²) e.
  ```
* If exactly one square r is known, take its anchor as P and
  the other two as cyclic base A,B. Since both other squares
  equal u, Y lies on the perpendicular bisector of AB. Use
  ```
    x=d·(P−(A+B)/2),    Y=P−x d ± sqrt(r−x²) e.
  ```
  Require the two base squares to be missing.
* If all three squares are missing, Y is the circumcenter.
  Allow one such site without testing it.

For each of the first two cases enclose both signs for every
indicated base and index choice, rejecting negative upper
radicands. Use squared base length in [m²,2], h in [m,2] and
unit-vector components in [−1,1]. For each of the nine measured
points, if the computed squared distance interval misses all
allowed known intervals (omit one as a value for a junction),
it must contain u. The same is required for every explicitly
missing square. Intersect all these required intervals with
[m²,1], rejecting an empty intersection.

Each choice of case, base, indices and sign can hold at most
one site: its position is fixed in an actual realization, even
in the perpendicular-bisector case where u is not used in the
formula. Interval overlaps and a repeated sign when the square
root vanishes can only inflate the count. Including the one
allowance for the circumcenter, fewer than seven surviving
choices is impossible.

## Replay

The new test is `spare`; it is skipped if fewer than six disjoint
intervals were selected or, in the six-interval case, the primary
D interval is wider than 2,000,000 mesh units. Skipping never
rejects. Use the same initial bounds and outward integer arithmetic
as 1467 in units 2^(−34), with signed 128-bit products, corrected
square-root seeds and positive divisions. Bisect all four primary
variables together to depth twelve from zero; at each depth j≥7
bisect z to depth j+1, testing cell counts only at terminal z depth.
Failure of every z trial is required to exclude on extension.

Run with GCC C++20 and assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify | diff -u replay.txt -
```
All twelve masks close in 45,992,127 primary leaves, none unresolved.
The count conclusions follow from ten minus the number unsupported
plus the junction count for spokes, and at least twenty unit pairs.
