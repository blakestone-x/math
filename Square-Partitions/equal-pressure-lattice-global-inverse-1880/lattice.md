# Equal-pressure types and their complete shape domains

Use the hypotheses of the [global recovery theorem](theorem.md), $N\ge3$, one exterior contact per exposed label, and normalize all bounded pressures to one. No stability assumption is used.

## 1. The dual develops without overlaps

The [contact and potential facts](https://github.com/blakestone-x/math/blob/2fdf335121ecde42faf6ab5fafc8d10b380a579d/Square-Partitions/planar-cluster-depth-pressure-jump-1870/theorem.md) apply with zero pressure jump between bounded labels. To recall the relevant points: bounded faces have simple boundaries, all internal edges are straight, no pair of bounded faces shares multiple edges and each interior face has exactly six bounded neighbors. The latter two properties at equal pressures can also be seen directly from turning: successive sides turn at positive $60^\circ$ corners, exterior curvature is positive and two contacts to the same bounded label would have the same normal.

Deleting the exterior vertex of the spherical dual gives a triangulated disk with $m$ boundary vertices. In detail, the triangles incident to that vertex give a single outer walk of the exposed labels, with consecutive labels joined by an edge. There are no repetitions by hypothesis. A two-entry walk would require the same edge traversed in both directions with both ends of degree one, impossible in a connected simple bounded dual with $N\ge3$. All remaining faces are triangles, and connectivity follows also by replacing visits to the exterior by paths on the outer walk. Thus the disk has $N-m$ interior vertices, representing exactly the interior faces of the original graph.

The potentials have the form
$$
             h_i(X)=\tfrac12(|X-O_i|^2-D_i),\qquad h_{\rm ext}=0,
$$
with $D_i=1$ on exposed labels, since the exterior arcs have unit radius. They are obtained by integrating the differences across edges, whose coefficients sum to zero around each dual triangle. On each bounded adjacency $O_j-O_i$ equals the right normal with $i$ on the left; in particular it has length one. Mapping the dual vertices to $O_i$ and extending affinely on each triangle therefore develops every triangle to a unit equilateral triangle. All triangles have the same positive orientation: if $i,j,k$ are the cyclically ordered sectors, the normals from $i$ to $j$, $j$ to $k$, and $k$ to $i$ are the outgoing separating rays rotated through the same quarter turn. Their signed ordering is preserved. This proof fixes the orientation rather than allowing a flip for each triangle.

At an interior vertex six triangles develop once around a point. At a boundary vertex $i$ let $d_i$ be the degree in the bounded dual. There are $d_i-1$ successive triangles there. Since its physical face has $d_i+1$ corners and one outer arc, the turn of that arc is $(5-d_i)\pi/3>0$. Thus $2\le d_i\le4$, so the developed vertex has interior angle $(d_i-1)\pi/3$ and nonnegative boundary turn $(4-d_i)\pi/3$. The sum of these turns is exactly $2\pi$: the physical exterior arcs have total turn $2\pi+m\pi/3$, and we subtracted $\pi/3$ at each of the $m$ labels.

The developed outer walk is a simple convex polygonal boundary, allowing subdivisions of straight sides. Indeed its unit tangent turns monotonically once around the circle. From any directed edge the signed displacement into its left half-plane first increases weakly and then decreases weakly to zero around the walk. Thus every edge is supporting. A repeated point would give two closed subarcs, each requiring at least $\pi$ of tangent turning by projection. Equality throughout would force all positive-length directions on each subarc to be the two opposite endpoints of a semicircle, by projecting onto its middle direction. That requires a turn of $\pi$ at a corner, which is excluded. In particular the walk cannot be collinear. Denote the closed convex polygon by $\mathcal P$.

For the global step, sum the oriented boundaries of all developed triangles. Shared edges cancel. Their winding numbers off the developed edge set therefore add to one inside $\mathcal P$ and zero outside. Since every triangle contributes positively on its interior, the interiors are disjoint and their closures cover the polygon. The map is locally open at every interior point of the disk, including along a common edge and at a full six-triangle fan. So no two distinct points involving an interior preimage can coincide: either two disjoint local patches would cover the same open set, or an open patch would cross the polygon boundary. The boundary was already simple. This proves global injectivity, not merely local consistency.

Fix one ordered initial unit edge. Propagation through the edge-connected triangles places all vertices in one triangular lattice and fixes the placement uniquely. Every triangle is elementary, so this is **all** the lattice filling of $\mathcal P$; no lattice vertex or elementary triangle inside has been omitted. The orientation of the labels is part of the type.

## 2. Reconstruction and linear constraints

Conversely, take a nondegenerate closed convex lattice polygon with sides following unit lattice edges, subdivided into those unit edges and filled by elementary triangles. Use every lattice site in it and write $O_i$ for that site. Each interior site has six neighbors; each boundary site has $d_i=2,3,4$ bounded neighbors. Give each boundary site $D_i=1$. For each elementary triangle $ijk$, the three pairwise bisector lines $h_i=h_j$, etc., meet in one junction because the differences telescope and any two gradients are independent. Its position is affine in the $D_i$.

For each boundary edge $ij$ of the lattice polygon, take the exterior junction at the midpoint plus $\sqrt3/2$ times the unit outward polygon normal. This is one of the two intersections of the unit circles about $O_i,O_j$. It is the one with exterior boundary normal turn $-\pi/3$ in traversal order. Thus any existing realization also uses this intersection. Join adjacent such junctions by the counterclockwise outer arc about their intervening boundary site of turn $(5-d_i)\pi/3$, including semicircles at acute polygon corners.

For every lattice edge join its incident junctions by a straight inner edge: two triangle junctions, or one triangle and one exterior junction. Its signed length in the direction with the prescribed right normal is
$$
 \ell_{ij}=
 \begin{cases}
 (1+D_i+D_j-D_k-D_l)/\sqrt3,&
     \text{interior lattice edge with opposite sites }k,l,\\
 (3-D_k)/\sqrt3,&
     \text{boundary lattice edge with inner third site }k .
 \end{cases}                                                      \tag{1}
$$
For instance put $O_i=(0,0)$, $O_j=(1,0)$, $O_k=(1/2,\sqrt3/2)$. The triangle junction has coordinates
$$
              \left(\frac{1+D_i-D_j}{2},
                     \frac{1+D_i+D_j-2D_k}{2\sqrt3}\right).
$$
Subtracting the reflected third-site expression or the exterior height $-\sqrt3/2$ gives (1). In the chosen orientation the signed length is the one from the lower to the upper endpoint. These signs are necessary in an equilibrium by its prescribed normal and endpoint types.

We verify sufficiency of just
$$
                          \ell_{ij}>0\quad\text{for every edge}.   \tag{2}
$$
First the exterior arcs form a simple cycle. At each side of $\mathcal P$ the pieces of the arcs between a site normal and an adjacent outer junction project monotonically onto the corresponding half-edge of the polygon. They lie outside the polygon. At each corner the remaining arc between successive outward polygon normals lies in that vertex’s normal cone, with nearest point the vertex itself. In these assertions projection means nearest point on the **closed convex polygon**, which is unique: this separates the portions except at their intended endpoints. The angular descriptions follow since the outward unit radii to the two endpoint circles at each exterior junction lie at angles $\pm\pi/6$ from the outward polygon normal. In particular the additional angle at a polygon corner plus $\pi/3$ gives exactly the outer arc turn stated above. The outer cycle encloses the polygon with positive orientation.

All individual face cycles have the prescribed $+\pi/3$ turns at their corners, because all internal segments have their intended directions by (2) and the exterior junctions were fixed as above. Smooth turning is nonnegative and the total for each cycle is $2\pi$. The supporting-line and no-repeat argument from §1 applies also here, with continuous tangent rotation along the exterior arcs. Thus each is a convex Jordan cycle. The sum of these oriented cycles cancels the internal segments, leaving the exterior cycle. Winding numbers prove disjointness of the face interiors and coverage up to their boundaries, just as for the triangulated disk. At each inner point of a shared segment the two local half-neighborhoods cover a disk. The three $120^\circ$ sectors at an inner junction also cover a disk. Any accidental coincidence involving such a point would therefore give overlap of interiors or a covered disk crossing the simple outer boundary. Exterior points have no additional contacts on that boundary. This proves embeddedness and the intended trivalent topology. All arcs and pressure jumps then give equilibrium.

## 3. The polytope and its closure

The domain (2) is open and convex, contains the all-ones parameter with lengths $1/\sqrt3$ or $2/\sqrt3$, and has full dimension in the $N-m$ interior coordinates. It is bounded: the exterior cycle is fixed and encloses all junctions, so every difference $D_i-D_j$ is bounded by evaluating $h_i=h_j$ at any point of the contact. Propagate along paths to the boundary values one. The reconstruction and the intrinsic parameters are inverse modulo a common direct motion; the potentials are uniquely integrated in exterior-zero gauge.

Replacing the strict inequalities by non-strict ones gives exactly the closure. Indeed join any such point by a segment to the all-ones vector to approximate it by actual embeddings. The limiting positions are given by the same affine formulas, with all zero-length edge endpoints retained as separate marks. Arcs on the outside are unchanged. Face areas and perimeters extend continuously by boundary formulas, also when a polygon becomes a segment or point (perimeters count the limiting boundary walk). The closed data are not asserted to be equilibria in the original positive-length topology.

This classification concerns the dual polygon and the locations of the supporting centers. Physical inner junctions need not coincide with centers of elementary triangles, and a site need not lie inside its own physical cell. See [the measurement proof](theorem.md) and [the estimate on the closure](inverse.md).
