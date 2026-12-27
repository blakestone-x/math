# Bearing-tree multiset is not a complete invariant of geodetic graphs

**Prior-derived complete counterexample to Gorovoy–Zmiaikou Conjecture 1.** Primary source D. Gorovoy and D. Zmiaikou, *On graphs with unique geoodesics and antipodes*, arXiv:2111.09987 (2021), §5.1 Conjecture 1, p.16 of physical PDF, https://arxiv.org/pdf/2111.09987#page=16; published Discrete Mathematics 347(4), 113864 (2024), DOI 10.1016/j.disc.2023.113864, https://www.sciencedirect.com/science/article/pii/S0012365X23005502 (§Isomorphic graphs). They propose that a bijection between their bearing trees, preserving tree isomorphism, is an invariant for geodetic graph isomorphism. Immediately afterward they explicitly observe that graph isomorphism implies this property (Cor.3). Thus the nontrivial converse, namely that this collection distinguishes nonisomorphic geodetic graphs, is the conjectured assertion addressed here. If the word invariant is read solely as its weaker necessary meaning, that necessity is true and already noted by the authors. No assertion about the adjacent open polynomial-time isomorphism question follows.

A geodetic graph is a finite simple connected unweighted graph with exactly one shortest path between every pair of vertices. A bearing tree of such a graph, rooted at a vertex v, is its unique breadth-first tree consisting of the unique shortest paths from v. The counterexample preserves the multiset even as rooted trees, stronger than unrooted tree isomorphism.

## 1. General transfer theorem

Let A be any finite affine plane of order q≥2, not necessarily Desarguesian. It has q² points, q(q+1) lines, each line contains q points, each point lies on q+1 lines, and the lines fall into q+1 parallel classes of q lines each. Each pair of distinct points has a unique common line; nonparallel lines intersect in a unique point; through each point there is a unique line of each parallel class.

Form the simple graph G(A) with vertices all points and lines, with edges (p,L) exactly for incidence p∈L, and edges (L,M) exactly for distinct parallel lines. No edges between points. This is the **classical affine-plane geodetic construction**, not new: Scapellato, *Geodetic graphs of diameter two and some related structures*, J. Combin. Theory Ser. B 41 (1986), https://www.sciencedirect.com/science/article/pii/0095895686900456; Blokhuis–Brouwer, *Geodetic graphs of diameter two*, Geom. Dedicata/Geometries and Groups survey (1988), https://research.tue.nl/en/publications/geodetic-graphs-of-diameter-two/ ; explicit contemporary formulation Cornelsen et al., *Drawing Shortest Paths in Geodetic Graphs*, arXiv:2008.07637, §3, https://arxiv.org/abs/2008.07637 and published author PDF https://repositum.tuwien.at/bitstream/20.500.12708/175709/1/Cornelsen-2022-Journal%20of%20Graph%20Algorithms%20and%20Applications-vor.pdf. Albers et al., SODA 2006, section 2, https://www.tau.ac.il/~mansour/papers/06soda.pdf#page=3 also explicitly attributes the construction to Blokhuis–Brouwer.

For clarity, the graph has diameter two and is geodetic by the following exhaustive check of nonadjacent pairs. Two points have exactly one common neighbor, their joining line. Two nonparallel lines have exactly one common neighbor, their intersection point; no line can be parallel to both. A nonincident point and line have exactly one common neighbor, the parallel line through that point. The other pairs are adjacent and hence have unique shortest path of length one. Distinct nonadjacent points exist, so diameter exactly two. Vertex degrees are q+1 at point vertices and 2q−1 at line vertices.

The exact multiset of rooted bearing trees is:

* At a point p, the q+1 first-level vertices are its incident lines. Each such line L has q−1 other point vertices and q−1 other parallel line vertices as its second-level children. All these children belong uniquely to L by the preceding shortest-path check, with no further children. Thus the rooted tree is a root with q+1 branches and exactly 2q−2 leaves on each branch; multiplicity q².
* At a line L the first level comprises its q incident points and q−1 other parallel lines. For a neighboring point p the q other lines through p are precisely its second-level children. For a parallel line M≠L its q incident points are precisely its second-level children. Thus the rooted tree is a root with 2q−1 branches and exactly q leaves on each; multiplicity q(q+1).

Both trees depend only on the order q, not the plane. Hence every pair of affine planes of equal order has a bijection of their graph vertices transporting each rooted bearing tree to an isomorphic rooted bearing tree, by any arbitrary bijection of point vertices and line vertices separately.

For q>2, q+1≠2q−1, so graph isomorphism must map point vertices to point vertices and lines to lines, preserving incidence. Conversely an affine plane incidence isomorphism preserves parallelism (disjointness of lines) and induces graph isomorphism. Thus G(A)≅G(B) if and only if A≅B as incidence planes. In particular, **any two nonisomorphic affine planes of the same order q>2 give nonisomorphic geodetic graphs with identical entire rooted bearing-tree multiset**. No new finite-plane existence theorem is needed.

## 2. Completely explicit 171-vertex counterexample

Here is an elementary self-contained pair of order-nine planes, including a short incidence nonisomorphism witness; no graph-isomorphism computation or classification of planes is needed.

Let F=F3[i], i²=−1, so F is the field of nine elements. All field coefficients in the following are understood mod 3. Nonzero squares are {1,2,i,2i} and the other four nonzero elements are nonsquares.

Plane A is the ordinary affine plane F², vertical lines x=c, other lines y=mx+b for m,b∈F. Plane B has the same points, vertical lines, and the lines y=f_m(x)+b, where

f_m(x)=mx if m=0 or m is a square; f_m(x)=mx³ if m is a nonsquare.

This is the classical order-nine Dickson nearfield (Hall) translation plane, see Eric Moorhouse, *Incidence Geometry*, §Affine Planes, https://ericmoorhouse.org/handouts/Incidence_Geometry.pdf#page=22, and Handbook of Finite Translation Planes (2007), pp.83–84, https://api.pageplace.de/preview/DT0400.9781420011142_A25121235/preview-9781420011142_A25121235.pdf#page=84. The construction itself is prior.

We verify the affine axioms directly for B. Each f_m is additive in characteristic three. For distinct slopes m,n, f_m−f_n is a bijection on F: same exponent gives a nonzero field scalar times a field automorphism; when exactly one slope is zero the other f is itself a bijection; with both nonzero and opposite squareness, a nonzero zero of the difference would give x² equal to a nonsquare (m/n or n/m), impossible. Additivity then implies injectivity and bijectivity. Thus any two lines of different nonvertical slopes meet at a unique point, each meets each vertical in one point, and different offsets of one slope (or distinct verticals) are disjoint. For two points with distinct x-coordinates, the values f_m(x_1−x_2), m∈F, are all distinct by injectivity of differences and exhaust F; exactly one slope joins them, with unique offset. Two points on the same vertical are joined only by that vertical. Every slope class partitions all points, giving the parallel axiom; noncollinear points exist (e.g. (0,0),(1,0),(0,1)). All lines contain nine points. B is an affine plane of order nine.

To distinguish A and B, use Pappus's incidence condition on two lines. In A the classical Pappus theorem over the commutative field implies that whenever a,b,c lie on one line and A',B',C' on another, and the three cross intersections of joining pairs are finite and defined, those three intersections are collinear. This applies to parallel base lines as well, by their projective completion, and collinearity of finite points is affine collinearity.

In B choose a=(0,0), b=(1,0), c=(2,0) on y=0; and A'=(0,1), B'=(1,1), C'=(i,1) on y=1. Define

X=aB' ∩ A'b, Y=aC' ∩ A'c, Z=bC' ∩ B'c.

Their six joining line equations and intersections are:

| joined pair | line in B |
|---|---|
| aB' | y=x |
| A'b | y=2x+1 |
| aC' | y=2ix |
| A'c | y=x+1 |
| bC' | y=(1+2i)x³+2+i |
| B'c | y=2x+2 |

The first four and last slopes are squares; 1+2i is a nonsquare. Direct field substitution shows X=(2,2), Y=(1+2i,2+2i), Z=(1+2i,1+i). Each is the unique intersection of the two displayed different-slope lines. Y and Z are distinct on the vertical x=1+2i, but X is not on that vertical. Therefore the three intersections are noncollinear in B. This is an explicit failure of Pappus, so no incidence isomorphism A→B exists. The names of the planes are not needed for the proof.

Each graph then has 9²+9(10)=171 vertices. Its point-rooted bearing trees (81 copies) have 10 branches of 16 leaves, and its line-rooted bearing trees (90 copies) have 17 branches of 9 leaves. The degree types 10 and 17 are distinct. The graphs are nonisomorphic by incidence recovery and the Pappus witness, while their entire bearing-tree collections coincide. This supplies a decisive counterexample to the intended sufficiency of the source conjecture, not merely a counterexample to a local rooted-tree condition.

## 3. Source scope and priority

The actual arXiv p.16 states the conjecture immediately after their polynomial isomorphism question and explicitly notes the known direction; the published 2024 abstract/section snippet retains Conjecture 1 in the same form. The prior affine-plane construction and classical nearfield plane are credited above; the logical link is the exact tree calculation and graph incidence-recovery transfer. This should be categorized as a prior-derived answer to a published proposed invariant, not as a new construction of geodetic graphs or affine planes. No claim of smallest size (171 only an explicit witness); no general graph-isomorphism algorithm, no resolution of Ore's classification problem, no resolution of the separate induced-supergraph problem. No new result asserted about weighted graphs.

Live repo code searches exactly 2111.09987, Gorovoy Zmiaikou, geodetic bearing trees each returned no results. Conventional direct searches for source author names, bearing trees, conjecture, counterexample and affine planes yielded source and known geometric constructions but no exact proposed invariant counterexample. Indexed specialist MathDB/EvidencePress/AIProofWatch query found no matching answer, but full direct catalogs were not accessed, so priority provisional. Two independent internal mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); no outside expert validation, priority provisional.
