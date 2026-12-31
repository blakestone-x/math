# The annealed finite-Morse-index hierarchy of equilibria of a random elastic line

Blake Stone — mathematical research note, 31 December 2026

## Abstract

For a one-dimensional elastic line in a time-white, spatially periodic Gaussian random potential under a constant force, Ruzayqat and Awadelkarim identify the annealed rate for the number of stable equilibria through a quartic Schrödinger operator. We determine the asymptotic number of equilibria at each fixed finite Morse index. Every fixed index has the same exponential rate as the stable count, and the quotient of its annealed count by the stable count has an exact polynomial asymptotic of degree equal to the index, with a single strictly positive universal coefficient. A weighted Riccati renewal decomposition, a killed-semigroup smoothing estimate for singular terminal functions, and the Neumann Sturm index formula give the result.

## 1. Exact source model and statement

We consider precisely the elastic line in [RA, §4.8, Eq. (48), Proposition 4.24], with free ends, length \(T>0\), constant force \(f\in\mathbb{R}\), and a spatially periodic, time-white Gaussian potential
\[
 V(dt,x)=\sum_{j=1}^r c_j(\cos(jx)\,dW_{2j-1}(t)+\sin(jx)\,dW_{2j}(t)),\quad c_j>0,
\]
where \(r\ge1\) is finite and the \(W_j\) are independent standard Brownian motions. Its spatial covariance is \(R(x)=\sum_{j=1}^r c_j^2\cos(jx)\), so put \(D_2=|R''(0)|>0\), \(D_4=R''''(0)>0\), and \(b=D_4^{1/3}\). The equilibrium equation in [RA] is
\[
 du=v\,dt,\qquad
 dv=-f\,dt+\sum_{j=1}^r j c_j(\cos(ju)\,dW_{2j}-\sin(ju)\,dW_{2j-1}),\qquad v(0)=v(T)=0.
\]
Equilibria are counted modulo simultaneous translation by \(2\pi\). At a nondegenerate equilibrium, its Morse index is the number of strictly negative eigenvalues, counted with multiplicity, of its free-end (Neumann) second-variation operator. Write \(N_k(T)\) for the number of equilibria of Morse index \(k\), \(k\in\mathbb{Z}_{\ge0}\); \(N_0(T)\) is the stable count. The source proves nondegeneracy at all equilibria almost surely and obtains the Rice formula below. We do not claim a new Rice formula, the stable exponent, or a depinning threshold equality.

Define the normalized stochastic oscillator, driven by one standard Brownian motion \(B\):
\[
 dY=Z\,ds,\quad dZ=Y\,dB_s.
 \tag{1}
\]
When the initial condition is \((Y_0,Z_0)=(1,x)\), put \(\tau=\inf\{s>0:Y_s=0\}\) and, before \(\tau\), \(z=Z/Y\). Its normalized Riccati process solves
\[
 dz=dB_s-z^2\,ds,\quad z(0)=x,\quad
 Y_s=\exp\left(\int_0^s z_a\,da\right)\quad(s<\tau).
 \tag{2}
\]
Let
\[
 \mathcal{H}=-\tfrac12\partial_z^2+\tfrac12 z^4-2z
\]
be the self-adjoint Schrödinger operator on \(L^2(\mathbb{R})\) with its standard closed semibounded form realization. Write its simple lowest eigenvalue as \(-C\), and its positive normalized eigenfunction as \(\psi\). This is exactly the stable spectral constant \(C_{\rm st}\) of [RA, Proposition 4.24(ii)].

We define two normalized weighted renewal measures. First start (1) from \((1,0)\) and define
\[
 \mu_0(ds)=E_{1,0}[|Z_\tau|;\ \tau\in ds,\ \tau<\infty].
 \tag{3}
\]
Next start from \((0,1)\), and let \(\theta=\inf\{s>0:Z_s=0\}\). Until \(\theta\), \(Z_s>0\) and \(Y_s>0\) for \(s>0\). Define
\[
 \eta(ds)=E_{0,1}[Y_\theta;\ \theta\in ds,\ \theta<\infty].
 \tag{4}
\]
Both are locally finite positive measures. Below we prove that
\[
 a:=\lim_{t\to\infty}\int_{(t,t+1]} e^{-Cs}\mu_0(ds)>0,\qquad
 h:=\int_0^\infty e^{-Cs}\eta(ds)\in(0,\infty).
 \tag{5}
\]
They involve only the normalized oscillator (1). Put \(\vartheta=ah>0\).

**Theorem.** For each fixed nonnegative integer \(k\), as \(T\to\infty\),
\[
 E N_k(T)
 \sim \frac{(\vartheta bT)^k}{k!}\,E N_0(T).
 \tag{6}
\]
Equivalently there is a universal constant \(A_0>0\) such that, with the source's Rice prefactor
\[
 \kappa_T=\left(\frac{2\pi}{D_2T}\right)^{1/2}
          \exp\left(-\frac{f^2T}{2D_2}\right),
\]
one has
\[
 E N_k(T)\sim \kappa_T\, b\, A_0
           \frac{(\vartheta bT)^k}{k!}\exp(CbT).
 \tag{7}
\]
In particular every fixed finite index has exponential rate
\[
 \lim_{T\to\infty}T^{-1}\log E N_k(T)=Cb-\frac{f^2}{2D_2}.
 \tag{8}
\]
The constants \(a,h,A_0\) are defined through explicit one-dimensional killed or entrance quantities in the proof, and are strictly positive and finite. The result is annealed and for each fixed \(k\); it does not assert concentration, a growing-index or total-index law, a typical complexity rate, or a new depinning threshold.

## 2. The Morse index reduction to oscillator zero counts

The source [RA, Proposition 4.24(i)] introduces the Jacobi field \(\zeta_t=\partial u_t/\partial u_0\) with initial data \(\zeta_0=1,\dot\zeta_0=0\). In their notation
\[
 d\zeta_t=\dot\zeta_t\,dt,\qquad d\dot\zeta_t=\sqrt{D_4}\,\zeta_t\,dB_t.
\]
Under the source's Rice conditioning, this oscillator has the same law as without conditioning: their proof uses the two independent Brownian martingales for the shooting velocity and Jacobi variation. Their Theorem 4.16 then gives, for any nonnegative measurable functional of the Jacobi field, the expectation of the corresponding equilibrium sum as the Jacobi expectation weighted by \(\kappa_T|\dot\zeta_T|\). This is the same Rice argument used by them for the stable count; indicators of the index below are measurable and can be included by nonnegative approximation or by the measurable-function version of their theorem.

The second-variation form along a fixed equilibrium is, after the time scaling below, the one-dimensional random form
\[
 q_B(g)=\int_0^s |g'(r)|^2dr+\int_0^s |g(r)|^2dB_r,\qquad g\in H^1(0,s).
 \tag{9}
\]
With \(B_0=0\), the last integral is defined pathwise as
\[
 B_s|g(s)|^2-2\Re\int_0^s B_r\overline{g(r)}g'(r)\,dr.
\]
This agrees with the source's second variation (and for a deterministic test uses the integration-by-parts integral). The form is closed and bounded below on \(H^1\): the endpoint trace and mixed integral obey a bound \(\epsilon\|g'\|_2^2+C_{\epsilon,B,s}\|g\|_2^2\) for every \(\epsilon>0\) by the one-dimensional trace inequality and Cauchy–Schwarz with Young's inequality; thus its form norm after a positive shift is equivalent to the \(H^1\) norm. The same argument holds on the closed right-Dirichlet subspace \(\{g:g(s)=0\}\). Both operators have compact resolvent by the compact embedding \(H^1(0,s)\subset L^2(0,s)\). The left endpoint is a natural Neumann condition and the right endpoint is respectively natural Neumann or Dirichlet. Everything can be considered first over real functions; complexification preserves the count.

Let \((Y,Z)\) solve the normalized oscillator (1) from \((1,0)\), for this fixed continuous sample path \(B\). Integrating the equation \(dZ=Y\,dB\) by parts gives the deterministic linear ODE for \((Y,p)\), \(p=Z-BY\):
\[
 Y'=p+BY,\qquad p'=-B(p+BY).
 \tag{10}
\]
Thus both coordinates \(Y,Z\) are continuous, \(Y\) is continuously differentiable with derivative \(Z\), and the two never vanish simultaneously: the ODE has a nonsingular fundamental matrix at every time since its coefficients are continuous (the trace of its matrix is zero). All zeros of \(Y\) are simple and their number on \([0,s]\) is finite. Indeed, an accumulation of zeros would force by continuity both \(Y\) and its derivative to vanish at the limit point (including one-sided accumulation at an endpoint), contradicting nonsingularity.

If \(Y(s)\ne0\), the Morse index of the right-Dirichlet form equals the number \(J_s\) of zeros of \(Y\) in \((0,s)\). Here is a justification for the distributional potential. Approximate \(B\) uniformly by smooth real \(B_n\) with \(B_n(0)=0\). Then the forms \(q_{B_n}\) on the same \(H^1\) domain converge to \(q_B\) in relative form norm: the error is bounded by \(\|B_n-B\|_\infty(|g(s)|^2+2\|g\|_2\|g'\|_2)\). A common positive shift of these forms is uniformly equivalent to the \(H^1\) norm by boundedness of \(B_n\), so their shifted relative form differences tend uniformly to zero. By min–max the eigenvalues of the Dirichlet-end form converge in order after the shift, with uniform growth lower bounds. Zero is not a Dirichlet-end eigenvalue if \(Y(s)\ne0\): the weak equation at spectral parameter zero gives (10) with left Neumann data, whose solution space is spanned by \(Y\). (This follows also directly by testing the weak form and integrating the distributional equation \(dZ=Y\,dB\) with the natural endpoint.) Hence the number of negative eigenvalues is eventually constant under this approximation. For smooth potentials \(B_n'\) the classical mixed Neumann–Dirichlet Sturm oscillation theorem gives the count by the interior zeros of its left-Neumann zero-energy solution. From (10), ordinary linear ODE continuity gives \(Y_n\to Y\) and \(Z_n\to Z\) uniformly. All interior zeros are simple, endpoints are nonzero, and near each zero the derivative has a fixed sign and is bounded away from zero; outside disjoint small neighborhoods the function is bounded away from zero. Thus the zero counts are eventually identical. This proves the claimed Dirichlet count.

For the Neumann form (9), the domain has the direct decomposition into the right-Dirichlet domain and \(\operatorname{span}\{Y/Y(s)\}\) whenever \(Y(s)\ne0\). The two components are orthogonal for the polarized form: for any \(g\in H^1\), integration by parts in \(dZ=Y\,dB\) with \(Z(0)=0\) gives \(q_B(Y,g)=Z(s)g(s)\) over real functions. Consequently the scalar form on the extra one-dimensional component has coefficient \(Z(s)/Y(s)\). The direct orthogonal splitting gives the index identity
\[
 \operatorname{ind} q_B= J_s+1\{Z(s)/Y(s)<0\}=J_s+1\{z_s<0\}.
 \tag{11}
\]
In (11) \(z_s\) is the ratio \(Z_s/Y_s\), including after any zero, with its natural interpretation on the projective line. The identity does not presume a sign for \(Y(s)\).

Under the stochastic oscillator law at any fixed \(s>0\), both \(P(Y_s=0)\) and \(P(Z_s=0)\) are zero. For explicit justification use local Hörmander hypoellipticity on \(\mathbb{R}^2\setminus\{0\}\): the drift and noise vector fields are \(V_0=z\partial_y\) and \(V_1=y\partial_z\) in oscillator coordinates \((y,z)\); the Itô–Stratonovich correction is zero. Their bracket \([V_0,V_1]=z\partial_z-y\partial_y\) and its bracket with \(V_0\), proportional to \(z\partial_y\), span the tangent space together with \(V_1\) at every nonzero point. Indeed if \(y\ne0\) then \(V_1,[V_0,V_1]\) suffice; if \(y=0,z\ne0\) then the two successive brackets suffice. The global linear SDE is nonexplosive and (10) avoids the origin. The diffusion therefore has a density locally on this open set at every positive time by the standard Hörmander theorem (localization is legitimate). The two coordinate zero sets are Lebesgue-null. In the Rice expectation these exceptional paths contribute zero as well. This is compatible with the source's stronger nondegeneracy assertion for the equilibrium Hessian.

Now set \(s=bT\), \(Y_s=\zeta_{s/b}\), \(Z_s=b^{-1}\dot\zeta_{s/b}\); Brownian time scaling gives (1). The second-variation form scales by a positive factor \(b\) under the change of variables, keeping its index: \(dt=ds/b\), \(\dot g=b g'\), and \(\sqrt{D_4}\,dB_t=b\,d\widetilde B_s\) since \(\sqrt{D_4}/\sqrt b=b\). Thus the source Rice calculation and (11) give
\[
 E N_k(T)=\kappa_T\,b\,F_k(bT),\qquad
 F_k(s):=E_{1,0}[|Z_s|;\ J_s+1\{z_s<0\}=k].
 \tag{12}
\]
It remains to prove the fixed-\(k\) asymptotic of these normalized quantities.

## 3. A killed Riccati semigroup with linear-growth terminal functions

For the oscillator started from \((1,x)\), prior to its first positive zero \(\tau\) the ratio solves (2) with negative-infinity explosion at that zero. There is no upward explosion because the drift of \(z\) is nonpositive and the Brownian path is bounded on finite intervals; the simple first zero of \(Y\) has negative, nonzero derivative and hence gives \(z\to-\infty\). Conversely while \(Y\) is strictly positive the ratio is finite. Put for nonnegative measurable \(G\)
\[
 P_t^w G(x)=E_{1,x}[Y_t G(z_t);\,\tau>t].
\]
We use \(P_t^w\) only on nonnegative \(G\) with \(G(z)\le C_G(1+|z|)\), so the expectation is finite. In fact \(Y_tG(z_t)\le C_G(|Y_t|+|Z_t|)\) on survival. For every \(p\ge2\) and fixed \(t_0>0\), the linear oscillator satisfies the standard Itô/BDG and Gronwall estimate
\[
 E_{1,x}\sup_{0\le t\le t_0}(|Y_t|+|Z_t|)^p
 \le C_{p,t_0}(1+|x|)^p .
 \tag{13}
\]
For example, write each coordinate as its initial value plus its drift or martingale integral, apply convexity of the time integral and the Burkholder–Davis–Gundy inequality, then bound the resulting integral of the same running supremum and apply Gronwall; localization removes any integrability assumption, since the coefficients are globally linear.

The gauge transform is
\[
 P_t^wG(x)=e^{x^3/3}\int_{\mathbb{R}} k_t(x,y)e^{-y^3/3}G(y)\,dy ,
 \tag{14}
\]
where \(k_t\) is the heat kernel of \(e^{-t\mathcal{H}}\). This is the Feynman–Kac/Girsanov transform in [RA, Proposition 4.24(ii)], with general finite initial \(x\) and general nonnegative terminal function. To justify it, first kill the Riccati and Brownian paths at the boundary of a large finite interval containing \(x\); the drift \(-z^2\) is bounded there, so Girsanov applies. Itô's identity \(\int B_s^2\,dB_s=(B_t^3-x^3)/3-\int B_s\,ds\), for Brownian starting at \(x\), gives the density factor \(e^{x^3/3-y^3/3}\exp(\int_0^t(B_s-\tfrac12 B_s^4)ds)\). The weight \(Y_t=\exp(\int_0^t z_s\,ds)\) adds another integral of the coordinate, producing potential \(\tfrac12 y^4-2y\). For nonnegative \(G\), monotone convergence as the killing intervals increase gives (14): surviving Riccati paths are bounded on \([0,t]\), Brownian paths are bounded on every finite interval, and the quartic potential is bounded below, so its ordinary Feynman–Kac kernel defines the full Schrödinger semigroup. Truncating \(G\) and applying monotone convergence covers the stated general class.

The problem in using a spectral expansion directly is that \(g(y)=e^{-y^3/3}G(y)\) need not be square-integrable near \(-\infty\). We now prove the required smoothing instead of assuming it.

**Smoothing lemma.** For any \(t_0>0\) and nonnegative \(G\le C_G(1+|z|)\), the function \(g_{t_0}(x)=e^{-t_0\mathcal{H}}g(x)\), defined by the positive integral in (14), belongs to \(L^2(\mathbb{R})\).

At positive \(x\) this follows at once from (13),(14): \(g_{t_0}(x)\le C(1+x)e^{-x^3/3}\). For \(x=-R\) with \(R\) large, consider the Riccati diffusion and the event \(\tau>t_0\). The probability from \(-R\) of reaching \(-R/2\) before exploding at \(-\infty\) is at most
\[
 \frac{\int_{-\infty}^{-R}e^{2u^3/3}du}
      {\int_{-\infty}^{-R/2}e^{2u^3/3}du}
 \le C e^{-7R^3/12}.
 \tag{15}
\]
Indeed the scalar scale density of \(dz=dB-z^2dt\) is \(e^{2z^3/3}\); apply the elementary scale hitting formula first between a finite lower level and \(-R/2\), then take the lower level to \(-\infty\). The displayed numerator is at most \(e^{-2R^3/3}/(2R^2)\) by the derivative bound for the cubic exponent. The denominator is at least a constant times \(R^{-2}e^{-R^3/12}\), by integrating over a left interval of length \(R^{-2}\) at \(-R/2\) (the exponent varies by a bounded amount there). This proves the inequality.

On the complementary event that the diffusion survives to \(t_0\) without reaching \(-R/2\), it stays below \(-R/2\). Define \(w=-1/z\) up to exit from this region or explosion, so \(0<w\le2/R\). Itô's formula gives \(dw=(-1+w^3)dt+w^2\,dB\), initially \(w(0)=1/R\). Stop the martingale at the indicated boundary, explosion, or \(t_0\), using additional finite-level localization at \(-\infty\) and passing to the limit if needed; its quadratic variation is at most \(16t_0/R^4\). Survival in the region forces its terminal martingale value to be at least \(t_0-1/R-8t_0/R^3\ge t_0/2\) for sufficiently large \(R\). The exponential martingale bound gives probability at most \(\exp(-t_0 R^4/128)\). Taken with (15), we obtain for every fixed \(t_0>0\)
\[
 P_{1,-R}(\tau>t_0)\le C_{t_0}e^{-R^3/2}
 \quad\text{for all sufficiently large }R .
 \tag{16}
\]
The coefficient \(1/2\) is a convenient smaller value than \(7/12\); the second term decays faster. By Hölder with \(p=4\), (13), and (16),
\[
 P_{t_0}^w G(-R)
 \le C(1+R)e^{-3R^3/8}.
\]
From (14), \(g_{t_0}(-R)=e^{R^3/3}P_{t_0}^wG(-R)\le C(1+R)e^{-R^3/24}\). On compact \(x\)-intervals the moment bound is uniform. This proves the lemma.

## 4. Ground-state asymptotics and positive constants

The quartic potential is continuous, bounded below, and grows to infinity, giving compact resolvent, heat kernel positivity, a simple lowest eigenvalue, and a positive continuous ground state \(\psi\) (standard one-dimensional Schrödinger theory). These are also the facts used by [RA, Proposition 4.24(ii)]. We note \(C>0\) analytically: take a normalized Gaussian wavefunction whose squared modulus has mean \(4/5\) and variance \(1/5\). Its Rayleigh energy is
\[
 5/8+\tfrac12(256/625+96/125+3/25)-8/5
 =-1631/5000<0.
\]
Thus \(-C\) is no larger than this value.

For every nonnegative measurable \(G\le C_G(1+|z|)\), not zero almost everywhere, and every fixed \(x\), (14) and the smoothing lemma give an exact positive finite limit
\[
 e^{-Ct}P_t^w G(x)\longrightarrow \mathcal{L}_G(x)\in(0,\infty).
 \tag{17}
\]
To see this, with \(g=e^{-y^3/3}G\), let \(g_1=e^{-\mathcal{H}}g\in L^2\). Positivity and Tonelli justify splitting the kernel for \(t>2\) into a unit time at each end and middle \(e^{-(t-2)\mathcal{H}}\). Its unit-time row \(k_1(x,\cdot)\in L^2\), since the potential has a lower bound and the heat kernel is bounded by a corresponding constant multiple of the free Gaussian kernel. Then
\[
 e^{-Ct}P_t^wG(x)=e^{x^3/3-2C}
 \left\langle k_1(x,\cdot),
      e^{-(t-2)(\mathcal{H}+C)}g_1\right\rangle .
\]
The middle semigroup converges in operator norm to projection onto \(\psi\) by the discrete spectral gap. Moreover \(\langle k_1(x,\cdot),\psi\rangle=e^C\psi(x)>0\), and \(\langle\psi,g_1\rangle>0\) by positivity of the kernel and \(G\not\equiv0\) almost everywhere. All pairings are finite by the smoothing lemma. This proves (17) including positivity and gives an explicit ground-state pairing for the limit.

In particular define for the oscillator from \((1,0)\)
\[
 F_0^+(t)=E_{1,0}[|Z_t|;\tau>t,z_t>0]=P_t^w(z_+)(0),\quad
 F_0^-(t)=E_{1,0}[|Z_t|;\tau>t,z_t<0]=P_t^w((-z)_+)(0).
 \tag{18}
\]
Their tilted functions \(\overline F_0^\pm(t)=e^{-Ct}F_0^\pm(t)\) have finite strictly positive limits \(A_+,\ A_-\) by (17), and are bounded on \([0,\infty)\) by (13) on compact time intervals and the limiting law at infinity. Set \(A_0=A_+\). The \(k=0\) Rice quantity \(F_0\) is precisely \(F_0^+\), giving the source stable law with its positive prefactor.

For the first-zero measure (3), define \(G_u(x)=E_{1,x}[|Z_\tau|;\tau\le u]\), \(u>0\). Estimate (13) at \(u\) gives \(G_u(x)\le C_u(1+|x|)\), and \(G_u\) is measurable. It is everywhere positive: with a deterministic smooth driving path \(B(t)=-Kt\), the oscillator \(Y''=-KY\) from \((1,x)\) has a simple first zero before \(u\) for sufficiently large \(K\). By (10) the oscillator and derivative depend continuously in uniform norm on the driving path on \([0,u]\), and that crossing persists with nonzero derivative in a neighborhood of this smooth path. Standard Brownian full support in the space of continuous paths starting at zero gives this event positive probability. Therefore (17) applies to \(G_u\).

The branching-free Markov property of the linear oscillator yields
\[
 \mu_0((t,t+u])=P_t^wG_u(0).
 \tag{19}
\]
Indeed on survival to \(t\) the positive scalar \(Y_t\) multiplies the future oscillator started from \((1,z_t)\), and therefore multiplies its first-zero derivative in absolute value. The independent future Brownian increments give (19), with events at \(t\) excluded by the survival condition. It follows that for each \(u>0\)
\[
 L(u):=\lim_{t\to\infty} e^{-Ct}\mu_0((t,t+u])\in(0,\infty).
\]
By adding intervals and shifting \(t\) in the limit, \(L(u+v)=L(u)+e^{Cu}L(v)\) for all \(u,v>0\). Reversing \(u,v\) and using \(C>0\) shows \(L(u)/(e^{Cu}-1)\) is constant. Denote that constant by \(a/C\), where \(a>0\). Thus \(L(u)=a(e^{Cu}-1)/C\).

Let \(\overline\mu_0(ds)=e^{-Cs}\mu_0(ds)\). The last interval limit identifies its translated local mass:
\[
 \lim_{t\to\infty}\overline\mu_0((t,t+u])=a u .
 \tag{20}
\]
For detail, on \((0,u]\) the finite measures \(e^{-Ct}\mu_0(t+dw)\) on intervals \((0,v]\) have limits \(a\int_0^v e^{Cw}dw\) for every \(v\le u\). These cumulative limits are continuous, vanish at zero, and determine weak convergence of the finite measures on \([0,u]\); alternatively approximate the continuous multiplier \(e^{-Cw}\) by step functions on such intervals. Multiplication by that continuous multiplier yields (20). This proves existence and strict positivity of the first limit in (5). Local finiteness of \(\mu_0\) follows from (13) and the stopped derivative bound, so (20) with \(u=1\) gives a uniform bound on unit-window tilted masses for all \(t\ge0\). By the Cesàro sum of such windows and the bounded residual fractional window,
\[
 \overline\mu_0([0,t])\sim a t,\qquad
 \overline\mu_0([0,t])\le C_1(1+t)\quad(t\ge0).
 \tag{21}
\]
There is no initial atom at zero because \(Y_0=1\).

## 5. Entrance from a zero and exact renewal decomposition

Start (1) from \((0,1)\), write \(\tau_+=\inf\{t>0:Y_t=0\}\) for the next zero, and \(\theta\) as in (4). Since \(Z>0\) before \(\theta\), \(Y\) is strictly positive and increasing on \((0,\theta]\) if \(\theta<\infty\); so \(\tau_+\) occurs only after \(\theta\), if it occurs at all. With \(E_{0,1}\) in place of \(E_{1,x}\), estimate (13) remains true with a fixed finite constant by linearity. The stopped derivative \(Z_{t\wedge\theta}\) is a nonnegative integrable martingale on each deterministic finite horizon (its stochastic integral has finite second moment by the linear oscillator bound). Hence \(EZ_{t\wedge\theta}=1\). Even its nonnegative supermartingale bound \(EZ_{t\wedge\theta}\le1\) suffices. Integrating \(Y\) up to this stopping time gives
\[
 E_{0,1}Y_{t\wedge\theta}
 =E_{0,1}\int_0^t 1_{\{r<\theta\}}Z_r\,dr\le t .
\]
In particular the measure (4) satisfies \(\eta([0,t])\le t\), and since \(C>0\), Tonelli gives
\[
 \int_0^\infty e^{-Cs}\eta(ds)
 = C\int_0^\infty e^{-Ct}\eta([0,t])\,dt\le C^{-1}.
\]
This integral is positive: for a smooth path \(B(t)=-Kt\), \(K>0\), the solution from \((0,1)\) is \(Y(t)=\sin(\sqrt K\,t)/\sqrt K\), \(Z(t)=\cos(\sqrt K\,t)\). Its derivative changes sign at a first finite time when the displacement is positive. By continuity (10), Brownian full support gives \(\theta<\infty\) with positive probability, with \(Y_\theta>0\). Thus \(h\) in (5) is finite and positive. No assertion about the total unweighted entrance mass or the eventual probability of hitting \(\theta\) is needed.

Define the entrance first-zero measure \(\mu_+(ds)=E_{0,1}[|Z_{\tau_+}|;\tau_+\in ds]\) and its no-next-zero terminal functions
\[
 F_+^\pm(t)=E_{0,1}[|Z_t|;\tau_+>t,\ \pm Z_t/Y_t>0],\qquad t>0.
\]
In these functions set \(F_+^+(0)=1\), \(F_+^-(0)=0\), harmless since no zero-time reset mass is present. By the strong Markov property at \(\theta\) with the positive scaling \(Y_\theta\), exactly
\[
 \mu_+=\eta*\mu_0,\qquad
 F_+^+(t)=r_+(t)+(\eta*F_0^+)(t),\qquad
 F_+^-(t)=(\eta*F_0^-)(t),
 \tag{22}
\]
where \(r_+(t)=E_{0,1}[Z_t;\theta>t]\le1\). A possible equality time \(\theta=t\) contributes zero derivative and the corresponding zero-time terminal value \(F_0^\pm(0)=0\); the formula remains valid with inclusive convolution endpoints. The inequality \(r_+\le1\) follows from the stopped martingale. On the event \(\theta>t\), the ratio is positive for \(t>0\), which is why no negative terminal term occurs there. Local finiteness of these measures follows also by the moment bound.

With bars denoting exponential tilting by \(e^{-Ct}\), convolution commutes with tilting. From (21), (22) and the finite mass \(h\) of \(\bar\eta\), dominated convergence gives
\[
 \overline\mu_+([0,t])\sim ah\,t,\qquad
 \overline\mu_+([0,t])\le C_2(1+t).
 \tag{23}
\]
Indeed divide \(\overline\mu_+([0,t])=\int_{[0,t]}\overline\mu_0([0,t-u])\bar\eta(du)\) by \(t\). For fixed \(u\) the factor tends to \(a\); it is bounded uniformly for \(t\ge1,u\le t\) by (21). Similarly (18) and (22) give
\[
 \overline F_+^\pm(t)=e^{-Ct}F_+^\pm(t)\longrightarrow h A_\pm
\]
with both functions bounded, using \(\overline F_0^\pm\) bounded and \(C>0\) for the prehit term.

At each successive zero of \(Y\), its derivative is nonzero. The oscillator restarted from \((0,Z_\tau)\) is its signed scalar multiple of an independent copy started from \((0,1)\), by linearity and the strong Markov property. This multiplies future absolute derivative weights by \(|Z_\tau|\), while preserving the signs of ratios and the future zero count. Consequently the contribution of exactly \(j\ge1\) completed zeros followed by a terminal ratio sign \(\pm\), when starting from \((1,0)\), is exactly the weighted renewal convolution
\[
 (\mu_0*\mu_+^{*(j-1)}*F_+^\pm)(t).
 \tag{24}
\]
For \(j=0\) it is \(F_0^\pm(t)\). This identity is for nonnegative measures and functions and follows recursively by conditioning on the first zero; the derivative scaling gives product weights, not probabilities. No independence of the original Jacobi fields at different spatial equilibria is assumed. This is an expectation calculation for the single oscillator in the Rice formula.

Thus (11) and (12) imply, for \(k=0\), \(F_k=F_0^+\); for \(k\ge1\),
\[
 F_k(t)=(\mu_0*\mu_+^{*(k-1)}*F_+^+)(t)
 +\begin{cases}
       F_0^-(t), & k=1,\\
       (\mu_0*\mu_+^{*(k-2)}*F_+^-)(t), & k\ge2.
   \end{cases}
 \tag{25}
\]
The first summand has \(k\) completed zeros and positive ratio, the second \(k-1\) completed zeros and negative ratio. The density exclusions at the fixed endpoint already proved ensure no omitted case affects the expectation.

## 6. Fixed-order convolution asymptotics

We recall and prove a simple positive-measure convolution fact. Suppose for \(i=1,\ldots,j\) nonnegative locally finite measures \(\nu_i\) on \([0,\infty)\) satisfy \(\nu_i([0,t])\sim c_i t\) with \(c_i>0\), and \(\nu_i([0,t])\le C_i(1+t)\) for all \(t\). Suppose a nonnegative bounded function \(G(t)\) tends to \(g>0\). Then for fixed \(j\ge1\),
\[
 (\nu_1*\cdots*\nu_j*G)(t)
 \sim \frac{g\,\prod_{i=1}^j c_i}{j!}\,t^j .
 \tag{26}
\]
Indeed the rescaled measures \(\nu_i(t\,dx)/t\) restricted to \([0,1]\) converge weakly to \(c_i\,dx\), since their cumulative masses converge to \(c_i x\) for each fixed \(x\in[0,1]\), including zero (local finiteness) and one. Their product measures then converge weakly on the compact cube; this follows for continuous functions by finite sums of separable products, which are uniformly dense there. In the convolution integral restrict to the simplex \(\sum x_i\le1\). Its boundary hyperplane has product Lebesgue measure zero. On \(\sum x_i\le1-\delta\), \(G(t(1-\sum x_i))\) tends uniformly to \(g\) for fixed \(\delta>0\). The remaining strip is bounded in absolute integral by \(\|G\|_\infty\) times product measure of the strip, whose limsup tends to zero as \(\delta\downarrow0\) by weak convergence. Hence the normalized integral tends to \(g\prod c_i\) times the volume \(1/j!\) of the simplex. This proves (26).

Apply (26) to (25) after exponential tilting. The \(k\)-zero positive-ratio term uses coefficients \(a\) for the first measure, \(ah\) for each additional entrance measure by (21) and (23), and terminal limit \(h A_+\) by (22). Thus it is asymptotic, after tilting, to
\[
 \frac{a(ah)^{k-1}h A_+}{k!}\, t^k
 = \frac{A_+ (ah)^k}{k!}\,t^k .
\]
The negative-ratio term in (25) has only \(k-1\) factors, yielding \(O(t^{k-1})\) after tilting by the same reasoning, including boundedness when \(k=1\). It is therefore negligible relative to the first term. Together with the stable \(k=0\) limit in (18), for every fixed \(k\ge0\) we obtain
\[
 F_k(t)\sim A_+\frac{(ah)^k}{k!}t^k e^{Ct}.
\]
Substitute this in (12) and recall \(b=D_4^{1/3}\), \(\vartheta=ah\), \(A_0=A_+\). This proves (6)–(8).

## 7. Scope and references

The source's stable exponent is not new here. The main additional result is all fixed finite Morse indices, with exact factor \((\vartheta bT)^k/k!\) relative to stability. This shows that for each fixed number of unstable Hessian directions the mean count has the same exponential complexity as minima but a sharply larger polynomial prefactor; it does not imply a statement about typical equilibria, extensive indices, or equality of a depinning threshold with the source's annealed bound.

[RA] Hamza Ruzayqat, Elsiddig Awadelkarim, *Stochastic differential equations with coupled boundary conditions: solution paths, conditioned laws and their simulation*, arXiv:2612.48303v1 (30 December 2026), https://arxiv.org/abs/2612.48303v1. Actual Theorem 4.16 and §4.8 Proposition 4.24 supply the Rice prefactor, Jacobi oscillator, nondegeneracy, stable criterion and stable quartic operator; their stable argument is used and strengthened by the smoothing lemma for general linear-growth terminal functions.

[FLRT] Yan V. Fyodorov, Pierre Le Doussal, Alberto Rosso, Christophe Texier, *Exponential number of equilibria and depinning threshold for a directed polymer in a random potential*, Annals of Physics (2018), arXiv:1703.10066v3, https://arxiv.org/abs/1703.10066. Actual §4.1 and §4.3 develop the Kac–Rice/Schrödinger oscillator representation of all and stable equilibria and identify the associated complexity rates; the source [RA] credits these antecedents. We do not claim the first random Schrödinger/Riccati reduction or the first stable counting setup.

Classical one-dimensional Sturm oscillation, min–max and semibounded form theory; Hörmander smooth-density theorem; standard Feynman–Kac and Girsanov transform, scalar scale-function hitting formula, linear SDE moment estimates, and the strong Markov property are expressly used. The fixed-index weighted renewal coefficients and the positive-measure convolution argument are proved here within the source model. Direct current and historical searches for fixed Morse index equilibrium counts in this elastic-line setting yielded the all/stable source and related distinct random high-dimensional landscapes, not the specified fixed-index polynomial law. Priority remains scoped to this precise result.

