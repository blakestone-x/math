# A six-vertex upper bound on the diameter cover at seventeen points

**Theorem.** In a hypothetical 17-point counterexample to the first question of
[Erdős–Pach #132](https://www.erdosproblems.com/132), the diameter graph has vertex-cover
number **4, 5, or 6**. In particular the counterexample contains an **11-point subset
with exactly seven distances and no diametral pair**. This does not settle the
17-point case or the unrestricted question.

The new assertion is the upper bound. The [previous obstruction](../all-colors-fourteen.md)
says that every fourteen points already see all eight distances. It also gives the lower
bound four. The [nine-point obstruction](../../n17-nine-point-core/) says every nine points
see at least seven distances. The upper bound combines the exact endpoint census of
[Amit and Claude, Proposition 12](https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/eight-distances/paper/eight-distances.pdf)
with a separate exclusion of its circular matching.

## 1. Restricting the diameter graph

Write B for the set of diameter endpoints and D for the diameter. The full set has
eight distances; D is rare, and the seven shorter distances occur at least eighteen
times apiece. Thus at most ten of its 136 pairs are diametral.

Every endpoint is an extreme point and every two diameters share an endpoint or
cross in their interiors, by Hopf–Pannwitz. The graph has at most one cycle
(Amit–Claude, seven-distance paper, Lemma 8(3), citing Wei). Any cycle has odd
length: relative to the line of one of its edges uv, the internal vertices along the
other u-to-v path alternate sides. The first and last internal vertices are on the
same side because the incident chords from u and v must cross one another if they
do not share that internal vertex. Hence the number of internal vertices is odd.

An edge disjoint from an odd cycle would have to cross every edge of that cycle.
The cycle vertices would then alternate sides of its supporting line, which is
impossible. No cycle vertex lies on that line because the diameter endpoints are
in strictly convex position. Thus when a cycle exists, every additional nonisolated
vertex is a leaf attached directly to it: an edge between outside vertices is
impossible, and having two neighbors on the cycle creates a second cycle.

In a forest the minimum cover equals the maximum matching (Kőnig's theorem).
In the odd-cycle case with leaves, take all the cycle vertices S that support
leaves. The rest of the cycle is a union of paths, so S together with a minimum
cover of those paths is a cover. Matching one leaf to each vertex of S and taking
maximum matchings on the paths produces a matching of the same size. A bare odd
cycle with at most ten edges has cover at most five. Consequently a cover number
at least seven forces a matching of seven diameter edges, and at least fourteen
endpoints.

There cannot be sixteen or more hull vertices. The proof of Lemma 4 in the
cited eight-distance paper shows that an eight-distance set with sixteen or
seventeen hull vertices has no further points; more than seventeen hull vertices
are already impossible by Altman–Fishburn. Thus in our case such a set would be
convex, where [Clemen–Dumitrescu–Liu, Theorem 1.2](https://arxiv.org/html/2505.04283v1)
already guarantee a second rare distance. It follows that the endpoint
count is fourteen or fifteen.

## 2. What survives the exact endpoint ranks

In cyclic order, the seven edges of a crossing matching pair the first seven
selected vertices with the next seven in the same order. To reproduce the graph
filter, choose its fourteen endpoints, add zero to three chords, require that all
chords meet pairwise and cover every endpoint, and quotient by cyclic shifts and
reversal. There are 21 candidate diameter graphs with fourteen endpoints and
48 with fifteen endpoints. These are exactly the graphs with at most ten edges
in the pinned upstream cover-at-least-seven lists.

The pinned independent rank certificates have no surviving noncircular leaf
on any of these 69 graphs. For fifteen endpoints there are no circular leaves
either. For fourteen endpoints all 14 circular leaves lie on the same graph:
the seven-edge perfect matching. The original rank search agrees on that
matching and leaf count. The log indices in the two implementations differ;
the checker compares actual chord sets. This step uses the upstream rank
search's exact Gram, bisector and same-side tests, not its extension to twenty
points or its analysis of five off-circle points.

So it remains only to exclude fourteen concyclic endpoints whose diameter
graph is a perfect matching, with three other points to add.

## 3. The circular matching cannot extend to a counterexample

Let o be the center and R the radius of the circle through B. The diameter
is at most 2R; we will use equality only after proving symmetry.

Every point q outside B is strictly less than D away from every point of B.
If q != o, a circle centered at q intersects B's circle in at most two points.
Therefore q sees every one of the seven shorter distances exactly twice on B.
Writing q = o + r u with r > 0 and u a unit vector, each equal-distance pair
on B is interchanged by reflection in the line ou. Thus B is symmetric about
that axis, with no point on it. All noncentral q have the same sum of squared
distances to B, namely twice the sum of the seven squared short distances.

If two noncentral points have distinct axes, the two reflections generate a
nontrivial rotation of B, so the centroid of B is o. The common sum of squares
then gives the same r for the two points. The multisets of projections of B-o
onto their two oriented unit vectors u and v agree, by
|q-p|² = R² + r² - 2r u·(p-o). The rotation through the angle from u to v sends
B to itself: it sends the reflection about u to the reflection about v and
preserves this projection multiset. A finite subset of a circle invariant under
reflection about v is determined by its projections onto v, because for each
projection the reflection fixes the sole possible point or interchanges the
only two possible points.

In particular this rotation does not have order one or two (the axes differ).
The finite group of rotations of B acts freely on fourteen points, so its
order is 7 or 14. Order 14 gives a regular 14-gon, contradicting the earlier
result that all fourteen points realize eight distances. For order 7, reflection
in either of the two axes interchanges the two seven-point rotation orbits:
a reflection preserving an odd orbit has a fixed point, and no endpoint is on
the axis. Put u0=2π/7. The two orbits have alternating gaps t u0 and (1-t)u0
for some 0<t<1/2 (equal gaps would make B regular). The arc lengths
t, 1-t, 1, 1+t, 2-t, 2, 2+t, 3-t, 3, 3+t in units of u0 occur by summing
consecutive gaps. They are ten distinct numbers in (0,π) as angles, so their
chords give ten distances, impossible. Thus all noncentral points lie on the
same line through o.

On that line write their signed coordinates as x,y. The widths of the two
squared-distance multisets are 2|x| and 2|y| times the nonzero width of the
endpoint projections. Hence distinct points must have y=-x. There can be at
most two noncentral points, so the third point outside B is o. Equality of
the two opposite points' squared-distance multisets gives symmetry of the
endpoint projections under negation. Since B is reflection-invariant about
this line, it follows that B is centrally symmetric. Now D=2R and there are
exactly seven diameters.

Among the 91 pairs in B, 84 are non-diametral. By the fourteen-point
obstruction, R already occurs in B: it is a short distance of the full set
because o is included. For each of the other six short distances, the two
noncentral points contribute exactly four pairs to B, and the center
contributes none. At most three further pairs lie entirely outside B.
So the six other short distances together use at least
6(18-4)-3=81 of the 84 short pairs in B, leaving at most three pairs of
length R in B.

In a centrally symmetric subset of a radius-R circle, a nonzero distance
d < 2R and its complement sqrt(4R²-d²) have the same multiplicity:
on ordered pairs send (p,q) to (p,2o-q), then divide by two. Thus sqrt(3)R has
at most three pairs in B. It does occur since R does. Adding at most four
pairs from the two noncentral points to B and at most three within the
three added points gives at most ten in the full set. This contradicts
the required eighteen. The circular matching, and hence cover at least
seven, is impossible.

Delete a minimum cover to leave at least eleven points with no diameter.
Any eleven of them see at most seven lengths and, by the nine-point
obstruction, at least seven.

## Replay and scope

Use a checkout of [Amit–Claude's repository](https://github.com/alonamit1729/planar-distance-sets)
containing commit `c2b14bc8c617fbcb1ef8eea993b1185acc4d5642`:

    python check.py /path/to/planar-distance-sets

This standard-library check independently enumerates the 69 small graphs,
compares the pinned logs from the two searches, and reads which circular
graphs survived. To rerun every relevant rank case as well, check out the
pinned commit, make python-flint 0.9.0 available, and add `--replay`.
The geometry after the rank search is the argument above, not another
numerical search. Cover numbers four, five and six remain to be handled.
