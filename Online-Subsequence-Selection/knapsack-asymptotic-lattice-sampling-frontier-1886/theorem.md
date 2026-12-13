# The exact sampling frontier for offline packing on an asymptotic lattice

**Abstract.** When the gaps between sampled horizons converge to a positive number in the local sampling metric, a one-parameter family of Gaussian walks on a circle gives the entire lower tradeoff between sampled and full limsups. The first walk starts at the two edges of a hole, the second at its center; after time zero both stop upon entering the hole. Their occupation measures certify matching primal and dual bounds. We prove uniqueness on the circle, strict convexity with endpoint exponents $1/2$ and $3/2$, and a mean-square rigidity statement even for laws whose profiles are not periodic.

## 1. Problem and theorem

Use the setup of [the amplification theorem 1885](https://github.com/blakestone-x/math/blob/6a7b3af86710682b2afb44654a6e7cc71529624d/Online-Subsequence-Selection/knapsack-sharp-sampling-amplification-1885/theorem.md). Here are the conventions. For $n$ iid positive sizes $W$ of distribution $F$, capacity one and unit rewards, write $P_{f,n}$ for the fractional offline optimum (proportional weights and rewards), $P_n$ for its integral counterpart, and
$$
 H_n=\sup_{0\le b\le1}\{n\mathbb E b(W):n\mathbb E[W b(W)]\le1\},
 \qquad D_n=H_n-\mathbb E P_{f,n}.
$$
The selection probability $b$ is measurable and may split atoms. An absent offer at $+\infty$, if allowed, contributes zero. Suppose $F(t)>0$ for $t>0$ and $F(tx)/F(t)\to x^d$ as $t\downarrow0$ for every $x>0$, where $d>0$. Put
$$
 \gamma=\frac1{d+1},\qquad c=\frac{d+1}{d+2},\qquad C=\frac{\gamma c}{2},
 \qquad s_n=\inf\{t:\mathbb E[W1_{\{W\le t\}}]\ge1/n\}.
$$
Fix a template $S(x)$ of regular variation index $-\gamma$ at infinity as in 1885 §1 and work throughout with laws having **$s_n\sim S(n)$**. Choose a smooth $S_0\sim S$ with $xS_0'/S_0\to-\gamma$ and set
$$
 t_n=\frac2{\gamma\sqrt{S_0(n)}}.
$$
Finite initial indices will always be ignored. Let $E$ be an infinite set of positive integers. Our sampling hypothesis is that the increasing enumeration $e_i$ of $\{t_n:n\in E\}$ satisfies
$$
                   e_{i+1}-e_i\ \longrightarrow\ p\in(0,\infty).       \tag{1}
$$
This does **not** require $e_i-ip$ bounded. The hypothesis is invariant under the specified smoothing because derivatives of the two coordinates have ratio tending to one. Such sets exist for every $p$: choose the nearest $t_n$ to each late multiple of $p$, using the vanishing mesh of all $t_n$.

Write $L=\limsup_{n\to\infty,\,n\in E}D_n$ and $U=\limsup_{n\to\infty}D_n$.
Use the variance-$c$ Gaussian density $g$ and the even positive-part kernel
$$
 K(x)=\mathbb E(\sqrt c\,Z-|x|)_+\quad (Z\text{ standard normal}).
$$
Set $g_p(x)=\sum_{j\in\mathbb Z}g(x+jp)$, $K_p(x)=\sum_{j\in\mathbb Z}K(x+jp)$ on the circle $\mathbb T=\mathbb R/p\mathbb Z$ with its ordinary length measure, **not** probability length. Put $M=\gamma p$.

**Theorem.** The finite pairs are exactly
$$
 L\ge\ell=M K_p(p/2),\qquad
 \max\{L,H(L)\}\le U\le\frac{K(0)}{K(p/2)}L .                           \tag{2}
$$
Every such pair occurs for a fixed strictly positive smooth density on $(0,\infty)$. For the integral deficits $H_n-\mathbb E P_n$ add $1/2$ to both coordinates of this set. The upper bound, all-pairs realization once the lower frontier is known, and the integral transfer are from 1885. Here is the explicit $H$:

* $\ell<C$, $H(\ell)=M K_p(0)$, and $H(q)=C$ for $q\ge C$.
* For $0<a<p/2$ let $S_a=[a,p-a]\subset\mathbb T$, $J_a=\mathbb T\setminus S_a$. Use the operator $Q_a$ on measures and its resolvent
$$
 Q_a\rho=1_{S_a}(g_p*\rho)\,dx,\qquad
 R_a=\sum_{k\ge0} Q_a^k .
$$
With $\eta_a=(\delta_a+\delta_{-a})/2$, define
$$
 \rho_a=\frac{M R_a\eta_a}{(R_a\eta_a)(\mathbb T)},\qquad
 \nu_a=R_a\delta_0,\qquad u_a=K_p*\rho_a.
$$
These resolvents count the initial state and all subsequent steps before the first **positive-time** visit to $J_a$ by a walk with independent wrapped Gaussian increments. Then
$$
 q_a=u_a(0),\qquad H(q_a)=u_a(p/2)=\max_{\mathbb T}u_a,\qquad
 H'(q_a)=-1/\nu_a(S_a).                                                \tag{3}
$$
The map $a\mapsto q_a$ decreases continuously and strictly from $C$ to $\ell$. The function $H$ is strictly convex on $[\ell,C]$, with vertical right tangent at $\ell$ and horizontal tangent at $C$.
* The endpoint equivalents are
$$
 \begin{aligned}
 H(\ell)-H(q)&\sim \sqrt{\frac{M}{2g_p(p/2)}}\sqrt{q-\ell}
                                      &&(q\downarrow\ell),\\
 H(q)-C&\sim\frac{4\sqrt2}{3p\sqrt\gamma}(C-q)^{3/2}
                                      &&(q\uparrow C).
 \end{aligned}                                                        \tag{4}
$$
* On the lower boundary $\ell\le L\le C$, the periodic extremal measure is unique, and even a nonperiodic realization has its deficit profile on a density-one set of cells in the precise sense of §5. This does not preclude exceptional sparse cells.

## 2. Folding without assuming periodic laws

The inputs from 1885 §§2–6 are as follows. For (1) the omitted radius is $p/2$, and every law with finite $L$ has
$$
 D_n=P_\mu(t_n)+o(1),\qquad P_\mu(x)=\int K(x-t)\,d\mu(t),
 \qquad \mu([0,t])\sim\gamma t,
$$
for a nonnegative measure $\mu$ on $[0,\infty)$ with uniformly bounded mass on unit intervals. Its full limsup equals $\limsup_{x\to\infty}P_\mu(x)$ because $P_\mu$ is uniformly Lipschitz. Conversely every such measure realizes its two limsups by a law at the stated scale. To obtain (2) it suffices to find the least sampled limsup and
$$
                  H(q)=\inf\{U:L\le q\}
$$
over these measures. Thus the upper and lower objects are distinct: the upper factor in (2) uses the **line** kernel $K$.

First straighten the sample grid. Map $e_i\mapsto ip$ by the increasing piecewise affine map $\Phi$, linear on each cell, on a late half-line. It satisfies $\Phi(t)\sim t$ and its slopes tend to one. Pushing $\mu$ forward (ignoring any finite prefix) preserves the mass asymptotic and unit-interval bound. For $\widetilde\mu=\Phi_\#\mu$,
$$
             P_{\widetilde\mu}(\Phi(x))-P_\mu(x)\longrightarrow0 .
$$
Indeed on any fixed window $|t-x|\le A$ the difference of the arguments $\Phi(x)-\Phi(t)$ and $x-t$ tends uniformly to zero. The tails are uniformly negligible because the late slopes lie in $[1/2,2]$ and $K$ has Gaussian decay. The inverse construction works the same way. We can therefore use the exact grid $ip$ in the optimization; denote its measure again by $\mu$.

Restrict $\mu$ to $[0,Np)$ and fold modulo $p$, dividing the resulting measure by $N$. The measures $\sigma_N$ thus obtained on $\mathbb T$ have masses tending to $M$, and
$$
 \sup_{0\le x\le p}\left|(K_p*\sigma_N)(x)
          -\frac1N\sum_{i=0}^{N-1}P_\mu(ip+x)\right|=O(1/N).          \tag{5}
$$
For points in cell $j=0,\ldots,N-1$, periodic folding counts all integer translates rather than just the $N$ cells. The missing tails are bounded in absolute value per unit mass by
$C_1(e^{-c_1 j^2}+e^{-c_1(N-1-j)^2})$ for some positive constants, including at $x=0,p$. Conversely the contributions from cells $j\ge N$ to the finite sum have bounds $C_1e^{-c_1(j-N)^2}$. Uniform cell masses and summation give (5).

Pass to a weak subsequential limit $\rho$. The potentials converge uniformly by continuity on the compact circle and bounded masses. Thus $u_\rho=K_p*\rho$ satisfies
$$
            \rho\ge0,\qquad \rho(\mathbb T)=M,\qquad
            u_\rho(0)\le L,\quad \max u_\rho\le U .
$$
Conversely repeat any such circle measure periodically on the line and restrict to the positive half-line. Its potential is $u_\rho+o(1)$ on the tail by Gaussian decay, and its mean mass per unit length is $\gamma$. Pulling back by $\Phi$ realizes precisely the pair $(u_\rho(0),\max u_\rho)$ of that measure. Consequently
$$
 \ell=\min_{\rho\ge0,\,\rho(\mathbb T)=M}u_\rho(0),\qquad
 H(q)=\min_{\rho\ge0,\,\rho(\mathbb T)=M,\,u_\rho(0)\le q}\max u_\rho
                       \qquad(q\ge\ell).                             \tag{6}
$$

The line identities $K''=g-\delta_0$ and $\int_{\mathbb R} K=c/2$ follow from differentiation on either side of zero, the unit downward jump in slope and integration of the positive part. Thus on the circle $K_p''=g_p-\delta_0$. Symmetric $K_p$ is strictly convex between successive lattice points, giving its unique minimum at $p/2$, strictly below its period mean. Hence $\ell=M K_p(p/2)<C$ with unique minimizer $\rho_{p/2}=M\delta_{p/2}$ and height $M K_p(0)$. The mean of every $u_\rho$ is $C$; $\rho_0=\gamma\,dx$ gives the constant solution at $q\ge C$.

For later use, with $\xi_j=2\pi j/p$ the unnormalized Fourier coefficients of $K_p$ are
$$
 \int_{\mathbb T} e^{-i\xi_j x}K_p(x)\,dx=
 \begin{cases}(1-e^{-c\xi_j^2/2})/\xi_j^2,&j\ne0,\\c/2,&j=0.\end{cases}
$$
They are strictly positive and summable. Thus $\int(K_p*\sigma)\,d\sigma>0$ for every nonzero real signed finite measure $\sigma$: expand the absolutely convergent series, which gives the weighted sum of squared Fourier magnitudes divided by $p$, and use density of trigonometric polynomials. In particular only $\rho_0$ gives the constant potential at mass $M$.

## 3. Two walks certify the optimizer

For $0<a<p/2$, the norm of $Q_a$ on signed measures in total variation is at most $1-2a\min g_p<1$, so the series defining $R_a$ converges in norm. Both starting measures are symmetric under reflection about zero, and this symmetry is preserved. The relations $(I-Q_a)R_a=I$ give
$$
 \begin{aligned}
 u_a''&=1_{J_a}(g_p*\rho_a)\,dx-\alpha_a\eta_a,
               &\alpha_a&=M/(R_a\eta_a)(\mathbb T),\\
 v_a''&=1_{J_a}(g_p*\nu_a)\,dx-\delta_0,
               &v_a&=K_p*\nu_a .
 \end{aligned}                                                       \tag{7}
$$
Each potential is affine on the interior of $S_a$, hence constant there by reflection, and continuous everywhere. The first is strictly convex on the open hole $J_a$ and has a unique minimum at zero. The second is **minimal** on $S_a$ and strictly larger on $J_a$: its slope is zero at $a$ since there is no atom of $v_a''$ there, and strictly increasing on $(0,a)$, hence negative there. Reflect for the other half. In particular the atom at the center belongs to the dual, not to the primal.

For every positive circle measure $\rho$ of mass $M$,
$$
    M\min v_a\ \le\ \int v_a\,d\rho
      =\int u_\rho\,d\nu_a\ \le\ u_\rho(0)+\nu_a(S_a)\max u_\rho.     \tag{8}
$$
Both inequalities are equalities for $\rho_a$: it is supported on $S_a$, and $\nu_a$ consists of the initial center atom and mass on the same plateau. Thus for $q\ge\ell$
$$
 H(q_a)=u_a(p/2),\qquad
 H(q)\ \ge\ H(q_a)-(q-q_a)/\nu_a(S_a).                                \tag{9}
$$
Equality at $q_a$ in the minimization forces $\rho$ to be supported on $S_a$, with $u_\rho(0)=q_a$ and $u_\rho=\max u_\rho$ everywhere on $S_a$, because $\nu_a$ has strictly positive density there from the first step. The signed measure $\rho-\rho_a$ is supported on $S_a$ with zero potential there, and strict positive definiteness forces it to be zero. This proves uniqueness without assuming an atom pattern or an absolutely continuous density in the interior.

Dependence of $Q_a$ on $a$ in operator norm is continuous since $\|Q_a-Q_b\|\le2|a-b|\max g_p$. On compact interior parameter intervals the resolvent norm is uniformly bounded, so $R_a$ is continuous there in operator norm. While $\eta_a$ is only weakly continuous, $Q_a\eta_a$ is continuous in variation, whence $R_a\eta_a=\eta_a+R_a Q_a\eta_a$ is weakly continuous. Thus $q_a$ and the heights are continuous. As $a\uparrow p/2$ the supports shrink to $p/2$; as $a\downarrow0$ every weak limit of $\rho_a$ has constant potential off zero, hence everywhere by continuity, giving $\rho_0$. These give the stated endpoint limits of $q_a$ and $H(q_a)$. No two parameters can have the same $q_a$, by uniqueness and the different supports (the first step has strictly positive density throughout $S_a$). Therefore $q_a$ decreases strictly and parametrizes all of $(\ell,C)$.

Finally $\nu_a(S_a)=\nu_a(\mathbb T)-1$ is continuous in the interior and strictly decreasing: the chance of surviving each fixed number of steps is nonincreasing and the chance at the first step strictly decreases. It tends to zero when $a\uparrow p/2$, by the operator norm bound $\|Q_a\|\le(p-2a)\max g_p$, and diverges as $a\downarrow0$, since each fixed step number is survived with probability tending to one. Squeezing the secant slope between the two continuous supporting slopes (9) proves (3), including strict convexity and the one-sided tangent limits.

## 4. The two endpoint laws

As $a\downarrow0$, $g_p*\rho_a\to\gamma$ uniformly by the weak limit and compactness. By (7), $u_a'(0)=0$ and $u_a''=\gamma+o(1)$ uniformly on the hole. Thus, writing $h_a=H(q_a)$,
$$
 h_a-q_a\sim\gamma a^2/2,\qquad
 h_a-C=\frac2p\int_0^a(h_a-u_a(t))\,dt\sim \frac{2\gamma a^3}{3p}.
$$
The second equivalence follows by integrating the derivative estimate $(\gamma+o(1))t$ from $t$ to $a$ before averaging. Eliminating $a$ gives (4) near $C$.

For the other end put $b=p/2-a$. By $\|Q_a\|\le2b\max g_p$, the mass of $\rho_a$ outside its two initial atoms is $O(b)$. All mass is within $b$ of the midpoint. Expanding the smooth kernel near $p/2$ and the cusp $K_p(t)=K_p(0)-|t|/2+O(t^2)$ near zero gives
$$
 q_a-\ell\sim \frac{M g_p(p/2)}2 b^2,\qquad
 M K_p(0)-h_a\sim \frac M2 b .
$$
Indeed the two atoms are at distance exactly $b$ from the midpoint; the remaining mass contributes at most $O(b^3)$ and $O(b^2)$ to these respective differences. This gives (4) near $\ell$.

## 5. Rigidity in a typical sample cell

Assume $\ell\le L\le C$ and $U=H(L)$. Take the corresponding $a$, allowing both endpoints, and use $u_0\equiv C$, $u_{p/2}=M K_p(\cdot-p/2)$ there. For each late cell define
$$
 B_i=\sup_{n:\ e_i\le t_n\le e_{i+1}}
      \left|D_n-u_a\left(p\,\frac{t_n-e_i}{e_{i+1}-e_i}\right)\right|.
$$
Then
$$
                       \frac1N\sum_{i=1}^N B_i^2\longrightarrow0.      \tag{10}
$$
In particular for any fixed tolerance the exceptional cells have natural density zero; equivalently, the errors tend to zero on a set of cells of natural density one (by the usual diagonal choice of successive tolerance cutoffs). This is stronger than convergence of the folded mean alone.

Use the straightened grid of §2 and denote its half-line measure by $\mu$. Every subsequential limit of $\sigma_N$ solves (6) at $L$, so $\sigma_N\Rightarrow\rho_a$ by uniqueness. Let $\lambda$ be the whole-line periodic extension of $\rho_a$. For a line measure $\theta$ write $\theta_N$ for its restriction to $[0,Np)$. Put $\omega_N=\mu_N-\lambda_N$. For either of $\mu,\lambda$ the removal of the exterior of the interval changes the potential inside by at most
$$
              C_2\big(e^{-c_2 x^2}+e^{-c_2(Np-x)^2}\big)
$$
for some positive constants independent of $N$. This integrates to $O(1)$ against either restricted measure and has bounded squared Lebesgue integral there. Since $P_\mu(x)\le U+o(1)$ on the tail,
$$
 \begin{aligned}
 \int P_{\mu_N}\,d\mu_N&\le NMU+o(N),\\
 \int P_{\lambda_N}\,d\mu_N&=N\int u_a\,d\sigma_N+O(1)=NMU+o(N),\\
 \int P_{\lambda_N}\,d\lambda_N&=NMU+O(1).
 \end{aligned}
$$
Here $u_a=U$ on $\operatorname{supp}\rho_a$, including at the endpoints of the parameter range. Thus
$$
        0\le\int P_{\omega_N}\,d\omega_N=o(N),\qquad
        \int_{\mathbb R}|P_{\omega_N}|^2\,dx
                          \le (c/2)\int P_{\omega_N}\,d\omega_N .
$$
Indeed on the line the multiplier $\widehat K(\xi)=(1-e^{-c\xi^2/2})/\xi^2$, filled in at zero by $c/2$, is integrable and lies between zero and $c/2$. Fourier inversion and Plancherel for convolution with the finite signed measure give these assertions using $\widehat K|\widehat\omega_N|^2$ and $\widehat K^2|\widehat\omega_N|^2$, respectively, with the same factor $1/(2\pi)$.

Consequently $\int_0^{Np}|P_\mu(x)-u_a(x)|^2dx=o(N)$. The differences have a uniform Lipschitz bound. A supremum at least $\epsilon$ on any one cell therefore costs a fixed positive amount in the squared integral on that same cell, even for an endpoint maximum. For each $\epsilon>0$ there are $o(N)$ such cells, and all suprema are bounded. This proves mean-square convergence of the cell suprema. Straightening back and using the tail $o(1)$ in §2 gives (10).

In general (10) cannot be replaced by convergence on **all** cells. On the exact grid remove the periodic measure from disjoint blocks of $j$ successive cells beginning at cell $4^j$ for each large $j$. The removed mass through the $j$th block is $O(j^2)$, preserving the required mass asymptotic. Positivity prevents any increase of the two limsups, and on cells far from all deletions both original extrema recur by the Gaussian tails. At block centers the profiles instead tend uniformly to zero. Pull back to (1) and apply the smooth realization of 1885 §3, which preserves the full potential on the tail up to $o(1)$.

## 6. Scope and reproducibility

The constant-potential property and endpoint atoms are related to classical equilibrium-measure constructions. Compare [Alfonsi and Schied](https://arxiv.org/abs/1201.2756) for energies with completely monotone kernels on an interval. Here the circle kernel is strictly convex between jumps of slope, the constraint is a cap on one sampled value, and the objective minimizes a maximum; (8) explicitly certifies the tradeoff. No completely monotone kernel theorem or external capacity formula is used. Searches on 2026-12-13 included capacitary measures, convex convolution kernels, Gaussian walks and sampled packing deficits. No historical priority, external peer review or formal verification is asserted.

Run **python3 -IB verify.py** and compare **replay.txt**. The independent finite analogues in the checker use exact rational arithmetic on cycles with a strictly positive symmetric step distribution and the corresponding discrete Poisson kernel equation. They test the resolvents, the two complementary potentials, supporting slopes and energy inequalities; they are diagnostics, not a discretization argument for the theorem.
