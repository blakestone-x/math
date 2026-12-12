# Seven active hull vertices: at most one sterile center

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample, let H be the seven strict hull vertices, assumed
all diameter-active. Let D>d be the two largest lengths. Assume
that the number e of d-pairs inside H is at most five. A spoke
joins H to one of the twelve remaining sites I at distance d.
Write n for the number of spokes, c for the number of centers
in H having a spoke and z=7-c for the number of sterile centers.
Then
```
             20-e <= n <= 2c+4,       e >= 2z+2.
```
Thus the only possibilities are:
* z=0, e=2,3,4,5 and n<=18;
* z=1, e=4,5 and n<=16.

In particular if e is two or three, the diameter graph is a path
forest without isolates or the full seven-cycle: by the
[fan theorem](../n19-h6-diameter-fan-1198/theorem.md) every
middle diameter neighbor would be sterile, so the maximum
degree is two. An odd diameter cycle precludes a disjoint edge,
as in that proof. This result does not exclude the displayed
remaining cases.

## Geometry of the c centers

Diameter pairs are on H. Distances inside I are below d and
distances to H at most d by the farthest-point criterion. There
are at most seven lengths inside I. The diameter is rare, so
d has multiplicity at least 20 and n>=20-e>=15. Each site of I
has at most two spokes by the
[local degree bound](../second-distance-local-degree2-1030/README.md).
Consequently c>=3: with two centers at most two doubles would
be possible by circle intersection, giving n<=14.

Use only the c centers that have spokes, ignoring the other disks.
The [cyclic contact proof](../n19-nine-h6-cyclic-spokes-1031/README.md)
applies: the intersection of their closed radius-d disks contains
the noncollinear set I, hence has interior. Each circle contributes
a nonempty arc shorter than a semicircle by the linear dot-product
constraints on it. The arc cannot be a singleton: that point must
be the actual contact, and at least two other constraints would
be tight there since with just one other tight constraint the
circles cross. This contradicts the degree bound. Thus the boundary
consists of c positive arcs with c junctions, and every double is
a junction. No adjacency in the full seven-vertex labeling is
required.

Write t for the number of unsupported sites in I and j for the
occupied junctions. Then n=12-t+j. A smooth site is a single
contact flanked on both sides by other occupied sites on its own
closed arc, including possible endpoints. At most 2(c-j) singles
fail this condition, since a missing flank requires the corresponding
endpoint unoccupied and can affect only the first or last single
on that arc. So the smooth count is at least n-2c. Every supported
site is strict in I, being farthest from its center within I.

## Five smooth sites force an inner seven-cycle

Suppose there are at least five smooth sites and choose five as S.
Since there are 12-t-j singles and n>=15, we have t<=2. Write
m<=t for the number of nonvertices of conv(I) among I, and R
for the diameter of I. No nonvertex meets an R-pair. Neither does
a smooth site: with its center at the origin, the radius-d circle
points X within R of a fixed Z in I satisfy
```
        Z · X >= (|Z|²+d²-R²)/2 > 0.
```
This short closed arc contains the flanks and the inequality is
strict on their open short arc.

We use Lemma A of the
[nine-site analysis](../n19-h6-four-hull-cycle-1216/theorem.md)
with its actual hypotheses. For a nine-set W with at least seven
strict vertices and at most six distances, in the six-distance
case two additional sites must qualify: each has at most two
distances to W outside its palette, all such entries having the
same value greater than the old maximum. Zero exceptions qualify.
If W has just seven strict vertices the two sites in that case
must also each form a strict eight-set with those seven. The
conclusion is at least eight strict vertices of W, with all
strict vertices on one circle.

**Circle transfer in the strictly convex twelve-site case.**
When I is strictly convex, it cannot contain nine cocircular
sites with at most six distances. The original Lemma B is
stated with thirteen sites, so we explain the change. Its Kneser
argument still puts the nine on a regular grid of order 9 through
13, with the full grid distance palette. A tenth site on that
circle is excluded by the
[ten-circle cap](../n19-nine-circle10-1022/theorem.md).
For grids of orders 10 through 13 the original exact modular
table admits no additional noncentral nongrid site (order 12
has only the center, with its uniqueness certified by the
old-triple lift). The center itself can supply at most one site.
For order 9 the full regular nine-gon occurs. Its center cannot
be in strictly convex I. Thus **all three** extra sites are
noncentral and the original nine-grid test excluding triples
of residues with repetition applies without change. We use this
transfer only when all twelve are strict. In particular a strictly
convex I must determine seven lengths: otherwise any nine sites
would satisfy Lemma A (if they have six lengths all others have
zero exceptions), contradicting this transfer.

Now take the diameter graph on the 7-m strict vertices outside
S. The checker enumerates every subset of pairs in cyclic order
whose disjoint edges cross. It records the union sizes of all
independent sets T of order 4-m:
```
 vertices   order     union size : graph count
    7         4       0:1, 4:14, 5:42, 6:805, 7:1394
    6         3       5:120, 6:480
    5         2       4:10, 5:142.
```
For each such T take W to consist of S, T and all m nonvertices.
No R-pair is present, so W has at most six distances. If there
are six, an outside site has new entries exactly at its R-neighbors
in T. At least two of the three outside sites qualify. Otherwise
two would each have at least three neighbors in T and hence at
least two common neighbors. This is impossible since the two
intersections of radius-R circles with center separation at most R
are farther apart than R. If W has just seven strict vertices they
are exactly S union T (this can only occur at m=2); each outside
site is strict in I and preserves strict convexity of those seven.
This verifies Lemma A's additional requirement.

* At m=0 any T contradicts the strict twelve-site circle transfer.
  The unique graph without T consists of the seven cyclic step-three
  edges, a seven-cycle.
* At m=1, Lemma A places S and every T on a common circle, fixed
  by S. Their union has at least 5+5=10 sites, impossible.
* At m=2 the same argument places at least 5+4 strict sites of I
  on the circle. For any one T at least one of the two nonvertices
  of I must also be there because W has at least eight strict
  vertices and S union T has seven. Again there are at least ten.

Thus I is strictly convex with exactly five smooth sites. Its
other seven sites B form the R-cycle just described and R is
the greatest length below d.

## Saturation and projection

Assume for contradiction n>=2c+5. Five smooth sites are forced,
so the preceding conclusion applies. The five contribute one
spoke each. A center has at most two contacts in B: a third on
the short arc would have no R-neighbor by the flank inequality.
Thus n=2c+5 and each nonsterile center has exactly two B-contacts.

We give the transfer of the
[projection argument](../n19-h6-four-hull-closed-1217/theorem.md),
which needs neither nine cycle vertices nor six centers. If U has
B-contacts A,E then all other B-sites lie strictly on U's side of
AE. Indeed the opposite circular cap excluding A,E is strictly
within R of every Z in I by the flank argument on its open short
arc and strict convexity on chords. Thus A,E are consecutive
in B and have a common R-neighbor C: for indices i,i+1 it is
i+4 modulo seven.

Put C at zero and A,E=(a,±b) with a,b>0 and a²+b²=R².
Then U=(-w,0), w>0, and d²=R²+2aw+w². For X in B, adding the
two squared bounds to A,E gives 2a X_x>=|X|². Thus the nearest
point of conv(B) to U is C. This applies at every nonsterile
center: its projection is a cycle vertex whose two R-neighbors
are precisely its two contacts in B.

For a different nonsterile center V, if |V-C|=d then adding
the bounds |V-A|,|V-E|<=d gives 2a V_x>=R², hence |V-U|>d.
Otherwise |V|<=R by the seven-length conclusion. If |V-U|>=d,
then 2w(V_x-a)>=R²-|V|²>=0, so V_x>=a and |V_y|<=b. The
projection onto conv(B) is then (a,V_y) on AE, since the polygon
lies in x<=a and contains that segment. This projection must be
A or E. Either has C as an R-neighbor, implying |V-C|=d,
impossible. No two nonsterile centers can therefore be at d.

## Sterile centers cannot carry the required edges

Every hull d-edge now touches a sterile vertex. Each sterile
vertex has at most two nonsterile d-neighbors: by the fan
theorem any internal d-entry of its ordered D,d list has no
spoke. Since n=2c+5 we have
```
     1+2z <= e <= 5,     e <= 2z + binom(z,2).
```
This leaves only z=2,e=5 with the two sterile vertices joined
at d and each joined to two nonsterile vertices at d.

The last finite check fixes the sterile pair at 0 and step
1,2 or 3 by cyclic symmetry. Enumerate four through seven
diameters by activity and the planar diameter bound, with
degrees one through three by the fan theorem, requiring
disjoint diameters to cross. Add the indicated five d-edges,
disjoint from the diameter list. On a strict convex quadrilateral
the sum of diagonals exceeds either opposite-side sum. Therefore
for disjoint noncrossing D,d edges both diagonals must be D;
for d,d at least one must be D. Of 5,960 labeled visits before
these two tests none survives. This contradiction proves the
spoke bound.

Run `python3 verify.py` with assertions enabled for the inner
graph counts, contact arithmetic and final masks. The larger
finite nine-site and grid lemmas are used from the linked result;
this checker does not rerun those classifications.

