# Six hull vertices: at least three second-distance hull pairs

**Theorem (computer-assisted).** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with six strict hull vertices, at
least three hull pairs must realize the second-largest distance d.
In particular the two-pair sector is impossible. The argument covers
both one unsupported nonextreme site and none; it does not require the
unsupported site to be extreme among the nonextremes.

## The six smooth contacts

Write H for the six strict hull vertices, I for the thirteen other
sites, D for the diameter and e for the number of d-pairs in H.
Use the [cyclic contact theorem](../n19-nine-h6-cyclic-spokes-1031/README.md).
I has at most seven distances, all strictly less than d. Every supported
site of I is a strict vertex of conv(I). The intersection of the six
radius-d disks about H has six positive boundary arcs, each shorter than
a semicircle, and six junctions. Write t for the number of unsupported
sites in I, and j for the number of occupied junctions. Then
```
       20 <= m_d = e + 13 - t + j,         j <= 6.
```
Suppose e <= 2. Then t <= 1 and j >= 5+t.

Call a single contact smooth if it has occupied sites on both sides of it
along its own closed arc. At most 2(6-j) singles are not smooth: a missing
left flank requires that the left junction be unoccupied, and can apply
only to the first single on that arc, and similarly at the right.
Therefore the number of smooth sites is at least
```
       13 - t - j - 2(6-j) = 1 - t + j >= 6.
```
Choose six of them as S and any six **other supported** sites as B.
This is possible since 13-t >= 12. Neither set contains an unsupported site.

For a smooth point P, let L,R be flanking sites on its arc centered at U.
For each A in I one has
```
       |A-P| < max(|A-L|, |A-R|).
```
Indeed set U to zero. The maximum m is strictly below d. On the radius-d
circle, the constraint |A-X| <= m is
A · X >= (|A|²+d²-m²)/2 > 0. Since A is nonzero, this is an arc
strictly shorter than a semicircle, containing both L and R, with
strict inequality on their open short arc. In particular no diameter of
I meets S. Extending first one end and then the other of a pair in S
gives two strictly larger lengths in succession, so all S-pairs are
among the first five distance ranks of I.

## A nine-site test

On B mark the pairs at the diameter of I. An independent triple T in
this graph gives a strictly convex nine-site set W = S union T with at
most six distances. If W has exactly six, these are the six lower ranks
of I, and every diameter of W meets T.

At least one Y in B minus T has at most two diameter-of-I neighbors in T:
at most one point can be equidistant from all three noncollinear sites
of T. No distance from Y to S is a diameter of I. Consequently, in the
six-distance case, Y has at most two distances to W outside the old
palette, counted **with multiplicity**. Any such distances must have
one common value strictly greater than all the old ones. The nine-site
lemma proved below now shows that W lies on a circle.

All independent triples yield the same circle since they share S.
Their union contains at least four vertices of B. Here is an elementary
argument. If the graph is triangle-free, it has an independent triple
by the six-vertex Ramsey argument (take three neighbors or three
nonneighbors of one vertex). If that triple were unique, each remaining
vertex would have to be adjacent to at least two of its members.
Any two remaining vertices would share a neighbor and hence could not
be adjacent, producing a second triple. If there is a triangle, the
remaining three vertices are independent, as no disjoint diameter
can cross all three sides of a triangle. Moreover each of those three
vertices is adjacent to at most one member of the triangle: the two
common neighbors at diameter distance from a fixed diameter pair would
be farther than the diameter from each other. Some triangle vertex
therefore has at most one neighbor in the complementary triple and
can join two members of it.

Here we used that disjoint diameters cross by the strict diagonal-sum
inequality. A finite check also gives union size five or six for all
600 crossing-compatible graphs on six cyclically labelled vertices.
We have obtained at least ten cocircular sites, contradicting the
[ten-circle cap](../n19-nine-circle10-1022/theorem.md).

## Nine-site lemma and exact replay

**Lemma.** A strictly convex nine-site planar set with at most five
distances is cocircular. With exactly six distances, suppose its
diameter pairs have a vertex cover of size at most three, and it admits
one further distinct site with at most two out-of-palette contacts,
all at one value above the old maximum. Then it is also cocircular.

The completeness input is Alon Amit and Claude,
[The largest planar seven-distance sets, v3](https://hexagonmath.org/pdf/2610.00534v3),
Section 8.2, Proposition 18 and the preceding pattern result, using
[their g7-v3 tables](https://github.com/alonamit1729/planar-distance-sets/tree/g7-v3/seven-distances).
There are 635 nine-point patterns with at most six distances. We use the
listed solutions, not an assumption of uniqueness for each pattern,
and do not rerun the source Gröbner bases.

### The two flexible patterns (zero-based indices)

Pattern 124 has five colors. For each of the 120 strict length orders,
grow every cyclic order beginning with vertex 0. For a quadruple in
cyclic order the sum of the two diagonals must strictly exceed either
opposite-side sum. If the sorted diagonal ranks are componentwise at
most either sorted opposite-side pair, reject the prefix. No order
survives. Pattern 520 has squared distances 1, (s-1)²/4, (s+1)²/4
on the triple 0,1,7 by the second parametrization of Proposition 18.
The triangle-area polynomial vanishes identically. Neither pattern
can be strictly convex.

### The 633 rigid patterns

The supplied squared lengths are rational constants or polynomials
in one root of a monic polynomial f. Isolate all real roots with
SymPy over the rationals. Evaluate the lengths by rational interval
arithmetic; round endpoints outward on a grid of scale 10^21 and keep
the scaled integer intervals throughout each homogeneous calculation.
Three root labels have a nonpositive length, leaving the 811 planar
root-labelled solutions in Proposition 18. Every strict sign needed
for rank and orientation tests is checked by disjoint interval bounds.

* A collinear triple is certified by the remainder of
  (x+y-z)²-4xy modulo f being zero for its squared lengths x,y,z.
  Otherwise project all points to their twice-dot-products against the
  directions from site 0 to sites 1 and 2, computed by polarization.
  All orientation determinants are checked nonzero; count hull sides
  by the common-side test against every other site. A strict set has
  nine such sides.
* For six distances test every three-site subset for covering the
  largest pairs. If none works, the lemma does not apply.
* To certify cocircularity, test the same zero polynomial
  (x+y-z)²-4xy with x,y,z now the three products of opposite squared
  lengths of the quadruple 0,1,2,k for each k >= 3. This is the
  determinant of its squared-distance matrix. It vanishes exactly for
  a circle or line: the matrix factors as M C M-transpose, M having
  rows (1,a,b,a²+b²) in Cartesian coordinates and C the invertible
  symmetric matrix encoding squared distance. Sites 0,1,2 are
  noncollinear, so the circle is unique.

This yields 650 collinear rows, 77 other non-strict rows, 35 failing
the six-distance cover test, 39 certified circular rows and ten
remaining rows, all with six distances.

### No extension of the last ten rows

Partition nine sites into the triples 012,345,678. With at most two
exceptional contacts at least one triple has only old contacts.
For each triple i,j,k try all 6³ assignments R,Rj,Rk of old squared
lengths. Skip an assignment already realized by another old point:
three noncollinear anchors determine at most one location.

Let D[i,j] denote squared length, and write
```
 A = D[i,j], B = D[i,k], U = A+B-D[j,k], det = 4AB-U² > 0,
 p = A+R-Rj, q = B+R-Rk,
 M = 2Bp-Uq, N = 2Aq-Up.
```
Inverting the two-by-two Gram matrix expresses the new vector from
site i as the combination of the two anchor vectors with coefficients
M/det, N/det. Therefore Mp+Nq=2R det is necessary. For each site x
put v=D[i,x]; the new squared length to x times det is
```
 (R+v) det - M(A+v-D[j,x]) - N(B+v-D[k,x]).
```
Every step uses closed integer interval bounds. If the value can
overlap any old squared length times det, allow it as old. Otherwise
it must have a chance to exceed the old maximum times det. At most two
such forced-new intervals are allowed and they must intersect. No
assignment survives. These are necessary tests only, so allowing
extra coincidences cannot invalidate the exclusion.

### Replay

Use Python 3 with assertions enabled and SymPy (tested with 1.14).
Download the two original files alongside `verify.py`:
```sh
base=https://raw.githubusercontent.com/alonamit1729/planar-distance-sets/g7-v3/seven-distances
curl -fsS "$base/certificates/L9.json" -o L9.json
curl -fsS "$base/fifteen/solutions9.json" -o solutions9.json
python3 verify.py
```
The checker pins SHA-256 digests after trimming outer whitespace and
adding one newline. See `receipt.txt`. It neither imports nor runs
the original repository's code. The remaining values e >= 3 are not
excluded by this proof.
