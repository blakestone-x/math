# Eleven bounded faces: opening two double additions

This is the exceptional case with only one fan and four additional triangles. Opposite ends of a longer chain are not available. The two vanishing arcs here are on original petals **between** adjacent additions, not shared by different fans.

## 1. Reference geometry

Take the six-petal reference at $D=1$ with unit neighbor vectors $z_j$ of angles $j\pi/3-\pi/6$. Decorate $S=\{0,1,3,4\}$, where index $j$ denotes the exterior junction $X_j=z_j+z_{j+1}$. Use the [same local formulas](ends.md#1-positions)
$$
 I_j=X_j/3,\quad T_j=2X_j/3,\quad
 L_j=2z_j,\quad R_j=2z_{j+1}
$$
at selected positions. Here $I_j$ is the junction on the central hexagon. Each added face has sides $L_jT_j,T_jR_j$ and the outer semicircle $L_jR_j$ about $X_j$. The old spokes are shortened from $X_j I_j$ to $T_j I_j$. For $j=1,4$, two additions border petal $j$ and its two marked outer vertices $R_{j-1},L_j$ coincide at $2z_j$ in the limit. Every other old outer contact retains turn $\pi/3$. The wedges for additions have disjoint interiors and meet only at common boundary rays, with their added graphs there meeting just at the indicated tips. This follows also from the [single-wedge projection check](../decorated-planar-flower-pressure-examples-1820/stability.md#1-five-reference-networks).

## 2. Signs under perturbation

Use the [confluent single-fan pressures](../twin-flower-twenty-five-equilibria-1829/pressure.md#1-confluent-data-for-one-star) of type $A$ with central pressure 1 and parameter $e>0$. Thus $p_j=1-e d_j+O(e^2)$, $(d_j)=(2,1,-1,1,-1,-2)$, and $D=1$ is a quintuple root. The seven old pressures are distinct for small positive $e$. For the four added faces choose $p_{a_j}=1+c_j e$ with the $c_j$ a permutation of $10,11,12,13$. The eleven entries are then positive and distinct.

Construct all the new centers and junctions as in [the terminal construction](ends.md#2-a-common-enlarged-pressure-vector), independently in the four wedges. At each double addition leave the signed gap $\psi_j$ on the common petal circle as an unknown sign, taken continuously near zero from $R_{j-1}$ to $L_j$ in normal-angle coordinates. Both endpoints are on this same circle. As in the [signed turn argument](../twin-flower-twenty-five-equilibria-1829/geometry.md#2-exact-turn-identities-and-opening-coefficients), the six corner turns of the new petal boundary are all $+\pi/3$ using the assigned positive tangents. The total smooth turn, with the signed gap, must vanish since it does so at the limit and the total including corners is a continuous multiple of $2\pi$. Consequently $\psi_j$ is the sum of $(p_{\rm other}-p_j)l$ over its five internal sides.

The central edge and both shortened spokes have limiting length $1/\sqrt3$ each. The two sides facing added triangles have length $2/\sqrt3$ each. Hence
$$
 \lim_{e\downarrow0}\frac{\sqrt3\,\psi_j}{e}
 =7d_j-d_{j-1}-d_{j+1}+2(c_{j-1}+c_j)>0,\qquad j=1,4.
$$
Indeed $|d_j|\le2$ and $c_{j-1}+c_j\ge21$. Therefore insert the short positive outer arc in each gap.

At a limiting double tip use $z_j$ as horizontal axis and $Jz_j$ as vertical. From the endpoint of the preceding triangle the two outgoing long branches have limiting angles $-150^\circ,-30^\circ$ from $z_j$, and from the next endpoint the two outgoing branches have angles $150^\circ,30^\circ$. In fixed small tip neighborhoods the former strictly decrease in vertical projection and the latter strictly increase, with disjoint tangent cones on each side. The new short arc has positive vertical derivative with the indicated direction. Thus the branches remain separated. Away from these two tips compact separation and transverse junctions guarantee embeddedness. The [separate eleven-face limiting form](certificate.md) proves strict stability for sufficiently small positive $e$.

## 3. Five solutions on an open pressure set

Fix such a parameter, with both contact turns positive. The new center and vertex equations are transverse and the added pressures may be independently varied in a neighborhood. For nearby single-fan equilibria the new contacts remain open by continuity. As in the [single quintic normal form](https://github.com/blakestone-x/math/tree/b5bc6c5d2dd1c3e1dcd25e5989797675dcfa4353/Square-Partitions/quintic-planar-flower-pressure-singularity-1806), open pressure sets arbitrarily near the confluent point give five distinct realizations in this neighborhood (choose the five simple roots of $t(t^2-h^2)(t^2-4h^2)$). Use the same four added pressures for all five. Their intrinsic central parameters remain different, and they are strictly stable. This gives five at a common vector on an open set, matching the [upper bound](theorem.md) for the topology with one interior face.
