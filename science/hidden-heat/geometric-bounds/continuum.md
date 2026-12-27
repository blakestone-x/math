# Sharp conductivity sensitivity in a fixed solid cube

*Addendum to [Peak temperature under small changes of conductivity in three dimensions](README.md), 27 December 2026. AI-assisted working proof. Independent review and priority checks remain open.*

## 1. Result

Let $Q=(0,1)^3$ and let $u_a$ solve

$$
 -\operatorname{div}(a\nabla u_a)=1 \quad\text{in }Q,\qquad u_a\in H^1_0(Q).
$$

Write $M(a)=\operatorname{ess\,sup}_Q u_a$ and $\delta(a,b)=\|\log b-\log a\|_{L^\infty(Q)}$. All conductivities below are scalar.

**Theorem.** For all sufficiently large $\kappa$ there are smooth conductivities $a,b$ on the closed cube satisfying

$$
 1\le a\le b\le\kappa,\qquad
 0<\delta(a,b)\le \frac{C}{\sqrt{\log\kappa}},\qquad
 \frac{M(b)}{M(a)}\ge 1+c
$$

for absolute $c,C>0$. One may take $c=1/1000$ for sufficiently large $\kappa$. The two fields agree outside a ball of radius $C\kappa^{-1/512}$ about the center of the cube.

Thus increasing conductivity by a small relative amount in a shrinking region can raise the maximum by a fixed fraction. Both samples have the same exterior, full zero Dirichlet boundary, uniform volumetric heating and no volume loss. The material pattern changes with $\kappa$. We impose no equality of measurement data or bound on derivatives of the materials.

Together with Theorem 1 of the [main note](README.md), this gives

$$
 \sup_{\substack{a,b\in C^\infty(\overline Q)\\1\le a\le b\le\kappa,\ a\ne b}}
 \frac{\log M(b)-\log M(a)}{\delta(a,b)}
 \asymp \sqrt{\log\kappa}\qquad (\kappa\to\infty),
$$

where the supremum can be restricted to smooth ordered pairs with the stated support condition. This concerns the **intrinsic relative** distance. It does not give the same lower bound for a denominator measuring absolute conductivity change.

### Strategy

A tree calculation adapted from §7 of the main note gives a fixed fractional peak change. The geometric construction adapts the rooms and passages of the [thin-domain paper](../thin-domains/). We give the details here. In particular, the construction fills the entire cube with conducting, heat-generating material. A layer of low conductivity surrounds the rooms and passages. Selected columns through this layer connect the last rooms to the bottom of the cube. The rest of the cube has high conductivity. Planar routing gives a short straight path to an exterior face from every point of this last region. A level-set estimate controls the true peak in **all** regions, including the thin layer.

## 2. A tree with a localized change

Use a full binary tree of height $H$, with the root at depth zero. Each depth-$H$ vertex has one edge to ground. Take

$$
 i=\lfloor H/2\rfloor,\qquad k=\text{an odd integer nearest to }H/4,\qquad
 j=i-k,\qquad m=\lfloor H/100\rfloor .
$$

At each depth-$i$ vertex whose last $k$ steps from the root have a strict majority of left steps, attach by one edge a binary tree of $m$ new vertices filled in breadth-first order. Call these added trees decorations. A decoration starts with a single new child, so the largest number of children is three. For large $H$ all added vertices have depth less than $H$.

In the first network every edge has weight one. In the second, raise to $1+d$ the weights of the original left-child edges whose **child depths** belong to $\{j+1,\ldots,i\}$, with $d=100/\sqrt H$. Other edges, including grounds, stay unchanged. We take $H$ sufficiently large that $d\le1$. For either network let $L$ denote the grounded graph Laplacian,

$$
 (Lz)_v=\sum_{w\sim v} c_{vw}(z_v-z_w)+b_v z_v,
$$

where $b_v=1$ at depth $H$ and zero elsewhere. Every vertex has source one. Write $z=L^{-1}\mathbf 1$ and $m_G=\max_v z_v$.

**Tree estimate.** For the first and second networks respectively,

$$
 m_{G,0}=H+1+\frac m2,\qquad
 m_{G,1}\ge \frac{H+1+3m/4}{1+d}.
 \tag{1}
$$

The resulting lower bound for $m_{G,1}/m_{G,0}$ tends to $(1+3/400)/(1+1/200)=403/402$ as $H\to\infty$.

**Proof.** A decoration injects $m$ units at its base by flux balance. Inside, its temperature rises at most $4m$ above the base. Each edge carries its descendant count, and along a path these counts are bounded by $2m,m,m/2,\ldots$ by the height of the breadth-first tree.

In the first network without decorations the downward resistance to ground is one at every vertex by series and parallel reduction. For unit current injected at the root, the sum of potentials on each depth is one. Indeed the potential at each vertex equals the fraction of incoming root current there times its downward resistance. The current fractions sum to one at each depth. By symmetry of the inverse, the ordinary root temperature with a unit source at each vertex is $H+1$. The ordinary temperature drops by $1-2^{-l}$ on entering depth $l$, by radial balance.

Under unit root injection the independent fair choices of branches send half the current at depth $i$ through marked vertices. Thus their added sources contribute $m/2$ to the root temperature. This contribution is constant through depth $j$, since all depth-$j$ subtrees have the same decoration pattern and the contribution is harmonic above them. On all original vertices it is at most $m$, by comparison with adding $m$ at every depth-$i$ vertex. For that comparison, symmetry gives a constant value $m$ through depth $i$ and decreasing values below. Beyond depth $j$ the ordinary drop is at least $j/2$, greater than $5m$ for large $H$. This also controls the temperatures inside decorations and proves the first equality.

For the second network without decorations the downward resistances are still common within each depth, now between $1/(1+d)$ and one by comparison. At a changed split with child resistance $R$, the left-current fraction for unit root injection is

$$
 \frac{1+R}{1/(1+d)+1+2R}\ge \frac{2(1+d)}{4+3d}\ge \frac12+\frac d{14}.
$$

These probabilities depend on depth alone, so the current fractions describe independent choices along a ray. The chance of missing a strict majority is at most $49/(kd^2)$ by Chebyshev, which is below $1/4$ for large $H$. Potential at a vertex equals incoming current times downward resistance. Summing these potentials against the ordinary and added sources proves the second bound by symmetry of the inverse. $\square$

Let $n$ count the vertices including decorations and excluding ground. We have $2^H\le n\le 3\cdot 2^H$ for large $H$. We also use two crude bounds, valid for both trees,

$$
 0\le z_v\le n^2,\qquad z^{\mathsf T}Lz=\sum_v z_v\le n^3 .
 \tag{2}
$$

Indeed a path from a maximum to ground has at most $n$ edges. Cauchy–Schwarz along it gives $m_G^2\le n z^{\mathsf T}Lz\le n^2m_G$.

## 3. A planar arrangement inside a three-dimensional cube

Use the parameters

$$
 K=\kappa/2,\qquad H=\left\lfloor\frac{\log_2 K}{512}\right\rfloor,\qquad
 r=n^{-12},\qquad h=K^{-3/4},\qquad \ell=40 n^2r .
$$

Then $K\ge n^{256}$ eventually and $\log K\asymp\log n$. In particular $h/r^2\to0$. Work first in the cube

$$
 \Omega=(0,\ell)\times(-\ell/2,\ell/2)\times(-h,\ell-h).
$$

Coordinates are denoted by $(x,y,t)$ with $t$ vertical. A final similarity sends $\Omega$ to $Q$.

### Rooms

Fix an order on the children of each vertex. Number the vertices $v=1,\ldots,n$ by visiting each parent first and then each child's full subtree in the chosen order. Write

$$
 x_v=\ell/2+10vr,\qquad
 T_l=\ell/2+10r(H-1-l)\quad(0\le l<H),\qquad T_H=0.
$$

The room for a vertex at depth $l$ is the closed cube

$$
 [x_v,x_v+r]\times[-r/2,r/2]\times[T_l,T_l+r].
$$

The long final descent places all grounded rooms at the bottom while keeping the changed passages near the center. On each grounded room floor mark a centered square of side $r^{3/2}$. Denote their union by $\Gamma$.

### Passages

For the $p$-th child $w$ of $v$, $1\le p\le3$, start the centerline on the parent floor at $(x_v+pr/5,0,T_l)$. Descend vertically to height $T_l-(8-2p)r$, move horizontally to first coordinate $x_w+r/2$ and descend to the child roof. Call the total length $\lambda_e$. All centerlines are in $y=0$.

For two children of the same parent, the earlier child's horizontal segment is lower. It passes under the later child's initial vertical segment. The later child's horizontal segment passes above the earlier child's final descent. Different parents at the same depth have disjoint subtree index intervals. Different depths use different vertical bands, with intervening rooms. These observations and the slot spacing give clearance at least a fixed multiple of $r$ between unrelated parts. In particular, within one sibling group the initial segments are spaced by $r/5$, the horizontal segments by $2r$, and the final segments by at least $10r$.

At each of the two turns put a cube of side $w_e$ centered at the turn. Trim the straight runs by $w_e/2$ at each end meeting a turn cube, and give them square section of side $w_e$. Determine $w_e$ by

$$
 S_e=\lambda_e-2w_e,\qquad w_e^2=r^3 S_e .
 \tag{3}
$$

The positive root is unique. Since $c r\le\lambda_e\le C\ell$, we have $c r^2\le w_e\le C n r^2=o(r)$. The runs have positive length and there are no unintended intersections. Let $D$ be the interior of the union of all these closed boxes, including the rooms. We call $D$ the core.

Two elementary properties will be useful.

- The total passage volume including turns is at most $C n^5 r^5$ by (3) and $\ell=40n^2r$. The sum of the surface areas of the individual construction boxes is at most $C n r^2$, since a straight run has area at most $C(\ell w_e+w_e^2)\le C r^2$.
- The boundary of $D$ has uniform Lipschitz charts on scale $c r^2$. To see this, every width is at least $c r^2$, while distinct openings and unrelated portions are separated on scale $r$. At the smaller scale the only configurations are an ordinary box boundary, a square opening in a plane and a right-angled bend. Near an opening corner the solid is locally the union of a half-space and a perpendicular quadrant. A bend is an L-shaped prism. In each case the local solid is described by unions and intersections of coordinate half-spaces with a consistent inward sign for each active axis. Along the signed diagonal these give a graph by taking minima and maxima of affine functions of bounded slope. Shrinking the chart scale by a fixed factor handles points near edges and corners as well.

In particular the core has uniform exterior cones at this scale, and points of its closure at distance below a small multiple of $r^2$ can be joined inside the closure by paths of length at most a fixed multiple of their distance. The latter follows in a graph chart by first moving into the solid, then across, then back.

### Filling the rest of the cube

Write $D_h=\{x'\in\Omega:\operatorname{dist}_\infty(x',D)<h\}$ using the maximum-coordinate distance. Up to interfaces, set $S=D_h\setminus D$ and $B=\Omega\setminus D_h$. The layer $S$ has volume at most $C n r^2h$ by expanding the individual boxes by $h$ in all directions and using the area bound. Let $F$ be the union of the columns of height $h$ directly below the marked squares in $\Gamma$, down to the bottom boundary of $\Omega$. They belong to $S$.

The physical conductivity is $Kq$, with

| Region | $q$ |
|---|---|
| Rooms and exterior region $B$ | $1$ |
| Passage $e$, including turns | $c_e$ |
| Columns $F$ | $h$ |
| Remaining layer $S\setminus F$ | $K^{-1}$ |

These are scalar conductivities in $[1,\kappa]$ after multiplication by $K$. The second field exceeds the first only in the selected passages of §2. Throughout the cube the source is one. The only boundary condition is zero temperature on the outside of $\Omega$.

For the physical solution $u$ put $U=Ku$. Its equation is

$$
 E(U,v)=\int_\Omega v,\qquad
 E(f,v)=\int_\Omega q\nabla f\cdot\nabla v,\qquad v\in H^1_0(\Omega).
 \tag{4}
$$

Write $E(v)=E(v,v)$. Our goal is the absolute estimate

$$
 \left|\operatorname{ess\,sup}_\Omega U-m_G\right|\le C n^{-2}.
 \tag{5}
$$

## 4. Estimates for the exterior and the core

We use $C$ for positive absolute constants whose values may change between inequalities. All estimates hold in both networks.

### Exterior control

For every $v\in H^1_0(\Omega)$,

$$
 \int_{\Omega\setminus D} v^2\le C(\ell^2+Kh^2)E(v)\le C\ell^2 E(v).
 \tag{6}
$$

Indeed each construction box is centered in the transverse coordinate $y$. At fixed $x,t$ the slice of $D_h$ is empty or an interval centered at zero. Every point of $B$ therefore has a straight path in $B$ along the transverse line to one of the cube faces. Applying the one-dimensional zero-endpoint estimate on these intervals gives $\int_B v^2\le \ell^2\int_B|\nabla v|^2$.

For the thin layer extend $v$ by zero outside $\Omega$. Cover $S$ by grid cubes of side $h$ meeting it. Each such cube is within $C h$ of a core boundary point. The exterior cone there contains a ball of radius $4h$ within a fixed enlargement of the grid cube, since $h=o(r^2)$. The concentric ball of radius $h$ lies outside the entire maximum-coordinate $h$-neighborhood of $D$. This ball may cross the outer boundary. Poincaré on the enlarged cube, controlling the constant part by the mean on that ball, gives

$$
 \int_S v^2\le C h^2\int_\Omega|\nabla v|^2+C\int_B v^2 .
$$

Here the enlarged cubes have bounded overlap and the extended function vanishes on the portion of each ball outside $\Omega$. Since $q\ge K^{-1}$ and $Kh^2=K^{-1/2}\le\ell^2$ for large $n$, (6) follows.

### Contact control

The trace on each marked square has a zero-temperature endpoint a distance $h$ below it. Cauchy–Schwarz on vertical lines gives $\int_\Gamma v^2\le h\int_F|\nabla v|^2$. Define the auxiliary core form

$$
 E_D(f,v)=\int_D q\nabla f\cdot\nabla v+\int_\Gamma fv,\qquad
 N_D(v)^2=r^{-3} E_D(v,v).
$$

Then $E_D(v,v)\le E(v)$ for restrictions of $H^1_0(\Omega)$ functions. The surface term is used in the proof only. No internal boundary conditions are imposed in (4).

### Means and interface errors

For $v\in H^1(D)$ write $P_v$ for the vector of its room means. A square opening of side $a$ in a room face has mean differing from the room mean by at most

$$
 C a^{-1/2}\|\nabla v\|_{L^2(\mathrm{room})}.
$$

This follows from the trace inequality into $L^4$ on the face and Poincaré after subtraction of the room mean. The estimate is scale invariant in dimension three apart from the displayed factor. It also applies between a turn cube and one of its whole faces. For $a=w_e$ or $r^{3/2}$ every such error is at most $C\sqrt r\,N_D(v)$. At a grounded room the absolute marked-square mean is bounded by $N_D(v)$.

On a straight run of length $s$ the change of cross-sectional means between any two sections is at most

$$
 \frac{\sqrt s}{w_e}\|\nabla v\|_{L^2(\mathrm{run})}\le N_D(v)
$$

by (3). Following at most $n$ edges to a ground now shows that the absolute values of all room, turn and cross-sectional means are at most $C n N_D(v)$. This includes the means on boxes obtained by cutting a run transversely into shorter runs.

## 5. Comparison with the finite solution

Define $W$ on $D$ by putting $z_v$ in room $v$, interpolating linearly in cumulative straight length along each edge, and holding the value constant in the turn cubes. In particular $0\le W\le m_G$. By construction,

$$
 N_D(W)^2=z^{\mathsf T}L z\le n^3 .
 \tag{7}
$$

For $v\in H^1(D)$ direct integration of the constant axial derivatives gives

$$
 \left| r^{-3}E_D(W,v)-z^{\mathsf T}L P_v\right|
 \le C n^3\sqrt r\,N_D(v).
$$

In fact a straight run oriented from parent to child contributes, after dividing by $r^3$, the product of $c_e(z_{\rm child}-z_{\rm parent})$ and the change in section means. The coefficient is exact because $w_e^2/S_e=r^3$. Summing along a passage leaves only the opening and turn discrepancies of §4. The contact term gives the grounded-room contributions with the same error bound. There are $O(n)$ terms with coefficients $O(n^2)$ by (2).

The identity $Lz=\mathbf 1$ gives $z^{\mathsf T}L P_v=r^{-3}\int_{\rm rooms}v$. In the passages the mean bounds of §4 and the volume bound give $r^{-3}|\int_{\rm passages}v|\le C n^6 r^2 N_D(v)$. Consequently

$$
 \left|E_D(W,v)-\int_D v\right|
 \le C r^3 (n^3\sqrt r+n^6 r^2)N_D(v).
 \tag{8}
$$

### Extension through the layer

The lift $W$ has Euclidean Lipschitz constant at most $C n^2/r^2$ on $\overline D$. Its piecewise gradients are bounded by $C n^2/r$ since $S_e\gtrsim r$. Use the short paths of §3 for nearby points, and the bound $0\le W\le n^2$ otherwise. Extend the lift constantly down the columns to the bottom. This preserves the Lipschitz bound by projecting points below $t=0$ back to that plane. Extend these prescribed values to all of space with the same Lipschitz constant, for example by taking the infimum of the prescribed values plus the Lipschitz constant times distance. Clip to $[0,n^2]$.

Multiply the extension by $(1-\operatorname{dist}_\infty(\cdot,D)/h)_+$ and still denote it by $W$. It vanishes on the cube boundary, equals the original lift in $D$, and in a column below room $v$ is exactly $z_v(t+h)/h$. Thus for every $v'\in H^1_0(\Omega)$,

$$
 \int_F h\nabla W\cdot\nabla v'=\int_\Gamma Wv'.
$$

In the passive part of the layer, $|\nabla W|\le Cn^2/h$ since $h=o(r^2)$. Hence

$$
 \int_{S\setminus F} K^{-1}|\nabla W|^2
 \le C\frac{n^5r^2}{Kh}.
 \tag{9}
$$

The lift vanishes throughout $B$.

### Error in energy

Put $N(v)=r^{-3/2}E(v)^{1/2}$. Equation (6) controls the omitted source by

$$
 \left|\int_{\Omega\setminus D}v\right|
 \le C\ell^{5/2} E(v)^{1/2}.
$$

For every test function the column identity gives exactly

$$
 E(U-W,v)=\left(\int_D v-E_D(W,v)\right)
 +\int_{\Omega\setminus D}v
 -\int_{S\setminus F}K^{-1}\nabla W\cdot\nabla v .
$$

Use (8), the exterior source bound, Cauchy–Schwarz in (9) and $N_D(v)\le N(v)$. Testing by $U-W$ and normalizing by $r^3$ gives

$$
 \begin{aligned}
 N(U-W)
 &\le C\left(n^3\sqrt r+n^6r^2+
 \frac{n^{5/2}}{\sqrt{rKh}}+\frac{\ell^{5/2}}{r^{3/2}}\right)\\
 &\le C n^{-3}.
 \end{aligned}
 \tag{10}
$$

For clarity the four terms are $n^{-3}, n^{-18}, n^{17/2}K^{-1/8}$ and $40^{5/2}n^{-7}$. In particular the volume source outside the core is included.

## 6. Controlling the peak in every material

Equation (10) and the mean estimates imply that on each room, turn or transversely cut run the mean of $U-W$ has absolute value at most $C n^{-2}$. The room realizing $m_G$ therefore gives the lower bound in (5). The converse requires excluding hotter spikes in small regions.

Partition each straight run into boxes with lengths in $[w_e,2w_e]$, leaving the rooms and turns whole. All these core boxes have bounded aspect ratio and volume at least $c r^6$. By (7) and (10),

$$
 \|\nabla U\|_{L^2(D)}\le C n^{3/2}r^{3/2}.
$$

On any core box the $L^6$ norm of the deviation from its mean is bounded by $C$ times the $L^2$ gradient there by Sobolev–Poincaré and scaling. Dividing by the sixth root of the box volume gives at most $C n^{3/2}\sqrt r=C n^{-9/2}$. The mean is at most $m_G+C n^{-2}$, so for

$$
 s_0=m_G+C_0n^{-2}
$$

with $C_0$ sufficiently large, at least half of each box has $U\le s_0$.

For $s\ge s_0$ take $v=(U-s)_+$. The half-box zero sets give $\|v\|_{6,D}^2\le C E(v)$ by Sobolev–Poincaré on each box and summing squared estimates. On the rest of the cube (6) gives $\|v\|_{2,\Omega\setminus D}^2\le C\ell^2 E(v)$. Define

$$
 F_D(s)=|\{U>s\}\cap D|,\qquad
 F_o(s)=|\{U>s\}\setminus D|,\qquad
 Y(s)=F_D(s)^{1/3}+\ell^{-2}F_o(s).
$$

Equation (4) and Hölder yield

$$
 E(v)=\int_\Omega v
 \le C\big(F_D(s)^{5/6}+\ell F_o(s)^{1/2}\big) E(v)^{1/2}.
$$

On $\{U>s+x\}$ the function $v$ exceeds $x$. The same two norm estimates therefore give, for every $x>0$,

$$
 x^2Y(s+x)\le C E(v)
 \le C'\big(Y(s)^5+\ell^4Y(s)\big).
 \tag{11}
$$

The initial value satisfies $Y(s_0)\le 2\ell$ by the volume of the entire cube. Choose $x=C_1\ell^2$ with a sufficiently large absolute constant. Monotonicity and (11) imply $Y(s+x)\le Y(s)/2$ throughout this range. After $J=\lceil4\log_2 K\rceil$ steps the total superlevel volume at $s_*=s_0+Jx$ is at most $2K^{-4}$, since it is at most $Y(s_*)^3+\ell^2Y(s_*)$ and $2\ell<1$ for large $n$.

Finally the zero-boundary Sobolev inequality and $q\ge K^{-1}$ give for any $s\ge0$, with $F(s)=|\{U>s\}|$,

$$
 \|(U-s)_+\|_6\le CK F(s)^{5/6},\qquad
 F(s+y)\le (CK/y)^6 F(s)^5.
$$

It follows that $\operatorname{ess\,sup} U\le s+ C'K F(s)^{2/3}$. Indeed use successive levels $s+C'K F(s)^{2/3}(1-2^{-l})$ and induct that the superlevel volumes are at most $2^{-2l}F(s)$ for $C'$ large. The case $F(s)=0$ is immediate. Applying this at $s_*$ finishes (5), since $Jx=O(\ell^2\log K)=o(n^{-2})$ and $K(K^{-4})^{2/3}=K^{-5/3}$.

## 7. Return to the unit cube

By (1) and (5) the ratio of the second physical peak to the first on $\Omega$ has lower limit at least $403/402>1+1/1000$. The common factor $K$ cancels. Under the similarity $x'=x_0+\ell x$ from $Q$ to $\Omega$, the unit-source solution is $\ell^{-2}u(x_0+\ell x)$ on $Q$. This preserves the ratio and the intrinsic distance, which is $\log(1+d)=O((\log\kappa)^{-1/2})$.

Only the original left edges entering depths $j+1$ through $i$ have changed. Both ends of each such edge are strictly above the long final descent. The changed passages are within distance $Cnr$ of the center of $\Omega$. After rescaling they are within radius $C/n\le C'\kappa^{-1/512}$ of the center of $Q$.

The resulting coefficients are piecewise constant. For each fixed $\kappa$, extend both by the same constant in $[1,\kappa]$ off the cube and convolve with a common smooth, nonnegative, compactly supported approximation to the identity. This preserves the inequalities $1\le a\le b\le (1+d)a$ and $b\le\kappa$. Taking kernel radius at most $1/n$ preserves the support bound with an enlarged absolute constant. The solutions converge in $H^1_0$ by testing the difference of the equations with the difference of solutions and using dominated convergence on the limiting gradient. Their peaks converge as well. For a threshold above the limiting peak the superlevel volumes tend to zero by $L^2$ convergence, and the last truncation estimate of §6 bounds any excess by a constant times the two-thirds power of that volume. The lower limit follows from convergence in measure. Thus for each sufficiently large $\kappa$ one may choose the smoothing radius small enough to keep the ratio above $1+1/1000$. This proves the theorem. $\square$

### Arbitrarily small changes at fixed large ellipticity

Let the admissible pairs be smooth and ordered, with the support condition above. Uniformly for sufficiently large $\kappa$ and every $0<\eta\le1/\sqrt{\log\kappa}$,

$$
 \sup_{\delta(a,b)\le\eta}\big(\log M(b)-\log M(a)\big)
 \asymp \eta\sqrt{\log\kappa}.
$$

The upper bound is Theorem 1 of the main note. For the lower bound, take the pair furnished by the construction. Along $a_s=a^{1-s}b^s$ divide $[0,1]$ into $m=\lceil\delta(a,b)/\eta\rceil$ equal intervals. At least one interval has log-peak increment at least $\log(1+c)/m$, by telescoping. Its intrinsic length is $\delta(a,b)/m\le\eta$. Since $m\le1+C/(\eta\sqrt{\log\kappa})$, this proves the lower bound. All interval endpoints satisfy the smoothness, ordering and support requirements. This argument needs no differentiability of a maximizing location.

### Scope

The lower bound is a worst-case statement for unconstrained scalar materials in a fixed cube. The geometric complexity is in the coefficients. In particular, the smooth approximations need no common regularity scale as $\kappa$ grows. The estimates address the peak ratio under uniform steady heating, with no conclusion about matching transient data. The large powers in the construction are convenient for separating error terms and give no useful fabrication threshold.
