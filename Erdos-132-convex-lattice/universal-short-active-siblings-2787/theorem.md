# Short active chords in any planar diameter forest

Let a finite set of distinct planar sites have its two largest distances normalized to $D>1$ and $1$, and minimum $m$. Suppose the original diameter graph is a forest. Call a site active if it has an original diameter mate, and set
$$
 \sigma=D-1,\qquad p=D^2-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3w.
$$

**Theorem A (no upper bound on $D$).** Every pair of active sites at distance at most $w$ consists of two true degree-one leaves with the same diameter mate. This includes equality at $w$. If $w<\sqrt2 m$, then there are at most $\sum_v(f_v-1)_+$ such pairs, where $f_v$ is the number of original true leaves adjacent to $v$.

**Theorem B (local equality bookkeeping).** If $m=\sigma$ and $D^2<D+1$, any minimum pair between a leaf and a diameter-isolate is its unique radial point on the original diameter segment, and this isolate has exactly one unit partner, the leaf's original mate. No such isolate pays two mixed minimum pairs. In a fan of $f\ge1$ original true leaves, the total of sibling minimum pairs and mixed minimum pairs with a leaf in that fan is at most $f-1+\lceil f/2\rceil$.

No order, palette, cut or richness hypothesis is used. Theorems A and B do not themselves assert two rare distances.

## 1. Compare actual mate sets

Let distinct active sites be $A=(0,0),B=(\ell,0)$ with $\ell\le w$. If a diameter mate $C$ of $A$ is not a mate of $B$, then $BC\le1$ and subtraction of squares gives
$$
                C_x\ge \ell/2+p/(2\ell).
$$
If there were also a mate $C'$ exclusive to $B$, then $C'_x\le\ell/2-p/(2\ell)$, so $CC'\ge p/\ell\ge w+\sqrt3>D$. The last inequality follows by squaring, since $(w+\sqrt3)^2-D^2=2+\sqrt3w>0$. Thus the two nonempty mate sets are nested. In particular they share a mate $X$.

If $A$ has an additional mate $C$ not shared by $B$ (exchange $A,B$ for the other case), then both $X,C$ are on the radius-$D$ circle about $A$, with $X_x=\ell/2$, and $C_x\ge g(\ell):=\ell/2+p/(2\ell)$. If $g(\ell)>D$ this is already impossible. Otherwise $0<X_x<C_x\le D$. The minor angle between their rays from $A$ is at least the difference of their absolute polar angles. It is therefore at least
$$
            \arccos\big(\ell/(2D)\big)-\arccos\big(g(\ell)/D\big).
$$
On $0<\ell\le w<\sqrt p$, $g$ decreases, so this lower bound is minimized at $\ell=w$ (on the feasible domain). At that endpoint the comparison vectors of the same sign are
$$
            X_0=(w/2,1+\sqrt3w/2),\qquad C_0=(w+\sqrt3/2,1/2).
$$
Both have length $D$, and $X_0\cdot C_0=D^2/2$, by $p=w^2+\sqrt3w$. Thus the angle is at least $60^\circ$ and $XC\ge D$. Strict inequality is impossible; equality gives a diameter triangle $AXC$, also impossible. Hence the two mate sets coincide. Two shared mates would make a four-cycle, so both $A,B$ are true leaves with the same pivot.

The diameter mates of a pivot lie on a single arc of width at most $60^\circ$: pairwise minor angles are at most $60^\circ$ by the diameter bound, so lifting around one ray gives extreme separation at most $120^\circ<180^\circ$, hence at most $60^\circ$. Skipping a true leaf between two leaves on this arc makes their chord at least $2m\sqrt{1-m^2/(4D^2)}\ge\sqrt3m$. To see this, each of the two subchords is at least $m$, and chord length is increasing for angular separation up to the full fan width; use twice the minimal half-angle. This proves the consecutive-leaf count under $w<\sqrt2m$.

## 2. Radial equality

Suppose $m=\sigma$ and $AY=m$ with $A$ active and $Y$ inactive. Every original diameter mate $C$ of $A$ gives $CY\ge D-m=1$, and $CY\le1$ by inactivity. Equality in the triangle inequality forces $Y$ on the segment $AC$, one unit from $C$. Thus $C$ is unique (all mates would be the same point on that ray). For a different unit partner $Z$ of $Y$, put $A=0,Y=(\sigma,0),C=(D,0)$ and write $Z=Y+v$, $|v|=1$. Since $Z$ is not the unique diameter mate of $A$, $AZ\le1$ and $v_x\le-\sigma/2$. Consequently
$$
                 CZ^2=2-2v_x\ge2+\sigma=D+1>D^2,
$$
a contradiction. This proves the sole support, including the absence of a cut partner. The affine map $Y=C+(A-C)/D$ is injective for fixed $C$, so no isolate pays two mixed minimum pairs.

Since $\sigma<w$, all active minimum pairs were classified in A. Within one true leaf fan they form a subgraph of the path of consecutive leaves. Any leaves paying a mixed minimum are independent in this graph: for a sibling minimum pair $AB$, the two radial points toward the same pivot would be separated by $AB/D<m$. If the graph of sibling minimum pairs has $k$ edges on the $f$ leaves and independence number $\alpha$, the total charge is at most $k+\alpha$. Adding a missing consecutive edge increases $k$ by one and decreases $\alpha$ by at most one. Complete the path on the $f$ leaves; its value is $f-1+\lceil f/2\rceil$, proving B.

This is an elementary comparison on original sites. The related [2106 §1][precedent] uses a short active-neighbor comparison in a bounded-diameter minimum theorem; we do not apply its global theorem or its diameter bound here. No priority claim is made.

[precedent]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md#1-the-active-minimum-test
