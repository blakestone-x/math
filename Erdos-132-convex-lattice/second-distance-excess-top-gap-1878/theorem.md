# An inverse-square bound for the top gap

Let n distinct sites in the Euclidean plane have diameter D>1
and second-largest distinct distance normalized to 1. Let N count
unordered unit pairs.

**Theorem.** If λ=N−n>0, then
```
                        D²−1 ≤ (28/λ)².
```
There is no bound assumed on the number of distinct lengths,
nor a generic-position hypothesis. The power 2 is sharp in
uniform bounds in λ: for even a→∞ the two regular rings
[here](../simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md)
without a lattice patch give n=2a, N=3a and D²−1=tan²(π/a).
We do not optimize the constant.

## 1. Contacts without a two-neighbor assumption

Write A for the endpoints of all diameters, a=|A|, S for the
other sites, s=|S|. Call a vertex of degree one in the diameter
graph a leaf. For a pivot P let k_P be the number of its
neighbors that are leaves, and L=∑_P max(0,k_P−1).

A cut is a unit pair within S. The two ends are strict hull
vertices, exposed by one another's unit disk. The same closed
half of the unit lens of a cut has all pair distances <1
when its two ends are excluded: put the ends at (±1/2,0)
and, for y_U≥y_V≥0, bound
```
        |U−V|² ≤ (x_U−x_V)²+y_U² < (|x_U|+1/2)²+y_U² ≤ 1.
```
Consequently all disjoint cuts cross, and every diameter or
unit pair disjoint from a cut crosses it.

We use two purely cyclic counts from the
[leaf charge](../joint-shortest-second-longest-multiplicities-1872/leaf-charge.md), specifically “Charging
an active mark to a row exit” and the first paragraph of
“Paying for cuts”. For a≥3 group cuts according to the pair of
gaps that contain their endpoints in the cyclic list of A.
If q such pairs of gaps occur, they involve 2q distinct gaps.
With r the number of sites incident with cuts, the counts are
```
       unit pairs in A                    ≤ a−L−2q,
       unit pairs meeting a cut endpoint  ≤ r+3q.           (1)
```
For precision, the cited arguments need only strict convexity of
diameter endpoints, strict extremality of cut endpoints and the
diagonal sum inequality. Oriented diameters in the infinite cyclic
lift form a monotone list; each active unit pair uses a distinct
row exit. Consecutive leaves of one pivot forbid k_P−1 exits,
and each cut-bearing pair of gaps forbids two others. Within
each such pair r′ incident sites supply at most r′−1 cuts in
the two monotone orders, and at most four contacts to A.
These arguments neither require D<√2 nor assume each site
belongs to a long pair. We do **not** apply the degree-two
assertion of the leaf charge here.

For a=2 we have L=0 and q=0 or 1, since every cut crosses
the sole diameter and joins the two gaps. The first count
is immediate, and the second follows in the same two orders:
only the first and last cut endpoints on either side can reach
the respective opposite bounding vertices at unit distance,
since otherwise a unit pair would fail to cross a disjoint cut.

We next bound the unit contacts to A from S sites not incident
with cuts by
```
                            s−r+a−2q.                     (2)
```
It suffices to bound by a−2q the sum of (d_X−1) over such sites
X with at least one unit neighbor in A, where d_X is the number
of these neighbors.

If q>0 choose a cut across each pair of gaps. As in the leaf
charge these endpoints divide A into 2q nonempty blocks:
pairwise crossing puts the selected ends in a cyclic order
followed by the mates in that same order. Different blocks are
separated by some cut. The half-lens rule puts all d_X
neighbors of X in one block. For a block of t centers choose a
selected cut horizontal as above, with the centers above it.
Then X is below it. If d_X≥2 its contacts form a tie at its abscissa
for the maximum of the lower boundaries
```
         f_i(x)=y_i−√(1−(x−x_i)²),        −1/2<x<1/2
```
where (x_i,y_i) are the centers, because X is in every center's
disk. For x_i<x_j the difference f_i−f_j is strictly increasing.
Centers with equal abscissas never tie. At a tie of d_X functions
the envelope passes from the largest tied abscissa to the
smallest; no smaller center abscissa can win earlier than a
larger one. Thus its rank in the sorted list drops by at least
d_X−1. Distinct X cannot share a tie location, since the maximum
also fixes the ordinate. Hence the total excess per block is
at most t−1, giving (2).

Suppose q=0. If s≤1 the bound is immediate. Otherwise the
intersection K of the closed unit disks centered at A has
interior by the midpoint of two sites in S. On the circle of
each center its portion in K is empty, a singleton or a closed
nondegenerate arc: each other disk cuts out at most a short arc
of width <π, and the intersection of such arcs is connected.
On the boundary of K the interiors of the positive arcs cannot
overlap or meet another circle: distinct meeting circles cross
transversely since K has interior, so a crossing cuts off one
side. The positive arcs cover the boundary, since finitely many
singletons cannot fill an open gap. At most two positive arcs
can therefore meet at any point. If there are t positive arcs,
the excess from those constraints alone is at most t, by
counting transitions around the boundary. Each singleton
constraint can further increase the total by at most one, at
one site only, even at a multiple tie. This proves (2).

Adding (1) and (2) yields
```
                         λ ≤ a−L−q ≤ a−L.                 (3)
```

## 2. A skeleton with many directions

In the diameter graph keep all nonleaves and just one leaf
neighbor per pivot having leaves, taking the induced graph.
Both ends of an isolated edge are retained: each is the sole
leaf neighbor of the other. There are precisely a−L vertices
and none is isolated. The maximum degree is at most three,
because all but at most two neighbors of a pivot were leaves
already: in the ordered diameter fan any intermediate neighbor's
row is bracketed by rows containing the same column, forcing a
singleton row by monotonicity. This is immediate also for a=2.

Take any maximal induced matching in this skeleton, of size k≥1.
Every vertex is within graph distance two of a matched end:
otherwise an incident edge at that vertex would extend the
induced matching. Per matched edge, its two ends and the
vertices within two steps number at most 2(1+2+4)=14,
since each end already has the other as neighbor. Hence
```
                          λ ≤ a−L ≤ 14k.
```
The matching is induced in the original diameter graph as well.

For k≥2 some two diameter lines make an unoriented angle
θ≤π/k, by circular order modulo π. Orient their vectors u,v
to make that angle. The two cross pairs contributing to u+v
are not diameters by inducedness, so
```
        2D cos(θ/2)=|u+v| ≤ 2.
```
This also rules out coincident directions. Consequently
D²−1≤tan²(π/(2k))≤4/k², by convexity of tangent on [0,π/4]
and comparison with its endpoint chord. This proves the bound.

Finally D≤2 whenever λ>0. Otherwise distance ≤1 would be an
equivalence relation by the triangle inequality and the empty
interval (1,D). In each class realizing unit distance it is the
diameter and occurs at most the class size by the planar
diameter bound (also immediate from the monotone oriented list
on the class's diameter endpoints, since each step advances at
least one coordinate). Summing contradicts N>n. Thus for k=1,
D²−1≤3<4 and λ≤14 suffice.
