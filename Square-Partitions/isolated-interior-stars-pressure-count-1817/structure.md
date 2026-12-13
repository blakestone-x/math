# Dual structure and cut motions for planar equilibria at near-equal pressures

We isolate the geometric and topological structure used by the separate pressure-fiber argument. No pressure-root calculation is needed here.

## Statements and conventions

A finite planar cluster has a finite union of compact, pairwise disjoint connected embedded interface graphs, each with triple junctions of angles $120^\circ$ and straight or circular arcs of positive length, or an isolated circle without vertices. Arcs have no crossings or additional contacts. Each interface separates two distinct complementary faces. A face here is a **connected component of the complement**. Count all bounded faces, including any bounded holes, as $N$. They have positive prescribed pressures $p_i$; the unbounded face has pressure zero. Signed counterclockwise curvature along every oriented edge is the left pressure minus the right pressure, with unit tensions. Give the bounded faces distinct labels. Compare embeddings modulo translation and rotation.

Call the cluster strictly stable if the stationary second variation on velocity fields preserving each bounded area to first order is positive except on normal fields induced by a single infinitesimal rigid motion. The exclusions below only need positivity on actual smooth deformations preserving the areas. In particular we do not assume global minimization.

**Theorem.** For each fixed $N\ge3$ take
$$
 1\le p_i\le1+\epsilon
$$
after dilation by the minimum bounded pressure, with $\epsilon$ sufficiently small depending on $N$. Then:

1. In a strictly stable cluster the network is connected. Each face is bounded by one simple cycle. The bounded-face dual graph $G$ (one vertex per bounded face, one edge for each shared interface) is simple, with an outer simple cycle and all inner cells triangular. No bounded face meets the exterior more than once. Every **interior** face of the original cluster, meaning one not sharing any edge with the exterior, has exactly six distinct neighbors.
2. Two interior faces have at most two common neighbors. An adjacent pair needs $N\ge10$ and a nonadjacent pair needs $N\ge12$. Every interior face needs $N\ge7$.
3. If the interior faces are pairwise nonadjacent, deletion of the corresponding vertices from $G$ leaves a polygon dissection into triangles and hexagons; the triangles correspond to triple junctions among exposed faces and each hexagon to one removed star.

The conclusions other than connectivity and the exclusion of repeated exterior contacts hold also simply assuming a connected network and no repeated exterior contacts, without a positivity hypothesis.

## 1. Connectivity and simple face boundaries

If there is more than one graph component, translate one component by a small vector, fixing the rest. Compact disjoint components have positive mutual distance. This preserves the embedding, all circular edges, lengths and angles. Every face area is unchanged: its oriented boundary integral is a sum of closed boundary integrals, each translated as a whole or fixed. Equivalently each boundary walk lies in a single graph component, so its signed area is unchanged, including for nested or multiply connected faces.

This velocity can be chosen nonrigid as a normal field. A component with junctions has at least two distinct ones (each vertex has degree three, so their number is even). Their normal projections determine their velocities. If a component with junctions is fixed, they force the putative global rigid velocity to vanish. If such a component is moved, two junctions force a global translation, which cannot be tangent to any fixed component everywhere. If all components are circles, a rigid velocity tangent to a fixed circle is a rotation about its center; at the moving center its value belongs to a subspace of dimension at most one. Choose a translation outside this subspace. Thus strict stability rules out disconnection.

For a connected network here, $N\ge3$ excludes a single isolated circle. View the plane as the punctured sphere. No edge is a bridge: a bridge has the same face on both sides, excluded by hypothesis. A loop at a trivalent vertex would make its remaining edge a bridge. At a triple junction the three sectors belong to distinct faces because any two are separated by one interface. Thus a facial boundary walk cannot repeat a vertex: each visit consumes a different sector. A connected plane graph has one boundary walk per complementary face (for example, start from a spanning tree on the sphere and add each remaining arc, splitting a face). So each face has a simple cycle; parallel edges making a digon are not ruled out at this step.

Euler's formula and trivalence give $2N-2$ junctions and $3N-3$ edges. The full spherical dual has one triangular cell at each junction, with three distinct vertices. It may provisionally have parallel edges. Delete the exterior vertex and its incident edges to obtain $G$, with the site of the deleted vertex in its outer face. The triangles incident to the exterior merge into that face, whose walk $W$ is the list of bounded neighbors in cyclic order round the exterior. Consecutive entries are joined by the third edge in the corresponding dual triangle. The resulting graph is connected, since any route through the deleted vertex can be rerouted along $W$. All other cells are still triangles.

## 2. Geometry preventing repeated internal contacts

Let $m$ be the number of outer edges of the original graph. Traverse its outer cycle with the enclosed cluster on the left. The corner turns are $-\pi/3$, so the smooth turning is $2\pi+m\pi/3$. Each exterior interface has curvature at least 1 in that orientation; hence the length is at most $(N+1)\pi$. The whole cluster is within the convex hull of this cycle and its diameter is bounded by $H=(N+1)\pi$.

Every internal interface has absolute curvature at most $\epsilon$. For $\epsilon$ small its angle is less than $\pi$, since a major arc would contain a diameter of length at least $2/\epsilon>H$. By the short chord formula its length is then at most $\pi H/2$, including the straight case. Thus the total absolute smooth turning on all internal edges is $O_N(\epsilon)$.

Use the [face-potential construction](../fivefold-planar-flower-pressure-multiplicity-1798/coordinates.md#1-quadratic-face-potentials). To recall why it works also with multiple contacts, on an edge with face $i$ left and $j$ right and right normal $\nu$ put $\kappa=p_i-p_j$, $b=\nu-\kappa X$ and $c=-\kappa |X|^2/2-b\cdot X$. Both coefficients are constant along the edge by $\nu'=\kappa X'$; also $|b|^2-2\kappa c=1$. With outgoing orientations their sums vanish around every primal vertex by balance and telescoping, evaluating the equations at that vertex. Every dual cycle is a sum of boundaries of dual triangles on the sphere, even a digon between parallel edges. Thus these are differences $b_i-b_j,c_i-c_j$ of face coefficients, taking exterior coefficients zero. In particular
$$
 h_i(X)=p_i |X|^2/2+b_i\cdot X+c_i,\qquad
 h_i=h_j,\quad \nabla(h_i-h_j)=\nu
 \quad\text{on that interface}.
 \tag{1}
$$

Now traverse a bounded face positively. The angle from the initial right normal of one edge to that of any other edge, measured by following the boundary, lies in
$$
 [\pi/3-O_N(\epsilon),\ 2\pi-\pi/3+O_N(\epsilon)] .
$$
Indeed both directed portions contain a corner turn $\pi/3$, all exterior smooth turns are positive and the total internal negative turn is bounded as above. The total turn is $2\pi$. Thus these two normals have Euclidean distance at least $1/2$ for small $\epsilon$. But at two contacts with the same bounded neighbor $j$ the initial normals would differ by at most $\epsilon H$ by (1). This proves that $G$ is simple. At an interior face all smooth turns are $O_N(\epsilon)$ in total absolute value, so the number of corners is **exactly six** by the turning theorem and integrality.

## 3. Exterior repetitions create exact area-preserving motions

If $W$ visits some vertex $i$ twice or more, it uses different outer sectors there. Two of these sectors divide the incident edges into two nonempty groups in cyclic order. Neighbors chosen one from each group cannot be joined in $G-i$: a simple such path plus their two edges to $i$ would give a Jordan cycle separating the two sectors of the same outer face. Thus $i$ is a cut vertex. This argument also works when a bridge is traversed twice by $W$.

Let $C$ be the vertices of one component of $G-i$, leaving at least one other component fixed. Since all exterior edges of $i$ have common circle $h_i=0$ by (1), their common center is $O_i=-b_i/p_i$ and radius $1/p_i$. Rotate rigidly by a small angle about $O_i$ all edges incident to a face in $C$, including their endpoints, and leave all edges not incident to $C$ fixed **except** the $i$-exterior edges. On each exceptional edge keep the same supporting circle and join its new endpoints on the original nearby oriented arc.

At a junction meeting $C$ either every incident edge meets $C$, or the other two faces are $i$ and the exterior. This follows from triangular incidence, because any other bounded face meeting $C$ there would belong to $C$ or be $i$. Hence the motion is compatible at every junction. At an exceptional endpoint the tangent of the circle is rotated with that endpoint, or fixed with it. The angles and curvatures remain valid. For small angles, positive lengths, separation of compact nonincident edges and distinct tangent cones at each junction guarantee embeddedness.

All faces except $i$ and the exterior move rigidly or stay fixed. For $i$, take its signed area integral relative to $O_i$. Contributions of rigidly rotated or stationary subarcs do not change. A circle arc contributes its signed angular increment times $1/(2p_i^2)$; the changes of these increments sum to zero. Indeed the increment change is the endpoint rotation minus the starting rotation, choosing continuous angular lifts. Around the entire boundary these changes telescope, and on every nonexceptional edge both endpoint rotation assignments coincide. Thus the area of $i$ is unchanged. The same cancellation with factor $1/p_i$ preserves the sum of the lengths of its exterior arcs. All other lengths are fixed.

The velocity is nonrigid: a bounded face in another component of $G-i$ has at least two distinct stationary junctions. They would force a global rigid velocity to vanish. A face in $C$ has at least two distinct moving-graph junctions, and at most one is the rotation center. At a junction the incident projections determine the velocity. This is a genuine zero second variation at fixed areas, impossible under strict stability.

Therefore $W$ has no repeated vertex. Since $N\ge3$ and $G$ is simple and connected, $W$ is a simple polygonal cycle in the combinatorial sense: a two-step out-and-back walk alone would require a single edge with both ends of degree one. All bounded dual vertices on the outer boundary represent faces with exactly one exterior contact, called **exposed** below. All other dual vertices represent the interior faces.

## 4. How many faces can be interior?

The following counting argument does not assume isolated interior faces. In the original normalized gauge choose the origin at a point of the cluster. For every bounded adjacency $i,j$, the displacement $b_i-b_j$ is within $O_N(\epsilon)$ of the corresponding unit normal. Around an interior face the six vectors from its coefficient $b_i$ to its neighbors tend, up to a rotation, to the six unit vectors in regular hexagonal order. In particular they are separated by at least $1-o(1)$.

Two distinct interior faces can have at most two common neighbors for small $\epsilon$. If they share any neighbor, their two coefficients stay a positive distance apart: at this common neighbor the starting right normals for the two interfaces differ by at least $1/2$ by §2. If three common neighbors existed along a sequence with $\epsilon\to0$, translate the coefficient picture by one of the two interior coefficients and pass to a subsequence. The other coefficient stays bounded since it is within two adjacency steps. The three common coefficients would give three distinct points on two distinct unit circles, a contradiction.

Two adjacent interior faces therefore require at least $2+5+5-2=10$ bounded faces. Two nonadjacent interior faces require at least $2+6+6-2=12$. With $N\le9$ there is at most one interior face, and it needs at least six others.

## 5. Dissecting the disk when interior faces are isolated

Delete from $G$ each interior vertex and its six incident edges, merging the six dual triangles around that vertex into one hexagon. Its neighbors are distinct and exposed. Nonadjacency makes the open triangle stars disjoint; they may share boundary edges. This gives a dissection of the disk bounded by $W$ into triangles and hexagons, all vertices on the outer boundary. The cell adjacency graph through shared edges is connected: join interior points of two cells by a path in the disk interior crossing edges transversely away from vertices. The assertion is topological and does not presume that the centers form an embedded drawing.

Every triangle which remains corresponds to a junction of three exposed faces, since all triangles incident to an interior vertex have been merged. Every vertex represents one exposed face. No metric realization of the dissection is used in the proof. In particular two hexagons sharing an edge are permitted.

**Scope.** We count every connected bounded component of the complement, not just a list of grouped phase labels. The positive near-equal pressure assumption is on all of these actual faces, excluding a bounded void of exterior pressure. No assertion is made for arbitrary extra components or for nonstationary partitions. The on-edge potential construction is recalled in full in §2; for context see [the earlier derivation](https://github.com/blakestone-x/math/blob/70958bc613e764d252a90d98e4d395136dcf7a28/Square-Partitions/fivefold-planar-flower-pressure-multiplicity-1798/coordinates.md), [Morgan’s discussion](https://arxiv.org/pdf/1605.07423) and [Cox–Vaz–Weaire](https://users.aber.ac.uk/sxc/WORK/epje02152.pdf) on topology and flexibility. No priority or external peer review claim.
