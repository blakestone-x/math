# Four occupied junctions already exclude the six-center path

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, take nine strict hull vertices H, exactly
six second-length spoke centers C, and ten sites I outside H. If the
diameter graph induced on C is a path P₆, **at most three** of the
six junctions of the center disks are occupied. In particular there
are at most thirteen spokes and at least seven second-length hull
pairs in this path case. No other induced graph is excluded here.

## Select four actual contacts in pairs

Use the path labeling, disk geometry and low-distance bounds from
[1465](../n19-h9-six-centers-one-vacancy-p6-all-spokes-excluded-1465/theorem.md).
As there, normalize the second length to one, let D be the diameter
and m the minimum, and write X_i for the junction at centers i and
i+1 modulo six. The centers are counterclockwise with induced
diameters 02,03,13,14,25. Distances touching I are at most one;
I-pairs are strictly below one. Each occupied junction has exactly
the two indicated center contacts.

If four or more junctions are occupied, retain any four. Let the
two **omitted** indices be encoded by the sum of their powers of
two. They need not be actual vacancies. The reflection i↦3−i of
center indices preserves the diameter graph and acts on junction
indices by i↦2−i. This gives the following exhaustive representatives:
```
 omitted     04  05  14  34  35  01  02  03  13
 mask        17  33  18  24  40   3   5   9  10
 reflected   24  23  14  45  35  12  02  25  15
```
The union of both index rows covers all fifteen pairs.

At least two of X₀,X₂,X₃,X₅ are retained. Each is on a flank
whose two centers have a common diameter pivot, respectively
3,0,1,2. For any such retained flank, its chord d≤1 and pivot
distance to the junction give
```
 m ≤ sqrt(D²−d²/4)−sqrt(1−d²/4)
   ≤ sqrt(D²−1/4)−sqrt(3)/2 < 1/2.
```
Here D≤sqrt(2) by 14 and 25 as in 1465. Thus the upper bound
50(D−1)/43 on m from 1465 still holds, even if X₂ is omitted.
The lower bound m≥1/128 uses only richness of the seven low
lengths. No support count, interior polygon or mixed-minimum
argument is used.

## Changes to the path certificate

The chart of 1465 is unchanged: primary variables D,a,q,c for
the first five centers, q=01 horizontal, with the sixth center
added by z=05/(2D). Use the same left-hand circle intersections
and rationalized pivot formulas, **only** for retained junctions.
The function `absent` translates positions 5,6,7,8,10,11 into
junction indices 0,1,2,3,5,4 respectively. All other positions
are centers. Construction, pair tests and cell checks all skip
omitted slots. Every nondiameter pair except indicated contacts
is clipped as in 1465. List the squared low intervals, including
a nondiameter center pair only if its interval is strictly below
one. There are at most 32 entries (45 pairs minus five diameters
and eight contacts). Use the same seven-rank bound with factor
four on consecutive squared ranks.

When seven strictly disjoint listed low intervals are found in
increasing order, they necessarily enclose the seven squared low
ranks, one per interval. Append [1,1] and try all ordered pairs
of the eight indices and both vertical signs. For intervals a',b'
giving squared distances to centers 0 and 1, the cell enclosure is
```
 x=(q²+a'−b')/(2q),    y=±sqrt(a'−x²).
```
Skip a negative upper radicand. Each squared distance to the other
measured points must overlap a rank interval, excluding [1,1]
when the measured point is a junction. As in 1465 a cell can hold
at most one site in a fixed realization, since the actual rank
values are fixed. There are now **six** remaining sites in I,
so reject if fewer than six cells survive. Omitted occupied
junctions, if any, are allowed among these six. When seven
disjoint intervals were not found the cell test does not reject.

The initial intervals, closed subdivision and outward rounding
are as in 1465: integer endpoints in units 2^(−34), signed
128-bit products, corrected square-root seeds and positive
denominators. At primary depth j≥7 bisect z to depth j+1, testing
the cells only at terminal z depth. All z trials must fail to
exclude by extension. Bisect the four primary variables together
to depth twelve starting at zero.

Run with GCC C++20 and assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify | diff -u replay.txt -
```
All nine masks close in 26,571,279 primary leaves, none unresolved.
Finally the spoke count is ten minus the number of unsupported sites
plus the number of occupied junctions, and the unit length occurs
at least twenty times. This gives the stated counts.
