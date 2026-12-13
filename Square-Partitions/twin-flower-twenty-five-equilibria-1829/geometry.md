# Gluing the two stars and opening both contacts

Use the labels and pressures of the [statement](theorem.md) and [matching calculation](pressure.md). We work on the common zero set of the two scalar equations near $D_A=D_B=1,\ p=\mathbf1$. Only a signed construction is available at first. We then prove that it gives an embedded equilibrium at each matched singular point for small positive $e$, and on a neighborhood of that point in the common zero set.

## 1. Geometry and the two shared centers

For the circular exterior contact of an exposed neighbor $j$, the [integrated potential](../fivefold-planar-flower-pressure-multiplicity-1798/coordinates.md) has the form
$$
 h_j(X)=\tfrac12p_j(|X-O_j|^2-p_j^{-2}),\qquad h_{\rm ext}=0.
$$
These are **physical** coordinates and pressures. On an oriented interface $h_i=h_j$ the difference has gradient equal to the right unit normal for the order $i$ left, $j$ right. In particular the two adjacent exposed centers satisfy
$$
 |O_U-O_V|^2=p_U^{-2}+p_V^{-2}-(p_U p_V)^{-1}.
 \tag{4}
$$
The [single-star inverse construction](../fivefold-planar-flower-pressure-multiplicity-1798/coordinates.md#2-computing-the-closure) supplies both analytic reference-near stars, separately, undoing their central normalizations. For either star $i$ the invariant $D_i$ in physical coordinates is $-2p_i\min h_i$ after taking the exterior potential zero.

By (4) put the two ordered pairs $O_U,O_V$ on top of one another by the unique orientation-preserving rigid motion doing this. The potentials $h_U,h_V$ then agree identically in both pictures. The two stars occupy opposite sides in the reference placement, because the corresponding pairs of successive neighbors have opposite orders: $A_0,A_1$ are $U,V$, and $B_3,B_4$ are $V,U$.

Here are explicit reference coordinates, identifying the plane with $\mathbb C$. Take
$$
 C_A=0,\qquad C_B=\sqrt3,\qquad z_j=\exp(i(j\pi/3-\pi/6)).
$$
The six neighbors of $i$ have exterior circle centers $C_i+z_j$, so $O_U=(\sqrt3/2,-1/2)$ and $O_V=(\sqrt3/2,1/2)$. The vertex on the central hexagon between two consecutive neighbors $j,j+1$ is $C_i+(z_j+z_{j+1})/3$. The corresponding outer vertex is $C_i+z_j+z_{j+1}$. These formulas are just the reference flower with $x=1/3$.

Delete the two old outer vertices of the $U,V$ adjacency and the four old outer arcs of $U,V$. Replace the two old spokes of that adjacency by one short interface $h_U=h_V$ between the two inner vertices, with $U$ on one side and $V$ on the other. At the reference this is the horizontal segment from $(1/\sqrt3,0)$ to $(2/\sqrt3,0)$; it has the required tangents of the original spokes at both ends and positive length $1/\sqrt3$. Thus the corresponding straight or short circular connection exists nearby with the prescribed orientation: both endpoints still lie on the common locus, and continuity selects the same direction at each end.

The left and right remaining outer endpoints at $U$ now have reference position $(\sqrt3/2,-3/2)$, and at $V$ they have reference position $(\sqrt3/2,3/2)$. In each pair both perturbed points lie on the same circle. The positive boundary orientation on the lower circle $U$ should join **left to right**; on the upper circle $V$ it should join **right to left**. Define the signed turn $\psi_U,\psi_V$ from the first to the second outward normal at these endpoints, on the branch near zero. Each is analytic through zero. We must show that both turns are **positive** to insert the two short counterclockwise arcs.

## 2. Exact turn identities and opening coefficients

The directed boundary of either shared face $J=U,V$ has five internal edges and the prospective closing arc. All six corner turns are $+\pi/3$, using the assigned positive tangent to the circle at either tip even if the signed gap were negative. Indeed each such tangent and incident interior edge come from the corresponding old star. The sum of corner turns, interior smooth turns and signed closing turn is a multiple of $2\pi$ by multiplying the successive tangent rotations. It is $2\pi$ at the reference and varies continuously, so it stays $2\pi$. Therefore
$$
 \psi_J=\sum_{\text{internal edges of }J}(p_{\rm other}-p_J)\,l .
 \tag{5}
$$
This derivation does not presuppose that an assembled positive arc already exists.

At $D_A=D_B=1$ in the [matched family](pressure.md#2-exact-matching-and-pairwise-distinctness), express $p_{\rm other}-p_J$ in units of $e$ to leading order. Each central edge has reference length $1/\sqrt3$; each remaining ordinary spoke has length $2/\sqrt3$; the shared $UV$ edge has length $1/\sqrt3$. The five contributions to $\sqrt3\,\psi_J/e$ in the limit are
$$
\begin{array}{c|ccccc|c}
 &\text{center } A&\text{spoke in } A&\text{center }B&\text{spoke in }B&
  UV &\text{sum}\\\hline
 U&2&2(2-(-2))&1/2&2(1-(-1))/2&1&27/2\\
 V&1&2(1-(-1))&-1/2&2(-1-(-2))/2&-1&9/2 .
\end{array}
$$
For example, at $U$ the ordinary neighbors are $A_5$ and $B_5$, whose local leading deficits are $-2$ and $-1$. The factor $1/2$ on the $B$ contributions is the limit of $\rho f/e$ in the matching equation. At $V$ the ordinary neighbors are $A_2$ and $B_2$, of local deficits $-1$ and $-2$. The shared edge is counted once per boundary with opposite signs. Both turns are therefore strictly positive for all sufficiently small positive $e$.

## 3. Embeddedness, including separation at the two contacts

At the reference, deleting the shared arcs and tips leaves the ordinary parts of the left and right flowers in the respective half planes $x\le\sqrt3/2$ and $x\ge\sqrt3/2$, with equality only at the two indicated contact points. For example the left ordinary exposed arcs nearest these contacts have centers $(0,\pm1)$ and outward normals of horizontal component at most $\sqrt3/2$, with equality only at the contact. All other surviving outer arcs of the left flower have centers of horizontal coordinate $-\sqrt3/2$. Its central vertices have horizontal coordinates at most $1/\sqrt3$ and its surviving spokes are straight. The right statement is the reflection. The new shared internal edge is part of the former radial lines, meeting the remaining networks only at its endpoints. Away from the two contact points, positive separation of nonincident compact pieces and transversality at ordinary vertices persist.

At each contact there are two labelled endpoints in the limit. At the lower tip the two long edges pointing away from the **left** endpoint have limiting angles $120^\circ,240^\circ$ to the positive horizontal axis, while the two pointing away from the **right** endpoint have angles $60^\circ,300^\circ$. At the upper tip the same horizontal signs hold by reflection. Thus, in sufficiently small fixed tip neighborhoods, the long left pieces have strictly decreasing horizontal projection from their endpoint and the right pieces have strictly increasing projection. On either side the two pieces are separated from one another by disjoint tangent cones. The inserted short arc has strictly monotone horizontal projection between the two endpoints, increasing in its orientation at the bottom and decreasing at the top, since its signed turn is positive and small and its tangent is near horizontal. In particular the left endpoint lies strictly to the left of the right one. This proves separation.

All angles and curvature jumps hold because the old junctions are unchanged in their incident tangent directions, and the new arcs follow their assigned circles. The prescribed labelled order and bounded faces follow from the unchanged local rotation orders and the simple enclosing cycle with the two new exterior arcs. In particular there is an embedded equilibrium for the matched singular family, and the same construction works throughout a neighborhood of each such point in the two-equation germ: at the fixed point the two new lengths are **strictly** positive.

## 4. No missing local shape equation

Conversely a nearby equilibrium with the fixed topology has global potentials, with exterior potential zero, by [the spherical-dual integration](../fivefold-planar-flower-pressure-multiplicity-1798/coordinates.md#1-quadratic-face-potentials). In each fan all six neighbors are exposed. Normalizing by its own central pressure gives (2) of [the matching argument](pressure.md), since the internal normal identities around that center and the six exterior identities are unchanged by any additional incidences of its neighbors. The successive dual directions stay on the same positive branches by continuity. Both $D$ values are analytic in the shape and pressure coefficients.

To see uniqueness and the inverse explicitly, the two intrinsic data pairs recover the two ordered sextuples of exposed centers up to direct rigid motions by the single-star angle calculation. Alignment on $U,V$ then fixes all potentials in one gauge. The ordinary vertices, including the two inner ends of the shared segment, are the nearby transverse intersections of the same two independent differences as in the original stars. At the new contacts the two endpoints on each circle are the remaining ordinary outer intersections, fixed by the separate stars as well. Every arc is fixed by its locus, endpoints and the continuously chosen orientation. There is no reflection or extra gluing parameter. These constructions and their inverses are analytic for the positive-contact germ. This identifies the abstract projection of [the pressure calculation](pressure.md) with the geometrical pressure map.
