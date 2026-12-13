# Equal pressures: the area Hessian counts all hidden faces

This theorem is independent of the chain construction, the angular moments and splitting of roots. Its inputs are the [area chart and trial-plane lemma](trial.md) and the contact facts of [1817](https://github.com/blakestone-x/math/blob/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817/structure.md). Here **adjacent interior faces are allowed**.

## Theorem

Let a connected embedded stationary planar cluster have $N\ge3$ bounded complementary faces, each assigned its own area coordinate. Every interface has unit tension, separates two different faces and is an embedded positive-length straight or circular arc. Arcs meet only at balanced trivalent junctions of angles $120^\circ$. The curvature on an oriented edge is the left pressure minus the right pressure. Assume all bounded pressures have the same positive value, the unbounded pressure is zero, and the stationary second variation on compatible individual-area-preserving normal fields is positive modulo infinitesimal rigid motions.

Write $s$ for the number of bounded faces without an exterior contact, and $m=N-s$. In the local area chart modulo translations and rotations, the pressure derivative $D_Ap$, equivalently the Hessian of the critical perimeter on that equilibrium branch, has exactly
$$
                 m\text{ negative},\qquad s\text{ zero},\qquad
                 0\text{ positive eigenvalues}.
$$
The kernel is the space of area variations realized by independent constant shifts of the $s$ interior quadratic face potentials. In particular these kernel directions integrate to an $s$-parameter family at the same pressures. This is a pointwise semidefiniteness result at equal pressures, not concavity throughout a region of areas.

## Proof

Scale lengths to make the common pressure one. Scaling by $b>0$ multiplies areas by $b^2$, pressures by $1/b$ and their area derivative by $1/b^3$, so signs are unchanged.

By the structure theorem of 1817 (the contact argument does not use nonadjacency), each boundary is a simple cycle, no two bounded faces have repeated contacts, and each of the $m$ exposed faces has exactly one exterior arc. The bounded-face dual has simple outer cycle of length $m\ge3$. On an exposed face with $d$ bounded neighbors, the $d$ inner interfaces are straight and all $d+1$ corners turn by $\pi/3$. Its unit arc therefore has turn $(5-d)\pi/3$. Since $d\ge2$ and the turn is positive, its type is $S,F$ or $D$ in [trial.md](trial.md#2-reference-hypothesis). If there is no semicircle $S$, at least one $F$ occurs, since the sum of all outer turns is $2\pi+m\pi/3$. Thus the trial-plane lemma gives at least $m$ negative eigenvalues of $D_Ap$.

To see the remaining $s$ directions explicitly, use the integrated quadratic potentials
$$
 h_i(X)=|X|^2/2+b_i\cdot X+c_i,\qquad h_{\rm ext}=0 .
$$
On each edge with $i$ to the left and $j$ to the right, $h_i=h_j$ and $\nabla(h_i-h_j)$ equals the right unit normal. In particular all interior interfaces are supported on lines, and between two bounded neighbors the vector $b_i-b_j$ is their unit normal. These identities follow by summing the edge coefficients round every dual triangle, as in [1817 §2](https://github.com/blakestone-x/math/blob/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817/structure.md#2-geometry-preventing-repeated-internal-contacts).

Add $t_i$ to each interior $c_i$, with all exposed $t_i=0$. At every junction between three bounded faces the two independent lines still intersect transversely, and the third passes through the intersection by cancellation of the differences. Exterior junctions and arcs are unchanged. Each bounded-bounded edge retains its direction and moves parallel to itself, with endpoints on the new common line. This prescription uses just one potential per face even on an interface shared by **two** shifting faces. For sufficiently small independent shifts all lengths stay positive and embedding persists by the separation of nonincident compact arcs and distinct tangent directions at incident junctions. The normals and pressures stay fixed.

The normal velocity, for the path of shifts $\lambda t$ at $\lambda=0$, is $-(t_i-t_j)$ on the interface between bounded neighbors. Hence
$$
             \dot A_i=-\sum_{j\sim i}l_{ij}(t_i-t_j),
$$
where $l_{ij}>0$ denotes their common interface length and the sum runs over bounded neighbors. For $t$ supported on the interior faces the negative of the interior block has quadratic form $\sum_{i\sim j}l_{ij}(t_i-t_j)^2$, each edge once. This is positive definite by connectivity of the bounded-face dual and the nonempty exposed boundary. These motions therefore supply $s$ independent area derivatives with zero pressure derivative, and the interior areas themselves are local coordinates on the constructed family. Together with the $m$ negative directions this gives the entire inertia. $\square$

No conclusion about global minimizing shapes or uniqueness at a fixed area vector follows. The equilibrium branch and the family here have varying individual areas. See [the source and comparison notes](sources.md).
