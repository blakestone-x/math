# All-index annealed complexity, large deviations and Gaussian fluctuations of a random elastic line

Blake Stone — mathematical research note, 31 December 2026

## Abstract

We determine the entire annealed Morse-index generating function at exponential and leading-prefactor order for a free-end elastic line in a spatially periodic, time-white Gaussian potential. An explicit one-variable renewal root gives the generating rate for every positive index tilt. The resulting annealed distribution on eigenvalue-count index has a full large-deviation principle, and a centered Gaussian fluctuation law of scale square root of line length, under every fixed positive tilt. The exact rate and variance are expressed through a single tilted first-zero-cycle distribution of the stochastic Jacobi oscillator. A regenerative terminal-reward argument establishes the Gaussian limit without differentiating an unproved uniform asymptotic.

## 1. Model, exact ingredients, and theorem

We take the free-end elastic line model of Ruzayqat–Awadelkarim [RA, §4.8, Eq. (48), Proposition 4.24]. Its spatial covariance is \(R(x)=\sum_{j=1}^r c_j^2\cos(jx)\), \(c_j>0\), independent standard Brownian temporal drivers, length \(T>0\) and constant force \(f\in\mathbb{R}\). Define
\[
 D_2=|R''(0)|>0,\qquad D_4=R''''(0)>0,\qquad b=D_4^{1/3},\qquad
 \kappa_T=\sqrt{\frac{2\pi}{D_2T}}\exp\left(-\frac{f^2T}{2D_2}\right).
\]
Write \(N_k(T)\) for the number of equilibria modulo \(2\pi\) of Morse index \(k\in\mathbb{Z}_{\ge0}\), and \(N_{\mathrm{tot}}(T)=\sum_{k\ge0}N_k(T)\). All these counts refer to the actual full free-end second-variation operator. The source proves nondegeneracy of the equilibria almost surely.

We use the exact previous finite-index manuscript [S], which proves the Rice factorization and Neumann index reduction to the normalized oscillator \(dY=Z\,dt,\ dZ=Y\,dB_t\), with one standard Brownian motion. For clarity the required ingredients of [S] are stated precisely here. Start from \((Y_0,Z_0)=(1,0)\), denote by \(J_t\) the number of its interior zeros of \(Y\) before time \(t\), and \(z_t=Z_t/Y_t\) when finite. The Neumann Morse index equals \(J_t+1\{z_t<0\}\) except on deterministic-time coordinate-zero null events. Define
\[
 F_k(t)=E_{1,0}\big[|Z_t|;\ J_t+1\{z_t<0\}=k\big].
\]
Then the exact Rice relation is \(E N_k(T)=\kappa_T b F_k(bT)\). Let \(\tau_0\) be the first positive-time zero of \(Y\) from \((1,0)\), and \(\tau_+\) the next zero when started from \((0,1)\). Define the nonnegative measures
\[
 \mu_0(ds)=E_{1,0}[|Z_{\tau_0}|;\ \tau_0\in ds],\qquad
 \mu_+(ds)=E_{0,1}[|Z_{\tau_+}|;\ \tau_+\in ds].
\]
Only finite stopping times contribute to these measures. Let \(F_0^\pm(t)\) be the absolute derivative expectations from \((1,0)\) on survival to \(t\) with ratio sign \(\pm\), and \(F_+^\pm(t)\) the corresponding expectations from \((0,1)\) before its next zero. At time zero take \(F_0^\pm(0)=0,F_+^+(0)=1,F_+^-(0)=0\). These agree with their right limits. Write \(C>0\) for the source's stable exponent, minus the lowest eigenvalue of
\[
 -\tfrac12\partial_z^2+\tfrac12 z^4-2z .
\]
As established in [S, Sections 4–6], the tilted measures \(\bar\mu_i(ds)=e^{-Cs}\mu_i(ds)\) and terminal functions satisfy
\[
 \bar\mu_0([0,t])\sim a t,\quad
 \bar\mu_+([0,t])\sim a h t,\quad
 e^{-Ct}F_0^\pm(t)\longrightarrow A_\pm>0,\quad
 e^{-Ct}F_+^\pm(t)\longrightarrow h A_\pm>0,
 \tag{1}
\]
where \(a,h\in(0,\infty)\) and \(A_\pm\) are finite constants. The cumulative masses in (1) are bounded by constants times \(1+t\), and the tilted terminal functions are uniformly bounded on \(t\ge0\). The exact renewal identity [S, Eq. (24)] says that the oscillator weighted contribution of \(j\ge1\) completed zeros followed by terminal sign \(\pm\) is
\[
 (\mu_0*\mu_+^{*(j-1)}*F_+^\pm)(t),
 \tag{2}
\]
where convolution is on the nonnegative half-line. With \(j=0\) it is \(F_0^\pm(t)\). The formulas and bounds in (1)–(2) are direct antecedents, proved in [S] using the precise Neumann index formula, killed Riccati quartic ground state, and the weighted entrance decomposition. This companion derives the all-index results from them, not merely a fixed-index asymptotic.

For any \(q>0\), define the index generating function
\[
 H_q(t):=\sum_{k\ge0}q^k F_k(t)
\]
and let
\[
 M(\lambda):=\int_{[0,\infty)} e^{-\lambda s}\mu_+(ds)
 \qquad(\lambda>C).
\]
We prove that for every \(q>0\) there is a unique \(\lambda(q)>C\) with
\[
 qM(\lambda(q))=1.
 \tag{3}
\]
Define a probability distribution on interarrival times by
\[
 \nu_q(ds)=q e^{-\lambda(q)s}\mu_+(ds),\quad
 m_q=\int s\nu_q(ds),\quad \sigma_q^2=\int (s-m_q)^2\nu_q(ds).
 \tag{4}
\]
The mean \(m_q\) and variance \(\sigma_q^2\) are finite and strictly positive. Define
\[
 B(q)=\frac{q\int e^{-\lambda(q)s}\mu_0(ds)}{m_q}
       \int_0^\infty e^{-\lambda(q)t}(F_+^+(t)+qF_+^-(t))\,dt .
 \tag{5}
\]
All factors are finite and strictly positive.

**Theorem 1 (all-index generating asymptotic).** For every fixed \(q>0\),
\[
 H_q(t)\sim B(q)e^{\lambda(q)t},\qquad
 \sum_{k\ge0}q^k E N_k(T)\sim
 \kappa_T b B(q)e^{\lambda(q)bT}.
 \tag{6}
\]
In particular \(q=1\) identifies the source's total-equilibrium exponent through the exact scalar renewal root (3), without claiming that the total-equilibrium exponent itself is new.

Define the annealed index law at tilt \(q\) by
\[
 {\mathbb{P}}_{q,T}\{K_T=k\}=
 \frac{q^k E N_k(T)}{\sum_{\ell\ge0}q^\ell E N_\ell(T)} .
 \tag{7}
\]
This is the size-weighted annealed distribution, not the empirical fraction of equilibria in a typical environment. Put \(\Lambda(u)=\lambda(e^u)\), \(u\in\mathbb{R}\).

**Theorem 2 (full annealed index law).** The function \(\Lambda\) is smooth, strictly convex, and
\[
 \Lambda'(u)=1/m_{e^u},\qquad
 \Lambda''(u)=\sigma_{e^u}^2/m_{e^u}^{3}.
 \tag{8}
\]
Its derivative ranges bijectively over \((0,\infty)\), and \(\Lambda(u)\downarrow C\) as \(u\to-\infty\). More precisely, with the earlier fixed-index constant \(\vartheta=ah\),
\[
 \lambda(q)-C\sim\vartheta q,\quad \Lambda'(\log q)\sim\vartheta q\qquad(q\downarrow0).
 \tag{8a}
\]

For each fixed \(q>0\), the family \(K_T/(bT)\) under (7) satisfies a full large-deviation principle at speed \(bT\), with good rate
\[
 I_q(x)=\sup_{u\in\mathbb{R}}\{ux-\lambda(qe^u)+\lambda(q)\}.
 \tag{9}
\]
It is infinite for \(x<0\), has value \(I_q(0)=\lambda(q)-C\), and is finite for all \(x>0\), where the maximizer is determined by \(\Lambda'(\log q+u)=x\). Its unique zero is at \(x=1/m_q\). At its low-index edge it obeys
\[
 I_q(x)=\lambda(q)-C+x\big(\log(x/(\vartheta q))-1\big)+o(x)
 \quad (x\downarrow0),
 \tag{9a}
\]
for each fixed \(q>0\).

There is also a centered Gaussian fluctuation law, at every fixed tilt \(q>0\):
\[
 \frac{K_T-bT/m_q}{\sqrt{bT}}
 \ \Longrightarrow\ \mathcal{N}(0,\sigma_q^2/m_q^3).
 \tag{10}
\]
Consequently the annealed index fraction concentrates at the stated strictly positive density. All quantities in (3)–(10) depend on the universal normalized oscillator and the index tilt, apart from the length scale \(b\). The force cancels from (7) exactly. No empirical quenched distribution, depinning threshold equality, or CLT for the random number of equilibria is asserted.

## 2. Positivity, transform root, and renewal identities

The measures \(\mu_0,\mu_+\) are locally finite by [S] (or by the finite-horizon absolute derivative moment bound for the linear oscillator). Neither has an atom at zero, since the initial point \((1,0)\) remains away from a zero for an initial nonzero interval and the oscillator from \((0,1)\) has \(Y'(0)=1\). The measure \(\mu_+\) has positive mass in every open interval of positive times: for any specified positive \(\ell\), the smooth driving path \(B(s)=-K s\), \(K=(\pi/\ell)^2\), produces \(Y(s)=\sin(\sqrt K s)/\sqrt K\) and \(Z(s)=\cos(\sqrt K s)\) from \((0,1)\), with simple first positive zero at \(\ell\) and derivative \(-1\). Continuous dependence of the oscillator on \(B\) in uniform norm follows from the linear ordinary system for \((Y,Z-BY)\) used in [S, Eq. (10)]. Under a sufficiently small neighborhood of that smooth driving path, positivity before the first zero (including near zero by positive initial derivative) and the simple crossing persist with time in the desired interval and absolute derivative bounded away from zero. Brownian full support gives positive weighted mass. In particular \(\mu_+\) is nonlattice (not supported on any arithmetic lattice), and its positive support approaches zero. The first-zero \(\mu_0\) is nonzero by the same argument starting from \((1,0)\) and a suitable deterministic negative-curvature path.

Let \(\delta=\lambda-C>0\). By (1),
\[
 M(\lambda)=\int e^{-\delta s}\bar\mu_+(ds)<\infty,
\]
and \(M(\lambda)\to\infty\) as \(\lambda\downarrow C\) by monotone convergence and infinite total mass of \(\bar\mu_+\). It is smooth and strictly decreasing on \((C,\infty)\), by dominated convergence for all derivatives on compact subintervals and the measure having positive masses away from zero. The same bound shows \(M(\lambda)\to0\) as \(\lambda\to\infty\), by using a fixed \(\lambda_0>C\) for domination and no atom at zero. The intermediate value theorem gives the unique root (3). The interarrival law (4) has a finite positive exponential moment, since \(\lambda(q)>C\), full support on positive times, no mass at zero, and is nonlattice. It therefore has finite strictly positive mean and variance. The transform of \(\mu_0\) at \(\lambda(q)\) is likewise finite and nonzero.

Define \(G_{0,q}(t)=F_0^+(t)+qF_0^-(t)\), \(G_{+,q}(t)=F_+^+(t)+qF_+^-(t)\). The sign contribution accounts for the terminal extra one in the index. Summing (2) over zero counts gives, with all terms nonnegative, the exact identities
\[
 \begin{aligned}
 H_{+,q}(t)&=\sum_{j\ge0}q^j(\mu_+^{*j}*G_{+,q})(t),\\
 H_q(t)&=G_{0,q}(t)+q(\mu_0*H_{+,q})(t).
 \end{aligned}
 \tag{11}
\]
Here the first series is the normalized entrance-process generating function from \((0,1)\), and the second accounts for the first completed zero from \((1,0)\). These are just the strong-Markov weighted restart identities; no finite-mean renewal approximation has yet been made.

Throughout Sections 3 and 5, fix \(q>0\), use \(\lambda=\lambda(q)\), \(m=m_q\), \(\sigma^2=\sigma_q^2\), and \(\nu=\nu_q\). Set
\[
 g_0(t)=e^{-\lambda t}G_{0,q}(t),\quad
 r_\pm(t)=
 \begin{cases}
 e^{-\lambda t}F_+^+(t),&+,\\
 q e^{-\lambda t}F_+^-(t),&-,
 \end{cases}
 \quad
 r(t)=r_+(t)+r_-(t).
 \tag{12}
\]
By (1) these functions are bounded by \(C_q e^{-(\lambda-C)t}\). The forcing \(r(t)\) is continuous on \([0,\infty)\). At a deterministic \(t>0\) the oscillator coordinates (from either nonzero initial vector) have zero probability of equaling zero, by the Hörmander argument in [S, Section 2]. Its sample paths are continuous, so survival and terminal-sign indicators converge almost surely as time approaches that point (the exceptional event that the first zero occurs exactly there is contained in the coordinate-zero event). The linear oscillator supremum moment bound on a surrounding compact time interval provides domination. For the entrance start \((0,1)\), survival and positive ratio hold on some random nonzero initial time interval, and the derivative tends to one, giving the prescribed right limit at zero, again by the moment bound. This proves continuity. A continuous nonnegative function with an exponentially decaying upper bound is directly Riemann integrable: compact intervals have converging upper and lower Riemann sums by uniform continuity, while the upper sums on the tail are uniformly bounded by a geometric series tending to zero. Also \(\int r>0\), since \(r(0)=1\) and \(r\) is continuous.

## 3. Exact generating coefficient by the key renewal theorem

Write \(U=\sum_{j\ge0}\nu^{*j}\) for the ordinary renewal measure, including the unit mass at zero. It is locally finite. For example choose \(s>0\), \(\int e^{-s x}\nu(dx)<1\), and for every finite \(v\)
\[
 \sum_{j\ge0}\nu^{*j}([0,v])
 \le e^{s v}\sum_{j\ge0}\left(\int e^{-s x}\nu(dx)\right)^j<\infty.
\]
Thus every tilted series in (11) is finite at fixed time. The first equality there becomes
\[
 Z(t):=e^{-\lambda t}H_{+,q}(t)=(U*r)(t).
\]
By the classical key renewal theorem for a nonarithmetic probability distribution on positive times with finite mean and a directly Riemann integrable forcing,
\[
 Z(t)\longrightarrow
 z_\infty:=\frac1m\int_0^\infty r(v)\,dv\in(0,\infty).
 \tag{13}
\]
Its hypotheses were verified above. The function \(Z\) is bounded on \([0,\infty)\): on compact intervals use bounded \(r\) and local finiteness of \(U\); at infinity (13) applies.

Put \(\rho_0(ds)=q e^{-\lambda s}\mu_0(ds)\) with finite positive total mass \(A=\rho_0([0,\infty))\). The second identity in (11) gives
\[
 e^{-\lambda t} H_q(t)=g_0(t)+(\rho_0*Z)(t).
\]
The first term tends to zero, and for every fixed \(s\), \(Z(t-s)1_{\{s\le t\}}\to z_\infty\), with a uniform bound. Dominated convergence with respect to \(\rho_0\) yields \(e^{-\lambda t}H_q(t)\to A z_\infty=B(q)\). This proves the first assertion of (6). Multiplication of the exact Rice relation by \(q^k\), summation using Tonelli, and substitution \(t=bT\) establish the second. It also verifies normalization of (7) for all sufficiently large \(T\) (indeed \(F_0^+(t)>0\) for each \(t>0\), by support of the oscillator), and finiteness for every fixed positive tilt and time.

## 4. Derivative identities and full large-deviation law

Put \(u=\log q\). The root equation becomes
\[
 u+\log M(\Lambda(u))=0 .
\]
The smooth inverse function theorem applies at every point since \(M'\) is strictly negative and finite at the root. Differentiation using the probability tilt (4) gives
\[
 -(\log M)'(\lambda)=m_{e^u},\qquad
 (\log M)''(\lambda)=\sigma_{e^u}^2,
\]
and hence (8) by implicit differentiation twice. These quantities are strictly positive. Thus \(\Lambda\) is smooth and strictly convex. Monotonicity of the inverse from the root equation shows \(\Lambda(u)\downarrow C\) as \(u\to-\infty\) and \(\Lambda(u)\to\infty\) as \(u\to\infty\).

The derivative range is exactly \((0,\infty)\). As \(\lambda\downarrow C\), the tilted probability law has denominator \(M(\lambda)\to\infty\), while its numerator mass on any fixed compact interval stays bounded by local finiteness, so its mean tends to infinity (for any \(R>0\) it puts asymptotic probability one on \([R,\infty)\)). Hence \(\Lambda'(u)\downarrow0\) as \(u\to-\infty\). As \(\lambda\to\infty\), its mean tends to zero: for any \(\epsilon>0\), the measure \(\mu_+\) gives positive mass to \((0,\epsilon/2]\), so the denominator is at least \(e^{-\lambda\epsilon/2}\mu_+((0,\epsilon/2])\). For fixed \(\lambda_0>C\), the numerator of the tail mean on \([\epsilon,\infty)\) is at most \(e^{-(\lambda-\lambda_0)\epsilon}\int x e^{-\lambda_0 x}\mu_+(dx)\), whose quotient by that denominator tends to zero. The remaining part of the normalized mean is at most \(\epsilon\). This proves \(\Lambda'(u)\uparrow\infty\) as \(u\to\infty\).

The sharper low-tilt behavior (8a) follows from the linear cumulative growth in (1). Put \(C_+(t)=\bar\mu_+([0,t])\), so \(C_+(t)\sim\vartheta t\) and \(C_+(t)\le C_1(1+t)\), with no zero atom. For \(\delta\downarrow0\), integration by parts and then dominated convergence after \(v=\delta s\) give
\[
 \delta M(C+\delta)
 =\int_0^\infty e^{-v}\delta C_+(v/\delta)\,dv\longrightarrow\vartheta.
\]
For the first-moment transform \(M_1(C+\delta)=\int s e^{-\delta s}\bar\mu_+(ds)\), another integration by parts gives
\[
 \delta^2 M_1(C+\delta)
 =\int_0^\infty(v-1)e^{-v}\delta C_+(v/\delta)\,dv
 \longrightarrow \vartheta\int_0^\infty(v-1)v e^{-v}dv=\vartheta.
\]
The integrands are dominated by constants times \((1+v)^2e^{-v}\), and all boundary terms vanish by the cumulative growth and absence of the zero atom. Thus the normalized mean \(M_1/M\sim1/\delta\). At the root \(qM(C+\delta)=1\), we have \(\delta\sim\vartheta q\), and the derivative \(1/m_q\sim\delta\), proving (8a). This explicitly links the extensive-index family to the coefficient in the previous fixed-index polynomial hierarchy.

For each real \(u\), the exact normalization (7) and (6) imply the moment generating function limit
\[
 \lim_{T\to\infty}\frac1{bT}\log E_{q,T}e^{u K_T}
 = \lambda(q e^u)-\lambda(q).
 \tag{14}
\]
It is finite and differentiable for all real \(u\). By the standard Gärtner–Ellis theorem the exponential upper bound holds for closed sets and the lower bound holds at the exposed points of the Legendre transform. More explicitly exponential tightness follows directly by Markov's inequality with any fixed positive \(u\), since \(K_T\ge0\). For every \(x>0\), because the derivative range is \((0,\infty)\), the Legendre transform has its unique stationary maximizer at \(u=\Lambda'^{-1}(x)-\log q\). These are all exposed points, and the standard exponential tilting argument in the theorem supplies the lower bound there. The rate is good because the transform is lower semicontinuous and goes to infinity at positive infinity by the bound \(I_q(x)\ge ux-\lambda(qe^u)+\lambda(q)\) for any fixed \(u>0\). At \(x<0\) it is infinite by letting \(u\to-\infty\), consistent with the absence of such indices.

For completeness at \(x=0\) the Legendre value is
\[
 I_q(0)=\lambda(q)-C
\]
by the lower limit of \(\Lambda\). We get the lower bound there directly from the fixed-index stable asymptotic in [S], or (1):
\[
 \lim_{T\to\infty}(bT)^{-1}\log {\mathbb{P}}_{q,T}(K_T=0)
 =C-\lambda(q) .
\]
Thus any open set containing zero has its required lower bound at zero as well. Together with the positive exposed points this gives the full LDP on the real line, not just on its interior. Strict convexity of the cumulant implies that the unique zero of the rate is at \(\Lambda'(\log q)=1/m_q\): there the derivative of the maximand at \(u=0\) is zero and its value is zero, whereas at any different positive \(x\) (and at zero by \(\lambda(q)>C\)) a small signed \(u\) makes the value positive. This proves (9) and the stated concentration. To obtain (9a), for \(x>0\) let \(q_x=q e^u\) be the unique tilt at its maximizing \(u\); then \(x=\Lambda'(\log q_x)\). As \(x\downarrow0\), (8a) gives \(q_x\sim x/\vartheta\) and \(\lambda(q_x)=C+x+o(x)\). Substitution in \(I_q(x)=x\log(q_x/q)-\lambda(q_x)+\lambda(q)\) proves the stated low-index expansion.

## 5. A regenerative proof of the annealed index CLT

We give an explicit argument because differentiating (6) or (14) alone would not justify a central limit theorem. Continue to fix \(q\); let \(A=\rho_0([0,\infty))>0\), and define a probability measure \(\nu_0=\rho_0/A\). This first-delay distribution has a positive exponential moment: \(\lambda>C\), and the tilted initial measure satisfies the linear cumulative bound in (1). Independently sample a first delay \(D\sim\nu_0\), and iid \(X_1,X_2,\ldots\sim\nu\). Define delayed renewal times
\[
 S_n=D+\sum_{i=1}^{n-1}X_i,\quad n\ge1.
 \tag{15}
\]
All delays are strictly positive almost surely. Write \(U_0=\nu_0*U\); this is the delayed renewal measure, equal to the sum of the laws of the \(S_n\). Let \(r_\pm\) be the terminal rewards from (12).

The exact contribution of paths in the tilted annealed law with \(n\ge1\) completed zeros and terminal sign \(\pm\), after factoring \(e^{\lambda t}\), is
\[
 A\,E\big[1_{\{S_n\le t\}}r_\pm(t-S_n)\big].
 \tag{16}
\]
The corresponding index is \(n\) for positive sign and \(n+1\) for negative sign. The remaining paths (zero completed zeros) have total mass \(g_0(t)\), which tends to zero exponentially. The total mass in (16), summed over \(n\) and signs, converges to \(A z_\infty\) by (13) and the normalization in Section 3. Thus after normalization these weights represent the law (7) at normalized time \(t=bT\). They can be realized on the common probability space of the delayed renewal process with a chosen terminal renewal number, using the indicated nonnegative weight for each possible terminal number; no survival requirement is placed on the next sampled artificial delay, because the terminal no-crossing weight is already encoded in \(r_\pm\).

We need two uniform elementary renewal bounds. First,
\[
 \sup_{s\ge0} U([s,s+1])<\infty,\qquad
 \sup_{s\ge0} U_0([s,s+1])<\infty.
 \tag{17}
\]
For the ordinary renewal process, stop at the first renewal at or beyond \(s\). If it is beyond \(s+1\) there are no renewals in the window. Otherwise all additional renewals before \(s+1\) are a fresh ordinary renewal process of available time at most one, by independence of future increments after this stopping index. Thus the conditional expected window count is at most \(U([0,1])\), which is finite by local finiteness; the same argument includes the first renewal at zero. For \(U_0=\nu_0*U\), integrate the shifted ordinary-window bound (if its lower endpoint is negative, the intersection with \([0,\infty)\) has length at most one). This proves (17), and also \(U([0,v])\le C(1+v)\) for all \(v\ge0\).

Second, the overshoot of the delayed renewal process at a deterministic time is uniformly tight, indeed has a uniform exponential bound. Let \(J_a=\min\{n\ge1:S_n>a\}\), which is finite a.s. by the strong law of large numbers for positive iid \(X_i\) of finite nonzero mean. For \(R>0\) the event \(S_{J_a}-a>R\) is either the event \(D>a+R\), or the event that some renewal \(S_n\le a\) is followed by the next interval greater than \(a+R-S_n\). By a union bound and the independent next delay,
\[
 P(S_{J_a}-a>R)\le
 P(D>a+R)+\int_{[0,a]}\nu((a+R-s,\infty))\,U_0(ds).
 \tag{18}
\]
The exponential moments of \(D,\nu\) give an upper bound \(Ce^{-cR} [1+\int_{[0,a]} e^{-c(a-s)}U_0(ds)]\). By (17), split this integral into unit windows counted backwards from \(a\) to bound it by a convergent geometric series uniformly for \(a\ge0\). This proves the asserted exponential overshoot bound.

Take a time window \(w=t^{1/4}\) (any sequence \(w\to\infty,w=o(\sqrt t)\) would work in this argument) and set \(a_t=t-w\) for large \(t\). The mass in (16) of terminal renewals at or before \(a_t\), summed over signs, is
\[
 A\int_{[0,a_t]}r(t-s)U_0(ds)
 \le C e^{-c w},
 \tag{19}
\]
using the exponential bound on \(r\) and (17) as in (18). This mass is negligible. Now stop at the first delayed renewal \(S_J>a_t\), \(J=J_{a_t}\). Conditional on the history up to this stopping index, future increments are iid \(\nu\) by independence, and the total weight of paths terminating at this or a later renewal equals
\[
 1_{\{S_J\le t\}} Z(t-S_J).
 \tag{20}
\]
Here \(Z=U*r\) from (13); (20) does not include the common factor \(A\). By (18), \(S_J-a_t=O_P(1)\) uniformly as \(t\to\infty\), so \(t-S_J=w-(S_J-a_t)\to\infty\) in probability and \(P(S_J>t)\to0\). Since \(Z(v)\) is bounded and tends to \(z_\infty>0\), the conditional total normalizer in (20) converges to \(z_\infty\) in probability and in \(L^1\). In particular weighting the marginal law of the history through \(J\), or any measurable function of \(J\), by (20) and normalizing changes it by \(o(1)\) in total variation: for any event the difference from the unweighted probability is bounded by \(E|1_{\{S_J\le t\}}Z(t-S_J)-z_\infty|\) and the difference of the two normalizers, divided by a denominator bounded away from zero. This bound is independent of the event.

We also need to bound the difference between the terminal renewal number \(n\) and this earlier \(J\), under the terminal-weighted probability law. For an ordinary renewal process with available time \(v\), the additional-count weighted reward is
\[
 Z_1(v)=\sum_{j\ge0} j(\nu^{*j}*r)(v)
       =(U*Z)(v)-Z(v).
\]
The last identity holds by nonnegative summation: \(U*U\) has coefficient \(j+1\) on \(\nu^{*j}\); local finiteness and boundedness of \(r\) justify every integral. Hence
\[
 0\le Z_1(v)\le \sup_{u\ge0}Z(u)\,U([0,v])\le C(1+v).
\]
On the event in (20), \(0\le t-S_J\le w\). Averaging this bound over the stopped histories shows that the weighted expectation of \(n-J\) over the retained terminal paths is at most \(C(1+w)\) after multiplication by \(A\). The normalizing mass of these paths tends to \(A z_\infty>0\). Markov's inequality therefore gives \((n-J)/\sqrt t\to0\) in probability under their normalized terminal-weighted law. The terminal sign adds at most one to the index and so is negligible on this scale. The excluded earlier paths or zero-completed-zero contribution have vanishing normalized mass by (19) and \(g_0(t)\to0\).

Finally the standard renewal counting CLT (or the elementary inversion of the iid sum CLT) for the delayed times (15) gives
\[
 \frac{J_{a_t}-a_t/m}{\sqrt{a_t}}
 \Longrightarrow \mathcal{N}(0,\sigma^2/m^3)
\]
under their ordinary probability law. To verify it directly, write \(N(a)=\max\{n:S_n\le a\}\) with \(N(a)=0\) if there is no such renewal, so \(J_a=N(a)+1\). For integer \(n\), \(P(N(a)\le n)=P(S_{n+1}>a)\). When \(n=\lfloor a/m+x\sqrt a\rfloor\), \(S_{n+1}=D+\sum_{i=1}^n X_i\); the first delay divided by \(\sqrt a\) converges to zero in probability, so the usual iid finite-variance CLT yields the displayed convergence with variance \(\sigma^2/m^3\). This remains valid for \(a=a_t\to\infty\). Because \(t-a_t=w=o(\sqrt t)\), replacing \(a_t\) in the centering and denominator by \(t\) does not change the limit. By (20) the same CLT holds after the terminal-path marginal weighting of \(J\). The remaining renewal and sign errors vanish on this scale, and (19) and the zero-completed-zero estimates show that the full normalized law has the same limit. Substituting \(t=bT\) proves (10).

This central limit proof uses only the fixed-\(q\) key renewal theorem and standard iid CLT, with a direct control of terminal weights, tight overshoot, and the number of final short-window renewals. No estimate uniform in a neighborhood of the tilt parameter and no formal differentiation of an asymptotic equivalent was used.

## 6. Interpretation and sources

The generating root equation (3) identifies a one-variable renewal transform of the weighted Jacobi cycles as the source of every annealed index rate, from the previously identified stable spectral exponent (\(q\downarrow0\)) to the total count (\(q=1\)) and general positive tilts. The fixed-index polynomial law in [S] concerns the edge of the same hierarchy; (9)–(10) determine both extensive fluctuations and the central fluctuation law under every fixed tilt. The scalar cumulant second derivative in (8) agrees with the direct regenerative CLT variance. This is a statement about the ratios of expected equilibrium counts; it does not give the fraction of unstable directions in a typically drawn random medium without size bias.

[RA] Hamza Ruzayqat, Elsiddig Awadelkarim, *Stochastic differential equations with coupled boundary conditions: solution paths, conditioned laws and their simulation*, arXiv:2612.48303v1 (30 December 2026), https://arxiv.org/abs/2612.48303v1. Actual Theorem 4.16 and Proposition 4.24 provide the exact elastic-line oscillator Rice relation, all and stable expectations, and the stable quartic operator. No novelty is claimed for the stable exponent.

[S] Blake Stone, *The annealed finite-Morse-index hierarchy of equilibria of a random elastic line*, 31 December 2026, accompanying exact manuscript. Its fixed-index result, white-noise Neumann index formula, killed-quartic smoothing, weighted cycle/entrance measures and renewal identities are directly used. In particular (1)–(2) are its prior ingredients, not new results of this companion.

[FLRT] Yan V. Fyodorov, Pierre Le Doussal, Alberto Rosso, Christophe Texier, *Exponential number of equilibria and depinning threshold for a directed polymer in a random potential*, Annals of Physics (2018), arXiv:1703.10066v3, https://arxiv.org/abs/1703.10066, actual §4.1, §4.3. Earlier Kac–Rice/Schrödinger oscillator and all/stable counting framework; no first total rate or first Riccati method claimed.

Classical renewal theorem, independent-sum central limit theorem, and Gärtner–Ellis theorem are used in their standard ranges, with hypotheses checked. Related random Schrödinger literature on Lyapunov exponents, rotation numbers, and unweighted spectral node counts is antecedent at the level of methods, not asserted to be new. The precise additional result is the positive-index-tilted weighted renewal equation and prefactor, annealed full large-deviation rate, and the proved Gaussian index law for the free-end model. Targeted historical/current searches found the all/stable elastic-line results and related distinct disordered-operator and high-dimensional landscape work, not this exact weighted index law.

