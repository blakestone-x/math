# A local increase of conductivity can raise the peak, even arbitrarily close to uniform

**27 December 2026 · Proposed analytic proof.** In the unit ball, a reversal at small contrast $\varepsilon$ requires conductivity gradients of size $\exp(\Theta(1/\varepsilon))$. The [separate high-contrast construction](continuum.md) is quantitative in the large-contrast limit. Neither construction requires agreement of boundary data.

## 1. The question and result

Take any bounded open convex body $\Omega\subset\mathbb R^d$ with $d\ge2$. The unit ball and the unit cube are examples. For a positive scalar conductivity $k$, let $u_k$ solve

$$
 -\operatorname{div}(k\nabla u_k)=1,\qquad
 u_k\in H^1_0(\Omega).
$$

Write $M(k)=\max u_k$ and $I(k)=\int_\Omega u_k$. Increasing conductivity can only lower $I$ by energy comparison. What happens to the worst temperature?

**Theorem.** For every $\varepsilon>0$ there is a real analytic background $k$ on a neighborhood of the closed body, and a nonnegative smooth bump $b$ with $\|b\|_\infty=1$ supported in an arbitrarily small interior ball, such that for all sufficiently small $t>0$,

$$
 1< k\le k+tb<1+\varepsilon,\qquad
 M(k+tb)\ge M(k)+c t,\qquad
 I(k+tb)\le I(k)-c t
$$

for some $c>0$. The ball can be chosen away from a specified hottest point of this background. In fact the temperature at that point increases. One can also take both conductivities analytic if exact localization of their difference is dropped.

Thus a higher peak and a lower spatial mean are compatible with a pointwise improvement, homogeneous generation and a fully cooled exterior. The background may depend on $\varepsilon$. This does not assert an increase starting at the constant material. The constant $c$ need not be uniform in $\varepsilon$ or the bump radius.

## 2. Producing two separated hot regions

Let $u_0$ denote the solution for conductivity one, and center coordinates at an interior maximizer. For a convex bounded body this function is Lipschitz. Indeed at distance $s$ to the boundary it is bounded above by $Ds/2$, by comparison with the one-dimensional torsion function in a supporting slab of width $D=\operatorname{diam}\Omega$. Take a supporting hyperplane at a closest boundary point. Its distance to the given point is $s$ by the interior ball there of radius $s$. The interior gradient estimate on a ball of radius $s/2$ then bounds $|\nabla u_0|$ by $C_d D$. Equivalently, subtract a quadratic particular solution and use the interior harmonic gradient estimate. The function vanishes continuously on the boundary and is smooth inside.

Write coordinates $(y,z)\in\mathbb R^{d-1}\times\mathbb R$, $r^2=|y|^2+z^2$, and $P=z^2-|y|^2/(d-1)$. Choose a closed ball of radius $R$ inside the body, centered at our maximum. Let $\chi$ be a smooth nondecreasing cutoff, zero on $(-\infty,0]$ and one on $[1,\infty)$. Put

$$
 A(s)=\chi(s/L),\qquad v=u_0+P\,A(\log(R/r)).
$$

At the origin extend the added term as the polynomial $P$ in a neighborhood. The polynomial is homogeneous harmonic of degree two. With primes denoting derivatives in $s$, the residual satisfies

$$
 \Delta v+1=\frac{P}{r^2}\big(A''-(d+2)A'\big).
$$

For any $0<\eta<1/2$, choosing $L$ large gives $|\Delta v+1|\le\eta$. The function remains positive inside by the maximum principle, is smooth there and is Lipschitz up to the boundary. On the central plane $z=0$ it is at most $m=\max u_0$. Along the vertical axis near zero, $v(0,z)>m$ for both signs of $z$. Indeed the Hessian of $u_0$ at its maximum is negative semidefinite with trace $-1$, so $\partial_{zz}u_0\ge-1$, while $\partial_{zz}P=2$. These strict inequalities at two fixed points persist under small uniform changes.

## 3. Realizing the target by a conductor

Use the forward flow $\dot X_s=\nabla v(X_s)$, $X_0=x$. It exists for every $s\ge0$ at each interior point. Along the flow $v$ is nondecreasing, and its positive superlevel sets are compactly contained in the body. The Jacobian $J_s(x)$ and the coefficient $a$ defined by

$$
 J_s(x)=\exp\left(\int_0^s\Delta v(X_\ell(x))\,d\ell\right),
 \qquad a(x)=\int_0^\infty J_s(x)\,ds
$$

satisfy

$$
 (1+\eta)^{-1}\le a(x)\le(1-\eta)^{-1},\qquad
 a(X_h(x))J_h(x)=a(x)-\int_0^h J_s(x)\,ds .
$$

The flow identity proves $-\operatorname{div}(a\nabla v)=1$ in the weak sense, including at critical points. For a compactly supported smooth test function $\psi$, integrate the identity times $\psi(x)$. For small $h$ the term on the left becomes $\int a(y)\psi(X_{-h}(y))\,dy$ after the change of variables, extending by zero away from a compact neighborhood of the support. Differentiating at zero gives $\int a\nabla v\cdot\nabla\psi=\int\psi$. Only a local backward flow on that neighborhood is used. Bounded convergence also gives continuity of $a$ in the interior.

Fix $\eta$ small enough that $(1+\eta)/(1-\eta)<1+\varepsilon$.

## 4. Passing to an analytic background

Extend $a$ by one off the body and convolve with Gaussian approximate identities, giving analytic $a_j$ with the same bounds. The solutions $u_{a_j}$ tend uniformly to $v$. Here is a direct argument. The difference $w_j=u_{a_j}-v$ solves a zero-boundary divergence-form equation with vector forcing $F_j=(a_j-a)\nabla v$. For $p=2d+2$ this tends to zero in $L^p$ by dominated convergence.

To see the uniform estimate, test with $(w_j-s)_+$ for $s\ge0$ and apply Sobolev with exponent $q=2d/(d-2)$ for $d>2$, or $q=6$ for $d=2$. Writing $E_s=\{w_j>s\}$ gives

$$
 h |E_{s+h}|^{1/q}\le C \|F_j\|_p |E_s|^{1/2-1/p}.
$$

Since $q(1/2-1/p)>1$, iteration bounds the supremum by $C_\Omega\|F_j\|_p$. In detail, use levels $s_i=B(1-2^{-i})$, $\alpha=q(1/2-1/p)$ and choose $\ell>q/(\alpha-1)$. Substitution proves $|E_{s_i}|\le|\Omega|2^{-\ell i}$ by induction when $B$ is a sufficiently large fixed multiple of $\|F_j\|_p$. Apply the same bound to $-w_j$.

Select a large $j$ and a constant $\lambda$ strictly between $1+\eta$ and $(1-\eta)(1+\varepsilon)$. Put $k=\lambda a_j$, so $1<k<1+\varepsilon$ with a positive margin. The solution $u=u_k=u_{a_j}/\lambda$ still has a level $s>0$ whose superlevel set meets both open half-spaces and misses the plane by a strict gap in temperature. Smooth elliptic regularity gives interior analyticity. The solution is continuous up to the boundary with value zero, for example by the exterior cone condition. Thus the closed superlevel set is compact in the interior.

## 5. A sign test at a hottest point

Fix any maximizer $x$ of $u$. Reverse the sign of $z$ if necessary so $x$ lies in $z>0$. Let $G_x$ be the Dirichlet Green function for $-\operatorname{div}(k\nabla)$ with pole $x$ and define $E=\{z<0,\ u>s\}$. The test function $(u-s)_+$ restricted to the lower half and extended by zero is compactly supported away from $x$. Therefore

$$
 \int_E k\,\nabla G_x\cdot\nabla u=0 .
$$

The scalar function $D_x=\nabla G_x\cdot\nabla u$ is real analytic in the connected punctured domain. It cannot vanish throughout $E$. If it did, it would vanish on the entire punctured domain by analytic continuation. Testing the Green identity against a smooth function of $u$ that vanishes for $u\le s$ and is positive at $u(x)$ gives a contradiction. This test has compact support, and the Green gradient is locally integrable, including at the pole. Since $k>0$, the integral identity forces $D_x<0$ on some open ball in $E$.

Choose a nonnegative smooth bump $b$ of maximum one supported in an arbitrarily small subball. The first variation $w$ of $u_{k+tb}$ at $t=0$ satisfies

$$
 \int_\Omega k\nabla w\cdot\nabla\varphi
 =-\int_\Omega b\nabla u\cdot\nabla\varphi .
$$

Indeed subtraction and coercivity give convergence of the difference quotients in $H^1_0$. The quotients are $k$-harmonic near $x$, so convergence holds there pointwise by the interior estimate. Green representation and then testing the weak equations against $u$ and $w$ give

$$
 w(x)=-\int_\Omega bD_x>0,\qquad
 \int_\Omega w=-\int_\Omega b|\nabla u|^2<0.
$$

As $M(k+tb)\ge u_{k+tb}(x)$, these two strict derivatives prove the inequalities with any $c$ less than the smaller absolute derivative. No unique-maximizer assumption is used.

For the analytic variant approximate the fixed bump by Gaussian convolutions of its zero extension. These stay nonnegative and converge in every $C^m$ norm. The variations converge in $H^1_0$ by energy and locally uniformly by interior elliptic estimates on their smooth right-hand sides. Both strict signs persist. For the new bump the same interior estimates give pointwise differentiability by applying them to the difference quotient equation with coefficient $k+tb$ and fixed smooth interior forcing $\operatorname{div}(b\nabla u)$. This proves the analytic variant. $\square$

## 6. Checks, limits and context

- At the constant background in a ball, both the torsion gradient and the Green gradient from the center point radially inward. Their dot product is positive away from the center. This explains why a direct positive first variation fails at that particular background.
- The dimension restriction enters in the harmonic quadratic and in connectedness after removing the pole. In an interval, both gradients from a maximizing point have matching signs on either side, so this sign change cannot be obtained.
- The core radius $R e^{-L}$ can be extremely small. A small coefficient contrast does not give a common bound on derivatives or on the spatial resolution needed. The result gives no practical size for the peak increase.
- The flow method is related to M. Briane, [Isotropic realizability of electric fields around critical points](https://arxiv.org/abs/1306.0236), which studies the divergence-free problem. Here the constant volumetric source and the uniformly negative Laplacian lead to the convergent Jacobian integral in §3. Classical ingredients are the change-of-variables formula for flows, Sobolev inequalities, the Dirichlet Green representation and interior analytic regularity for elliptic equations with analytic coefficients.
- The [companion bounds](README.md) control the size of the peak change in three dimensions. This argument addresses its sign. It does not use the network transfer arguments, assume any spectral data, or imply an instability at fixed bounded contrast.

The proof is analytic. Computational checks of the companion lattice models do not verify this theorem. The next section locates the transition on the ball when the size of the conductivity gradient is controlled.

## 7. The scale at which the sign can reverse in a ball

Here is a quantitative answer to the last question about onset. Work on the unit ball $B$ in dimension $d\ge2$. Fix $\varepsilon>0$ small. Over smooth scalar pairs $1\le k\le l\le 1+\varepsilon$ on the closed ball with $M(l)>M(k)$ put

$$
 \mathcal L_d(\varepsilon)=\inf\max(\|\nabla k\|_\infty,\|\nabla l\|_\infty).
$$

**Scale theorem.** For dimension-dependent constants $0<c<C$ and all sufficiently small $\varepsilon$,

$$
 \exp(c/\varepsilon)\ \le\ \mathcal L_d(\varepsilon)\ \le\ \exp(C/\varepsilon).
$$

The upper examples can be required to differ only in an arbitrarily small interior ball. The signs may be strict with an extremely small temperature difference. The theorem estimates the gradient size needed for any strict reversal, without prescribing how large the reversal must be.

### 7.1. A sufficient condition for monotonicity

For a single smooth coefficient $k$ as above write

$$
 \omega(t)=\sup_{|y-z|\le t}|k(y)-k(z)|,\qquad
 D=\varepsilon+\int_0^2\omega(s)\,\frac{ds}{s}.
$$

All constants below depend only on $d$. We show that for $D$ sufficiently small, at any hottest point $x$ and every other interior point $y$,

$$
 \nabla_y G_k(x,y)\cdot\nabla u_k(y)>0. \tag{1}
$$

Write $G_0$ for the Dirichlet Green function of the Laplacian, and $K(y,z)=\nabla_y\nabla_z G_0(y,z)$. We use the bounds

$$
 |\nabla_y G_0(y,z)|\le C|y-z|^{1-d},\quad
 |K(y,z)|\le C|y-z|^{-d},\quad
 |\nabla_y K(y,z)|\le C|y-z|^{-d-1}.
$$

For clarity the free-space term is the fundamental solution of $-\Delta$ at $|y-z|$. Subtract the same function at $R=(1-2y\cdot z+|y|^2|z|^2)^{1/2}$, including the logarithmic case $d=2$. These formulas give zero boundary values. Here $R\ge|y-z|$ and first derivatives of $R^2$ are $O(R)$ while higher derivatives are bounded. The estimates follow by differentiation.

### 7.2. Direction of the temperature gradient

Abbreviate $u=u_k$ and set $L=\sup_{z\ne x}|\nabla u(z)|/|z-x|$. Smoothness and $\nabla u(x)=0$ make $L$ finite. Fix $y\ne x$, put $r=|x-y|$, and freeze the coefficient at the constant $k(y)$ to represent the solution at both $y$ and $x$ by $G_0$. Subtraction gives

$$
 k(y)\nabla u(y)=-\frac{y-x}{d}
 -\int_B (K(y,z)-K(x,z))(k(z)-k(y))\nabla u(z)\,dz.
$$

In fact $-k(y)\Delta u=1+\operatorname{div}((k-k(y))\nabla u)$, where $\Delta$ acts on the running spatial variable. The vector field in the divergence vanishes at each evaluation point, so differentiating the Green representation gives absolutely convergent integrals with no diagonal term. This can also be seen by deleting balls of radius $h$ around the evaluation points and using that the field is $O(h)$ there.

On $|z-x|\le2r$ the term with $K(y,z)$ is bounded in absolute integral by $CLr\int_0^{\min(3r,2)}\omega(s)\,ds/s$, since $|\nabla u(z)|\le 2Lr$. The term with $K(x,z)$ costs $CLr\varepsilon$ using $|\nabla u(z)|\le L|z-x|$. On the complement write $s=|z-x|$. There $|K(y,z)-K(x,z)|\le Crs^{-d-1}$ and $\omega(|z-y|)\le2\omega(s)$ by subdividing the segment. This costs $CLrD$ in total. Consequently

$$
 |k(y)\nabla u(y)+(y-x)/d|\le CLrD,\qquad L\le 1/d+CLD .
$$

Taking $D$ small gives $L\le2/d$ and $\nabla u(y)=-(y-x)/d+O(Dr)$. It follows that the maximizer is unique. Integrate along the segments from $x$ to the two opposite ends of the diameter containing $x$. The two formulas for $u(x)$ are $(1\pm|x|)^2(1/(2d)+O(D))$. Thus $|x|\le CD$.

### 7.3. Direction of the Green gradient

Let $f_h$ be smooth nonnegative mollifiers of total mass one supported within distance $h$ of $x$ and bounded by $C h^{-d}$. Take $h$ smaller than half the boundary distance. Let $V_h,V_h^0$ be the zero-boundary solutions with right side $f_h$ and conductivities $k,1$ respectively. For $z\ne x$ write $r_z=|z-x|$. Integration of the free kernel estimate gives $|\nabla V_h^0(y)|\le C r_y^{1-d}$, by splitting according to $r_y\ge2h$ or $r_y<2h$. Set $A_h=\sup_{y\ne x} r_y^{d-1}|\nabla V_h(y)|$, finite for fixed $h$.

Freezing at $y$ as above gives

$$
 |k(y)\nabla V_h(y)-\nabla V_h^0(y)|
 \le C A_h\int_B |y-z|^{-d}\,\omega(|y-z|)\,r_z^{1-d}\,dz
 \le C A_h D r_y^{1-d}.
$$

Indeed on $r_z\le r_y/2$ use $|y-z|\ge r_y/2$ and integrate $r_z^{1-d}$ over the ball. Elsewhere $r_z^{1-d}\le C r_y^{1-d}$ and the Dini integral applies. Absorbing gives $A_h\le C$ uniformly. Taking $h$ to zero yields

$$
 k(y)\nabla_y G_k(x,y)=\nabla_y G_0(x,y)+O(D r_y^{1-d}).
$$

This limit follows from Green representation and smoothness of the kernel off the diagonal. Since $|x|\le CD$, the derivative of the image term in §7.1 has size $O(D)$ uniformly in $y$. With $\sigma_{d-1}$ denoting the surface area of the unit sphere,

$$
 \nabla_y G_k(x,y)=-\frac{y-x}{\sigma_{d-1}r_y^d}+O(D r_y^{1-d}).
$$

This and §7.2 prove (1). All constants used for absorption are independent of derivatives of the coefficient.

### 7.4. Lower bound for the required gradient

Join ordered conductivities by the segment $k_\theta=(1-\theta)k+\theta l$. Each modulus is bounded by $\min(\varepsilon,Hs)$ at separation $s$, where $H$ is the larger Lipschitz constant. Thus

$$
 D_\theta\le \varepsilon\big(2+\log(1+2H/\varepsilon)\big).
$$

For $H\le\exp(c/\varepsilon)$ with sufficiently small $c$ and small $\varepsilon$, (1) holds along the entire segment. The temperature varies differentiably in $\theta$ in the uniform norm by smooth elliptic regularity on the ball, or by applying the fixed smooth Dirichlet inverse to the difference quotient equation. At the unique maximizer $x_\theta$ the derivative of the maximum is the derivative at that point, by squeezing between evaluations at the old and new maximizers. It equals

$$
 -\int_B (l-k)(y)\nabla_y G_{k_\theta}(x_\theta,y)\cdot\nabla u_{k_\theta}(y)\,dy\le0 .
$$

The integral formula follows by Green representation, integrating the divergence of $(l-k)\nabla u_{k_\theta}$ by parts. The Green function vanishes on the boundary and its gradient is integrable at the pole. This proves the lower bound, including strict decrease for distinct ordered smooth materials in this regime.

### 7.5. Upper bound for the required gradient

In §§2–4 take $R=1/2$, $\eta=\varepsilon/8$ and $L=C_d/\varepsilon$ with a sufficiently large fixed numerator for the chosen cutoff. In this paragraph $L$ denotes the cutoff length from §2. The unperturbed solution is $(1-r^2)/(2d)$. The two axial points at radii $R e^{-L}/2$ exceed the maximum on the central plane by at least $c_d e^{-2L}$. We show that the approximation can preserve this gap with smoothing radius at least $\exp(-C L)$.

The Hessian of $v$ is bounded by a fixed constant $C_0$ because $P$ is quadratic and derivatives of the radial cutoff of orders one and two cost at most $C/r$ and $C/r^2$ in the annulus. The same calculation gives $\|\nabla\Delta v\|_\infty\le C e^L$. For two starting points $x,y$ the flows stay within $e^{C_0 t}|x-y|$ by Grönwall. Applying the mean value theorem to the exponents in §3, which are nonpositive, and bounding the tails of the integrals defining $a$ separately, gives for $T\ge1$

$$
 |a(x)-a(y)|\le C e^{L+(C_0+2)T}|x-y|+4e^{-T/2}.
$$

The estimate also gives continuous extension to the closed ball. Extend $a$ to all space by composition with nearest-point projection onto the ball, which is nonexpansive. Convolution with a Gaussian of standard deviation $\delta$ then changes $a$ by at most $C e^{L+(C_0+2)T}\delta+4e^{-T/2}$ in uniform norm. Take $T=8L$ and $\delta=e^{-C_1 L}$ with $C_1$ sufficiently large. The coefficient error is $O(e^{-4L})$ and the gradient of the result is bounded by $C/\delta$. By §4 the temperature error before the common rescaling is also $O(e^{-4L})$, since $\|\nabla v\|_\infty$ is uniformly bounded. This preserves the two strict axial inequalities.

Apply §5. After choosing the bump, take $t$ small enough that $t\|\nabla b\|_\infty\le1$ in addition to the strict sign and range conditions. Both gradient bounds are at most $\exp(C/\varepsilon)$. This proves the upper bound. $\square$

**Interpretation.** With a fixed unit of length, small contrast and a moderate bound on conductivity gradients force peak monotonicity on a ball. The counterexample needs fine spatial structure. The two bounds identify the order of $\log\mathcal L_d(\varepsilon)$, leaving its leading constant and the size of an attainable peak increase unresolved.
