# A six-center diameter path allows at most one occupied junction

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
setting of Erdős–Pach #132, take nine strict hull vertices H, six
second-length spoke centers C and ten sites I outside H. If the
diameter graph induced on C is a path P₆, at most one junction of
their six disks is occupied. In particular there are at most eleven
spokes and at least nine second-length hull pairs. We do not exclude
zero or one occupied junction here or address other induced graphs.

Normalize the second length to one. Write D for the diameter, m
for the minimum, V=H−C and K for the intersection of the closed unit
disks at C. A unit hull pair is a mark. By
[1470](../n19-h9-six-centers-path-at-most-two-junctions-1470/theorem.md)
there are at most two occupied junctions and **at least eight marks**.
Use its counterclockwise center indices 0,...,5 with exactly the
diameters 02,03,13,14,25 on C. Each occupied junction X_i belongs
to I and has exactly the unit contacts i,i+1 modulo six; all pairs
touching I are at most one and I-pairs are strictly below one.

## Consequences of eight or more marks

The following finite incidence test does not use the locations of
the junctions in its first two conclusions.

* Some center pair is marked; the possible pairs are contained in
  04,12,15,24,35.
* Some vertex of V has **no diameter partner in C**. Thus it lies in
  K but outside the center hexagon, since it is strictly extreme in H.
* If X₁,X₄ are occupied, at least two center pairs are marked, one
  of them 04 or 35.

Here is the exhaustive test in `masks.py`. Start at center 0 and number
the nine hull positions in order starting at position zero. Choose the
three noncenter positions from the remaining eight; the centers now
occur in their specified order. Include the five prescribed diameter
pairs, and try all subsets of additional edges incident with at least
one noncenter, requiring disjoint diameters to cross. The recursion
adds each edge only to compatible preceding edges and keeps the
compatible tail, including the option of stopping at every node.

Against any disjoint noncrossing diameter a mark requires both diagonals
to be diameters, since their sum exceeds D+1. Two disjoint noncrossing
marks require at least one diameter diagonal by the same strict sum
bound. Try all sets of at least eight marks passing those tests. There
are 1,000 diameter assignments and 2,048 marked assignments, counted
over the insertions, before testing X₁,X₄. The first two assertions
are checked on all marked assignments.

For the last assertion, a noncenter without a center diameter
partner lies in K, so it cannot be at unit distance to both ends
of either occupied pair 12 or 45. Indeed the two circle boundaries
have only one common point in K in each case. The positive ordered
arcs of [1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md)
have the indicated common endpoint, and two short arcs of distinct
unit circles in this disk intersection cannot share both endpoints
when the other four centers also have positive arcs. Equivalently,
each of the two common points would be an endpoint of both arcs,
leaving no room on the simple boundary. Thus the noncenter would
coincide with an occupied site of I. Removing these conflicts leaves
766 assignments for the last assertion.

## Containment and the exceptional support test

The first new geometric test (`boundary`) uses the second incidence
conclusion. For each oriented side AB of the center hexagon look for
a disk of center M and radius r containing K and satisfying
```
                det(B−A,M−A) > |B−A| r .
```
The choices are the six center disks and, for each pair U,W of
centers, the disk with
```
         M=(U+W)/2,      r²=1−|U−W|²/4.
```
The latter containment follows by averaging the two squared distances
to U,W. If every side has a witness, K is strictly inside the hexagon,
impossible.

Only for the exceptional occupied pair X₁,X₄ do we add the following
test (`out`, `sup`). Put X=X₄, Y=X₁, N=X−Y, and let P_i denote
the position of center i. Apply the test only if all six centers Z
satisfy N·(Z−X)<0 and
```
          det(X−P₄,N)>0,     det(N,X−P₅)>0.
```
The outward normals X−P₄,X−P₅ occur in this order with positive
determinant by the left-hand circle intersection. Therefore N is a
positive combination of them. On the intersection of the two closed
unit disks at P₄,P₅ the functional N·Z is maximized uniquely at X,
since each supporting functional is uniquely maximized there.

But X is in the convex hull of H. Some vertex T of H satisfies
N·(T−X)≥0; it must be a noncenter distinct from X. Thus T lies
outside at least one of these two disks and has distance D from
its center. For each i=4,5 enclose T=P_i+D u by bisecting both
components of u in [−1,1] simultaneously to depth twelve. Require
|u|² to enclose one, the support inequality above, TX,TY≤1 and
all other distances to centers in [0,1] or equal to D. If neither
choice has an unexcluded box, this local configuration is impossible.
No strict interior assumption on the sites in I is needed.

## Two-junction chart and replay

Suppose exactly two junctions are occupied. Mask bits denote the
**omitted** indices as in 1470. The reflection i↦3−i on centers maps
junction indices to 2−i, giving all fifteen pairs:
```
 occupied      03  23  02  24  34  35  12  13  14
 mask          54  51  58  43  39  23  57  53  45
 reflected     25  05  02  04  45  35  01  15  14
```
For all except mask 45 use the chart, bounds and closed bisections
of 1470 unchanged, except that only two junctions are inserted. At
least one is still a pivot flank, so m≤50(D−1)/43 still applies.
For mask 45 drop this bound. Always 1/128≤m≤1/2: the lower bound
is the same rich factor-two result, and the upper follows by placing
the ten sites of I in an axis-parallel unit square, where two fall
in one of nine equal subsquares of diameter sqrt(2)/3.

In mask 45 the reflection preserves the occupied pair and exchanges
04 with 35. Assume 04 marked. In the chart of
[1465](../n19-h9-six-centers-one-vacancy-p6-all-spokes-excluded-1465/theorem.md)
with P₀=(0,0), P₁=(q,0), the cosine rule now fixes
```
   h₄=(D²−1+q²)/(2Dq),    P₄=P₁+D(−h₄,sqrt(1−h₄²)).
```
Clip h₄ to [0,1]. Thus only D,a,q are primary, not c. Require that
one further center mark among 12,15,24,35 has not been excluded.
For the other masks require at least one possible mark among the
same four or 04.

The measured slots are the six centers and two retained junctions
in the same indexing as 1470. There are at most 19 low intervals:
28 pairs less five diameters and four contacts. Apply the same
rank test, and the same seven-interval and six-interval cell tests
with the required count raised to **eight** for the unmeasured
sites of I. The containment and support tests are also used only
at terminal sixth-center depth. As in 1470 each primary box at
depth j starting at seven tries z by bisection to depth j+1;
for mask 45 instead start this at six. Failure of every z trial
is required for rejection on extension. Bisect all primary variables
together through depth twelve, or fourteen in mask 45. Use the same
integer endpoints in units 2^(−34), signed 128-bit products, corrected
square-root seeds and positive denominators.

Run independently with Python 3 and GCC C++20, assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All nine masks close in 45,044,658 primary leaves, none unresolved.
The count conclusions follow as in 1470 from ten minus the number
unsupported plus the junction count for spokes, and at least twenty
unit pairs.
