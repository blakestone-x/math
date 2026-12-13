# Terminal additions for $N=5r+2+t$ with $r\ge2$ and $1\le t\le4$

Use the [chain construction](../flower-chain-product-pressure-multiplicity-1831/geometry.md) of $r$ fans. In the local frame of either end fan take physical unit neighbor vectors $z_k$ at angles $k\pi/3-\pi/6$. A triangular addition at index $k$ decorates the outer junction of the two exposed petals $k,k+1$ (indices cyclic modulo six).

## 1. Positions

The leftmost fan is joined to the next at the right-side cut, index 0. For one addition use $S=\{2\}$ there, and for two use $S=\{2,4\}$. The rightmost fan has cut 3. Use $S=\{5\}$ or $\{5,1\}$ there. Allocate $\min(t,2)$ additions at the left end and the rest at the right end. In particular the two ends are different fans, even if $r=2$. All decorated pairs are disjoint from the shared pairs of the chain. The affected petals remain exposed.

At the equal-pressure reference, relative to the center of that fan put $X_k=z_k+z_{k+1}$. At a selected index change the spoke endpoint from $X_k$ to $T_k=2X_k/3$ and add two exterior vertices $L_k=2z_k,\ R_k=2z_{k+1}$. The added face has straight sides $L_kT_k,T_kR_k$ and the counterclockwise semicircle $L_kR_k$ about $X_k$. The incident ordinary outer arcs are shortened by $\pi/3$ each; the new ordinary turns are still positive. These are exactly the [nonconsecutive reference additions](../decorated-planar-flower-pressure-examples-1820/stability.md) after rotation and translation. Their wedges are entirely in the outward half plane of the corresponding fan: relative horizontal coordinate $\le0$ at the left end and $\ge0$ at the right end. Therefore the two added patches neither overlap nor affect the reference separation near any join.

## 2. A common enlarged pressure vector

Start at the singular matched parameters of the [chain pressure calculation](../flower-chain-product-pressure-multiplicity-1831/pressure.md) with parameter $e>0$ small. For each new label choose pressure $1+c e$ with different integers $c\in\{10,11,12,13\}$. These are distinct from all the old pressures for sufficiently small $e$, since all their old leading deficits are at least $-2$.

As in the [explicit addition argument](../decorated-planar-flower-pressure-examples-1820/theorem.md#1-adding-a-triangle-at-independently-prescribed-pressure), each new face $a$ with pressure $p_a$ has potential
$$
 h_a(X)=p_a\big(|X-O_a|^2-p_a^{-2}\big)/2.
$$
Its center is the nearby intersection obtained by imposing
$$
 |O_a-O_j|^2=p_a^{-2}+p_j^{-2}-(p_a p_j)^{-1}
$$
for the two old neighbors. These equations have independent gradients at the reference equilateral triangle. Each new junction is the nearby transverse intersection of the corresponding two potential differences. The directed exterior arc of the new bubble is taken continuously through a semicircle, not forced to be a minor arc. The old supporting circles and central faces are unchanged. The star and its ordered neighbors are unaffected at all joins: the new vertices lie on other spokes and other outer arcs, not on the five internal edges or the exterior arcs of a shared label. Hence the small contact turns at the joins remain exactly those of the undecorated chain. All other separation and orientation checks are local to the nondegenerate reference additions. No interaction is created with the opposite end of the chain.

By the [corrected end-module certificate](certificate.md), for sufficiently small positive $e$ the resulting equilibrium and nearby ones are strictly stable. Fix this $e$ first. In a neighborhood of the matched chain the same additions persist, with all new pressures varying independently in an open box about their chosen values. The [product construction](../flower-chain-product-pressure-multiplicity-1831/theorem.md) now gives $5^r$ solutions lying in this one neighborhood, all with the same old pressure vector. Use the **same** added pressures for all of them; disjoint pressure ranges about the finitely many distinct entries can be imposed by shrinking neighborhoods. Since no central potential or central pressure changes at an addition, the different intrinsic $D$ tuples still distinguish the solutions. The old and added pressure sets give an open subset of the enlarged pressure space. The [upper bound](theorem.md) matches this lower example because the number of interior faces is still exactly $r$.
