# Three through six bounded faces

For $3\le N\le6$ there are no interior faces at strictly stable configurations and sufficiently near-equal pressures by [the structure theorem](../isolated-interior-stars-pressure-count-1817/structure.md). The isolated-star bound is one. Here we supply one strictly stable example for each such $N$ persisting under arbitrary sufficiently small pressure perturbations.

## 1. Four elementary patches

Start with centers $O_0,O_1,O_2$ in counterclockwise order forming a unit equilateral triangle. Across the first $N-3$ sides in the cyclic list $12,20,01$ add the reflected unit equilateral triangle. For example across $12$ the fourth center is $O_1+O_2-O_0$. The patch is a convex polygon, possibly with collinear boundary vertices, triangulated by those unit triangles. This follows directly by viewing the original triangle as the medial triangle of a triangle of side 2 and inserting some of the corner triangles. Every center is on the boundary and has $d=2,3$ or 4 neighbors.

Use pressure 1 for each of the $N$ faces and zero outside. A triangular cell of the patch gives a triple junction at its centroid. For an exposed patch edge with endpoints $O_i,O_j$ and inward triangle with third center $O_k$, make an outer junction at $O_i+O_j-O_k$. The intervening straight interface between neighboring labels joins the two respective junctions on opposite sides of the patch edge. It is on the common perpendicular bisector, with length $1/\sqrt3$ between centroids or $2/\sqrt3$ from centroid to outer junction. Going around the boundary, join consecutive outer junctions by counterclockwise unit-radius arcs about their common center. At a center of degree $d$ this arc has turn $(5-d)\pi/3$.

Here are the orientation and embedding details. The $d$ directions to neighbors at a boundary center are consecutive lattice directions at angular spacing $\pi/3$. For the unit direction $n$ to a point of its outer circle to be strictly nearer to this center than to a neighbor of direction $v$, one needs $n\cdot v<1/2$. The forbidden closed angular intervals for the $d$ directions have union of length $(d+1)\pi/3$; the remaining arc has exactly the prescribed endpoints and turn. Every other center displacement lies in the tangent cone of the convex patch, hence is a combination $av+bw$ of two consecutive neighbor vectors, with $a,b$ nonnegative integers since each such pair is a lattice basis. Its squared length is $a^2+ab+b^2\ge a+b$, with strict inequality except for zero or a unit neighbor. Thus the same nearest-center test holds for all other centers on the open arc and is strict except for the specified neighbor at an endpoint.

At each triangular centroid the nearest centers are exactly the three triangle corners: the distance is $1/\sqrt3$, and a lattice point written $O_i+av+bw$ in the above unit triangle coordinates has squared distance
$$
 1/3+a^2+ab+b^2-a-b.
$$
The last four terms are $(a(a-1)+b(b-1)+(a+b)(a+b-1))/2$, nonnegative for integers and zero only for the three corners. By linearity of squared-distance differences, an interior point of any straight interface has just its two specified closest centers. It also has distance strictly below 1 from them, by convexity from the endpoints. This excludes all unintended crossings. Outward normals are center differences on inner edges and radial normals on the arcs, so at every junction the three outgoing normals telescope. The edges therefore form the claimed embedded equilibrium. Equivalently these are nearest-center regions cut off at distance 1: each interior supporting segment has the two stated terminal constraints, and the circular part is exactly the arc already described.

## 2. Perturbation and stability

The [small-patch certificate](certificate.md) proves strict stability and its persistence for nearby equilibria. For assigned positive pressures near the all-ones vector, prescribe neighboring center distances by
$$
 d_{ij}^2=p_i^{-2}+p_j^{-2}-(p_ip_j)^{-1}.
$$
The original triangle and each attached one have a unique nearby direct realization once the first oriented side is placed: intersect two distance circles on the original side of the supporting line. They are nondegenerate triangles. With $h_i(X)=p_i(|X-O_i|^2-p_i^{-2})/2$ and $h_{\rm ext}=0$, intersect the corresponding two potential differences near each old junction. These intersections are transverse by the $120^\circ$ geometry. The unit-gradient identities from the center distances give the correct curvature and angles on the nearby short interior arcs and directed outer arcs, including continuation through a semicircle. The old embedding persists by transversality and compact separation. This works on a full neighborhood, hence on open sets arbitrarily near equality with all pressures distinct.
