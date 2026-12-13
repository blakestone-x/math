# Pressure fibers of planar equilibria with isolated interior faces

Here and below a multiplicity refers to **one fixed labelled plane topology with a fixed orientation**. We do not sum over assignments of labels or over distinct plane graphs.

## Statements and conventions

A finite planar cluster has a finite union of compact, pairwise disjoint connected embedded interface graphs, each with triple junctions of angles $120^\circ$ and straight or circular arcs of positive length, or an isolated circle without vertices. Arcs have no crossings or additional contacts. Each interface separates two distinct complementary faces. A face here is a **connected component of the complement**. Count all bounded faces, including any bounded holes, as $N$. They have positive prescribed pressures $p_i$; the unbounded face has pressure zero. Signed counterclockwise curvature along every oriented edge is the left pressure minus the right pressure, with unit tensions. Give the bounded faces distinct labels. Compare embeddings modulo translation and rotation.

Call the cluster strictly stable if the stationary second variation on velocity fields preserving each bounded area to first order is positive except on normal fields induced by a single infinitesimal rigid motion. The exclusions below only need positivity on actual smooth deformations preserving the areas. In particular we do not assume global minimization.

**Theorem.** For each fixed $N\ge3$ take
$$
 1\le p_i\le1+\epsilon
$$
after dilation by the minimum bounded pressure, with $\epsilon$ sufficiently small depending on $N$. Then:

1. The [structure theorem](structure.md) applies: in a strictly stable cluster the network is connected and there are no repeated exterior contacts. Let $G$ be the dual of the bounded faces, $W$ its simple outer cycle. Its boundary vertices represent **exposed** faces; its other vertices represent **interior** faces, each with six distinct neighbors.
2. Suppose no two interior faces are neighbors and let $r$ be the number of interior faces. If at **each** interior face its pressure and those of its six neighbors are not all equal, the number of strictly stable equilibria at the specified pressures is at most $5^r$. In particular, if there is no interior face the bound is one, with no inequality or distinctness requirement on the pressures beyond the initial range. For the count it suffices to assume a connected network and no repeated exterior contacts instead of strict stability.
3. If there are $s$ interior faces where all seven local pressures agree, still under the nonadjacency hypothesis, every realization with connected network and no repeated exterior contacts admits $s$ independent parameters varying the corresponding central hexagons at fixed pressures. More precisely the equilibria with connected network and no repeated exterior contacts lie in at most $5^{r-s}$ families, each parametrized by an open subset of $\mathbb R^s$, not necessarily connected. For $s=0$ this means a single point per nonempty family. This parametrization of equilibria does not assert strict stability at every parameter.

**Corollary.** With $3\le N\le9$ there is at most one interior face in a strictly stable cluster. For $N\le6$ the number of such equilibria per labelled topology is at most one. For $7\le N\le9$ and pairwise distinct pressures it is at most five. Five is attained for $N=7$ by the [six-petal examples](../fivefold-planar-flower-pressure-multiplicity-1798/theorem.md). The bound at seven **actual** bounded faces does not concern seven labels each with arbitrarily many connected components.

In the proof we use the [connectivity and dual dissection](structure.md), the diameter bound $H=(N+1)\pi$, the minor-arc bound on internal interfaces and the face potentials
$$
 h_i(X)=p_i|X|^2/2+b_i\cdot X+c_i,\quad
 h_{\rm ext}=0,\quad h_i=h_j,\quad \nabla(h_i-h_j)=\nu
 \text{ on the directed interface }i\text{ left},\ j\text{ right}.
 \tag{1}
$$
Here $\nu$ is the unit right normal and $|b_i-b_j|^2-2(p_i-p_j)(c_i-c_j)=1$. All these statements follow in §§1–3 of the structure proof. Its §4 gives the numerical restrictions on interior faces.

## 1. Local star data for an interior face

Assume interior faces pairwise nonadjacent. Each interior face $a$ then has six exposed neighbors $j$ in positive cyclic order. Consecutive neighbors share a bounded interface since the intervening dual cells are triangles. For each exposed face (1) gives
$$
 h_j(X)=\frac{p_j}{2}\big(|X-O_j|^2-1/p_j^2\big),\quad O_j=-b_j/p_j .
$$
Any two adjacent exposed faces therefore have center distance
$$
 |O_j-O_k|^2=p_j^{-2}+p_k^{-2}-(p_jp_k)^{-1}
 \tag{2}
$$
by the unit-gradient identity. This is positive, uniformly near one. The $O_j$ need not be inside their faces.

For a particular $a$, normalize curvature by dilation by $p_a$ and translate to the critical point of $h_a$. In the resulting coordinates (potentials multiplied by $p_a$ under this change of scale), take $P_a=1$, $P_j=p_j/p_a=1-\delta_j$ and $h_a(X)=(|X|^2-D_a)/2$. A neighbor may meet more than one interior face, and an edge between consecutive neighbors need not end on the exterior. The hypotheses needed locally are just the edges $a,j$, the edges $j,k$ of consecutive neighbors and the exterior contacts of each $j$. Those three sets of unit-gradient identities give
$$
 c_j=-D_a\delta_j/2,\quad |b_j|^2=1-D_a\delta_j(1-\delta_j),\quad
 2b_j\cdot b_k=1-D_a(\delta_j+\delta_k-2\delta_j\delta_k)
 \tag{3}
$$
in this local gauge, as in [the closure calculation](../fivefold-planar-flower-pressure-multiplicity-1798/coordinates.md).

Here $D_a$ is **bounded by a constant depending only on $N$**. Indeed in these coordinates the diameter is at most $2H$, the neighbor pressures are at most 2, and at any corner $Y$ of $a$, one incident neighbor $j$ has unit gradient at its exterior edge. Hence $|\nabla h_j(Y)|\le1+4H$, $|Y|\le2+4H$ by $|\nabla h_a(Y)-\nabla h_j(Y)|=1$, and $|h_a(Y)|=|h_j(Y)|\le2H(1+4H)$ by integration from the exterior edge. Thus $|D_a|\le B_N:=(2+4H)^2+4H(1+4H)$.

Around $a$ the outward normals on successive sides turn by $\pi/3+O_N(\epsilon)$. They differ from $-b_j$ by $O_N(\epsilon)$ in the local gauge because (1) gives normal $\delta_jY-b_j$ at the corner. Thus these $b_j$ turn positively with total turn $2\pi$ when $\epsilon$ is small. For a given $D_a$ the ordered six vectors are fixed up to a rotation by (3); in particular the six exposed centers are fixed relative to each other up to a direct rigid motion. The local closure equation is
$$
 \sum_{j\sim a}
 \arccos\frac{1-D_a(\delta_j+\delta_k-2\delta_j\delta_k)}
 {2\sqrt{(1-D_a\delta_j(1-\delta_j))(1-D_a\delta_k(1-\delta_k))}}=2\pi,
 \tag{4}
$$
with $k$ the next neighbor in the cyclic order. We do not need any restriction such as $D_a<3$ in this more general topology.

The value $D_a=0$ is impossible. For this value the corner between neighbors $j,k$ satisfies
$$
 (\delta_jY/2-b_j)\cdot Y=(\delta_kY/2-b_k)\cdot Y=0.
$$
The two coefficient rows are independent for small $\epsilon$ by the uniform bound on $Y$ and the angles just established, so all corners would coincide at zero.

If the local deficits are not identically zero, (4) has at most five nonzero roots on $[-B_N,B_N]$ for sufficiently small $\epsilon$. Indeed apply the [angular expansion](../fivefold-planar-flower-pressure-multiplicity-1798/moments.md) to the left side minus $2\pi$, multiplied by $\sqrt3$ and divided by $D_a$. It extends analytically at zero and the expansion holds with derivatives on any fixed bounded interval. Six roots along a sequence of nonzero deficits tending to zero would, by repeated Rolle and normalization by the maximum deficit magnitude, give a common nonzero real zero of the first six angular moments. This contradicts the [separation lemma](../fivefold-planar-flower-pressure-multiplicity-1798/upper.md). For identically zero local deficits the closure equation is automatic and the six vectors have unit length and form a regular hexagon, **independent of $D_a$**.

## 2. Assembling the geometry without a fold choice

By [§5 of the structure proof](structure.md) our dual disk becomes a dissection into triangular and hexagonal cells with connected adjacency through shared edges. This statement concerns the topological dissection, not the drawing by centers.

Each hexagonal cell has a prescribed direct rigid shape of centers once $D_a$ is fixed by §1. For a triangular cell the three lengths (2) fix a nondegenerate triangle up to a reflection. The plane topology fixes the sign. Indeed at the original junction $X$, use the three outgoing edges and index their differences cyclically as $i-j,j-k,k-i$. Then the vectors
$$
 \nu_{ij}=p_j(O_j-X)-p_i(O_i-X)
$$
are the three outgoing right normals in the prescribed order (likewise for the other two). Each differs from $O_j-O_i$ by $O_N(\epsilon)$, since an exposed center is within 1 of the cluster, of diameter at most $H$. The signed cross product of $\nu_{ij},\nu_{jk}$ has absolute value $\sqrt3/2$, with sign prescribed by the cyclic order. Thus the center triangle has the corresponding sign; no independent flip is available. The same orientation control for the hexagons was proved in §1. Two adjacent cells have two common distinct centers by (2), so the direct rigid placement propagates through the dissection, uniquely up to one overall direct rigid motion. The critical point of each interior potential is recovered in this placement from its local gauge and any two consecutive centers.

All face potentials in (1) are now determined. At an exterior vertex the two supporting circles are transverse, with unit outward normals meeting at the signed turn $-\pi/3$ in outer order. Two transverse circle intersections have opposite oriented normal determinants, so the prescribed vertex is unique. At an interior junction between three bounded faces, subtract the equations for two putative vertices $X,X'$ in two of the incident potential differences. The resulting two rows acting on $X-X'$ are the corresponding oriented normals at $X$ plus $(p_i-p_j)(X'-X)/2$ and its analogue. The normals have determinant of absolute value $\sqrt3/2$. The two candidates are within $2(H+1)$ of one another since each cluster has a point within 1 of the same exposed center. Thus the rows are independent for small $\epsilon$ and $X'=X$. Internal edges are the unique short arcs or segments with these endpoints and signed curvatures. Each exterior arc has specified supporting circle, endpoints and direction, uniquely determining the embedded arc, including major arcs. This proves uniqueness for each tuple of $D_a$ values, and gives the bound when $s=0$.

## 3. Constant local stars really are free

Fix the finitely many root choices at the $r-s$ nonconstant stars. For each constant star its six neighbors in the local gauge have $P_j=1$, $|b_j|=1$, $c_j=0$ and the same vectors for all $D_a$. Their centers and the critical point of the central potential therefore stay fixed. All other prescribed potentials and centers can be kept fixed. Varying $D_a$ changes only the constant term of $h_a$, so the six sides of $a$ are parallel shifts of their original straight lines. At each corner the two shifted lines intersect transversely on the fixed line between the two neighbors, by cancellation of potential differences. The corresponding short straight edge between neighbors is prolonged or shortened to that corner. If an edge has each endpoint affected by different varying stars, both new endpoints remain on the very same fixed supporting line. Since no two interior faces are adjacent, no corner is prescribed twice.

The resulting small independent variations preserve all pressures, normals at moved junctions, positive lengths and embeddedness, by transversality of the original junctions and compact separation elsewhere. Each parameter is an intrinsic invariant, recoverable from the minimum of the corresponding normalized potential; the rigid gauge does not identify them. Thus the admissible parameter set for each fixed discrete choice is open and the parametrization is injective. There are at most $5^{r-s}$ such choices. We do not count components of the open parameter sets.

## Scope and precedents

The only non-elementary counting input is the [six-moment calculation in the fixed six-petal theorem](https://github.com/blakestone-x/math/tree/70958bc613e764d252a90d98e4d395136dcf7a28/Square-Partitions/fivefold-planar-flower-pressure-multiplicity-1798), which supplies the uniform five-root bound on fixed compact intervals and the seven-face sharp example. The polygon dissection and the exact cut motion in [the structure lemma](structure.md) allow its use beyond that topology. This proof is independent of any stability estimate at degenerations.

Literature rechecked 2026-12-13 UTC. [Morgan's preprint](https://arxiv.org/pdf/1605.07423) distinguishes fixed-topology pressure coordinates from fixed-area uniqueness. [Moukarzel](https://arxiv.org/abs/cond-mat/9701006) and [Noll–Streichan–Shraiman](https://arxiv.org/pdf/1812.04678), Appendix A, give related reciprocal or generalized Voronoi descriptions of foams. [Cox–Vaz–Weaire](https://users.aber.ac.uk/sxc/WORK/epje02152.pdf) discuss flexibility in special clusters. We use no uniqueness assertion from these sources. We claim neither priority nor external peer review.
