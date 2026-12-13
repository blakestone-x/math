# Five strictly stable six-petal flowers with the same distinct pressures: a sharp local count

For equilibrium soap-bubble clusters, knowing all pressures need not determine the geometry, even in a fixed topology with positive fixed-area second variation. The [equal-pressure family](../stable-planar-flowers-noninjective-pressure-coordinates-1792/theorem.md) has a continuous ambiguity. Here we determine the sharp nearby multiplicity **off** that family of pressures. We also distinguish strictly stable equilibria by the sign of the area-to-pressure derivative.

## Statement

Use unit tensions and zero exterior pressure. A labelled six-petal flower has seven bounded faces: the center $c$ and the surrounding petals $0,\ldots,5$ in positive cyclic order. The central boundary and outer boundary are disjoint six-cycles joined by six spokes and there are no other edges. An equilibrium has straight or circular edges, angles $120^\circ$ and signed counterclockwise curvature equal to left pressure minus right pressure. Work modulo translations and rotations. Strict stability means positive second variation at fixed **individual** areas modulo infinitesimal rigid motions, as in [the preceding result](../stable-planar-flowers-noninjective-pressure-coordinates-1792/stability.md).

The equal-pressure reference flowers $\mathcal F_x$, $0<x<1$, have pressures $\boldsymbol 1$. They have a straight-sided regular central hexagon of side $\sqrt3\,x$, radial spokes of length $\sqrt3(1-x)$, and unit-radius outer arcs of turn $2\pi/3$. Put $D=3x$ on this family; [the local coordinates](coordinates.md) extend $D$ intrinsically to all nearby equilibria.

**Theorem.**

1. For every compact subarc of the reference family there is a neighborhood of that subarc in the equilibrium space where **any specified nonconstant pressure vector** has at most five realizations. They are counted for one specified cyclic assignment of the pressures to the petals. The bound holds even counting the multiplicities of the scalar analytic closure roots.
2. Choose any $0<D_1<\cdots<D_5<3$. There exist pressure vectors tending to $\boldsymbol 1$, with their seven entries **positive and pairwise distinct**, admitting five strictly stable realizations at these exact $D_j$. The realizations converge respectively to $\mathcal F_{D_j/3}$. The pressure map is locally invertible at all five. In particular **an open set of pressure vectors** has five distinct strictly stable realizations; for this open set the five $D$ values may move. In any neighborhood of any one reference flower, including the equal-area member, there is such a fivefold overlap.
3. In increasing $D$ order the pressure derivative with respect to the seven areas has six negative and one positive eigenvalue at the first, third and fifth realizations, and is negative definite at the second and fourth. These signs persist on a sufficiently small open set of common pressures. Thus a strictly stable **local critical-perimeter branch** need not be concave, even arbitrarily close to a reference flower.

We are **not** counting all equilibria of arbitrary size or topology for a multiset of pressures. Cyclic relabelling gives the same statement with rotated indexing; reversing the order corresponds to reflection if reflections are allowed. There is no multiplication by the number of such choices. The five constructed shapes are genuinely different even ignoring labels and allowing reflection, since $D$ is an invariant of the central face. The area vectors in the five examples differ; this is not a counterexample to fixed-area uniqueness. No assertion of global perimeter minimization or nonconcavity of the unrestricted isoperimetric profile is made.

## Proof map

* [Coordinates](coordinates.md): integrate the edge data on the spherical dual and obtain one analytic angle-sum equation $F(D,\delta)=0$ for the normalized pressure deficits $\delta_j=1-p_j/p_c$. Prove that it gives exactly the nearby shapes and preserves the fixed-area stability condition.
* [Angular moments](moments.md): a uniform expansion of $F$ and six homogeneous polynomials on pressure directions.
* [Upper bound](upper.md): prove that the first six moments have no common nonzero real zero. Rolle's theorem then bounds the number of closure roots. The finite polynomial elimination is reproduced by [check.py](check.py).
* [Construction and inertia](construction.md): five moment cancellations with a nonsingular desingularized Jacobian prescribe five closure roots. The next coefficient makes them simple. A one-dimensional Schur complement gives the alternating signs.
* [Sources, dependencies and verification](sources.md) · [exact output](replay.txt).

The computations are rational polynomial identities. They do not discretize the shape or pressure spaces.
