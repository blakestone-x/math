# Probe heating and critical slowing at population inversion

## 1. Three regimes

Consider a single floating probe of constant density of states $a>0$ connected to finitely many fixed positive-temperature Fermi leads. Group channels and use [inventory dynamics](index.md). Write $p_j(E)$ for the incoming transmission probability from lead $j$ into the probe, $p=\sum_j p_j$ and $l=\sum_j p_j f_j$. The probabilities may be directional. Row and column sums give total outgoing transmission $p$ as well. Suppose $p$ is bounded, positive almost everywhere, with
$$
 \int (1+E^2)p(E)\,dE<\infty.
$$
This holds, for example, in the [degree-three chain](index.md), where $p=O(|E|^{-4})$. We assume no dependence of the scattering on the probe state. Define
$$
 \begin{aligned}
 B&=\int p,\quad \tau=B^{-1}\int E p,\quad x=E-\tau,\quad
 D=\int x^2 p,\quad c=\pi^2/3,\\
 m&=B^{-1}\int l,\quad A=\int x l,\quad
 C=m(1-m)D,\quad \alpha=\log((1-m)/m),\quad r=(\alpha^2+c)^{-1/2}.
 \end{aligned}
$$
In particular $0<m<1$, $C>0$. The familiar positive-temperature criterion $A<0$ is [Shastry and Stafford, Theorem 3](https://arxiv.org/abs/1603.00096). Here we give the associated dynamics, critical rates and a transition law.

**Proposed theorem.** Every finite positive-temperature initial probe has a global trajectory.

* If $A<0$ there is exactly one positive-temperature equilibrium. Every trajectory converges exponentially to it, with a rate that can depend on its initial bounded set.
* If $A=0$ there is no positive-temperature equilibrium and $T(t)^3/t\to 3 C r^2/a$.
* If $A>0$ there is no positive-temperature equilibrium and $T(t)^2/t\to 2 A r^2/a$.

In the last two cases $(\tau-\mu)/T\to\alpha$. The statements below give the critical slowing on the equilibrium side and connect both sides by a common rescaling. The growth laws concern the stated unbounded, flat probe density. No capacity cutoff, relaxation of Fermi form or bath leak is included.

## 2. Moment estimates and existence

Write $f$ for the probe occupation and
$$
 X=a(\mu-\tau),\qquad
 Y=a\big((\mu-\tau)^2+cT^2\big)/2,\qquad
 I=-\int x p f .
$$
The two equations read
$$
                 \dot X=Bm-\int p f,\qquad \dot Y=A+I.           \tag{1}
$$
These right sides are bounded. The lower temperature barrier in (5) of [the inventory proof](index.md) works also for bounded measurable transmission by adding self-reflection up to any constant $n\ge\sup p$. Thus every finite initial state has a global positive-temperature trajectory.

For every positive temperature $I>0$ by negative covariance. This also holds at a zero-temperature step with finite chemical potential because $p$ is positive almost everywhere. Write
$$
 R=\sqrt{2Y/a},\quad v=\frac{\mu-\tau}{R},\quad
 r(v)=\sqrt{(1-v^2)/c},\qquad
 g(v)=\frac{1}{1+\exp(-v/r(v))} .
$$
Thus $T=Rr(v)$ and $f(\tau)=g(v)$. The function $g$ extends continuously and strictly increasingly from $g(-1)=0$ to $g(1)=1$. As $R\to\infty$,
$$
              \int p f=B g(v)+o(1),\qquad I=o(1)               \tag{2}
$$
uniformly in $v$. Indeed on a subsequence with $v\to v_0$ the probe occupation tends pointwise to $g(v_0)$, even at the two endpoints, so dominated convergence applies. If also $v\to v_*=g^{-1}(m)$, then $r(v)\to r$ and
$$
                         T I=C+o(1).                            \tag{3}
$$
Subtract the constant $f(\tau)$ in the integral for $I$. After multiplication by $T$ the integrand tends to $m(1-m)x^2p$ and is bounded by $x^2p/4$.

For fixed $T>0$ the equation $\int p f=Bm$ determines $\mu$ uniquely by strict monotonicity and the endpoint limits. At fixed mass the moment $\int x p f$ increases strictly with $T$, by subtracting the crossing energy of the two distributions under comparison. It tends to zero as $T\to\infty$ by (2). As $T\downarrow0$, the chemical potential tends to the unique mass quantile, by bracketing it between fixed chemical potentials. The resulting step has strictly smaller energy moment than $l$, by subtracting its center in the comparison, since $0<l<p$ almost everywhere. Continuity gives existence and uniqueness precisely for $A<0$.

If a solution $f_*$ exists, we may replace $l$ by $p f_*$ in (1) at every state, preserving both moments. Use the quadratic function
$$
   \mathcal D=\frac{a}{2T_*}\left((\mu-\mu_*)^2+c(T-T_*)^2\right).
$$
Direct differentiation gives
$$
 -\dot{\mathcal D}=\int p\left(\frac{E-\mu_*}{T_*}
                      -\frac{E-\mu}{T}\right)(f-f_*)
                    \ \ge\ 4\int p(f-f_*)^2
$$
by the slope bound $1/4$ on the Fermi function. On every bounded sublevel including its zero-temperature boundary, the last integral is continuous and positive except at the solution. Its quadratic term at the solution is positive definite, since the first variations of $f$ are a common strictly positive weight times two independent affine functions. Thus $-\dot{\mathcal D}\ge c_1\mathcal D$ there for some $c_1>0$. This proves exponential attraction.

## 3. Heating and critical slowing

Suppose $A\ge0$. Then $Y\to\infty$, since $I$ has positive minimum on every bounded closed inventory set including zero temperature. Differentiating $v$ gives
$$
 a R\dot v=\dot X-(v/R)\dot Y=B(m-g(v))+o(1).                    \tag{4}
$$
The error follows from (2) and boundedness of $\dot Y$. Since $\int^\infty dt/R=\infty$ by the linear upper bound on $Y$, the strict inward signs outside every neighborhood of $v_*$ give $v\to v_*$. Thus $(\tau-\mu)/T\to\alpha$. For $A>0$, (2) gives $Y/t\to A$ and the claimed temperature law. For $A=0$ use (3) to get
$$
       \frac{d}{dt}Y^{3/2}\to \frac{3C}{2r}\sqrt{a/2}.
$$
With $T/R\to r$ this proves the cube law.

Now consider a sequence of devices and leads with $A\to0$, $m\to m_0\in(0,1)$ and $p\to p_0$ in the norm $\int(1+E^2)|p-p_0|\,dE$, where $p_0$ satisfies the same hypotheses. Keep $a$ fixed. Subscript 0 denotes limiting data including the limiting reference $\tau_0$. Estimates (2)–(3) remain valid along such sequences with the limiting constants, when $R\to\infty$ and, for (3), $v\to g^{-1}(m_0)$. This follows by the same subsequence proofs, controlling the change of density by weighted norm convergence and using the bounded reference energies. Likewise $I$ is bounded away from zero uniformly on each fixed bounded inventory region for sufficiently late members.

On the side $A<0$, at equilibrium,
$$
 T_*\sim C_0/|A|,\qquad
 \lambda_{\rm fast}\sim-\frac{m_0(1-m_0) B_0}{ac r_0^2 T_*},
 \qquad \lambda_{\rm slow}\sim-\frac{C_0 r_0^2}{a T_*^3}.        \tag{5}
$$
Thus the asymptotic linear relaxation time diverges as $aC_0^2/(r_0^2 |A|^3)$.

In fact $I=|A|\to0$ forces $R\to\infty$. The mass equation and (2) give $v\to g^{-1}(m_0)$, so (3) gives the first equivalent. Use the logit coordinates $(u,1/T)$, with $u=(\tau-\mu)/T$. The negative inventory derivative and the negative derivative of the outgoing moments at equilibrium are
$$
 G=a T_*\begin{pmatrix}1&-u T_*\\-u T_*&(u^2+c) T_*^2\end{pmatrix},
 \qquad
 H=\int p f_*(1-f_*)\begin{pmatrix}1&x\\x&x^2\end{pmatrix}dE.
$$
Here $u\to\alpha_0$, $H\to m_0(1-m_0)\operatorname{diag}(B_0,D_0)$. The two linear rates are the eigenvalues of $-G^{-1}H$. These are strictly negative, since $G,H$ are positive definite. Taking the trace and product gives (5).

## 4. A single transition law

Along the same sequences suppose $A/\delta\to\lambda$ with $\delta\downarrow0$ and finite real $\lambda$, allowing both signs and zero. Start the probe with bounded initial potential and bounded positive initial temperature. On compact intervals of $s\ge0$ we claim uniform convergence
$$
 \boxed{\quad \delta T(s/\delta^3)\ \longrightarrow\ r_0 W(s)^{1/3},
 \qquad
 W'=\frac3a\big(\lambda W^{1/3}+C_0/r_0\big),\quad W(0)=0. \quad}  \tag{6}
$$
For $\lambda<0$ the scaled limiting temperature rises toward $C_0/|\lambda|$. For $\lambda=0$ it follows the cube law throughout, and for $\lambda>0$ it eventually grows as $r_0\sqrt{2\lambda s/a}$.

To prove this, first let both the device index and the physical time tend to infinity, at arbitrary relative rates. Then $R\to\infty$ since on each bounded closed energy region $\dot Y=A+I$ eventually has a positive lower bound. The region is left in bounded time and cannot be reentered. Moreover $v\to g^{-1}(m_0)$. Indeed outside any given neighborhood, (4) gives strict inward signs with uniform margin in $aR\dot v$ after a fixed sufficiently large physical time on all sufficiently late devices. Because $Y\le C_1(1+t)$ uniformly, that neighborhood too is reached in a bounded time and cannot be left. Thus $R I\to C_0/r_0$ in the same joint limit. The product $R I$ is bounded uniformly for all times on sufficiently late devices, by this conclusion and the finite-time upper bound for $Y$.

Set $W_\delta(s)=\delta^3R(s/\delta^3)^3$. Then
$$
                 W_\delta'=\frac3a
                   \big((A/\delta)W_\delta^{1/3}+R I\big).
$$
The initial values vanish in the limit and this derivative has a uniform linear growth bound. The solutions are therefore bounded and equicontinuous on each compact interval. Every uniformly convergent subsequence solves the integral equation of (6) by dominated convergence. Its nonnegative solution is unique by separation of variables near zero, where the right side is positive, and local Lipschitz continuity away from zero. Thus the whole sequence converges. Multiplying the cube roots by $r(v)$ gives (6), using convergence of $v$ away from $s=0$ and continuity at zero. The stated large-$s$ limits follow directly by separation in (6).

This is an AI-assisted mathematical derivation for independent review.
