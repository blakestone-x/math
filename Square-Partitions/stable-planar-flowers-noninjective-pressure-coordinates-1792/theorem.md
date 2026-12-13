# Strictly stable planar soap bubbles need not have local pressure coordinates

## A negative answer for the positive-second-variation equilibrium manifold

In his [2016 preprint, p. 3](https://arxiv.org/pdf/1605.07423#page=3), F. Morgan asks whether the manifold in Theorem 1.4, of planar equilibrium clusters of fixed topology and positive second variation at fixed areas, is locally parametrized by the pressures. **The answer in general is no.** It can fail even as local injectivity, at an equilibrium of seven equal areas, with all pressure differences from the exterior strictly positive. The example is a six-petal flower. Strict positivity below is against **all** fixed-area infinitesimal shape variations modulo rigid motions, not merely symmetric variations.

We use unit interface tensions, count each edge once, fix exterior pressure zero and use a separate label for each bounded face. Pressure on the left minus pressure on the right is the signed counterclockwise turning curvature of an oriented edge. We work locally with the embedded graph, taking translations and rotations out of the shape space. Tangential reparametrizations do not change shape.

**Theorem.** There is an analytic one-parameter family $\mathcal F_x$, $0<x<1$, of pairwise noncongruent embedded equilibrium clusters of the same labelled topology. The following hold at **each** member.

1. All seven bounded chambers have pressure $1$. The total bounded area is $W=2\pi+3\sqrt3$, the central area is $A_0=9\sqrt3\,x^2/2$, and the six other areas are $(W-A_0)/6$. The perimeter is $2W$.
2. The second variation of perimeter at fixed **individual** areas is positive definite modulo infinitesimal rigid motions. This holds on the compatible normal $H^1$ edge fields with all seven area derivatives zero; in particular it holds in the circular-arc shape space of Morgan's Theorem 1.4.
3. In a neighborhood of the member, equilibria of this topology modulo rigid motions form a smooth graph over the seven areas. The derivative of the pressure map in those coordinates is symmetric negative semidefinite of rank six. Its kernel is the span of $(6,-1,-1,-1,-1,-1,-1)$.

In particular pressures fail to separate arbitrarily close points of the positive-second-variation manifold, even on a slice of fixed total area. The equal-area point is $x=\sqrt{2W/(63\sqrt3)}$. The counterexample uses **different area vectors** along the family. It neither disproves uniqueness at one prescribed area vector nor asserts that the equilibria globally minimize perimeter. The derivative in part 3 concerns the local equilibrium branch, not the unrestricted isoperimetric profile.

## Geometry and first part of the proof

Identify the plane with $\mathbb C$. Indices of petals, outer arcs and spokes are cyclic modulo six. Write
$$
 z_j=e^{ij\pi/3},\qquad e_j=e^{i(j+1/2)\pi/3},\qquad
 X_j=\sqrt3\,e_j,\qquad Y_j=xX_j.
$$
The central hexagon has vertices $Y_j$. Join $Y_j$ to $X_j$ by a straight spoke. On the outside of petal $j$ take the unit circular arc
$$
 z_j(1+e^{it}),\qquad -\pi/3\le t\le\pi/3,
$$
running from $X_{j-1}$ to $X_j$. The other three edges of that petal are two spokes and the central side $Y_{j-1}Y_j$.

The polar angle on this arc is $j\pi/3+t/2$ and its radius is $2\cos(t/2)\ge\sqrt3$. Each arc stays in its own sector, and the inner hexagon and spokes are embedded for $0<x<1$. The outward radial spoke at each central vertex and the two central edges make three angles of $120^\circ$. At $X_j$ the two outgoing arc tangents are at angles $\pm\pi/3$ relative to $e_j$ and the outgoing spoke tangent is $-e_j$. Thus the vertices balance. The outer curvature is one and every inner interface is straight, giving the asserted pressures and stationarity.

The six central sides have length $L=\sqrt3\,x$ and the six spokes length $D=\sqrt3(1-x)$. The perimeter is $6(L+D+2\pi/3)=2W$. The region enclosed by the outer cycle is a regular hexagon of side $\sqrt3$ plus six circular segments of area $\pi/3-\sqrt3/4$, giving $W$. Subtracting the regular central hexagon gives the petal areas by symmetry. In particular central area strictly increases. Within this topology it is the unique bounded face not meeting the exterior, so the family remains noncongruent even if labels are forgotten.

## Rest of the proof and scope

* [Strict stability](stability.md) derives the second variation with endpoint terms, minimizes exactly for prescribed endpoints and signed integrals, and proves strict positivity in every Fourier mode except the three rigid directions.
* [Local coordinates and pressure rank](coordinates.md) establishes the precise shape-space implication and the pressure derivative, using the unconstrained inertia of the same edge form.
* [References and verification](sources.md) records the scope of the question and earlier work on flowers. [Exact algebra check](check.py) and [output](replay.txt) are supplementary; no numerical eigenvalue estimates or unproved classification of minimizers are used.

The six-petal geometry is classical. The pressure-coordinate conclusion requires that the whole variation space have positive constrained second variation, not just that these flowers are equilibria or that symmetry-preserving perturbations are stable.
