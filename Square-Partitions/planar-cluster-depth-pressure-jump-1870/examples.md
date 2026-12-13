# Large equilibrium cells and a pressure defect at the sharp scale

These are explicit embedded examples for the [stationary depth and size theorem](theorem.md). We first record a weighted triangular-lattice construction at equal pressures. A local triangular decoration then costs a pressure jump of order the reciprocal depth. No area minimization or second-variation condition is imposed.

## 1. Equal-pressure patches

Take the lattice with basis $e_1=(1,0)$ and $e_2=(1/2,\sqrt3/2)$ in Euclidean coordinates. For $a=u e_1+v e_2$ define
$$
                q(a)=\max(|u|,|v|,|u+v|).
$$
This is the graph distance to the origin on lattice points with unit-neighbor adjacency. Indeed each step changes it by at most one, and a shortest path uses the two bounding unit directions of the $60^\circ$ sector of $a$. The function is convex and affine on each elementary triangle since its sector boundaries are lattice rays.

For integer $m\ge4$ use all sites $q(a)\le m$, with one face per site. The boundary sites have $q(a)=m$. There are $6k$ sites at $q=k>0$, so the count is $3m(m+1)+1$. Put
$$
                  h_a(X)=(|X-a|^2-D_a)/2 ,
$$
with $D_a=1$ on boundary sites. Make one junction per elementary triangle $abc$ at the unique point $h_a=h_b=h_c$, obtained by solving two independent linear equations. Join adjacent triangles by a straight edge on $h_a=h_b$ for their common lattice edge $ab$. For a boundary lattice edge $ab$, put the exterior junction on the **outward** side of $ab$ at distance $\sqrt3/2$ from its midpoint along the perpendicular, and join it to the one adjacent triangle junction on $h_a=h_b$. Use the unit exterior arcs about the boundary sites specified below.

For an interior lattice edge $ab$ with opposite third sites $c,d$ the required **signed** length of the straight edge in this diagram is
$$
                   (1+D_a+D_b-D_c-D_d)/\sqrt3.                    \tag{1}
$$
For a boundary lattice edge with inner third site $c$ it is
$$
                            (3-D_c)/\sqrt3 .                       \tag{2}
$$
To check, put $a=(0,0), b=(1,0)$ in a translated rotated diagram and $c=(1/2,\sqrt3/2)$. The triple has coordinates
$$
                 ((1+D_a-D_b)/2,\ (1+D_a+D_b-2D_c)/(2\sqrt3)).
$$
Subtract the analogous height of the reflected triangle, or the outer height $-\sqrt3/2$. Each internal normal from $a$ to $b$ equals $b-a$ in the original coordinates, because this is the gradient of $h_a-h_b$.

We justify that strict positivity of (1) and (2) is sufficient; no assumption that a site lies in its actual face is needed. Give the exterior boundary positive orientation enclosing the cluster on the left. At an exterior junction the two unit-circle outward normals have signed angle $-\pi/3$ in traversal order, and their junction with the inward straight ray is balanced. Between these junctions use the counterclockwise arc of turn $\pi/3$ about a side site, $2\pi/3$ about a corner site. This follows by resolving the normals as the outward side normal rotated by $\pm\pi/6$; a hexagon corner adds $\pi/3$ between successive side normals. These outer arcs form a simple cycle. Over a polygon side they follow projections monotonically along that side, from the foot of one outward normal to the next half-step junction and then to the next foot. More precisely the pieces between a site normal and an adjacent junction project onto the corresponding half unit interval of the convex hexagon side and lie strictly outside the hexagon. At a corner the extra portion between the two side normals projects to the corner itself. Here projection means nearest point on the closed convex hexagon, which is unique. This separates the pieces except at the intended endpoints and gives positive orientation.

All straight-edge directions are fixed by the lattice and the signs in (1) and (2). Hence each proposed individual face boundary has its corner turns $+\pi/3$. An interior site has six straight edges. A noncorner side site has four straight edges and one exterior arc, and a corner site has three straight edges and one exterior arc. For each face the smooth turns are nonnegative, and combined with the corners they sum to $2\pi$. The closed path is a convex Jordan boundary: starting on any edge with its tangent, the signed perpendicular displacement first increases weakly then decreases weakly to zero since the tangent angle traverses a full turn monotonically. Thus every tangent supports the path. No proper subpath can close, since a closed portion whose tangent turns through less than $\pi$ is impossible by projection; a repeated point would require two portions turning at least $\pi$ each, with equality only for a path in two opposite directions, impossible with positive edge lengths and the specified angles. For the equality case, project onto the middle direction of a closed semicircle of tangents: the integrand is nonnegative and can integrate to zero only on its two endpoint directions.

The sum of the individual oriented cycles cancels all shared edges and gives the simple outer cycle. Winding numbers at points off the finitely many curves show that the face interiors are pairwise disjoint and tile the inside, up to their boundaries. There cannot be extra contacts: along each interior straight edge the two incident polygons cover a neighborhood of each interior point, and at each interior triple the three $120^\circ$ sectors do likewise. An unrelated contact would force overlapping interiors, or would put a covered neighborhood across the simple outer boundary. Each exterior junction and exterior arc is already unique on that boundary. This proves the embedding and the claimed faces. Normals, balanced angles and curvature give equilibrium with all bounded pressures one.

Every site has depth $m-q(a)$: moving by unit steps in an outward sector reaches the boundary in that many steps and no edge changes $q$ by more than one. The depth is $m$.

## 2. Creating three long rays at a common junction

Take $S=\{0,e_1,e_2\}$, the sites of one elementary triangle. Use
$$
              D_a=1+\frac1{64}\sum_{s\in S}(m-1-q(a-s))_+^2 .      \tag{3}
$$
Boundary values are one. For an interior edge $ab$ as in (1), write $q_i=q(i-s)$ and $t=(q_a+q_b)/2$. The opposite sites satisfy $q_c+q_d\ge 2t$: the edge midpoint is also the midpoint of $cd$, and $q$ is affine along $ab$ and convex. Also $|q_c-t|,|q_d-t|\le1$. For the nonincreasing convex function $\phi(x)=(m-1-x)_+^2$ the derivative has Lipschitz constant two, so
$$
 \begin{aligned}
 \phi(q_a)+\phi(q_b)&\ge2\phi(t),\\
 \phi(q_c)+\phi(q_d)&\le2\phi(t)+\phi'(t)(q_c+q_d-2t)+2\le2\phi(t)+2.
 \end{aligned}
$$
Thus (1) has numerator at least $1-6/64$. A third site at a boundary edge has $q(c)\ge m-1$, so $D_c\le1+3/64$ and (2) is positive.

For any one of the three lattice edges $ab$ of $S$, the peak at $a$ contributes
$$
        (m-1)^2-(m-2)^2=2m-3
$$
to the difference of the four $\phi$ values, and likewise the peak at $b$. The remaining peak costs at most two. Therefore the three straight edges leaving the triple for $S$ each have length at least
$$
             (1+(4m-8)/64)/\sqrt3> m/(32\sqrt3)=:\ell_* .          \tag{4}
$$
In particular the equal-pressure patch already realizes normalized face diameter of order $m$, by (4) and the upper bound of the main theorem on $G$.

## 3. Insertion and exact pressure jump

The open disk of radius $\ell_*/2$ about this triple contains **nothing else** than portions of the three outgoing straight edges. Indeed the three adjacent convex faces contain the three triangles spanned by the junction and each pair of points at distance $\ell_*$ on consecutive rays. Each opposite chord has distance $\ell_*/2$ by the $120^\circ$ angle. Their three sectors cover the disk, with their interiors in the respective open faces.

Take
$$
                     R=m/256,\qquad d=R/\sqrt3<\ell_*/2 .
$$
Remove the three initial portions of length $d$ and the old junction. The new three endpoints make an equilateral triangle of side $R$. Between each pair insert the minor arc of radius $R$ centered at the third endpoint, bulging away from that endpoint. This is a Reuleaux triangle, an explicit instance of [star–triangle equivalence](https://arxiv.org/abs/cond-mat/0303509).

To verify the fit, in coordinates with the opposite endpoint at $(-d,0)$ the arc is
$$
         (-d,0)+R(\cos t,\sin t),\qquad -\pi/6\le t\le\pi/6 .
$$
Its squared distance to the old junction is $d^2+R^2-2dR\cos t\le d^2$. Interior points lie strictly inside the $120^\circ$ sector between the two rays, for instance by monotonicity of the polar angle since the radial vector crossed with the derivative is $R^2-dR\cos t>0$. The arc meets the two rays only at its endpoints. The three such arcs form a simple closed curve enclosing the old junction and meet the surviving outward rays in exactly three balanced triples: at the upper endpoint in these coordinates the outgoing directions are $60^\circ,180^\circ,300^\circ$. Equivalently, rotating the picture to the endpoint on the positive horizontal ray gives the directions $0^\circ,120^\circ,240^\circ$. Each old incident face retains its connected outer portion with just its corner replaced by one arc. No other face changes; inside the disk the new triangle and three sector portions give the full subdivision. There is precisely one additional face. Put pressure $1+1/R$ on it. Its three arcs have positive signed curvature $1/R$ with the triangle on their left, and every other pressure and curvature is unchanged.

The three old incident hexagons each gain a side. The new triangle is interior. No old adjacency is lost, no repeated contact is made, and the only new bounded adjacencies are the triangle to the three original pairwise adjacent labels. No path between old labels is shortened through the new one. Its distance to exposure is $1+\min(m,m-1,m-1)=m$, so depth stays $m$. This gives the claimed $N,\delta,\Lambda,L$. For arbitrarily large $m$, even $\Lambda\le3/2$ holds. The upper scales in the theorem thus have the right order in both parameters. This is not a threshold constant calculation.

## 4. Positive heights can really grow quadratically

A different equal-pressure patch of the same unaugmented size has
$$
              D_a=1-\frac{m^2}{64}(1-4|a|^2/m^2)_+^2 .             \tag{5}
$$
The perturbation vanishes for $|a|\ge m/2$, in particular on the boundary and all sites adjacent to a boundary edge, since $|a|\ge\sqrt3 q(a)/2$ and $m\ge4$. In the disk $|X|<m/2$ the Hessian of $m^2(1-4|X|^2/m^2)^2$ has tangential eigenvalue $-16+64|X|^2/m^2$ and radial eigenvalue $-16+192|X|^2/m^2$, both of magnitude at most 32. The gradient vanishes on the circle, so extension by zero keeps a global gradient Lipschitz bound 32 by restriction to segments. The function interpolating (5) on the plane therefore has gradient Lipschitz constant at most $1/2$. Taylor comparison from the common midpoint of $ab$ and $cd$ shows
$$
        |D_a+D_b-D_c-D_d|\le\tfrac12(1/4+3/4)=1/2
$$
in (1). Thus the construction applies. The central face contains the origin: all six adjacent sites $b$ there satisfy $0\le D_b-D_0<1/8$, so its six straight sides have positive outward support distances $(1+D_0-D_b)/2$. Consequently
$$
                         \max h\ge h_0(0)=\frac12(m^2/64-1).
$$
The upper bound (5) and the disk estimate in §2 of the main theorem give order at most $m^2$. In particular the maximum principle restricted to exposed junctions cannot be applied to arbitrary deep patches.
