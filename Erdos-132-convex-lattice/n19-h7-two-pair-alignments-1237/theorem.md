# Seven active hull vertices and two hull second-distance pairs

**Theorem (reduction).** Suppose a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 has seven strict vertices H, all
diameter-active, and exactly two pairs inside H at the second-largest
distance. Then all twelve remaining sites I are strictly convex and
supported as defined below. Exactly four are smooth and the other
eight are precisely the vertices incident to the diameter pairs of I.
The latter eight have one of four cyclic diameter masks, and there
are 312 surviving labeled alignments with the outer top two graphs
under the tests below. This does not assert any survivor is realizable
or close this sector.

## Contacts and inner ranks

Write D>d for the two largest lengths, R for the diameter of I,
and call a d-pair from H to I a spoke. Use the
[seven-center spoke bound](../n19-h7-spoke-bound-1234/theorem.md)
and its arc conventions. Every center in H has a spoke, and
the number of spokes is exactly 18. At most two spokes meet at
any site of I. The unsupported count t and occupied junction count
j satisfy 18=12-t+j and j<=7, so (t,j)=(0,6) or (1,7).
A smooth site is a single contact flanked on both sides by occupied
sites on its own closed arc. At least 18-14=4 sites are smooth.
Smooth sites and nonvertices of conv(I) have no R-neighbor.
Supported sites are strict in I, so there are at least eleven
strict sites. Every pair in I has distance below d.

In fact I has all seven lower lengths. Otherwise take any nine
of its strict sites. By Lemma A of the
[nine-site analysis](../n19-h6-four-hull-cycle-1216/theorem.md),
they are cocircular: if the nine have six lengths then all other
sites in I are qualified extensions with zero exceptions. These
circles agree on a common triple as one varies the other six,
contradicting the [ten-circle cap](../n19-nine-circle10-1022/theorem.md).
Thus every distance from H to I is either d or at most R.

## Two restrictions on nine-sets

For W of size nine, a qualified extension has at most two entries
in its distances to W outside W's palette, all such entries equal
and greater than the maximum of W. When W has at most six lengths
and at least eight strict sites, Lemma A makes its strict sites
cocircular, requiring two qualified extensions in the six-length
case only.

We will apply this when W contains eight specified strict sites
of I, and the three sites of I outside W are all strict in I.
Two observations exclude both possible conclusions.

1. If W has nine strict sites and all are cocircular, use the
   twelve-site transfer of Lemma B in the spoke-bound proof.
   Here the strictness needed is that of the **three outside
   sites**. Indeed the nine are on a regular grid of size 9 through
   13. In size 9 the full regular polygon is present, so none of the
   three extras is its center. This is exactly the triple test in
   Lemma B with repetition. For sizes 10 through 13 at most a center
   can be added off the grid, and a tenth point on the circle is
   forbidden.
2. If W has exactly eight strict sites, necessarily the specified
   eight, the following finite extension test applies. Write K for
   the eight. Suppose they are cocircular and W has at most six
   lengths. For five lengths, any site Y extending K in strict
   convex position and keeping at most seven lengths on W plus Y
   must be on the circle of K. For six lengths the same holds for
   a **qualified** Y preserving strict convexity of K with Y.
   No such W has fewer than five lengths. Thus in either application
   two qualifying strict extensions (no qualification needed for
   five lengths) give ten sites on the circle, impossible.

### Verification of observation 2

Use the same completeness input as Lemma A:
[Amit–Claude v3](https://hexagonmath.org/pdf/2610.00534v3), Section
8.2 and Proposition 18, and their
[g7-v3 tables](https://github.com/alonamit1729/planar-distance-sets/tree/g7-v3/seven-distances).
The two flexible patterns have fewer than seven strict vertices by
the flexible-pattern proof there in the linked nine-site analysis.
The checker recomputes hulls and circularity on every rigid root
label by the exact procedure of Lemma A: real root isolation and
outward bounds, polynomial remainders for collinearity and the
squared-distance determinant, and signed orientations in
twice-dot-product coordinates. Of 814 labels three have a nonpositive
length. Among the 811 remaining, **exactly eight strict vertices
and all eight cocircular** selects 64 labels, five with five ranks
and 59 with six.

For a five-rank W, Y cannot be the circle center. The eight sites
cannot lie on a closed semicircle since, ordering them on it, the
first would have seven distinct distances to the others. The
center therefore lies in their convex hull. Each possible new radius
from Y occurs at most twice on K by intersection of distinct circles.
At most two new values are possible, so among the first seven sites
of K three have old radii. In the six-rank case qualification gives
three old radii among the first five.

Try all triples from these respective prefixes, with every ordered
old squared length assignment. An assignment already realized by
a site of W cannot give a distinct site. As in Lemma A the three
anchors are noncollinear. For completeness let A,B be squared
distances ij,ik, U=A+B-|j-k|² and det=4AB-U². If the assigned
squared lengths to i,j,k are r,s,t, put
```
  p=A+r-s,   q=B+r-t,   M=2Bp-Uq,   N=2Aq-Up.
```
Require Mp+Nq=2r det. For any old point x and v=|x-i|² the
new squared radius to x times det is
```
  (r+v) det - M(A+v-|x-j|²) - N(B+v-|x-k|²).
```
A value whose interval overlaps an old squared length times det
is allowed as old. Otherwise in the five-rank case permit at most
two disjoint forced-new intervals, and in the six-rank case at most
two forced-new entries, with overlapping intervals capable of
exceeding the old maximum.

A genuine **noncircular** candidate must now pass the following
two tests. With a,b,c the three products of opposite squared
distances on i,j,k,Y, a zero remainder of (a+b-c)²-4ab modulo
the defining polynomial certifies cocircularity. This is the
four-site squared-distance determinant test in Lemma A, with
collinearity impossible for the anchors. Such a candidate need not
be considered further; a nonzero remainder is not treated as proof
of noncircularity. For the remaining assignments, map K by the two
independent twice-dot-products along ij,ik with origin i. Then Y
has coordinates (p,q). Reject a certified collinear triple, or a
point for which every line through it and a second point has
certified points on both sides. Both contradict the necessary
strict convexity of K plus Y. Only seven assignment visits reach
this support test, all with six ranks, and none survives.
All these checks use integer intervals as in Lemma A, with
strict rejections only on certified signs.

## The good-center obstruction

Call a center U good if it contacts two sites A,E of I with
a common R-neighbor C. We claim that U has no hull d-neighbor
and that **every** diameter partner V of U contacts C.

Here is a strengthening of the
[cycle projection proof](../n19-h6-four-hull-closed-1217/theorem.md).
Put C at zero, A,E=(a,±b), with a,b>0 and a²+b²=R². The
center U is on C's side of AE; otherwise |U-C|>d since
a+sqrt(d²-b²)>d (indeed a>=sqrt(3)R/2 and
d-sqrt(d²-b²)<b<=R/2). Therefore U=(-w,0), w>0,
and d²=R²+2aw+w². If |V-C|=d, adding the squared inequalities
|V-A|,|V-E|<=d gives 2a V_x>=R², so |V-U|>d.

Otherwise |V|<=R. If |V-U|>=d then
2w(V_x-a)>=R²-|V|²>=0. Thus V lies in the short closed
cap x>=a of the radius-R disk about C. For any X in I the
closed radius-R disk about X contains that cap. For X=C this
is immediate; otherwise on the boundary circle of the first
disk its constraint is X · P >= |X|²/2>0, a short arc containing
A,E and hence the arc between them. Convexity gives the whole
cap. Thus V would have no spoke, a contradiction. The claim
follows without assuming V good.

## The inner graph

Choose four smooth sites S. Let m be the number of nonvertices
in I, so m=0 or 1. There remain 8-m strict sites outside S.
If they contain an independent set T of size 5-m in the
R-graph, take W to be S, T and the m nonvertices. Then W has
no R-pair and at most six ranks. All three outside sites are
strict. At m=1, at most one outside site can have three R-neighbors
in T: two such triples on four vertices would have two common
members, impossible for two radius-R circles in a diameter-R set.
So this case is excluded by the two nine-set observations.

At m=0 the set T has five members, and **two** triples could
share just one site. In this case use the following further
fact to obtain the needed qualifications.

Enumerate every crossing-compatible graph in cyclic order by
recursively adding pairs in lexicographic order and retaining only
later pairs that meet or cross the new edge. This covers the
R-graph since disjoint diameters cross. On eight vertices 8,119
graphs have an independent five-set; in each the checker finds
one for which at least two outside sites have at most two
neighbors in T. On seven vertices it also checks the same
qualification property on all 2,255 graphs having an independent
four-set. Whenever W has six lengths they are all the lower
ranks of I except R and outside exceptions occur only at
R-neighbors in T. Thus in the eight-vertex case as well, the
nine-set observations exclude every graph with such an
independent set. The argument requires existence of a suitable
T, not the qualification property for every T.

On seven vertices the only graph left is the cyclic step-three
seven-cycle. On eight vertices 89 labeled graphs remain; if one
has an isolate then deleting it leaves no independent four-set,
hence the same seven-cycle. We exclude both cycle alternatives
at once. At most two contacts with cycle vertices occur at any
center by the short-arc flank argument: a middle contact among
three has no R-neighbor. If there are two, they are consecutive
in the cyclic order of the cycle sites. Indeed, the cap of their
radius-d disk beyond the chord, except the endpoints, lies
strictly within R of every site of I. This follows from strictness
on the open short arc and strict convexity on chords. Thus all
other R-active sites are strictly on the center's side. The
consecutive pair has a common R-neighbor by step three, so this
center is good. Of 18 spokes the four smooth sites use four and
the extra isolate or nonvertex uses at most two. At least twelve
cycle contacts force at least five good centers. Only two centers
remain, too few to support both hull d-pairs. This proves m=0
and all eight sites outside S are R-active. In particular the
four smooth sites are the only ones.

## Alignment of the two cycles of labels

Write B for these eight R-active sites. The 14 remaining spokes
force exactly two contacts in B at each hull center. The same
cap argument makes their endpoints consecutive in B. No two
centers give the same pair, since of the two radius-d intersections
only one lies on the side of the chord containing the other B
vertices. If any B site were unsupported, at most six consecutive
pairs of the eight would be available. Hence t=0 and j=6.

Number B cyclically so the missing pair is B_7 B_0. Write H_i
for the center at distance d from B_i and B_{i+1}, i=0,...,6.
The six shared sites B_1 through B_6 are occupied junctions.
The contact arcs occur in the cyclic order of H by the
[normal argument](../n19-nine-h6-cyclic-spokes-1031/README.md).
Consequently H_0 through H_6 follow that order up to reversal,
which does not change crossing or angular betweenness.

**Transfer of diameter edges.** Suppose |B_i-B_j|=R. Then
H_i H_j is a diameter whenever both outgoing centers exist;
likewise H_{i-1} H_{j-1} whenever both incoming centers exist
(indices on B modulo eight, with center 7 omitted).

For the outgoing case, put X=B_i=(0,0), Y=B_j=(R,0).
If the next site Q=B_{i+1} differs from Y, reflect as needed
to write Q=(x,y) with y>0. We have x>0 and |Q|²<=2Rx
by |Q-Y|<=R. Since H_i is on the same side of XQ as Y,
```
 H_i=Q/2+t(y,-x),   t>0,   d²=|Q|²(1/4+t²).
```
The bound d>R>=|Q|²/(2x) gives t>y/(2x), so H_i is
on the opposite side of XY from Q. The same argument applies
at Y. The next vertices at X,Y are on opposite sides of XY,
so the spokes XH_i,YH_j cannot cross. Here there is no issue
of Q=Y: the checker verifies that the 81 remaining eight-site
masks have no side as an R-pair. The incoming case follows by
reversing cyclic order.

If the two centers were at distance at most d then these four
points would have diameter d with each point an endpoint, so
all four are strict in their own quadrilateral. Noncrossing
disjoint diameter edges are impossible by diagonal sums.
This proves the transfer.

## Exact final filter

Of the 89 labeled eight-site graphs, 81 have no isolates.
Independently enumerate labeled outer masks by taking four
through seven diameters (by activity and the planar diameter
bound) with all degrees one or two by the fan theorem. Require
disjoint diameters to cross. Add two d-pairs and require that
disjoint noncrossing D,d pairs have both diagonals D, and
disjoint noncrossing d,d pairs at least one diagonal D. These
are the strict diagonal-sum conditions. A d-neighbor in a
center's D,d list must be first or last since every center has
a spoke. This gives 476 labeled outer masks.

For each of 81 times 476 alignments check both transfer rules.
Whenever B_i,B_{i+1} share an R-neighbor, exclude H_i from
both hull d-pairs and require every D-partner of H_i to have
that common neighbor as a B-contact. The resulting table uses
dihedral representatives **only** for displaying the inner
graph; the counts retain labels with the omitted gap fixed.
```
   inner R-pairs              labeled alignments
   04 15 26 37                       196
   03 04 15 26 37                    109
   03 04 14 15 26 37                   4
   03 04 15 16 26 37                   3
```
No assertion of geometric sufficiency is made.

## Replay

Use Python 3.10+ with assertions enabled and SymPy 1.14. Obtain
the pinned original tables alongside the scripts:
```sh
base=https://raw.githubusercontent.com/alonamit1729/planar-distance-sets/g7-v3/seven-distances
curl -fsS "$base/certificates/L9.json" -o L9.json
curl -fsS "$base/fifteen/solutions9.json" -o solutions9.json
python3 verify.py
python3 incidence.py
```
The first script checks hashes after trimming outer whitespace
and adding a newline. Its root intervals have width at most
10^(-35), with subsequent homogeneous computations on outward
integer bounds of scale a multiple of 10^21. The second script
takes `--rows` to print the full alignment list. See
`receipt.txt` for the default outputs.

