# Six hull vertices force at least four hull second-distance pairs

**Theorem (computer-assisted).** A nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with six strict hull vertices has
at least four hull pairs at the second-largest distance d. This proof
covers the entire three-pair sector, including two unsupported sites.
It does not assume that all thirteen nonextreme sites remain extreme
among themselves.

## Finding five smooth sites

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
Suppose e <= 3. Then t <= 2 and j >= 4+t.

Call a single contact smooth if it has occupied sites on both sides of it
along its own closed arc. At most 2(6-j) singles are not smooth: a missing
left flank requires that the left junction be unoccupied, and can apply
only to the first single on that arc, and similarly at the right.
Therefore the number of smooth sites is at least
```
       13 - t - j - 2(6-j) = 1 - t + j >= 5.
```
Choose five smooth sites as S. At least eleven sites are supported
and thus extreme in I; these include S.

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
I meets S.

## An extension lemma

Call a further site Y **qualified** for a nine-site set W if, among its
nine distances to W, at most two entries are outside the distance palette
of W and all outside entries have a single common value larger than the
old maximum. Zero outside entries are permitted.

**Lemma.** Let W be a nine-site planar set with at most six distances.
If it has exactly six, assume two distinct qualified sites exist.
Then every strictly convex eight-site subset of W is cocircular.

The finite proof is below. No qualification hypothesis is needed with
five or fewer distances. Neither qualification nor cocircularity
requires the ninth site to be extreme.

## Applying the lemma

Choose nine sites W in I containing S but no diameter pair of I.
Then W determines at most six distances. If it determines exactly six,
these are the first six ranks of I, because I has at most seven and
its diameter is omitted. Any out-of-palette contact from Y in I minus W
to W is therefore a diameter of I. Such contacts can meet only the
four members of W minus S.

At most one of the four sites outside W can have three or more such
contacts: two triples from the four would share two centers. Two distinct
common diameter neighbors of two centers at distance at most the diameter
would be separated by at least sqrt(3) times the diameter, impossible.
Thus at least three of the four outside sites qualify, more than needed.

Only crossing-compatible graphs are needed for two finite counts below:
two disjoint diameter pairs must cross by the strict diagonal-sum
inequality. All sets on which we make these counts are strictly convex.

* If I is strictly convex, take the graph of I-diameters on the eight
  sites B = I minus S. Its independent four-subsets T cover at least
  seven sites of B. For each T use W = S union T. The lemma makes
  every eight-subset of W cocircular and therefore W itself cocircular.
* If I has a nonextreme site U relative to conv(I), it has no I-diameter
  neighbor. Choose six other strict sites B outside S; these exist by
  the support count. The independent triples T of the I-diameter graph
  on B cover at least five sites of B. Take W = S union T union {U}.
  Its strict eight-subset S union T is cocircular by the lemma.

In either case these circles agree since they share the five sites S.
This gives at least ten cocircular sites, contradicting the
[ten-circle cap](../n19-nine-circle10-1022/theorem.md).

For six cyclically labelled vertices the checker tries all 2^15 edge
subsets, retaining 600 crossing-compatible graphs. The independent
triple union sizes are 5 (120 graphs) and 6 (480 graphs). On eight
vertices, it recursively includes each possible next edge in increasing
order, retaining later edges that meet or cross it, visiting every
compatible graph exactly once. The independent four-subset union sizes
are 7 (1,248 graphs) and 8 (6,960 graphs). Counts do not assert that
every such graph is realized by diameters.

## Exact proof of the extension lemma

The completeness input is Alon Amit and Claude,
[The largest planar seven-distance sets, v3](https://hexagonmath.org/pdf/2610.00534v3),
Section 8.2, Proposition 18 and the preceding pattern result, using
[their g7-v3 tables](https://github.com/alonamit1729/planar-distance-sets/tree/g7-v3/seven-distances).
There are 635 nine-point patterns with at most six distances. We use the
listed solutions, not an assumption of uniqueness for each pattern,
and do not rerun the source Gröbner bases.

### The two flexible patterns (zero-based indices)

Pattern 124 has five colors. For each of the 120 strict length orders,
grow every cyclic order of eight sites, starting with 0 if present,
otherwise 1. In every quadruple in cyclic order the diagonal sum must
strictly exceed either opposite-side sum. If sorted diagonal ranks are
componentwise at most either sorted opposite-side pair, reject the
prefix. No order survives. In pattern 520 the triples (0,1,7) and
(2,4,6) have squared lengths 1, (s-1)²/4, (s+1)²/4 by the second
parametrization of Proposition 18. Both triangle-area polynomials vanish
identically. Omitting one site cannot remove both collinear triples.

### The 633 rigid patterns

The supplied squared lengths are rational constants or polynomials
in one root of a monic polynomial f. Isolate all real roots with
SymPy over the rationals. Evaluate the lengths by rational interval
arithmetic; round endpoints outward on a grid of scale 10^21 and keep
the scaled integer intervals throughout each homogeneous calculation.
Three root labels have a nonpositive length, leaving the 811 planar
root-labelled solutions in Proposition 18. Every strict sign needed
for rank and orientation tests is checked by disjoint interval bounds.

For every eight-subset:

* Discard it if it contains a collinear triple certified by a zero
  remainder of (x+y-z)²-4xy modulo f on squared lengths x,y,z.
  Otherwise project its points to their twice-dot-products against
  the directions from the first site to the next two, computed by
  polarization. All orientation determinants are checked nonzero,
  and hull edges counted by the common-side test. Eight sides are
  necessary and sufficient for strict convexity.
* For a strict subset test the same zero polynomial (x+y-z)²-4xy with
  x,y,z now the three products of opposite squared lengths of a
  quadruple consisting of the first three sites and any one other.
  This is the determinant of the squared-distance matrix. It vanishes
  exactly for a circle or line: the matrix factors as M C M-transpose
  with M having rows (1,a,b,a²+b²) and C the invertible symmetric
  matrix encoding squared distance. The first three are noncollinear,
  so these tests certify the required circle.

Of the 811 root-labelled rows, 659 have no strict eight-subset, 136
have all such subsets certified circular, and 16 need extension tests.
All 16 have exactly six distances.

### Why two qualified sites cannot exist in those 16 rows

Fix one strict eight-subset not certified circular. **Two qualified sites
would share an old triple among any seven anchors** in that subset:
each has at most two new contacts, leaving at least three common old
anchors. For each of the 35 triples i,j,k among the first seven anchors,
try all 6³ assignments R,Rj,Rk of old squared lengths. Skip an assignment
already realized by another old point: three noncollinear anchors
determine at most one location. Two distinct qualified sites would give
two different surviving assignments on their common old triple.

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
such forced-new intervals are allowed and they must intersect. In 14 rows
no assignment survives on any triple. In the remaining two, at most one
survives on each triple. Existence of a common old triple now excludes
two qualified sites. This argument requires no cross-triple numerical
identification of possible locations.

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
the original repository's code.
