# Strict stability of a six-petal flower with up to three triangular additions

This note proves a fixed-area second-variation assertion, not a pressure multiplicity result. All the reference configurations here have pressure 1 on every bounded face and 0 outside. All tensions are 1. Stability allows arbitrary compatible edge velocities, not just variations through circular arcs.

## 1. Five reference networks

Identify the plane with $\mathbb C$, writing $J$ for counterclockwise rotation through $\pi/2$. Use indices modulo six and let
$$
 z_j=e^{ij\pi/3},\quad X_j=z_j+z_{j+1},\quad I_j=X_j/3 .
$$
Start from the [reference flower at $x=1/3$](../stable-planar-flowers-noninjective-pressure-coordinates-1792/theorem.md). Face 6 is the central hexagon, petals are $j=0,\dots,5$, and a new triangular face may be added at each outer vertex $X_j$ for $j$ in a set $S$ of nonconsecutive indices. Up to cyclic permutation and reflection the possibilities are
$$
 S=\varnothing,\ \{0\},\ \{0,2\},\ \{0,3\},\ \{0,2,4\}.
$$

**Theorem.** Each network specified below is an embedded equilibrium, strictly stable at its own fixed individual areas. Strict stability persists in a neighborhood among equilibria of that labelled topology, including when a semicircle becomes a major arc.

Define three points $T_j,L_j,R_j$ for each index. If $j\notin S$ all three names denote $X_j$; if $j\in S$ use
$$
 T_j=2X_j/3,\qquad L_j=2z_j,\qquad R_j=2z_{j+1}.
$$
The central edges $I_{j-1}I_j$ and spokes $T_j I_j$ are straight. The petal $j$ has counterclockwise unit-radius outer arc from $R_{j-1}$ to $L_j$ about $z_j$, of turn $(2-\mathbf 1_{j-1\in S}-\mathbf 1_{j\in S})\pi/3$. For each $j\in S$ add straight edges $L_jT_j$ and $T_jR_j$ and a counterclockwise semicircle from $L_j$ to $R_j$ about $X_j$.

Here are direct checks of the geometry. Give the bounded faces centers $0,z_j,X_j$ for the center, petals and added triangles respectively. Adjacent centers have distance 1. Every straight edge is on their perpendicular bisector with the correct oriented right unit normal equal to right center minus left center. Each outer arc has right normal equal to position minus center. At each triple junction the outgoing normals telescope, hence the three unit normals meet at $120^\circ$.

To see the embedding, the additions are in the disjoint angular wedges from $z_j$ to $z_{j+1}$ for $j\in S$. In each such wedge the old petal arcs are removed as far as $L_j,R_j$, and the spoke is shortened to $T_j$. In the direction $X_j/\sqrt3$, the semicircle has projection at least $\sqrt3$, with equality just at $L_j,R_j$; its angular deviations from this direction have absolute value at most $\pi/6$ since its transverse displacement from $X_j$ is at most 1. The two new straight edges are in opposite half wedges with projection between $2/\sqrt3$ and $\sqrt3$, meeting at $T_j$. The shortened spoke is on the bisector with smaller projection, and the central hexagon lies at radius at most $1/\sqrt3$. Thus the only contacts are the specified ones.

## 2. Reduction retaining the semicircles

On an oriented edge let $u,w$ be the normal and tangential velocity, with right normal $n=-J\tau$ for tangent $\tau$. The endpoint values are the projections of one vector at each vertex. With $\kappa$ the signed turning rate, the [stationary second variation](../stable-planar-flowers-noninjective-pressure-coordinates-1792/stability.md) of perimeter minus pressure times area is
$$
 Q=\sum_e\left(\int_e (|u'|^2-\kappa^2 u^2)\,ds-\kappa[uw]_{\rm start}^{\rm end}\right).
$$
On each edge retain the endpoint normal values $U,V$ and the integral $m=\int u$. The area derivative for each bounded face is the sum of $m$ with signs $+$ when it is the left face and $-$ when right.

For given data, the minimum $E$ of the integral term is attained at the solution of $-u''-\kappa^2u=$ constant with those endpoints and integral. Indeed on functions with zero endpoints and zero integral the form is strictly positive for $|\kappa|l<2\pi$ with $l$ the length: regard such a function as periodic and use the mean-zero circle inequality $\int|u'|^2\ge (2\pi/l)^2\int u^2$. Integration by parts gives orthogonality to the stated solution. Existence and uniqueness follow as well from the linear ordinary differential equation: among solutions with arbitrary constant on the right the three linear data have zero kernel by the same argument. This also proves that $E$ depends continuously on the curvature and length near the reference values by solving an invertible three-dimensional linear system, including at zero curvature and at a semicircle. Arbitrary endpoint and integral data can be assigned independently on each edge once the common vertex vectors are fixed.

For a straight interval and for a counterclockwise unit-radius arc of turn $\ell<\pi$ respectively, the [interval formulas](../stable-planar-flowers-noninjective-pressure-coordinates-1792/stability.md#2-scalar-interval-elimination) give
$$
 \begin{aligned}
 E&=(U-V)^2/l+12(m-l(U+V)/2)^2/l^3,\\
 E&=\frac{\cos\ell\,(U^2+V^2)-2UV}{\sin\ell}+
 \frac{(m-\tan(\ell/2)(U+V))^2}{2\tan(\ell/2)-\ell}.
 \end{aligned}
$$
For a semicircle the free-integral formula is singular. Instead solve directly:
$$
 u(s)=\tfrac12(U-V)\cos s+\left(\tfrac m2-\tfrac{\pi}{4}(U+V)\right)\sin s+\tfrac12(U+V).
$$
Integration by parts gives
$$
 E=\tfrac{\pi}{4}(U+V)^2-m(U+V).
 \tag{1}
$$

## 3. Rational certificate

Use coordinates $(x,y)$ representing physical $(x,\sqrt3 y)$ for positions, normals and vertex velocities. Put $m=\sqrt3\,\mu$ and multiply $Q$ by $\sqrt3$. For a vertex velocity $(a,b)$ and normal $(g,h)$ in these coordinates,
$$
 u=ga+3hb,\qquad w=\sqrt3(-ha+gb).
$$
The central and spoke edges are oriented in the order given in §1, with faces $(6,j)$ and $(j,j+1)$ respectively on their left and right. For an added face $a$ at $j$, orient $L_jT_j,T_jR_j$ as written, with faces $(j,a),(j+1,a)$. Orient every exterior arc positively with its bounded face on the left.

All vector coordinates used above are rational in this convention. Write $\lambda=\pi/\sqrt3$. If the straight edge has length $\sqrt3\,d$, then $d=1/3$ or $2/3$ and
$$
 \sqrt3\, E=(U-V)^2/d+4(\mu-d(U+V)/2)^2/d^3 .
$$
For turn $k\pi/3$ with $k=1,2$ put $t=1/3,1$ respectively; the scaled integral terms are
$$
 \sqrt3\, E=(-1)^{k+1}(U^2+V^2)-4UV+
 \frac{3(\mu-t(U+V))^2}{2t-k\lambda/3}.
$$
For $k=3$ use (1) to get $3\lambda(U+V)^2/4-3\mu(U+V)$. Every denominator displayed is positive at the true $\lambda$: $\tan(\ell/2)>\ell/2$ for the short arcs. These expressions do not increase when $\lambda$ is replaced by $9/5<\pi/\sqrt3$ (for example $\pi>3.14,\ \sqrt3<1.74$). Endpoint terms are unchanged. We thus have a rational **lower bound**.

The [exact checker](check.py) builds this weakened symmetric matrix on the two velocity coordinates per vertex and one $\mu$ per edge. It eliminates one integral per area equation by substitution. In the remaining matrix each strictly positive diagonal pivot $H_{ii}$ splits off a positive square, leaving the matrix with entries $H_{jk}-H_{ji}H_{ik}/H_{ii}$ on the other indices. The final residual must be identically zero; the entire calculation uses rational arithmetic. The [replay](replay.txt) is reproduced with `python3 -IB check.py` using only the standard library, assertions enabled.

| Added positions | Bounded faces | Scalar data | Area rank | Positive pivots | Nullity |
| --- | ---: | ---: | ---: | ---: | ---: |
| none | 7 | 42 | 7 | 32 | 3 |
| 0 | 8 | 49 | 8 | 38 | 3 |
| 0, 2 | 9 | 56 | 9 | 44 | 3 |
| 0, 3 | 9 | 56 | 9 | 44 | 3 |
| 0, 2, 4 | 10 | 63 | 10 | 50 | 3 |

The true constrained form is therefore nonnegative with nullity at most three, since discarded zero-data interval fields are strictly positive and the weakened reduced form has nullity three. The two translations and rotation are independent on the vertices and lie in the kernel by invariance. This proves strict positivity modulo rigid motion, on the full compatible $H^1$ normal-field space.

Finally the reduced matrix, including endpoint terms, varies continuously near each reference network by §2. Area constraints in the vertex-and-integral chart always have the same coefficients. On their kernel the positive eigenvalues stay positive and three independent rigid null directions persist at equilibria. The interval remainders stay strictly positive because all absolute turns remain below $2\pi$, not necessarily below $\pi$. Thus strict stability persists as stated.

**Scope.** This argument addresses only the specified networks and nearby equilibria, not global minimality or arbitrary sizes of a triangular addition. The supporting geometry is a special case of the classical [star–triangle equivalence](https://arxiv.org/pdf/cond-mat/0303509); the claim here concerns the constrained second variation.
