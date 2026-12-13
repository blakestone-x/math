# Realization along a straight chain

Use physical Euclidean coordinates. At the limit of equal pressures and all $D_j=1$, place the $j$-th central fan at $(j\sqrt3,0)$ and take its neighbor vectors
$$
 z_k=(\cos(k\pi/3-\pi/6),\ \sin(k\pi/3-\pi/6)).
$$
Each interface with the next fan has one lower and one upper common label. Their supporting circle centers are at horizontal coordinate $(j+1/2)\sqrt3$ and heights $-1/2,+1/2$. The left fan’s neighbors numbered 0 and 1 are the right fan’s 4 and 3, respectively. These conventions are those of [the two-fan construction](../twin-flower-twenty-five-equilibria-1829/geometry.md).

For the nearby scalar equations choose the analytic single-fan reconstructions in physical pressures. For two consecutive fans align the two common supporting centers by a direct rigid motion. The equality of their distances is exact since for pressures $p,q$ on adjacent exposed labels the squared center distance is $p^{-2}+q^{-2}-(pq)^{-1}$. Their exterior-zero face potentials thus agree on the entire plane. Propagate these placements from the first fan to the last. There is no closing motion to impose. In each fan the two pairs being used are disjoint; each shared label belongs to just two fans.

At each join replace the former two spokes between the shared labels by the single short connection between their two inner endpoints. The common difference of face potentials fixes its locus and orientation. The reference length is $1/\sqrt3$. For each shared label retain just the small prospective exterior arc between its ordinary outer endpoints, with signed turn near zero. All these replacements are on the same disjoint sets of edges as in the pairwise construction, even at a fan used in two joins.

Here it is essential to check the turns of **both** exterior arcs across every join. For a shared label $J$ the two ordinary neighbors at its ends have local indices 2 or 5 and are not shared with the next fan on either side. Its other neighbors are the two central faces and its shared partner. It thus has the same five interior contributions as in [the exact turn identity](../twin-flower-twenty-five-equilibria-1829/geometry.md#2-exact-turn-identities-and-opening-coefficients):
$$
 \psi_J=\sum_{\rm internal}(p_{\rm other}-p_J)l.
$$
The six signed corners of $\pi/3$ already give $2\pi$, so this equality holds by continuous tangent rotation even before the sign of the final gap has been determined.

In the notation of [the matching argument](pressure.md), the leading values for $\sqrt3\,\psi_J/e$ are
$$
 \begin{array}{c|ccccc|c}
 & \text{center }j & \text{ordinary spoke }j &
 \text{center }j+1 & \text{ordinary spoke }j+1 & \text{shared} & \text{total}\\\hline
 H_j &2&8&1/2&2&1&27/2\\
 L_j &1&4&-1/2&1&-1&9/2
 \end{array}
 \quad\text{all multiplied by }\lambda_j=2^{-j}.
$$
Indeed the leading local deficits at $H_j,L_j$ are $2,1$ in the left fan and $1,-1$ in the right; their ordinary neighbors in the left fan have deficits $-2,-1$, and in the right $-1,-2$. The ordinary spokes have length $2/\sqrt3$ at the limit, central and shared edges $1/\sqrt3$, and the right amplitude is half the left to first order. Reversing the parity of $j$ just exchanges the upper and lower positions of $H_j,L_j$. Both turns are positive at every join for small positive $e$ with fixed $r$.

Embeddedness follows first at the singular matched parameters. At the reference the parts of an interior fan other than the common horizontal connections are in its closed vertical strip of width $\sqrt3$, with equality only at the collapsed top and bottom contact tips on the corresponding sides. For the end fans the same holds at their joined ends; the unjoined tails point outwards. Indeed in their own coordinates the surviving ordinary top and bottom outer arcs have centers $(0,\pm1)$ and horizontal displacement at most $\sqrt3/2$. The six central vertices have horizontal displacement at most $1/\sqrt3$, and the spokes are straight. The new horizontal connections are portions of the prior radial lines. Thus the only possible limiting contact defects are the two tips at each join, in disjoint neighborhoods.

At either tip, the two long branches from the left endpoint point strictly left, making angles $120^\circ,240^\circ$ with the positive horizontal axis at the limit. Those from the right endpoint point strictly right at angles $60^\circ,300^\circ$. The local horizontal separation argument of [the two-fan proof](../twin-flower-twenty-five-equilibria-1829/geometry.md#3-embeddedness-including-separation-at-the-two-contacts) applies: the positive short arc has strictly monotone horizontal projection between the tips, while the long branches move strictly outwards in that projection. The branches on each side have separated tangent cones. Away from the tips compact separation and transversal incident edges persist for the finite chain.

Fix such a matched parameter. The same constructions now give embedded equilibria on an open neighborhood in the common scalar-equation germ. Conversely, the spherical-dual potentials of any nearby equilibrium give each fan's closure equation, since its neighbors are exposed and its consecutive pairs are adjacent. The intrinsic parameter of a central face of pressure $\rho_j$ with potential $h_j$ is $D_j=-2\rho_j\min h_j$ in exterior-zero gauge. Local reconstruction fixes all exposed centers up to direct rigid motion per fan; the ordered pairs of common centers force the placements uniquely. The vertices and edge branches are then fixed by transverse intersections and continuous orientations, as in [the local inverse proof](../twin-flower-twenty-five-equilibria-1829/geometry.md#4-no-missing-local-shape-equation). Both directions are analytic. This proves that the abstract product projection in the [pressure calculation](pressure.md) is the actual pressure map near the matched configurations.
