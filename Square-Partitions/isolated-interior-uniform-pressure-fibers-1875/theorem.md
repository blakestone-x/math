# Uniform pressure fibers and recovery from interior measurements

**Abstract.** In a finite connected planar equilibrium whose interior faces are pairwise nonadjacent, small **adjacent** pressure ratios suffice for a uniform five-choice bound per nonconstant interior star. The threshold is independent of the number of faces and the global pressure range. One measurement per interior face, either area or perimeter, selects the entire discrete and radial data. We classify the angular freedom left by repeated exterior contacts. In particular if the outer contacts have no repetitions, the pressures and those interior measurements determine the equilibrium globally in its labelled plane topology.

## Statement

Use a fixed finite labelled oriented plane topology as in the [stationary-cluster theorem](../planar-cluster-depth-pressure-jump-1870/theorem.md). The network is connected, $N\ge3$ bounded faces have their own labels, all bounded pressures are positive, the unbounded pressure is zero and all tensions are one. The embedded positive-length straight segments and circular arcs have signed curvature equal to the left pressure minus the right pressure and meet in balanced trivalent junctions. Compare modulo translations and rotations. A bounded face is **exposed** when it shares an edge with the unbounded face; otherwise it is **interior**. Assume no two interior faces share an edge. Do not assume strict stability, perimeter minimization or distinct pressures.

Let $r$ be the number of interior faces. Let $s$ count those where the pressure is constant on the face and all its neighbors. Write $m$ for the number of exterior arcs, $E=N-r$ for the number of exposed faces and $b=m-E\ge0$. Put $\mathbb T=\mathbb R/(2\pi\mathbb Z)$.

**Theorem.** There is an absolute $\epsilon_*>0$ such that whenever
$$
   \frac{\max(p_i,p_j)}{\min(p_i,p_j)}\le1+\epsilon_*
           \quad\text{for every bounded adjacency }i,j,             \tag{1}
$$
the following conclusions hold.

1. Each interior face has six distinct exposed neighbors. At the given pressures the set of all equilibria in this topology is the disjoint union of at most $5^{r-s}$ families, each parametrized by an open subset of
$$
                           (0,3)^s\times\mathbb T^b .
$$
These open subsets need not be connected. The coordinates are the intrinsic radial data of the constant stars and relative rotations of exposed blocks. A nonempty subset of the zero-dimensional space is a single point.
2. For each interior face specify **either its area or its perimeter**, independently for each such face. Together with the pressures those numbers determine all radial data, and then all individual face areas and perimeters. If realizable, the remaining choices are parametrized by one open subset of $\mathbb T^b$.
3. If each exposed face has just one exterior arc, $b=0$. With the interior measurements the equilibrium is then unique if it exists. With pressures alone and $s=0$ there are at most $5^r$ equilibria. This last bound is sharp for every $r\ge1$ on suitable topologies by the [chain construction](https://github.com/blakestone-x/math/tree/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831), with pairwise distinct pressures as close to one as desired for each fixed length.
4. When $b>0$, the angular freedom gives nonrigid motions preserving all areas **and** lengths in total. Thus each strictly stable realization has $b=0$. This does not identify unequal-pressure equilibria from areas alone.

## 1. Uniform data on each star

Take $\epsilon_*\le1/2000$ and decrease it by absolute amounts below. Every interior junction meets an exposed face since two of the three sectors cannot be interior. By the exposed-junction case of [the stationary-cluster theorem](../planar-cluster-depth-pressure-jump-1870/theorem.md) the bounded-face graph is simple, every interior face has six neighbors, each exposed closed face lies in its own supporting disk of radius $1/p_i$, and the integrated potentials satisfy
$$
 h_i(X)=p_i|X|^2/2+b_i\cdot X+c_i,\qquad h_{\rm ext}=0,\qquad
 h_i=h_j,\quad \nabla(h_i-h_j)=\nu_{ij}
$$
on the corresponding interface, $\nu_{ij}$ pointing from $i$ to $j$. For exposed $i$ write $O_i=-b_i/p_i$ so $h_i(X)=p_i(|X-O_i|^2-p_i^{-2})/2$. For adjacent exposed faces
$$
               |O_i-O_j|^2=p_i^{-2}+p_j^{-2}-(p_i p_j)^{-1},         \tag{2}
$$
by expanding $|b_i-b_j|^2-2(p_i-p_j)(c_i-c_j)=1$. In particular these are distinct centers, even when exterior contacts repeat.

For each interior face $a$ define its star data
$$
  D=D_a=-2p_a\min_{\mathbb R^2}h_a\in(0,3),\qquad
  d_j=1-p_j/p_a,\quad j=0,\ldots,5 ,
$$
using the six neighbors in positive order, with indices cyclic. Use local coordinates scaled by $p_a$ about $O_a$ and multiply the potentials by $p_a$. Then $h_a=(|X|^2-D)/2$ in this gauge, and write the linear coefficient of each new $h_j$ as $-\beta_j$. The two unit-gradient identities, against $a$ and against the exterior, give
$$
 c_j=-Dd_j/2,\qquad t_j^2:=|\beta_j|^2=1-Dd_j(1-d_j).
$$
Consecutive neighbors share an edge, so its identity gives
$$
  2\beta_j\cdot\beta_{j+1}=1-D(d_j+d_{j+1}-2d_jd_{j+1}).
$$
At a central corner $\nu_{aj}=\beta_j+d_j X$, with $|X|\le2$. Thus consecutive $\beta$ vectors make **positive** angles near $\pi/3$ with sum $2\pi$, as the outward normals do at each corresponding corner; the sum must be a multiple of $2\pi$. In particular
$$
 G(D,d)=\frac{\sqrt3}{D}\sum_j
  \left(\arccos\frac{1-D(d_j+d_{j+1}-2d_jd_{j+1})}
             {2t_jt_{j+1}}-\frac{\pi}{3}\right)=0.                \tag{3}
$$
For any root the lengths and successive angles determine the six vectors up to a direct rotation. If $d=0$, the vectors are a fixed regular hexagon, independent of $D$.

We recall why (3) has at most five roots for every sufficiently small nonzero $d$, uniformly in this problem. The [angular series](https://github.com/blakestone-x/math/blob/70958bc613e764d252a90d98e4d395136dcf7a28/Square-Partitions/fivefold-planar-flower-pressure-multiplicity-1798/moments.md) gives, for $\eta=\|d\|_\infty>0$ and $u=d/\eta$,
$$
 \frac{\partial_D^{k-1}G}{(k-1)!\,\eta^k}=M_k(u)+O(\eta),
                  \qquad k=1,\ldots,6
$$
uniformly on $0\le D\le3$, extending the quotient in (3) at zero. The first six moments have no common nonzero real zero by the [separation lemma](https://github.com/blakestone-x/math/blob/70958bc613e764d252a90d98e4d395136dcf7a28/Square-Partitions/fivefold-planar-flower-pressure-multiplicity-1798/upper.md). Indeed six roots along deficits tending to zero would give by Rolle a zero of each indicated derivative and, after taking a subsequence of the unit vectors $u$, a forbidden common zero. Only one compact interval and six-dimensional data occur. Thus the smallness threshold for all stars is absolute, even if the largest pressure anywhere in the cluster is many times the smallest.

## 2. Interior area and perimeter separate the choices

Here is a quantitative version. In the gauge of (3) there are analytic functions $U(D,d),V(D,d)$ on a neighborhood of $[0,3]\times\{0\}$ giving, at every realized star,
$$
                    p_a^2 A_a=D^2 U(D,d),\qquad
                    p_a P_a=D V(D,d).
$$
For fixed $d$ admitting at least one closure root in $(0,3)$ they satisfy on the **whole interval**
$$
 \begin{aligned}
 U(D,d)&=\sqrt3/2+O(\eta^2), &\partial_D U(D,d)&=O(\eta^2),\\
 V(D,d)&=2\sqrt3+O(\eta^2), &\partial_D V(D,d)&=O(\eta^2).             \tag{4}
 \end{aligned}
$$
The implicit constants are absolute. In particular for two realized choices at the same pressures, $D_2>D_1$,
$$
 \begin{aligned}
 p_a^2(A_2-A_1)&=(D_2^2-D_1^2)\left(\sqrt3/2+O(\eta^2)\right),\\
 p_a(P_2-P_1)&=(D_2-D_1)\left(2\sqrt3+O(\eta^2)\right).
 \end{aligned}                                                     \tag{5}
$$
Both differences are strictly positive after one absolute decrease of $\epsilon_*$. The vanishing area derivative at $D=0$ is accounted for by $D_2^2-D_1^2$.

To prove this without a false assumption of a **closed** hexagon between the roots, compute each edge contribution separately. For the side against $j$, put $\beta_j=t_j(1,0)$ in its own direct rotated frame. The neighboring $\beta$ directions are given by the two adjacent angles of (3), negative for the predecessor, positive for the successor. For an endpoint $X=DY$, the two equations for $i=j$ and the relevant neighbor are
$$
              \beta_i\cdot Y+D d_i |Y|^2/2=(1-d_i)/2.              \tag{6}
$$
At $d=0$ the two endpoints are $Y_-=(1/2,-1/(2\sqrt3))$ and $Y_+=(1/2,1/(2\sqrt3))$, with a uniform transverse determinant $\sqrt3/2$. The analytic implicit function theorem on the compact interval gives these endpoints for every sufficiently small $d$, even at $D=0$. They agree with any realized ones: in the unscaled $X$ coordinates the corner is bounded by two, and subtracting the equations for the actual and constructed $X$ gives two rows $\beta_i+d_i(X+X')/2$ uniformly near independent directions. Thus no distant intersection is selected when dividing by a small $D$.

Join $Y_-$ to $Y_+$ by the minor arc of signed curvature $D d_j$ or the corresponding segment. Its length and signed area contribution $\frac12\int Y\times dY$ are analytic through zero curvature. For example with chord length $l$ and signed turn $\phi=2\arcsin(Dd_j l/2)$, use $\phi/(D d_j)$ for length and
$$
             \tfrac12Y_-\times Y_+ +\frac{\phi-\sin\phi}{2(Dd_j)^2}
$$
for area, continuing at zero. The sign follows the central boundary orientation. Sum these lengths and areas in their respective local rotations: both integrals are invariant under direct rotations about the common origin. On an actual star the scaled sums are the perimeter and the Green area, giving $V$ and $U$. No angular compatibility is asserted off the closure equation.

At $d=0$ the scaled regular hexagon has inradius $1/2$, giving the constants in (4), independent of $D$. By cyclic invariance each linear term in $d$ is a function of $D$ times $\sum d_j$. The same is true after a $D$ derivative. But at any closure root the first angular moment in (3) gives $\sum d_j=O(\eta^2)$, uniformly; when $d=0$ this is immediate. Taylor's theorem proves (4). Integrating the derivatives of $D^2U$ and $DV$ proves (5).

## 3. The exposed graph and its blocks

We give the assembly details, including repetitions on the outer walk. Use the full spherical dual, with one dual triangle at each triple junction. Delete the exterior vertex and all its incident edges, leaving a connected graph: a path through the deleted vertex can instead follow the cyclic sequence of its neighbors. That sequence is the outer boundary walk $W$ with $m$ entries. Each inner cell is a triangle. These facts also follow from the [dual description](https://github.com/blakestone-x/math/blob/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817/structure.md#1-connectivity-and-simple-face-boundaries).

Delete each interior vertex and its incident edges, merging its six triangles into a hexagon. The six neighbors are distinct; the stars share no triangles by nonadjacency. Call the resulting exposed graph $H$. It is simple, connected, all its vertices lie on $W$, and its bounded cells have simple boundaries of length three or six. Removing a star preserves connectivity by its surrounding hexagon and does not change $W$. Every edge of $H$ joins two distinct exposed labels. It has at least one edge since $N\ge3$ and an interior face, if any, has six exposed neighbors.

Split $H$ at a cut vertex $i$ into subgraphs consisting of one component of $H-i$ together with $i$ and its incident edges to that component. Repeat until no cut vertex remains. Each resulting block is a single edge or a polygon dissected into triangular and hexagonal cells. For detail, every simple cycle stays in just one of the subgraphs at a split. An omitted subgraph cannot lie inside a cycle of a retained one, since all vertices lie on the outer face. So all bounded cells, which have simple boundaries, are inherited without alteration. In a terminal piece with at least three vertices no outer vertex can repeat on its outer walk: two distinct exterior sectors there would separate nonempty groups of incident edges, and a connecting path between the groups with that vertex deleted would complete a Jordan cycle separating sectors of one and the same outer face. Thus the terminal outer walk is simple and includes every vertex of that piece. Each single-edge block has outer walk length two, one per endpoint.

At each split the outer edge-side counts add to the old one, including both sides of bridges, and the sum of the vertex counts increases by the number of new pieces minus one. Thus with $B$ terminal blocks the equality of terminal outer lengths and vertex counts gives
$$
                            m=E+B-1,\qquad B-1=b.                  \tag{7}
$$
The splitting can be reversed by joining pieces at just one common vertex at a time. No gluing condition around an additional cycle is required.

## 4. Geometry for fixed radial data

Prescribe each $D_a$ by a root of (3) for a nonconstant star and a value in $(0,3)$ for a constant one. Some choices may yield no embedding. In each hexagonal cell the ordered six exposed supporting centers are fixed up to translation and rotation by §1, retaining also $O_a$ in their frame. In each triangular cell the three distances in (2) fix the shape and the given orientation fixes the sign: at the corresponding junction the consecutive center differences, each scaled by its own initial pressure, differ from the cyclically oriented unit normals by at most $2\epsilon_*$ by (3) of the [stationary-cluster theorem](../planar-cluster-depth-pressure-jump-1870/theorem.md). The normal determinant has absolute value $\sqrt3/2$ and prescribed sign. Thus the three centers cannot be collinear or independently reflected. Inside a polygonal block the cells are connected through shared edges, by crossing edges with a transverse path in the polygon interior. Alignment on the two distinct centers of an edge fixes each direct rigid placement. For a single edge (2) suffices.

For each block choose an ordered pair at one of its edges. Its direction fixes the rotation. Modulo one common rotation this gives $B-1$ angles, and the translation of each block is fixed in succession at the common center when undoing the splits. This recovers every potential, since its pressure, $O_i$ and $D_i$ are known. In the constant stars $D_a$ does not affect those outer centers.

All triple locations are now unique when realized. For an exterior junction the two supporting circles intersect transversely, and the prescribed order distinguishes their two intersections by the signed determinant of normals. For an internal triple subtract the equations for two possible intersections $X,X'$ of two independent differences. The coefficient rows on $X'-X$ are the two oriented unit normals at $X$ perturbed by $(p_i-p_j)(X'-X)/2$ for the respective adjacent pairs. There is at least one exposed label $k$ at the junction. Both candidates are in its fixed supporting disk, so $|X'-X|\le2/p_k$. All three incident pressures are comparable to $p_k$ by (1). Hence the perturbed rows remain independent, forcing equality. This argument does not use a bound on the diameter of the full network. The internal arc is the unique short one with specified endpoints and signed curvature. Exterior arcs are uniquely fixed by their endpoints, supporting circle and orientation, including major arcs. This proves injectivity.

## 5. Which parameters can move, and which measurements change?

For fixed discrete choices the valid radial and angular parameters form an **open** subset of the indicated product. To see this at any one realization, independently vary the constant-star parameters and the rotations of blocks modulo one common rotation. All bounded contacts and their endpoint junctions belong to a single block, assigning the six central sides to their hexagon's block. A change of block orientation uses the rigid placements described after (7); all contacts in each block rotate and translate together except for the radial changes. At an articulation vertex the shared exposed circle is identical in each placement. Its exterior arcs are simply joined anew along the same oriented circle at their new endpoints, using the initial branches locally. Tangents match the prescribed transitions at the endpoints. At a constant star changing $D_a$ moves the six straight sides in parallel and the vertices along the fixed straight neighbor-neighbor lines. A line shared by two such varying stars may have both endpoints adjusted; no junction belongs to two central faces. These formulas preserve the stationarity equations. For small changes all lengths are positive, incident tangent cones are separated and compact nonincident pieces remain disjoint. The fixed embedding and its labels persist. All these choices give analytic local coordinates with analytic inverse, directly by the formulas for potentials, centers and angles.

For fixed $D$ data every internal edge and junction is rigidly placed within its own block. For an exposed face $i$, all outer arcs have the same center $O_i$ and radius $1/p_i$. Their **total** turn is fixed by the full boundary turn $2\pi$, the number of corners and the internal lengths and curvatures. Thus their total length is fixed, even across distinct allowable angular components. Compute the area by $\frac12\int(X-O_i)\times dX$: each internal edge contribution is fixed under the direct placements of its block relative to $O_i$, and the sum over exterior arcs is their total turn divided by $2p_i^2$. This proves that all the individual areas and perimeters are fixed by the radial choices. Conversely (5) makes the prescribed interior measurements injective in those choices. If $b>0$, varying one relative angular parameter is a genuine nonrigid fixed-area motion preserving total length, since the relative direction of two ordered center pairs changes. In particular the normal field cannot be induced by a global infinitesimal rigid motion: after subtracting that motion, a vanishing field fixes each junction velocity by the independent projected traces, and the normal traces along an exposed circular arc then force its center velocity to vanish. The stationary second variation is zero along the motion, as claimed.

## Scope and reproduction

The [fixed-size fiber theorem](https://github.com/blakestone-x/math/tree/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817) deals with no repeated exterior contacts at sufficiently small global spread depending on size and uses the same six-moment separation. Here the geometric thresholds are independent of size, repeated contacts have an explicit parameter count and hidden areas or perimeters recover the radial data. [Morgan, §1](https://arxiv.org/pdf/1605.07423#page=2) asks about uniqueness for a given area vector and topology, without fixing the pressure vector as we have done. The classical flexible cases discussed there have different hypotheses. Also compare [Moukarzel](https://arxiv.org/abs/cond-mat/9701006) on reciprocal diagrams. Sources checked 2026-12-13 UTC; no priority, formal verification or external peer review is claimed.

Run **python3 -IB check.py** and compare [replay.txt](replay.txt). It checks the first derivatives of the two normalized observables in all six deficit directions, both algebraically equivalent gap counts for outer blocks under a selection of gluings, and small exactly equal-pressure examples. These are supplementary tests; the quantifiers in the proof do not rely on finite sampling.
