# Fifteen spokes and four inner nonvertices: completing a partial matching

**Theorem.** Suppose a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 has seven strict hull vertices
H, all diameter-active and all having spokes to the remaining
twelve sites I. Assume exactly five pairs in H and fifteen
spokes have the second-largest length d. Then I has at least
ten strict vertices of its own convex hull.

The new exclusion is exactly four nonvertices. At most four
are possible by the [spoke bound](../n19-h7-spoke-bound-1234/theorem.md),
and exactly three are excluded by the
[shorter-spoke proof](../n19-h7-active-shorter-spoke-nonvertices-1281/theorem.md).
The cases of zero through two are not excluded here.

## Eight circular strict sites in a nine-set

We record a consequence of the **visit counts**, not just the
conclusion, of the [relaxed support test](../n19-h7-three-pair-strata-1243/theorem.md).
When a nine-set W has at most six lengths with eight strict
vertices K on a circle and one other nonvertex, its rank count
k is five or six. This follows from the same nine-site tables
there (flexible patterns cannot contain seven strictly convex
sites). The following statements concern extra sites off that
circle. They do not require preservation of all of K.

* When k=5 and the enlarged set uses at most seven lengths,
  any such site must be the circle center. Otherwise each of
  the at most two new radii occurs at most twice on K by
  circle intersection. Three of the first seven anchors
  have old radii, and the linked test had **zero** possible
  noncircular visits at five lengths before any support test.
* When k=6 and each extra site has at most one distance entry
  to W outside the old palette, larger than the old maximum,
  there is at most one such site off the circle. Each has at
  least four old radii among the first five anchors, hence
  contributes at least four visits, one for each triple among
  those four. The linked test gives only **seven** possible
  noncircular visits in total at six lengths, before support.
  All triples of circular anchors are noncollinear, so every
  actual site gives a visit for each applicable triple, and
  different sites cannot use the same triple and assignment.
  Zero outside entries are allowed.

In particular a W as above cannot have three additional sites
in I with these properties: at most one more may lie on the
circle by the [ten-circle cap](../n19-nine-circle10-1022/theorem.md).
If all **nine** strict vertices of W are circular, the twelve-site
grid argument of the
[three-nonvertex proof](../n19-h7-sterile-fifteen-spoke-three-nonstrict-1267/theorem.md)
already excludes W in I with at most six lengths, allowing all
three extra sites to be nonvertices.

## Occupied junctions and the partial matching

Assume four nonvertices N in I. With t unsupported sites and
j occupied junctions we have 15=12−t+j, t>=4 and j<=7.
Thus t=4, j=7. There are seven junctions B and one additional
single contact S. All eight are strict in I. S is smooth,
since both junctions of its arc are occupied. Neither S nor
any of N meets an inner diameter.

The inner set I determines all seven lower lengths. Otherwise
choose its eight strict sites and any one member of N. Its
hull has exactly those eight strict vertices. By Lemma A of
the [nine-site analysis](../n19-h6-four-hull-cycle-1216/theorem.md)
they are circular: at six lengths any two remaining members
of N qualify with zero exceptions. But now the other three
members of N violate the preceding visit bound. Hence the
inner diameter R is the third-largest length.

Label the centers H_i cyclically with B_i the junction of
H_(i−1) and H_i modulo seven. Each center's first and last
contacts are B_i,B_(i+1). Enumerate the same 161 outer masks
as in the shorter-spoke proof: four to seven hull diameter
pairs, all degrees one or two, crossing for disjoint diameters,
five hull d-marks, angular fan and diagonal-sum tests.

For each possible R-edge between junctions require the
[directional flank condition](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md)
at every hull d-pair: if H_l precedes all diameter partners at
H_i, each R-neighbor of B_i must contact H_l, and if after,
the same holds for B_(i+1). Require the diameter transfer
between both starting centers and between both ending centers
when their lists do not contain the opposite site, exactly
as in the shorter-spoke proof. These tests use only the
specified contacts, angular order, R as third-largest and
the presence of spokes, not the number of nonvertices.

The available R-edges already form a matching in every mask:
```
 available edges       0    1    2    3
 outer masks          14   35   42   70
```
Thus the actual R-graph on B is a nonempty partial matching.

## Maximizing a transversal

Complete the matching arbitrarily to three disjoint pairs on
B, leaving one junction fixed. Added pairs need not have
length R. Select one endpoint per pair, and take W consisting
of the three selected endpoints, the fixed junction, S and
all four N. Among the eight choices maximize the number k
of lengths in W. We have k<=6 since W omits R. Five specified
sites of W are strict and remain strict with the three omitted
mates; these eight are precisely the strict inner sites.

If exactly eight vertices of W are strict and circular,
every omitted mate has at most one R-neighbor in W. At
k=6 this is its only possible new entry, since W exhausts
the lower ranks below R. At k=5 the full inner palette has
only seven lengths. Thus the visit bound applies. Nine
circular vertices are impossible as above.

For a selected endpoint z, call the eight sites W minus z
the overlap. Its omitted mate Y replaces z in another
transversal.

* If k=6 all distances from Y to the overlap are old (inside
  W's palette), since no other R-edge can occur there. If the
  overlap still uses k lengths the same conclusion follows
  by maximality.
* Otherwise, for the rigid labels to which this case applies,
  the checker verifies k=5 and the overlap uses four lengths.
  Hence the radii from Y to the overlap include at most one
  value outside W's palette. If present it occurs at most
  twice. Indeed in the five-length pattern of the replacement
  transversal such a color occurs only on edges incident
  with Y. The checker verifies on the whole pattern list
  that such a color has multiplicity at most two or exactly
  eight. In the latter case Y is the center of eight circular
  sites using only four lengths. They cannot lie on a closed
  semicircle, since the first site there would see seven
  different distances. Their center is interior, impossible
  for a strict site of I.

No rule that the mate must have distance R to z is imposed
until the actual matching is chosen.

## Exact extension computation

We use the [Amit–Claude v3](https://hexagonmath.org/pdf/2610.00534v3)
classification of nine sites with at most six distances,
Section 8.2 and Proposition 18, and its
[g7-v3 tables](https://github.com/alonamit1729/planar-distance-sets/tree/g7-v3/seven-distances).
The classification is inherited. The checker `mates.py` uses
the arithmetic of the three-nonvertex proof. Isolate real roots
to width at most 10^(-35), bound squared lengths outward on
an integer scale divisible by 10^21, check separation, and
determine strict vertices by supporting lines with intermediate
collinear sites removed. Exact collinearity and sufficient
circularity tests use the same polynomial remainders and
certified orientation signs as there. A circular rejection
requires the certified identity on every tested quadruple.

### Individual mate vectors

For each strict z of W choose the first three other strict
sites i,j,l as anchors. In the four-length-overlap case
instead try each possible pair of exceptional sites in
the overlap, padding to two if necessary, and select a
noncollinear triple among the other six. Existence is
checked for every such choice. For each triple try all
assignments of old squared radii r,s,t. An assignment
already realized in W is impossible by uniqueness.

With D_xy denoting squared distances, set
```
 A=D_ij, B=D_il, U=A+B−D_jl, det=4AB−U²,
 p=A+r−s, q=B+r−t, M=2Bp−Uq, L=2Aq−Up.
```
Require Mp+Lq=2r det. For x in W put v=D_ix. Then
```
 det D_Yx = (r+v)det − M(A+v−D_jx) − L(B+v−D_lx).
```
Keep only intervals permitting positivity and the overlap
rules above. Exceptional entries forced outside the old
palette must be at most two with overlapping intervals.
For k=6 the distance to z must be old or strictly greater
than the old maximum. The checker stores vectors of nine
squared radii with outward bounds, merging identical vectors
of intervals.

### Three mates together

Choose any three distinct possible indices z and one vector
per index. Use one common anchor triple (the first three strict
sites of W). In the invertible twice-dot-product coordinates
along ij,il from i, a site Y with squared radii h_x has
coordinates
```
       (A+h_i−h_j, B+h_i−h_l).
```
For a coordinate difference (p,q) the squared distance is
`(B p² + A q² − U p q)/det`. Check the mutual mate distances
for possible positivity. Try all seven nonempty masks of
actual R-pairs among the three selected pairs. Require a
common possible R² above the old maximum. All other squared
distances, including mutual mate distances, must fit six
ranks. At k=6 each needs to overlap an old value. In general
seven disjoint intervals disprove the rank bound; count
greedily by increasing upper endpoint. Check possible strict
convexity of the three mates with some five old strict sites
including the three selected endpoints. Reject certified
collinearity or a site for which every line through it and
another site has certified points on both sides.

### Six ordinary centers

The surviving visits all have six old lengths, and the
intervals of old lengths and all three proposed vectors are
singletons, verified by the checker. There is only one
center supporting S. Each of the other six centers has
exactly two d-contacts in I, both junctions.

For such an ordinary center try every subset of at most
two of the five specified strict sites as the d-contacts
in W. Choose three remaining strict vertices of W as
noncollinear anchors. Use the same equations above with
the **seven** squared lengths of I allowed on those anchors.
Require the indicated d-contacts in W to exceed R, and
all other radii in W to be among the seven. Compute the
radii to the three proposed mates in the common coordinates.
All vectors reaching these comparisons and the mutual
radii used here have exact singleton bounds. Require exactly
two radii among all twelve sites outside the seven lengths,
equal and larger than R. For a fixed contact subset each
anchor assignment determines at most one point. Counting
assignments by their common squared d gives an upper bound
on the number of possible centers for each d; even an
overcount is harmless.

Of 814 rigid root labels, three have nonpositive lengths,
141 have too few strict vertices, 134 are excluded by the
circle tests and 133 lack three individual candidates. Among
the other 403 labels, only ten reach the ordinary-center
test, each in three assignment visits. The zero-based indices
are 187, 341, 365, 409, 491, 526, 536, 537, 574 and 575.
In all 30 visits the maximum is two centers, fewer than six.

### Flexible alternatives

If a maximizing W is flexible, it has pattern 124 or 520.
Every deletion preserves all k colors, five and six respectively.
Replacing one endpoint by its mate gives another maximizing
transversal, not rigid by the preceding argument, so it must
have the same flexible pattern. The overlap bijections of the
three-nonvertex proof are rechecked: all 108 on each pattern
identify the deleted site's colors to all eight common sites.
Since every color occurs in the overlap, the actual radii
agree. Uniqueness from a noncollinear triple gives Y=z,
impossible.

## Replay

Use assertions, Python 3.10+ and SymPy 1.14.
```sh
base=https://raw.githubusercontent.com/alonamit1729/planar-distance-sets/g7-v3/seven-distances
curl -fsS "$base/certificates/L9.json" -o L9.json
curl -fsS "$base/fifteen/solutions9.json" -o solutions9.json
(python3 masks.py && python3 mates.py) | diff -u receipt.txt -
```
See `receipt.txt`. The earlier circle and grid certificates are
inherited; the individual support of each omitted site in the
new calculation is not taken from an earlier classification.

