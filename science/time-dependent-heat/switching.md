# Proposed proof II. Planar rolls with independently switching signs

**20 December 2026. Research draft for independent review.** The target is [Physics Commons PC-4395](https://github.com/OpenRSI-Foundation/openrsi-physics/blob/0d9ad5609409bde61e0724726ec6e1e8d0531acb/commons/p/PC-004395/index.html). This argument stands on its own. Randomness selects a finite schedule. The final velocity is deterministic, smooth and periodic.

## Claim

Fix a horizontal period $L>0$. In a unit-height periodic strip consider

$$
T_t+u\cdot\nabla T=\Delta T,\qquad \nabla\cdot u=0,\qquad
u|_{z=0,1}=0,\qquad T|_{z=0}=1,\quad T|_{z=1}=0 .
$$

The budget $P$ bounds the long-time limsup of the mean squared spatial gradient $|\nabla u|^2$. The Nusselt number $\mathrm{Nu}$ is the long-time limsup of the mean $|\nabla T|^2$. The proposed conclusion is

$$
 c P^{1/3}\le \sup_u \mathrm{Nu}\le C P^{1/3}
 \qquad (P\ge P_0(L)).
$$

The lower bound uses smooth periodic velocities satisfying the budget even at each instant after spatial averaging. Both constants can be absolute. The upper bound also applies to nonperiodic bounded velocities of finite mean enstrophy. The velocity is prescribed. There is no momentum equation or cost for time derivatives in this problem.

The idea is to sum rolls of increasing size away from both walls. Each size has two phases in spatial quadrature. Averaging over signs turns the matching velocity and test modes into a vertical heat current that is constant except near the walls. The other products vary with the signs. Switching controls those products in a quadratic estimate, even though the temperature depends on the past stirring.

## 1. Geometry and normalization

Use height $H\ge\max(8,L^{-4})$, width $W=LH$, and coordinates $(X,Z)$, time $t$. Until the final rescaling the plates are at $0,H$ and the thermal diffusivity is one. Write

$$
 (a,b)_x=\frac1W\int_0^W\int_0^H a\cdot b\,dZ\,dX,
 \qquad \|a\|_x^2=(a,a)_x.
$$

The subscript denotes the entire spatial integral. In particular **there is no division by height**. Time averages on $[0,M]$ have factor $1/M$. We seek order-one integrated thermal dissipation at order-one integrated velocity-gradient cost, uniformly in $H$. A constant written $C$ can change between estimates. All such constants below are independent of $H,L$ and the number of scales.

Let $d=\min(Z,H-Z)$ and $r=Z(H-Z)/H$, so $d/2\le r\le d$. Choose a fixed smooth step $b$ equal to zero on $(-\infty,1]$ and one on $[2,\infty)$, with values in $[0,1]$. Set

$$
 \chi(q)=\sin^2(\pi b(q)/2),\qquad
 f(q)=\sin(\pi b(2q)/2)\cos(\pi b(q)/2).
$$

Then $f(q)^2=\chi(2q)-\chi(q)$, since $\chi(q)>0$ implies $\chi(2q)=1$. For dyadic $s=1,2,4,\ldots$ with $s\le H$ let $f_s(Z)=f(r(Z)/s)$. Telescoping gives

$$
 F(Z)=\sum_s f_s^2=\chi(2r),\qquad
 F=1\text{ for }d\ge2,\qquad F=0\text{ for }d\le1/2 .
$$

Indeed the largest $s$ exceeds $H/2$ and $r\le H/4$. The support at size $s$ is inside $s/2\le r\le2s$, has vertical length at most $8s$, and overlaps only a bounded number of other sizes, all within a factor four. The bounds $|f_s'|\le C/s$ and $|f_s''|\le C/s^2$ follow from $|r'|\le1$ and $r''=-2/H$.

## 2. Roll fields and the sign process

At each size set

$$
 k_s=\frac{2\pi}{W}\left\lceil\frac W{2\pi s}\right\rceil,
 \qquad U_s=s^{1/4},\qquad \rho_s=U_s/s=s^{-3/4}.
$$

Thus $1/s\le k_s\le 1/s+2\pi/W$. Ratios of wave numbers at overlapping sizes lie between $1/4$ and $4$, by monotonicity and $\lceil4q\rceil\le4\lceil q\rceil$.

Let $\mathcal I$ consist of the indices $i=(s,h)$ with $h$ equal to sine or cosine at each size. In the following definitions $h,h'$ are evaluated at $k_s X$ and $f_s,f_s'$ at $Z$.

$$
 \psi_i=-\frac{U_s}{k_s} f_s h',\qquad
 u_i=(-\partial_Z\psi_i,\partial_X\psi_i)
     =\left(\frac{U_s}{k_s} f_s' h',\ U_s f_s h\right),
 \qquad \xi_i=U_s^{-1} f_s h.
$$

All fields vanish on a neighborhood of the walls. The velocities are solenoidal. For a sign vector $\sigma\in\{-1,1\}^{\mathcal I}$ over this finite index set put

$$
 u_\sigma=\sum_i\sigma_i u_i,\qquad
 w_\sigma=(u_\sigma)_2,\qquad
 \xi_\sigma=\sum_i\sigma_i\xi_i.
$$

Use independent stationary symmetric two-state chains, one per index, initially uniform, with sign $i$ flipping at each event of a Poisson process of rate $\rho_i=\rho_s$. The invariant law $\pi$ is uniform. Define the positive operator

$$
 (\Lambda v)_\sigma=\sum_i\rho_i(v_\sigma-v_{\sigma^i}),
$$

where $\sigma^i$ flips entry $i$. The chain generator is $-\Lambda$. For functions of signs and position use

$$
 \langle v,q\rangle=\mathbf E_\pi (v_\sigma,q_\sigma)_x,\qquad
 \mathcal E(v,q)=\langle\nabla v,\nabla q\rangle+\langle v,\Lambda q\rangle,
 \qquad (Aq)_\sigma=u_\sigma\cdot\nabla q_\sigma .
$$

On zero-wall-trace functions, $\mathcal E$ is a positive inner product. The sign products $\sigma_S=\prod_{i\in S}\sigma_i$, including the constant for $S=\varnothing$, are an orthonormal basis under $\pi$. Their eigenvalues for $\Lambda$ are $2\sum_{i\in S}\rho_i$. The operator $A$ is skew under the spatial integral in each sign state.

### Uniform budgets

The pointwise overlap bound gives $|\nabla u_\sigma|^2\le C\sum_i|\nabla u_i|^2$ for every state. At scale $s$ the three derivative sizes in $u_i$ are bounded by $C U_s$ times $1/s$, $1/(k_s s^2)$ and $k_s$. Consequently

$$
 \sup_\sigma\|\nabla u_\sigma\|_x^2
 \le C\sum_s s U_s^2(s^{-2}+W^{-2})
 \le C(1+H^{3/2}/W^2)\le C_0 .
 \tag{1}
$$

The term $H^{3/2}/W^2=1/(L^2\sqrt H)$ is at most one. Similarly, using the support lengths and the sign eigenvalues,

$$
 \mathcal E(\xi,\xi)
 \le C\sum_s sU_s^{-2}(s^{-2}+W^{-2}+\rho_s)
 \le C\sum_s(s^{-3/2}+s^{-1/4})+C H^{1/2}/W^2\le C.
 \tag{2}
$$

Here and below the sums are dyadic. Also $|\xi_\sigma|\le C$ for every state. The two phases give

$$
 \langle w,\xi\rangle=\int_0^H F(Z)\,dZ\ge H-4\ge H/2.
 \tag{3}
$$

## 3. Bounding the advective error

The key estimate, for every sign-indexed spatial $H^1$ function $q$ with zero wall traces, is

$$
 |\langle q,A\xi\rangle|\le C\sqrt{\mathcal E(q,q)} .
 \tag{4}
$$

To see it, expand

$$
 A\xi=\sum_i u_i\cdot\nabla\xi_i+
       \sum_{i<j}\sigma_i\sigma_j B_{ij},\qquad
 B_{ij}=u_i\cdot\nabla\xi_j+u_j\cdot\nabla\xi_i .
$$

The diagonal term at one phase is $f_s f_s'[(h')^2+h^2]=f_s f_s'$. Summing both phases and all sizes gives exactly $F'$. Since $F-1$ has squared norm at most four, integration by parts against $q_\varnothing=\mathbf E_\pi q_\sigma$ gives

$$
 |(q_\varnothing,F')_x|
 =|(\partial_Z q_\varnothing,1-F)_x|
 \le2\sqrt{\mathcal E(q,q)}.
$$

For any contributing pair at sizes $s,s'$ the sizes and the wave numbers are comparable. In particular the horizontal derivative at $j$ incurs a factor $k_{s'}$ canceled up to a constant by $1/k_s$ in the horizontal velocity at $i$. Hence

$$
 |u_i\cdot\nabla\xi_j|
 \le C\frac{U_s}{U_{s'}}\left(\frac{k_{s'}}{s k_s}+\frac1{s'}\right)
 \le C/s.
$$

Thus $\|B_{ij}\|_x^2\le C/s$. Only a bounded number of partners contribute at any index. It follows that

$$
 \sum_{i<j}\frac{\|B_{ij}\|_x^2}{2(\rho_i+\rho_j)}
 \le C\sum_s\frac1{s\rho_s}=C\sum_s s^{-1/4}\le C.
$$

By Cauchy–Schwarz the absolute pairing with the off-diagonal terms is at most the square root of this sum times $\langle q,\Lambda q\rangle^{1/2}$. This proves (4). The zero sign mode was handled separately because it receives no control from $\Lambda$.

## 4. Conditional heat equation over a finite run

Start the velocity $u_{\sigma(t)}$ and initialize $T$ at the conductive profile $T_b=1-Z/H$. On each finite interval almost surely there are finitely many jumps. Solve the ordinary advection–diffusion equation consecutively between jumps, keeping $T$ continuous in $L^2$ at each jump. The maximum principle yields $0\le T\le1$. Write $Y=T-T_b$. Then

$$
 \partial_tY+u_{\sigma(t)}\cdot\nabla Y-\Delta Y=w_{\sigma(t)}/H,
 \qquad Y|_{Z=0,H}=0,\qquad Y(0)=0 .
$$

Use the conditional averages

$$
 g_\sigma=\frac1M\int_0^M\mathbf E[Y(t)\mid\sigma(t)=\sigma]\,dt,
 \qquad b_\sigma^*=\mathbf E[Y(M)\mid\sigma(M)=\sigma].
$$

Both are bounded in absolute value by one. The function $g$ has zero trace and finite spatial gradient energy by the pathwise energy identity and Jensen's inequality. In these definitions $Y$ depends on the entire preceding history. Only the sign state itself is uniform at each time.

For every sign-indexed zero-trace test $q$ independent of time, one has

$$
 \mathcal E(g,q)-\langle g,Aq\rangle
 =H^{-1}\langle w,q\rangle-M^{-1}\langle b^*,q\rangle .
 \tag{5}
$$

For a direct verification, differentiate $(Y(t),q_{\sigma(t)})_x$ between jumps. Integration by parts gives the source pairing divided by $H$, minus the gradient pairing, plus $(Y,Aq)_x$. At a flip of sign $i$ add $(Y,q_{\sigma^i}-q_\sigma)_x$ evaluated just before the flip. The expected sum over these flips equals the time integral of the expected predictable pairing times $\rho_i$. This follows first for left-endpoint step integrands by independent Poisson increments, then by dominated convergence using continuity of $Y$ and the finite expected jump count. The integrands are bounded by a constant depending on the fixed tests and $H$, so the jump sums are dominated by a constant times that count. The total expected jump contribution is therefore $-\int_0^M\mathbf E(Y(t),(\Lambda q)_{\sigma(t)})_x\,dt$. Integrate the continuous evolution to $M$, use $Y(0)=0$ and condition on the current sign vector to obtain (5). Smooth tests suffice initially and density gives the stated identity because the state set is finite and all its velocities are bounded for fixed $H,L$.

Take $q=\xi$. From (2)–(5) and $|\xi_\sigma|\le C$ we have

$$
 \tfrac12\le C_1\sqrt{\mathcal E(g,g)}+C_2 H/M .
$$

Choose $M=K H$ with an absolute constant $K\ge4C_2$. This yields $\mathcal E(g,g)\ge c_0=(4C_1)^{-2}$. The estimate continues to hold when $K$ increases. Now take $q=g$ in (5). Skew symmetry gives

$$
 H^{-1}\langle w,g\rangle
 =\mathcal E(g,g)+M^{-1}\langle b^*,g\rangle
 \ge c_0-H/M .
 \tag{6}
$$

## 5. Extracting a deterministic smooth cycle

For each path, testing the equation for $Y$ by $Y$ gives the exact identity

$$
 \frac1M\int_0^M\|\nabla T\|_x^2\,dt
 =\frac1H+\frac1{MH}\int_0^M (w_{\sigma(t)},Y(t))_x\,dt
       -\frac{\|Y(M)\|_x^2}{2M}.
$$

The conductive cross term vanishes by the traces of $Y$. Taking expectations in this identity and using (6) bounds the left-hand mean below by $c_0-3H/(2M)$. Take $K\ge\max(4C_2,8/c_0)$ so this is at least $3c_0/4$. There exists a finite-jump realization with averaged thermal dissipation at least $c_0/2$. Fix one such realization and repeat its velocity with period $M$. The velocity-gradient bound (1) still holds pointwise in time, apart from the immaterial choice of values at jumps.

This repeated velocity has a unique periodic temperature $T_p$. The period map on $L^2$ has Lipschitz constant at most $\exp(-\pi^2 M/H^2)$ by vertical Poincaré and the energy identity. Its fixed point lies in $[0,1]$ by the maximum principle. On the first cycle the difference $T_p-T$ solves the homogeneous equation with zero wall data. Therefore

$$
 \frac1M\int_0^M\|\nabla(T_p-T)\|_x^2\,dt\le\frac{H}{2M}\le\frac{c_0}{16}.
$$

The triangle inequality leaves the periodic gradient norm at least $\sqrt{c_0/2}-\sqrt{c_0}/4\ge\sqrt{c_0}/4$ in this space-time norm.

Finally convolve the repeated velocity in time on its period circle with a nonnegative smooth approximate identity of mass one. The resulting $u_\epsilon$ is smooth, solenoidal, no-slip and satisfies (1) by convexity. Its periodic temperature $T_\epsilon$ is smooth by parabolic regularity. With $u$ denoting the chosen repeated velocity, the difference $T_\epsilon-T_p$ has drift $u_\epsilon$ and source $-\nabla\cdot((u_\epsilon-u)T_p)$. Its period energy identity and $|T_p|\le1$ imply

$$
 \frac1M\int_0^M\|\nabla(T_\epsilon-T_p)\|_x^2\,dt
 \le \frac1M\int_0^M\|u_\epsilon-u\|_x^2\,dt\longrightarrow0 .
$$

For each height choose the smoothing sufficiently fine that the gradient norm lost is at most $\sqrt{c_0}/8$. Thus the smooth periodic solution has averaged integrated squared gradient at least $c_0/64$.

## 6. Returning to the unit strip and the matching upper bound

Set $X=Hx$, $Z=Hz$ and $t=H^2\tau$, and use $H u_\epsilon(X,Z,t)$ and $T_\epsilon(X,Z,t)$ in the unit strip. This preserves the equation and gives horizontal period $L$ and time period $M/H^2$. The new spatially averaged squared velocity gradient is bounded by $C_0 H^3$. The averaged squared temperature gradient is at least $(c_0/64)H$. Taking $H=(P/C_0)^{1/3}$ works for all sufficiently large $P$ at each fixed $L$. This proves the proposed lower bound.

For completeness let $\langle\cdot\rangle_b$ denote the space-time mean on the unit strip to time $b$, for any admissible velocity. Start with temperature between zero and one. For $0<\ell\le1$, test with $T-\phi$, where $\phi=(1-z/\ell)_+$. This gives

$$
 \langle|\nabla T|^2\rangle_b
 =\langle(\nabla T-uT)\cdot\nabla\phi\rangle_b+O(1/b)
 \le \ell^{-1}+C\ell^{1/2}\langle|\nabla u|^2\rangle_b^{1/2}+O(1/b).
$$

The time endpoint term is bounded using $0\le T,\phi\le1$. The diffusive term integrates across the layer to the temperature drop divided by $\ell$. For advection use $|u_2(x,z)|\le\sqrt z\,\|\partial_z u_2(x,\cdot)\|_{L^2(0,\ell)}$ in that layer. The energy tests extend to bounded divergence-free drifts with the stated spatial gradient control by the weak energy identity, or by time regularization. Taking the limsup and $\ell=P^{-1/3}$ proves the upper bound for $P\ge1$. Any other $L^2$ initial temperature has the same limsup of the averaged dissipation, since the total squared gradient of the difference is bounded by half the initial squared difference norm.

## Scope and prior work

[Doering and Tobasco](https://arxiv.org/abs/1712.08945) provide the general upper bound and steady planar branching lower bound up to a logarithmic factor. [Kumar](https://arxiv.org/abs/2205.03367) achieves the full scale in three dimensions. His [2022 MIT talk abstract](https://calendar.mit.edu/event/numerical_methods_for_partial_differential_equations_3772) and [2023 Berkeley talk abstract](https://berkeleyams.lbl.gov/spring23/kumar.html) discuss a possible positive answer using unsteady two-dimensional branching blobs. [Alben, Wang and Vuong](https://arxiv.org/abs/2507.12564) study periodic perturbations numerically. [Titov's time-dependent estimates](https://github.com/DTitovAI/physics-commons-research/blob/cac2d5bd59a7e8e7e1e2adbdc34f4382add6ea86/pc-729-streamfunction/mean.md) give restrictions on unsteady flows.

The argument here uses ordinary piecewise constant-in-time velocities before smoothing. It has no white-noise term in the scalar equation. Existence of a suitable realization follows from averaging. The proof does not specify an optimal schedule, limiting prefactor, or a practical device. Independent assessment of the argument and its priority is needed.
