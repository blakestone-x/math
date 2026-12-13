# Global recovery of an equal-pressure planar cluster

**Abstract.** For fixed labelled plane topology, equal-pressure equilibria with no repeated exterior contacts are uniquely determined by their total bounded area and just one measurement per interior face: its area or its perimeter. The common pressure need not be given. We identify the admissible topologies by convex polygons in the triangular lattice and give explicit linear inequalities for all their normalized shapes. The inverse from normalized square-root areas and perimeters is Lipschitz up to the closed parameter polytope. Different interior faces may be adjacent. No minimizing assumption is made.

## 1. Geometric uniqueness

Use a finite connected embedded graph in the plane with $N\ge2$ bounded complementary faces assigned distinct labels. All edges have unit tension, are positive-length circular arcs or segments and separate different faces. They meet only as specified at trivalent junctions of angles $120^\circ$. An equilibrium has signed curvature equal to the left pressure minus the right pressure, exterior pressure zero. In the **equal-pressure class** all bounded pressures in one equilibrium have a single common value $p$. No hypothesis of constant area, across labels or between configurations, is part of this definition.

A face sharing an edge with the unbounded face is exposed; a bounded face not doing so is interior. Write $m$ for the number of exterior arcs. For fixed labelled oriented plane topology quotient by rotations and translations. If orientation is forgotten in the comparison, allow also reflection.

**Theorem.** Assume each exposed face has one exterior contact. Within the equal-pressure class:

1. The total bounded area $A$ determines the common pressure $p>0$ by
$$
                p^2 A=\frac{\sqrt3}{2}(N-1)+\pi(1+m/6).             \tag{1}
$$
2. The shape, including its scale, is determined by $A$ together with either area $A_i$ or perimeter $P_i$ for every interior face $i$. The choice is fixed for each measured label but need not be the same across labels. Without interior faces there is no measurement beyond $A$.
3. For $N\ge3$ the bounded-face dual, with its triangular cells, is exactly the triangular-lattice filling of a convex polygon whose sides follow lattice edges. Conversely every such nondegenerate finite polygon gives a realizable type. At unit scale $p=1$ the entire space of realizations is a bounded open convex polytope of dimension $N-m$ in explicit coordinates. See [the classification and converse](lattice.md).
4. For a fixed type the inverse measurement map admits the [uniform quantitative estimate](inverse.md), including at the closure of that polytope. The perimeter-only version at the interior labels uses a linear solve.

**Restricted consequence for area uniqueness.** [Morgan, §1.1 and Conjecture 1.5](https://arxiv.org/pdf/1605.07423#page=2) considers connected planar clusters with connected regions and asks about uniqueness at a given area vector and combinatorial type under positive second variation. For a fixed labelled plane type, **two such equilibria cannot differ if both have equal bounded pressures internally**. Their numerical common pressures are not assumed to agree in advance. We do not exclude a rival with unequal bounded pressures, and do not claim the unrestricted conjecture. Giving some perimeters instead of areas in the theorem requires specifying $A$ independently.

To apply the theorem here, positive second variation means positivity at fixed individual areas modulo rigid motions. It excludes repeated contacts with the exterior. Indeed at equal pressure the [cut-rotation argument](https://github.com/blakestone-x/math/blob/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817/structure.md#3-exterior-repetitions-create-exact-area-preserving-motions) applies irrespective of interior adjacencies. At a repeated exposed label the bounded dual splits at that vertex; rotating one attachment about the common exterior circle center and adjusting the exterior arc endpoints preserves all individual areas and total length. It is a nonrigid motion. The result for $N=2$ is immediate from the double-bubble description below. If the terminology of combinatorial type permits a simultaneous reversal of all cyclic orders, reflect one copy first. The result does not identify configurations of genuinely different plane types.

## 2. Scale and the small case

Each edge separates different faces, so there are no bridges. The outer boundary is a simple cycle by trivalence. It has corner turns $-\pi/3$ when traversed enclosing the cluster on the left. Hence $pP_0=2\pi+m\pi/3$ for its length $P_0$; in particular $p>0$. With total edge length $L$ and $V=2(N-1)$ triple junctions by Euler, the [dilation and quadratic virial identities](https://github.com/blakestone-x/math/blob/a12798dad177967eb35f87f0b4eb6b7427e53fc3/Square-Partitions/planar-equilibrium-quadratic-virial-1763/theorem.md) read
$$
          L=2pA,\qquad p^2 A+\sqrt3 V/4=pL-pP_0/2 .
$$
This proves (1), even without excluding repeated exterior contacts. Dilating lengths by $p$ gives unit pressure, normalized areas $\widehat A_i=p^2 A_i$ and normalized perimeters $\widehat P_i=pP_i$.

For $N=2$ there are two triple junctions and three edges between them. The inner edge is straight, and the outer arcs each turn $4\pi/3$ by the bounded-face turning formula. They are unit arcs after normalization, with common chord of length $\sqrt3$ and opposite bulges. This gives the single shape and no interior label.

## 3. A direct global uniqueness proof

Here we prove the uniqueness part without needing a quantitative estimate. For $N\ge3$ use the [lattice coordinates](lattice.md): in unit scale the centers $O_i$ are fixed by the topology up to a common direct motion, $D_i=1$ for exposed labels, and $D_i$ varies freely in the open polytope on the interior labels. For bounded neighbors $i,j$ put $n_{ij}=O_j-O_i$, a unit vector. The supporting line on face $i$ toward $j$ is
$$
                      n_{ij}\cdot(X-O_i)=(1+D_i-D_j)/2 .           \tag{2}
$$
Write $\ell_{ij}$ for the normalized interface length. Along the segment from $D$ to $D'$ in this polytope, let $v_i=D_i'-D_i$, zero on all exposed labels. The normal speed on the indicated edge is $(v_i-v_j)/2$. The area derivative is the sum of lengths times outward speeds: for example, differentiate Green's formula around the polygon, where the shared endpoint terms cancel. Since each length is affine along the segment, integration gives the **exact secant**
$$
 \widehat A_i'-\widehat A_i=
            \sum_{j\sim i}\frac{\ell_{ij}+\ell_{ij}'}4(v_i-v_j)
                   \quad (i\text{ interior}).                     \tag{3}
$$
For a perimeter, the six normals are spaced by $\pi/3$. The length of side $k$ of such a hexagon with support numbers $h_k$ is
$$
                      2(h_{k-1}+h_{k+1}-h_k)/\sqrt3,
$$
by resolving the two intersections along its line. The origin of support numbers need not be inside the hexagon. Summing and applying (2) gives
$$
                  \widehat P_i=\frac{6+\sum_{j\sim i}(D_i-D_j)}{\sqrt3}.
                                                                    \tag{4}
$$
Thus the difference of the data at each interior label is a positive linear combination of $v_i-v_j$, whether (3) or (4) was chosen. If the data agree, a positive maximum must propagate to every neighbor and hence to the exposed boundary by connectivity. That contradicts the zero exposed values. The same argument for a negative minimum proves $D'=D$, and the lattice reconstruction gives equality of shapes. The infinitesimal version likewise gives an invertible Jacobian at each actual shape, so the inverse is real analytic on the open measurement image. For all-perimeter data the image itself is an open convex polytope by (4).

In particular when all measurements are areas the sum of (3) against $v_i$ is
$$
 \sum_{i\ {\rm interior}} v_i(\widehat A_i'-\widehat A_i)
          =\tfrac14\sum_{i\sim j}(\ell_{ij}+\ell_{ij}')(v_i-v_j)^2 ,
$$
with bounded edges counted once. This identity concerns the area derivative **at fixed equal pressures**. It is not an assertion of perimeter concavity or that all the equilibria are strictly stable.

[Classification and converse](lattice.md) · [Quantitative inverse](inverse.md) · [Context and reproducibility](sources.md)
