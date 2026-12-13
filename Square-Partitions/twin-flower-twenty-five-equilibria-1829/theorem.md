# Twenty-five strictly stable clusters at one vector of twelve distinct pressures

## Statement

Work in the plane with unit tensions and zero exterior pressure. The bounded faces have distinct labels. Edges are positive-length straight or circular arcs with the signed turning rate equal to the left pressure minus the right one; they meet only at trivalent junctions of angles $120^\circ$. The equilibrium is strictly stable if second variation at fixed **individual areas** on compatible normal velocities is positive definite modulo the infinitesimal rigid motions. Work modulo translations and rotations.

Use two centers $A,B$ with six neighbors $A_0,\ldots,A_5$ and $B_0,\ldots,B_5$, respectively, in positive cyclic order. The **same** two physical faces occur in both lists:
$$
 U=A_0=B_4,\qquad V=A_1=B_3 .
$$
There are no other identifications, giving twelve bounded faces. The bounded-face dual consists of two six-triangle fans joined along $UV$ with centers on opposite sides. Every vertex except the two centers has one exterior contact. This fixes one labelled oriented topology.

**Theorem.** There are strictly stable equilibria in this topology with twelve pairwise distinct positive pressures arbitrarily near the all-ones vector, at which the pressure map is real-analytically right-left equivalent to
$$
 (t_A,t_B,y)\ \longmapsto\
 \big(t_A^5+y_{A3}t_A^3+y_{A2}t_A^2+y_{A1}t_A,\ 
      t_B^5+y_{B3}t_B^3+y_{B2}t_B^2+y_{B1}t_B,\ y\big),
 \quad y\in\mathbb R^{10}.
 \tag{1}
$$
The six indicated entries of $y$ are distinct coordinates. In particular, there are open sets of common twelve-pressure vectors with **at least 25** strictly stable realizations each, all regular for pressure projection. Such sets occur in every pressure neighborhood of each displayed singular point. The 25 solutions may all be taken in any prescribed equilibrium neighborhood of this point.

**Separate upper-bound consequence.** By the [isolated-star theorem](../isolated-interior-stars-pressure-count-1817/theorem.md), sufficiently near the all-ones vector there are **at most** $5^2=25$ strictly stable realizations for this fixed labelled topology when pressures are pairwise distinct. Thus the examples attain the upper bound in that topology. Neither (1) nor the lower bound uses that theorem.

This is not a claim about arbitrary twelve-face topologies, minimizers, or multiple solutions at the same prescribed **areas**. The equal-pressure limiting picture is not itself a member: two exterior contacts have collapsed there. The assertions concern positive-length edges.

## Proof

The three following steps are separate.

1. [Pressure and rank](pressure.md) uses the two shared pressures to match the two singular star assignments **exactly**. At the matched vector both scalar equations have a zero of order five, the twelve entries are distinct, and the ten low-order jets have independent physical pressure derivatives. This gives (1) for the abstract pair of equations; it does not yet assert realizability.
2. [Gluing and contact signs](geometry.md) realizes the singular pair as an embedded equilibrium in this topology. For the lower and upper shared faces the signed contact turns have respective positive first-order coefficients $27/(2\sqrt3)$ and $9/(2\sqrt3)$. The whole germ of the pair of equations, not just a chosen root, parametrizes nearby equilibria.
3. [Uniform limiting stability](stability.md) proves strict positivity at all these equilibria sufficiently close to the reference limit. It retains **both** endpoint terms even on the two collapsing arcs. It uses the [rational matrix check](check.py), with [replay output](replay.txt).

Together these prove (1) on the strictly stable equilibrium germ. To see explicitly why a **common vector** gives 25 realizations, in the target coordinates of (1) set the two leading coordinates to zero. For both $i=A,B$ take $y_{i1}=4h^4$, $y_{i2}=0$, $y_{i3}=-5h^2$ and all unused $y$ coordinates zero. Each polynomial is
$$
 t_i(t_i^2-h^2)(t_i^2-4h^2).
$$
For $h>0$ it has five simple real roots. The $5\times5$ choices all use the same target coordinates, hence the same physical twelve pressures. First fix a sufficiently small positive parameter in the singular construction, where both contacts are strictly positive. **Then** take $h$ sufficiently small for all 25 choices to be inside its embedded, strictly stable neighborhood with pairwise distinct positive pressures. There is no claim of a contact margin uniform as the singular parameter decreases to zero. Intersect the inverse-function neighborhoods in pressure space to obtain the open-set assertion. The labelled equilibria are distinct because the two intrinsic star coordinates are recovered from the equilibrium. With all pressures distinct, a congruence would also identify pressure labels since pressures are recoverable from curvature jumps starting at the exterior. A reflection cannot preserve the specified cyclic order of the distinct neighbors of $A$.

## Scope and sources

Dependencies: the [single-star fivefold calculation](https://github.com/blakestone-x/math/tree/70958bc613e764d252a90d98e4d395136dcf7a28/Square-Partitions/fivefold-planar-flower-pressure-multiplicity-1798) and its [confluent singularity](https://github.com/blakestone-x/math/tree/b5bc6c5d2dd1c3e1dcd25e5989797675dcfa4353/Square-Partitions/quintic-planar-flower-pressure-singularity-1806). The only additional dependency for the exact topology-wide upper bound is the [separate isolated-star theorem](https://github.com/blakestone-x/math/tree/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817). The stability certificate is independent of the upper bound.

The literature search on 2026-12-13 UTC included [Morgan’s pressure-coordinate question](https://arxiv.org/pdf/1605.07423#page=3), [Fortes–Vaz–Cox–Teixeira](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf) on flower and chain geometry, [Moukarzel](https://arxiv.org/abs/cond-mat/9701006) on reciprocal descriptions, and [Noll–Streichan–Shraiman](https://arxiv.org/pdf/1812.04678), Appendix A, on generalized Voronoi representations. Those descriptions and the single-star phenomenon are precedents. The issue here is simultaneous pressure multiplicity under an actual shared-face constraint and positive second variation up to contact loss. No priority, formal verification or external peer review claim.
