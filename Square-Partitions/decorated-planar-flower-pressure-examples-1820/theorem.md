# Five strictly stable realizations on decorated flower topologies

Use the [reference geometries and stability test](stability.md) with $S=\{0\},\{0,2\},\{0,3\}$ or $\{0,2,4\}$. These have $N=8,9,9,10$ bounded faces, respectively. Fix the labelled cyclic assignment and compare clusters modulo translations and rotations.

**Theorem.** For each of these four topologies there are open sets of $N$-vectors of positive, pairwise distinct pressures arbitrarily near the all-ones vector with **at least five** distinct strictly stable realizations in that topology. The five have different central areas. The original six petal pressures and central pressure can be chosen jointly for all four constructions. Additional pressures can be chosen independently in sufficiently small neighborhoods of 1, avoiding ties.

**Separate upper-bound implication.** By the [isolated-star count](../isolated-interior-stars-pressure-count-1817/theorem.md), there are exactly five at the displayed examples when chosen sufficiently near equality: in each topology the central face is the only interior one. In particular the sharp maximum for a fixed topology, maximized over the permitted topologies with $N=8$ or $9$ and over pairwise distinct sufficiently near-equal pressures, equals five. For $N=10$ this argument gives sharpness in the **specified topology**, not an upper bound on every ten-face topology. The construction of the five examples below does not use the isolated-star count.

## 1. Adding a triangle at independently prescribed pressure

Consider a six-petal equilibrium sufficiently close to the equal-pressure reference at $x=1/3$. Its exposed faces have potentials
$$
 h_j(X)=\tfrac12 p_j (|X-O_j|^2-p_j^{-2}),\qquad h_{\rm ext}=0,
$$
as follows from the [quadratic face potentials](../fivefold-planar-flower-pressure-multiplicity-1798/coordinates.md). We work in actual coordinates and pressures here, allowing the central pressure to vary. Along an interface $h_i-h_j=0$ the gradient of the difference is its unit right normal for the left-right order $i,j$. Given adjacent exposed faces, their unit-gradient identity is equivalent to
$$
 |O_i-O_j|^2=p_i^{-2}+p_j^{-2}-(p_i p_j)^{-1}.
 \tag{1}
$$

For an addition at $j$ write $k=j+1$ and prescribe a positive pressure $p_a$ near 1. Put $h_a(X)=p_a(|X-O_a|^2-p_a^{-2})/2$. Choose $O_a$ by (1) with both $i=j$ and $i=k$ as its two neighbors, on the branch near the reference $z_j+z_k$. At the reference this center with $z_j,z_k$ is an equilateral triangle; the two squared-distance equations have independent gradients in $O_a$. Thus a unique nearby analytic choice exists. These are two equations for the one **new** center alone: they impose no relation on the $p_a$ chosen at other additions or on the original cluster.

Use the notation $L_j,R_j,T_j$ of the reference construction. Obtain the nearby vertices as follows:
$$
 \begin{array}{ll}
 L_j:&h_j=h_a=0,\\
 R_j:&h_k=h_a=0,\\
 T_j:&h_j=h_k=h_a .
 \end{array}
$$
At the reference the two difference gradients in each pair are independent unit normals, so the nearby intersections exist and are analytic. The common petal edge $j,k$ is truncated at $T_j$ instead of the old outer tip, and their exterior arcs are truncated at $L_j,R_j$. Indeed at the reference the new points are strictly inside the corresponding old edges. This remains true nearby because the points lie on the same potential-difference loci, which are regular arcs there. Join $L_j,T_j$ and $T_j,R_j$ by the nearby short arcs or segments on the appropriate pairwise difference loci, and join $L_j$ to $R_j$ along $h_a=0$ with the prescribed positive orientation. The latter is selected by the directed arc on the given circle with turn near $\pi$, **not** by forcing the minor arc. This choice is continuous and analytic even through $\pi$.

The normal identity gives unit gradient along each new edge, with the right sign by continuity and with curvature the given pressure jump. At the junctions the three outgoing differences telescope; their unit gradients balance, giving the required angles. All additions are simultaneous on the fixed labeled reference. There are no crossings: the reference has positive lengths and is embedded with pairwise separated incident directions; use compact separation away from small vertex neighborhoods and tangent cones near vertices. Every original central edge and vertex stays unchanged, including the central area.

This argument is a local pressure-parametrized instance of the [Mancini–Oguey star–triangle equivalence](https://arxiv.org/abs/cond-mat/0303509), not a claim of originality for that transformation.

## 2. Common distinct pressures and stability

For each of the four reference geometries take an equilibrium neighborhood where strict positivity holds by [the separate stability proof](stability.md). By the continuity in §1, a sufficiently small neighborhood of the original six-petal reference together with a sufficiently small independent range of new pressures maps inside these neighborhoods. The choices can be made simultaneous for the four cases by taking a finite intersection.

The [fivefold theorem](../fivefold-planar-flower-pressure-multiplicity-1798/theorem.md) gives, in this **one** six-petal neighborhood, five distinct equilibria at one pressure vector, with all seven entries pairwise distinct and as close to 1 as desired. It suffices to choose the five reference parameters $D_j$ distinct and close enough to 1, then use its [five-root construction](../fivefold-planar-flower-pressure-multiplicity-1798/construction.md) with a sufficiently small positive parameter. The five central areas are different and the five original equilibria persist on a common open set of the seven pressure entries. Shrink the open set to maintain these strict conditions.

Apply §1 to all five with **the same additional pressures** in any one topology. These may be chosen arbitrarily near 1 and avoiding the existing entries and each other. The resulting $N$-vectors vary on open sets: take the above open set times an open box of added pressures and remove all equality hyperplanes. The five central areas are still distinct. The five decorated equilibria are strictly stable by the neighborhood choice. The central face is the only one not meeting the exterior, so the different central areas distinguish the shapes even without labels.

## Scope and sources

The upper-bound comparison uses only the separate isolated-star theorem, not a uniqueness-by-decoration assumption. The direction from the original fivefold theorem to the examples uses its [fixed proof](https://github.com/blakestone-x/math/tree/70958bc613e764d252a90d98e4d395136dcf7a28/Square-Partitions/fivefold-planar-flower-pressure-multiplicity-1798), §1 above and the [fixed-area certificate](stability.md). The examples vary the area vector and give no assertion about global minimization or uniqueness at prescribed areas.

Literature checked 2026-12-13 UTC. See M. Mancini and C. Oguey, [*Star-triangle equivalence in soap froths*](https://arxiv.org/abs/cond-mat/0303509), and their [analysis of decorated vertices](https://arxiv.org/abs/cond-mat/0610541). See also [Morgan’s pressure question](https://arxiv.org/pdf/1605.07423#page=3). This note concerns a constrained stability check and common-pressure multiplicity on the stated topologies. No claim of external peer review, formal verification or priority.
