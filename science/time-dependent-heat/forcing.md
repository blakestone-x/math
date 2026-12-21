# Joint resolution, derivative costs and a body force

**20 December 2026 · Proposed corollaries.** This note refines the [moving-square proof](moving-squares.pdf) and uses the [time-scale obstruction](time-scales.pdf) for necessity. The momentum equation allows a freely designed distributed body force. The construction prescribes that force in advance. It gives no mechanism for implementing it with a pressure drop alone.

## One family with several controls

Fix horizontal period $L>0$, dimensionless viscosity $\nu>0$ and arbitrary positive constants $b_x,b_t$. For all sufficiently large $P$ there are smooth time-periodic solutions of

$$
 u_t+u\cdot\nabla u=-\nabla p+\nu\Delta u+f,\qquad
 \nabla\cdot u=0,\qquad T_t+u\cdot\nabla T=\Delta T
$$

with no-slip walls and the original plate temperatures, such that

$$
 \sup_t\overline{|\nabla u|^2}\le P,\qquad
 \mathrm{Nu}\ge cP^{1/3},\qquad
 |k_x|\le b_x P^{1/3},\quad |\omega|\le b_t P^{2/3}
 \quad\text{on the Fourier support of }u.
$$

Here the overbar is a spatial average and $k_x,\omega$ are angular frequencies. Let brackets denote a full space-time mean. The same flows satisfy

$$
 \left\langle |u_t|^2+|\nabla^2 u|^2+|u\cdot\nabla u|^2+|f|^2\right\rangle
 \le C P^{5/3},\qquad
 \|f\|_\infty\le C P,\qquad
 \langle f\cdot u\rangle=\nu\langle|\nabla u|^2\rangle .
 \tag{1}
$$

The constants may depend on the fixed parameters. The force can use up to twice the indicated cutoffs. There is no restriction on its vertical Fourier content. The pressure can be constant. No stability under forcing errors is asserted.

## A slightly thicker collar

Use the enlarged strip, stations, clock and smooth cutoffs of the [main construction, pp. 2–5](moving-squares.pdf), changing only the exponent in $g_s=\epsilon s^\gamma$ to $\gamma=5/6$, with $\epsilon=1/1024$. The enlarged-strip integrals average in $X,t$ and integrate without normalization in $Z$. The two-sided handoff error is at most

$$
 2\sum_{s<R}g_s/s\le 2\epsilon/(1-2^{-1/6})<20\epsilon.
$$

Indeed $(9/10)^6>1/2$. The load minus this upper bound exceeds $1/32$. The sums for the squared spatial gradient and time derivative of $U$ and the squared mask gradient still converge since $2-3\gamma<0$ and $-\gamma<0$. The estimate (5) in that proof therefore holds unchanged.

In each moving square $|\nabla^2 U|\le C_L s/g_s^3$ on the collar and the Hessian vanishes elsewhere. This follows by taking three derivatives of the linear stream function times the cutoff. Squaring, integrating on area $O(sg_s)$ and counting $O(1/s)$ packets per horizontal length gives

$$
 \|\nabla^2 U\|_2^2\le C_L\sum_s s^2/g_s^5\le C_L .
$$

Put $D=\min(Z,H-Z)$. On any moving box $D$ is comparable to $s$, with constants depending on $L$ for the central transfer. In particular, for every $X,t$,

$$
 |U|\le C_L D^{1/6},\qquad
 |\nabla U|\le C_L D^{-2/3},\qquad
 |\partial_t U|+|\nabla^2 U|\le C_L .
$$

For the time derivative use the acceleration contribution bounded by $C_L/g_s$ and the translation term bounded by $C_L s/g_s^2$. The field is zero in $D<1$. Also

$$
 \int D^{1/3}|\nabla U|^2\le C_L\sum_s s^{1/3}s^2/g_s^3
 = C_L\epsilon^{-3}\sum_s s^{-1/6}\le C'_L .
 \tag{2}
$$

## Simultaneous cutoffs

Use the product of normalized Fejér kernels in $X,t$ to average $U$, obtaining $V$. Choose degrees $N_x=\lfloor b_x W/(2\pi)\rfloor$ and $N_t=\lfloor b_t R/(2\pi)\rfloor$. Each kernel is nonnegative and has mass one because on a circle of length $S$ it is the squared modulus of $\sum_{j=0}^N e^{2\pi i j y/S}$ divided by $N+1$, with normalized measure. Its Fourier multiplier is $(1-|j|/(N+1))_+$. Since $N+1>b S/(2\pi)$ in each variable, Parseval and the triangle inequality give

$$
 \|V-U\|_2\le b_x^{-1}\|\partial_X U\|_2+b_t^{-1}\|\partial_t U\|_2\le C_{L,b_x,b_t}.
$$

Equation (5) of the main proof then bounds the true thermal dissipation below by a positive constant. This comparison uses the original unfiltered test mask. The averaging preserves no slip and incompressibility. It contracts the averaged squared spatial gradient at its maximum over time by Jensen's inequality. It also preserves the pointwise bounds above, since the weight $D$ is unchanged. Jensen applied to (2) gives

$$
 \|V\cdot\nabla V\|_2^2\le C_L\int D^{1/3}|\nabla V|^2\le C_L.
$$

The nonlinear term is bounded pointwise as well since $D^{1/6}D^{-2/3}\le1$ wherever $D\ge1$. The original collar exponent $3/4$ would leave a growing upper estimate in (2).

## Rescaling and work

Take $u(x,z,t)=H V(Hx,Hz,H^2 t)$. Each of $u_t,\nabla^2u,u\cdot\nabla u$ has a factor $H^3$ and the squared mean gains a net factor $H^5$ after vertical normalization. With $p=0$, prescribe $f=u_t+u\cdot\nabla u-\nu\Delta u$. Only the product doubles the possible horizontal and temporal frequencies. The mean work identity follows by integrating the momentum equation against $u$ over one period. As in the main proof take the largest dyadic size with $C_0H^3\le P$ using the uniform-in-time gradient estimate and $C_0\ge1$. Thus $H\asymp_L P^{1/3}$ and (1) follows.

## Which costs are necessary?

Consider any smooth periodic family with $\mathrm{Nu}\ge cP^{1/3}$ and budget $P$. Use unit-strip normalization and set $h=2/\mathrm{Nu}\le1$ for large $P$. Write $w=u_2$. The wall-layer heat identity and $0\le T\le1$ imply

$$
 1\le \langle \mathbf 1_{z<h}wT\rangle\le \sqrt{h}\|\mathbf 1_{z<h} w\|_2 .
 \tag{3}
$$

**Spatial curvature.** Incompressibility and no slip give $w=w_z=0$ at the wall. Integrating twice yields $\|\mathbf 1_{z<h} w\|_2\le h^2\|\mathbf 1_{z<h}w_{zz}\|_2$. Hence the squared curvature in that layer alone is at least $h^{-5}$.

**Time derivative.** In the [companion proof, p. 5](time-scales.pdf), before applying vertical Poincaré, the velocity projected to a fixed positive frequency band in absolute value has squared norm at least a positive constant in the scaled wall strip. In the unit strip the mean squared velocity in that band is at least $c'P^{1/3}$ because the velocity gains $P^{1/3}$ and the vertical measure loses that factor. Its angular frequencies have absolute value at least $\alpha P^{2/3}$. Parseval gives $\langle |u_t|^2\rangle\ge c''P^{5/3}$.

**Force with spatially constant pressure only.** Denote the horizontal and time average at height $z$ by $m$. Incompressibility implies $m(w)=0$ at every height. The averaged vertical momentum equation with spatially constant pressure gives $\partial_z m(w^2)=m(f_2)$. Therefore

$$
 h^{-1}\le\int_0^h m(w^2)\,dz=\int_0^h(h-z)m(f_2)\,dz
 \le \min\left\{\frac{h^{3/2}}{\sqrt3}\langle |f|^2\rangle^{1/2},
                   \frac{h^2}{2}\|f\|_\infty\right\}.
$$

Thus in this restricted pressure convention both force orders in (1) are sharp. With variable pressure the right-hand integrand uses $m(f_2-\partial_z p)$ instead. The pressure can absorb this mean contribution. The argument yields no matching lower bound on the external force alone in that broader setting. Likewise an arbitrary gradient can be exchanged between pressure and body force, so the convention matters physically.
