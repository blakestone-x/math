# Exponentially many strictly stable planar equilibria at one pressure vector

For every integer $r\ge1$ we give a labelled plane topology with $N=5r+2$ bounded faces on which the same positive pairwise distinct pressures have exactly $5^r$ strictly stable realizations, on open sets arbitrarily close to equal pressures. The examples come from a product of $r$ analytic quintic singularities. The number of realizations is for a **single fixed labelled topology**. The areas are not prescribed across realizations.

## Statement

Edges are embedded straight or circular arcs of positive length and unit tension, meeting only at balanced trivalent vertices of angles $120^\circ$. Curvature is the left pressure minus the right pressure, exterior pressure zero. Count bounded connected complementary faces, each with its own label. Quotient by translations and rotations. Strict stability means positive stationary second variation on compatible $H^1$ normal fields fixing all individual areas to first order, modulo infinitesimal rigid motions.

In the bounded-face dual take a chain of $r$ six-triangle fans, indexed $j=0,\ldots,r-1$. Each has a center with six neighbors $0,\ldots,5$ in positive cyclic order, local to that fan. Between $j$ and $j+1$ identify the two neighbors as follows:
$$
 (j,0)=(j+1,4),\qquad (j,1)=(j+1,3)
$$
and identify the common edge, placing the fans on opposite sides. No other identifications are made. Each noncentral label has precisely one exterior contact. This gives $r$ interior faces and $4r+2$ exposed faces. The centers are pairwise nonadjacent.

**Theorem.** In this topology there are strictly stable equilibria with positive pairwise distinct pressures arbitrarily near the all-ones vector where the pressure map is real-analytically right-left equivalent to
$$
 \big((t_j)_{j=0}^{r-1},y\big)\ \longmapsto\
 \left(\big(t_j^5+y_{j3}t_j^3+y_{j2}t_j^2+y_{j1}t_j\big)_{j=0}^{r-1},\ y\right),
 \qquad y\in\mathbb R^{4r+2}.
 \tag{1}
$$
Here the $3r$ indicated entries of $y$ are distinct coordinates. Thus the pressure map has rank $4r+2$ at the displayed points. In every neighborhood of any of these examples sufficiently close to equality there is an open set of common, pairwise distinct positive pressure vectors with **exactly $5^r$** strictly stable realizations in this topology, all regular for pressure projection. All of them may be taken in the given equilibrium neighborhood.

The proximity thresholds may depend on $r$. We do not assert a uniform range of pressures independent of $r$, or that the equal-pressure collapsed configuration is an equilibrium in the stated topology.

## Proof and dependencies

* [Simultaneous pressure data](pressure.md): match the two shared entries at every join, prove distinctness including second-order near-ties, and show the $5r$ pressure derivatives of the low jets have full joint rank. This proves the analytic product form for the scalar equations.
* [Embedding](geometry.md): align the successive pairs of supporting circles and show all $2(r-1)$ small outer contacts open with the required signs. This identifies the scalar-equation germ with the actual equilibrium germ.
* [Stability for every length](stability.md): a boundary quadratic form cancels between consecutive modules. Four exact matrix checks suffice for **all** $r$; the proof is not extrapolation from short chains. See [check.py](check.py) and [replay.txt](replay.txt).
* [The isolated-star theorem](https://github.com/blakestone-x/math/tree/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817) gives the matching upper bound. Only that last comparison is needed for “exactly” rather than “at least.”

Indeed in (1) set the first $r$ target coordinates to zero, and for every $j$ put $y_{j1}=4h^4$, $y_{j2}=0$, $y_{j3}=-5h^2$ with all unused coordinates zero. Each equation becomes
$$
 t_j(t_j^2-h^2)(t_j^2-4h^2)=0.
$$
The $5^r$ choices all use the **same** physical pressure vector and are regular for $h>0$. Fix the singular example with all contacts already positive, then take $h$ sufficiently small so that all choices are in its embedded strictly stable neighborhood with distinct positive pressures. Shrink neighborhoods of these solutions to disjoint ones and intersect their open images by the inverse function theorem. This proves the lower bound on an open set. These are genuinely different shapes even if labels are forgotten: distinct pressures, recovered from curvature jumps starting at the exterior, force any congruence to preserve the labels. Reflection would reverse the prescribed order at the central face of the first fan.

For small enough relative pressure spread, the quoted upper theorem applies to all strictly stable realizations of our topology, giving $5^r$. More generally, for **any** fixed labelled topology with $N$ bounded faces, pairwise nonadjacent interior faces, and pairwise distinct near-equal pressures, the isolated-star dissection has $s$ hexagons for its $s$ interior faces and some $k\ge0$ triangles. There are $N-s$ boundary vertices, so
$$
 4s+k=N-s-2,\qquad s\le\lfloor(N-2)/5\rfloor .
$$
This follows by triangulating each polygon of the dissection. Consequently the upper bound per topology in this class is $5^{\lfloor(N-2)/5\rfloor}$, sharp in particular for $N=5r+2$ by the constructed examples. We make no such upper assertion for adjacent interior faces or for a sum over topologies.

## Scope and sources

The [two-fan construction](../twin-flower-twenty-five-equilibria-1829/theorem.md) is the local model for one join. The single-fan calculations are [the fivefold theorem](https://github.com/blakestone-x/math/tree/70958bc613e764d252a90d98e4d395136dcf7a28/Square-Partitions/fivefold-planar-flower-pressure-multiplicity-1798) and [the quintic singularity](https://github.com/blakestone-x/math/tree/b5bc6c5d2dd1c3e1dcd25e5989797675dcfa4353/Square-Partitions/quintic-planar-flower-pressure-singularity-1806). Pressure noninjectivity at positive second variation differs from uniqueness at given areas; see [Morgan, p. 3](https://arxiv.org/pdf/1605.07423#page=3). Prior studies of [flower and chain stability](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf) include different families and numerical stability tests. The proof here concerns fixed-area second variation and common-pressure multiplicity, not the global isoperimetric problem. Literature rechecked 2026-12-13 UTC. No claim of priority, external peer review or formal verification.
