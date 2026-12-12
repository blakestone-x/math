# A single inner diameter cycle type in the four-pair six-hull sector

**Theorem (computer-assisted reduction).** Suppose a nineteen-point,
exactly-nine-distance counterexample to Erdős–Pach #132 has six strict
hull vertices and exactly four hull pairs at the second-largest distance.
Then all thirteen remaining sites are in strictly convex position among
themselves. Exactly four are smooth contacts as defined below, and the
diameter graph of the thirteen sites is a nine-cycle on the other nine,
plus four isolated vertices. This is the **inner** diameter, not the
diameter of the nineteen points. The cycle case is not excluded here.

## Four smooth contacts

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
Set e=4. Then t <= 3 and j >= 3+t.

Call a single contact smooth if it has occupied sites on both sides of it
along its own closed arc. At most 2(6-j) singles are not smooth: a missing
left flank requires that the left junction be unoccupied, and can apply
only to the first single on that arc, and similarly at the right.
Therefore the number of smooth sites is at least
```
       13 - t - j - 2(6-j) = 1 - t + j >= 4.
```
Choose four smooth sites as S. At least ten sites are supported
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

## Two finite lemmas

Call a further site Y **qualified** for a nine-site set W if, among its
nine distances to W, at most two entries are outside the distance palette
of W and all outside entries have a single common value larger than the
old maximum. Zero outside entries are permitted.

**Lemma A.** Suppose W has at most six distances and at least seven
strict hull vertices. In the six-distance case suppose that there are
two distinct qualified sites. When W has just seven strict vertices,
require in addition in the six-distance case that each of those sites
forms a strictly convex eight-set with the seven. Then W has at least
eight strict vertices and all of its strict vertices are cocircular.

**Lemma B.** Nine cocircular sites of I with at most six distances are
impossible. This uses the [ten-circle cap](../n19-nine-circle10-1022/theorem.md).

## Applying the lemmas

Write m for the number of sites of I that are not strict vertices of
conv(I); thus 0 <= m <= 3. Each of these sites, like each smooth site,
has no incident I-diameter. We choose a nine-set W with no I-diameter.
Thus it has at most six distances. If it has six, these must be exactly
the first six ranks of I, so an outside contact from I is new precisely
when it has the I-diameter length.

On cyclically ordered strict vertices use the graph of I-diameters.
Disjoint diameters cross by the strict diagonal-sum inequality. The
checker enumerates all crossing-compatible edge sets by adding edges
in increasing order and retaining later edges meeting or crossing each
added edge. It records the sizes of the unions of all independent sets
of the indicated order, without claiming realizability:
```
 vertices  order   union size : graph count
 6         3       5:120, 6:480
 8         4       7:1248, 8:6960
 9         5       0:1, 5:18, 6:36, 7:216, 8:7767, 9:21178
```
In the last row the unique graph with no independent five-set is
precisely the nine step-four chords, forming a nine-cycle.

Two distinct sites cannot have two common I-diameter neighbors:
the two intersections of diameter-radius circles at center separation
at most that diameter are farther apart than the diameter itself.

* If m=0, take the graph on the nine remaining sites outside S. For
  any independent five-set T, let W = S union T. At least two of the
  four outside sites qualify when W has six ranks. Otherwise three
  of them each have at least three diameter neighbors in T. Three
  triples with pairwise intersections of size at most one have union
  size at least six, impossible. Lemma A therefore gives a circle
  through W, contradicting Lemma B. Thus no such T exists, forcing
  the stated nine-cycle. Its vertices cannot be smooth.
* If m=1, take the graph on the eight remaining strict sites outside
  S. For each independent four-set T take W = S union T together with
  the unique nonvertex. At most one outside site can have three
  diameter neighbors in T, since two triples would share at least two
  sites. Thus the qualification hypothesis, when needed, holds.
  The eight strict sites S union T lie on a circle by Lemma A. These
  circles agree on S, and the union count gives at least eleven
  cocircular sites, impossible.
* If m=2 or 3, fix two nonvertices and six strict sites B outside S.
  For each independent triple T of B take W = S union T together
  with the two nonvertices. Among B minus T at most one site has
  three diameter neighbors in T, so at least two qualify when needed.
  These two sites are strict in I. If W has only seven strict vertices,
  they are exactly S union T and each additional chosen site visibly
  preserves strict convexity of these seven. Lemma A gives a circle
  through S union T and at least one of the two fixed nonvertices
  (which may become extreme in W). Again all circles agree on S.
  At least five sites of B occur in the triples, so at least
  4+5+1=10 sites lie on this circle, impossible.

## Exact proof of Lemma A

The completeness input is Alon Amit and Claude,
[The largest planar seven-distance sets, v3](https://hexagonmath.org/pdf/2610.00534v3),
Section 8.2, Proposition 18 and the preceding pattern result, using
[their g7-v3 tables](https://github.com/alonamit1729/planar-distance-sets/tree/g7-v3/seven-distances).
There are 635 nine-point patterns with at most six distances. We use the
listed solutions, not an assumption of uniqueness for each pattern,
and do not rerun the source Gröbner bases.

### Flexible patterns

For zero-based pattern 124 try all 120 strict length orders and every
cyclic order of seven selected sites starting at its least index
(0, 1 or 2). For a quadruple in cyclic order the diagonal sum must
exceed both opposite-side sums. If the sorted diagonal ranks are
componentwise at most either opposite pair, prune the prefix. No order
survives. For pattern 520, triples (0,1,7), (2,4,6), (3,5,8) have
squared lengths 1, (s-1)²/4, (s+1)²/4 by the second parametrization
of Proposition 18. They are collinear by the triangle-area identity.
Removing two sites cannot break all three triples.

### Rigid patterns

The supplied squared lengths are rational constants or polynomials
in one root of a monic polynomial f. Isolate all real roots with
SymPy over the rationals. Evaluate the lengths by rational interval
arithmetic; round endpoints outward on a grid of scale a multiple of 10^21 and keep
the scaled integer intervals throughout each homogeneous calculation.
Three root labels have a nonpositive length, leaving the 811 planar
root-labelled solutions in Proposition 18. Every strict sign needed
for rank and orientation tests is checked by disjoint interval bounds.

Identify every collinear triple by zero remainder of
(x+y-z)²-4xy modulo f for its squared lengths. Mark its middle point by
the longest pair. Using any noncollinear base triple, project the sites
to their twice-dot-products with the two basis vectors by polarization.
Certify every other orientation by interval signs. The strict vertices
are precisely the sites on weak supporting lines through pairs, with
all marked middle points removed. For hulls of at least eight, certify
circularity by testing (x+y-z)²-4xy on the three products of opposite
squared lengths for each quadruple formed from the first three
strict vertices and each other one. This is the squared-distance
matrix determinant, zero exactly on a circle or line: the matrix
factors as M C M-transpose for rows (1,a,b,a²+b²) of M and invertible
symmetric C. The first three sites fix a unique circle.

Of the 811 rigid rows, 639 have fewer than seven strict vertices;
64 and 70 have respectively eight and nine certified cocircular strict
vertices. All 38 remaining rows use six distances and need the next test.

### Two qualified sites

Two qualified sites would share an old triple among any seven strict
anchors, since each misses at most two anchors. For each of the 35
triples i,j,k among the first seven strict vertices try all 6³
assignments R,Rj,Rk of old squared lengths. Skip assignments realized
by an old site: three noncollinear anchors determine at most one
location. Two distinct qualified sites would necessarily give two
different surviving assignments on their common triple.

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
such forced-new intervals are allowed and they must intersect.

For a seven-vertex hull only, also test the eight points consisting of
those seven vertices and the candidate. Use the same twice-dot-product
map now based at i along ij,ik: the new point maps to (p,q). Reject
an exactly certified collinear triple or a site for which every line to
another site has points certified strictly on both sides. These tests
are necessary for strict convexity and permit unresolved signs.

For hull sizes seven, eight, nine, the counts with no surviving
assignments are respectively 18, 2, 12. The counts with a maximum of
one assignment per triple are respectively 4, 0, 2. This excludes
two qualifying sites in all remaining rows, proving Lemma A.

## Proof of Lemma B

Normalize the circle to radius one and identify the nine angles A in
the additive circle group. Since each of at most six chords gives at
most two differences, |A-A| <= 13. For the finite translation stabilizer
of A-A of order n, if A meets k cosets, then
[the Kneser bound](https://www.sfu.ca/~mdevos/notes/comb_numb/notes6.pdf)
gives (2k-1)n <= 13 and kn >= 9. Hence k=1 and 9 <= n <= 13. Up to
similarity the sites form a nine-subset of a regular n-grid.

Such a subset gives the full grid palette of r=floor(n/2) squared
distances, since any two translates of a nine-subset intersect.
At most b=7-r new values may occur within I. For a noncentral added
site any radius to the circle occurs at most twice. Thus among the
first 2b+3 anchors three receive old radii. Use all such triples
and assignments, in each dihedral orbit of nine-subsets.

For the exact modular sieve use complex coordinates (z,conjugate(z)),
where squared distance is the product of the coordinate differences.
Specialize a primitive n-th root to an element of the same exact
order modulo a prime p. The pairs of grid coordinates become
(w^i,w^(-i)). The old palette and zero are verified distinct. For
three anchors a,b,c and old squared lengths x,y,z, subtract circle
equations: the first linear row is
(b[1]-a[1], b[0]-a[0]) with right-hand side x-y, and similarly
for c and x-z. All determinants are nonzero modulo p. Thus every
actual noncentral point is uniquely constructed over the cyclotomic
field with these denominators invertible, so its reduction is covered.
Check the first radius and require at most b values outside the old
palette. Collisions of new values with old values or with each other
only weaken this condition.

A residue equal to a grid site lifts to that very site: its prescribed
three old radii agree exactly by injectivity, then trilateration gives
uniqueness. Such a site is already present or would give a tenth
cocircular point. For n=12 the same applies to the center since
squared radius one is old. The checks give
```
 n     p      orbits   nongrid residues summed over orbits
 9     1009     1      27
10     1021     1       0
11     1013     5       0
12     1009    12      12 (centers only)
13     1093    35       0
```
Four extra sites of I are needed. For n=9 at least three would be
noncentral. Every triple of the 27 residues **with repetition** exceeds
the budget three after mutual pairs are counted. Thus possible residue
collisions do not affect the exclusion. This proves Lemma B.

### Replay

Use Python 3.10+ with assertions enabled and SymPy (tested with 1.14).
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
