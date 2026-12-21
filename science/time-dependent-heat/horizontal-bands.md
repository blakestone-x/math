# How much horizontal structure does an optimal flow need?

**Research draft, 20 December 2026.** This extension of the [switching proof](switching.md) treats a restriction on the horizontal Fourier modes of the **velocity**. The temperature is free to develop any harmonics. The time dependence is unrestricted. All comparisons in this note are proposed with universal constants.

## Statement

On the unit strip of horizontal period $L$, let $k_0=2\pi/L$. Choose $J,K$ on the positive lattice $k_0\mathbb N$ with $J\le K$. Allow only horizontal angular wavenumbers $J\le|k|\le K$ in the velocity. A horizontally uniform shear can also be allowed without changing the estimates. Write $Q_{J,K}(P)$ for the supremal Nusselt number at mean squared velocity-gradient budget $P$ in [the same no-slip model](moving-squares.pdf). For every $P>0$ the proposed law is

$$
 Q_{J,K}(P)-1\asymp
 \min\left\{P,\ PK^2,\ P/J^4,\ P^{1/3},\ (PK^2)^{1/5}\right\}.
 \tag{1}
$$

The constants are independent of $P,L,J,K$. Real band endpoints can first be rounded inward to the lattice. If no nonzero frequency is allowed, then the only possible vertical velocity is zero and $Q=1$.

For fixed $L$ this has three consequences at high power.

- With a fixed upper cutoff $K$ and all modes below it allowed, the flux has order $P^{1/5}$.
- Optimizing over a **single** pair $\pm K$ gives order $P^{3/11}$ at $K\asymp P^{2/11}$. Indeed balance $(PK^2)^{1/5}$ and $P/K^4$, and round to the lattice. In the convention $P=\mathrm{Pe}^2$ this is $\mathrm{Pe}^{6/11}$.
- Full order $P^{1/3}$ is attainable along a family of bands exactly when $K\gtrsim P^{1/3}$ and $J\lesssim P^{1/6}$. The constants in this last comparison may depend on the targeted fraction of full performance.

[Souza, Tobasco and Doering, §5](https://arxiv.org/pdf/1908.02896) previously obtained the exponent $6/11$ in a conditional upper bound under a separability assumption. Here both quadratures of a single velocity harmonic are allowed, their vertical profiles can change independently with time, and there is no separability assumption on the scalar. The classes differ. No priority claim is made.

## Upper bounds

Let $Y=T-(1-z)$, $w=u_2$ and use the conductive initial condition. Let $D_b$ and $P_b$ be the space-time means of $|\nabla Y|^2$ and $|\nabla u|^2$ up to time $b$. Denote this averaging operation by brackets with subscript $b$. The conductive cross term vanishes and

$$
 D_b\le \langle wY\rangle_b,
 \qquad \mathrm{Nu}-1=\limsup_{b\to\infty}D_b.
$$

The inequality follows by testing the equation for $Y$ by $Y$ and retaining the nonnegative final energy. Vertical Poincaré on each factor gives $D_b\le C P_b$. Also, writing $v=u_1$, no slip and incompressibility give

$$
 w(x,z,t)=-\int_0^z(z-r)\partial_x\partial_z v(x,r,t)\,dr .
$$

In the layer $z<h$ the $L^2$ norm of $w$ is at most $h^2 K\sqrt{P_b}$ with the unit-strip normalization. This follows by two vertical integrations and horizontal Parseval. At $h=1$, applying vertical Poincaré to $Y$ gives $D_b\le C K^2P_b$. On the other hand $w$ has no horizontal mean. Project $Y$ onto the allowed nonzero band and apply horizontal Poincaré to both factors to get $D_b\le J^{-2}\sqrt{P_bD_b}$.

Finally the wall-layer test in [the main proof, p. 2](moving-squares.pdf) gives both

$$
 \mathrm{Nu}\le h^{-1}+\sqrt{hP},\qquad
 \mathrm{Nu}\le h^{-1}+h^{3/2}K\sqrt P .
$$

Use $h=P^{-1/3}$ and $h=(PK^2)^{-1/5}$ respectively whenever these lie in $(0,1]$. For smaller budgets the linear bounds already imply the corresponding fractional powers for the excess. This proves all five upper estimates.

## The lower bound when the enhancement is bounded

Choose one allowed frequency $q$. Use $q=K$ if $K\le1$, $q=J$ if $J\ge1$, and the largest lattice frequency at most one otherwise. In the last case $1/2\le q\le1$. Fix a smooth nonzero $f$ compactly supported in $(0,1)$, put $D=1+q^2+q^{-2}$, and take

$$
 u=B\big(-f'(z)\sin(qx)/q,\ f(z)\cos(qx)\big),
 \qquad B=c\sqrt{P/D}.
$$

For a small absolute $c$ this is admissible. Write $v_*=f(z)\cos(qx)$. For the steady solution, $-\Delta Y+u\cdot\nabla Y=Bv_*$. Testing against $v_*$, using $u\cdot\nabla v_*=B f f'$ and vertical Poincaré on $Y$, gives

$$
 c_f B\le C_f(1+q+B)\|\nabla Y\|_2 .
$$

Here $c_f$ is the spatial mean of $v_*^2$ and the constants depend only on the fixed profile. Consequently

$$
 \mathrm{Nu}-1\ge c'\min\{1,P/[D(1+q^2)]\}
 \ge c''\min\{1,P,PK^2,P/J^4\}.
 \tag{2}
$$

These steady solutions converge from the conductive initial data by the energy estimate for differences.

## Large enhancement with an arbitrary interval of modes

Use the large strip, profiles $f_s$, sign chains and tests of [the switching proof, §§1–5](switching.md). In that proof the letter $K$ in the time horizon is an absolute constant, written $C_*$ here. We need only $H\ge8$. The lattice is built directly into the frequencies. Put

$$
 d=J/H,\qquad a=\min(1,K/H),\qquad
 k_s=\max\left(d,\frac{k_0}{H}\left\lceil\frac{aH}{s k_0}\right\rceil\right).
$$

Here $d$ denotes a wavenumber, replacing the previous notation for distance. Each $Hk_s$ lies in the prescribed band since $K$ is a lattice point and $aH/s\le K$. We have $a/s\le k_s\le 1/s+d$ and overlapping sizes have frequency ratios between $1/4$ and $4$.

Use two terms for the roll speed and set the switching rate to the inverse turnover time,

$$
 U_s=\min(s,H/s)^{1/6}+d\sqrt H\,(s/H)^{1/4},
 \qquad \rho_s=U_s/s.
 \tag{3}
$$

Nearby sizes have comparable speeds. The first term grows geometrically from either end toward the middle of the dyadic list. In particular $U_s\ge1$ and $\sum_s 1/U_s\le C$ by splitting at $\sqrt H$. The second term makes $d^2s/U_s^2\le(s/H)^{1/2}$. These observations give

$$
 \mathcal E(\xi,\xi)
 \le C\sum_s\left[(s^{-1}+d^2s)U_s^{-2}+U_s^{-1}\right]\le C.
$$

The diagonal current and diagonal error are unchanged. In each off-diagonal product, ratios of nearby speeds and wavenumbers are bounded, so $\|B_{ij}\|_x^2\le C/s$ as before. Its sum after division by the sign eigenvalues is at most $C\sum_s1/U_s\le C$. The pointwise bound on $\xi$ also persists. Thus the entire conditional estimate and the deterministic periodic extraction apply with $M=C_*H$ independent of the band. Time convolution preserves the band.

It remains to charge the velocity gradients. In the large-strip integral without division by height they satisfy

$$
 \sup_\sigma\|\nabla u_\sigma\|_x^2
 \le C\sum_s (a^{-2}/s+d^2s)U_s^2
 \le C\left[a^{-2}(1+d^2\sqrt H)+d^2H+d^4H^2\right].
$$

For the first inequality use $k_s\le1/s+d$ and $1/k_s\le s/a$ on the three derivative terms in the switching proof. For the second, the squared first summand of (3) is bounded by $s^{1/3}$ in the term with $1/s$ and by $(H/s)^{1/3}$ in the term with $s$. The squared second summand is $d^2\sqrt{Hs}$. All four sums are geometric.

Since $d^2H\le1+d^4H^2$, the third term is harmless. If $d^2\sqrt H\le1$, absorb the mixed term into $a^{-2}$. Otherwise $d^4H^2>H$, and for $a<1$ we have $d\le a$, so $a^{-2}d^2\sqrt H\le\sqrt H$. For $a=1$ use $d^2\sqrt H\le d^2H$. This proves the uniform bound $C(a^{-2}+d^4H^2)$.

After rescaling, the smooth periodic flow has

$$
 [|\nabla u|^2]\le C(H^3+H^5/K^2+HJ^4),\qquad
 \mathrm{Nu}\ge cH .
$$

Take $H=c_1\min(P^{1/3},(PK^2)^{1/5},P/J^4)$ with $c_1$ small enough for the budget. When $H\ge\max(8,2/c)$ the excess is at least $cH/2$. Otherwise the target in (1) is bounded by an absolute constant, and (2) supplies the lower bound up to an absolute factor. This completes the proposed proof.

## A failed choice of speeds

The simpler trial $U_s=\max(1,dH^{1/3})s^{1/6}$ fails the required uniform cost estimate. With $a=1$ and $d=H^{-1/2}$ the large-scale term $d^2H^{4/3}=H^{1/3}$ diverges, while the intended budget $a^{-2}+d^4H^2$ is two. To see this on an active scale, take $H$ a large power of four, $k_0=1$, $J=\sqrt H$, $K=H$ and $s=H/4$. At mid-height $f_s=1$ and $\int f_s^2\,dZ\ge cH$ by scaling. Averaging the cost over signs removes cross terms. The contribution of $\partial_X w$ at this scale alone is at least $cH d^2s^{1/3}$, so even the sign-averaged gradient cost diverges. This is why (3) lets the first summand decrease again at large sizes.
