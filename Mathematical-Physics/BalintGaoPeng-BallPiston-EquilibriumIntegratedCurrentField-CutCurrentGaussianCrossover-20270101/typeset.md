# Equilibrium current fluctuations of the stochastic ball–piston chain

## Joint winding and energy field, individual cut currents, and the exact fractional-to-Brownian crossover

Blake Stone — January 1, 2027

### Abstract

We prove a functional central limit theorem for the space-time integrated equilibrium energy current of the stochastic alternating ball–piston chain, including currents through individual microscopic bonds. The limiting current distribution is coupled to the stationary energy Ornstein–Uhlenbeck field by exact conservation. Its spatially constant circulation is an independent Brownian motion with variance determined by the full conductivity, not the one-jump variance. Individual cut currents converge jointly to explicitly described continuous Gaussian processes on the macroscopic circle. They have a fractional Brownian motion tangent of Hurst index \(1/4\) at short macroscopic times and a common Brownian limit at long macroscopic times. We give the exact periodic covariance kernel, and prove tightness at microscopic cuts by a sawtooth replacement, reversible martingale estimates and dyadic interpolation. The result holds in both canonical and deterministic-total microcanonical equilibrium. It does not claim a simultaneous infinite-system microscopic time asymptotic or any deterministic billiard fluctuation theorem.

## 1. Model, exact normalization and statements

Use the alternating energy-exchange model of [1–4]. On a ring of \(N\) cells let \(b_z,p_z\) be the ball and piston energies, \(e_z=b_z+p_z\), and \(I_z,X_z\) the internal and crossing bonds \(b_z\to p_z\) and \(p_z\to b_{z+1}\). On each ball–piston pair the update is \((b,p)\to(b+p-y,y)\) with rate
\[
 Q(b,p;dy)=\frac{\max(\sqrt p,\sqrt y)}{\sqrt{y(b-y)}}
                  {\bf1}_{0<y<b}dy. \tag{1}
\]
This is exactly the normalization of Peng–Deng–Zou [2, Eq. (1.1)] and Gao [3, Eq. (2.1), \(g=1\)]. Run the generator accelerated by \(N^2\). At temperature \(\theta>0\), the stationary canonical law is independent \(\Gamma(1,\theta)\) balls and \(\Gamma(1/2,\theta)\) pistons, the latter parameter denoting scale. Set \(\bar e_\theta=3\theta/2\), \(\chi_\theta=3\theta^2/2\). The stationary microcanonical law considered below is the mixed-Gamma shell law conditioned on deterministic total \(N\bar e_\theta\).

The energy fluctuation field is \(Y_t^N(\varphi)=N^{-1/2}\sum_z\varphi(z/N)(e_z(t)-\bar e_\theta)\). At unit temperature let
\[
 K=\tfrac12\inf_f\sum_{a=I,X}\mathbb E_{\mu_1}\int Q_a
                  (J_a+\mathscr D_a f)^2,\quad
 J_I=0,\quad J_X=p_0-y,\quad
 \mathscr D_a f=\sum_{z\in\mathbb Z}D_a\tau_z f. \tag{2}
\]
Here \(D_a f=f(\eta')-f(\eta)\) on a representative bond, \(\tau_z e_0=e_z\), and the infimum can equivalently range over bounded local functions or local polynomials, by [4]. The physical rightward internal increment is \(d_I=y-p\), the crossing increment is \(d_X=p-y\). The normalization in [2, Eq. (1.3)] is \(K_{\rm BP}=2K\), because \((d_I,d_X)-2J=\mathscr D p_0\). The prior hierarchy theorem [4] gives \(K>0\). Define
\[
 K_\theta=K\theta^{5/2},\qquad
 D_\theta=K_\theta/\chi_\theta=(K_{\rm BP}/3)\sqrt\theta. \tag{3}
\]
These are the cell-coordinate, \(N^2\)-speed parameters; replacing that speed by \((2N)^2\) multiplies both by four.

Let \(U_z^N(t)\) be the sum of the signed rightward energy increments \(d_X=p_z-y\) at jumps of crossing bond \(X_z\) up to accelerated time \(t\). Thus
\[
 e_z(t)-e_z(0)=U_{z-1}^N(t)-U_z^N(t). \tag{4}
\]
For a periodic smooth test \(w\), define the integrated spatial current fluctuation distribution by
\[
 C_t^N(w)=N^{-3/2}\sum_z w(z/N)U_z^N(t),\qquad
 B_t^N=C_t^N(1). \tag{5}
\]
The single-cut current has the different normalization \(A_z^N(t)=U_z^N(t)/\sqrt N\).

**Theorem 1 (joint current and field).** For \(s>3/2\), \(r>1/2\) and every finite time interval, \((Y^N,C^N)\) converge jointly in \(D(H^{-s}(\mathbb T)\times H^{-r}(\mathbb T))\) with the \(J_1\) topology to a continuous Gaussian pair \((Y,C)\). In the canonical ensemble, \(Y\) is the energy OU field of [5] with susceptibility \(\chi_\theta\), diffusivity \(D_\theta\) and independently Gaussian constant mode; in the microcanonical ensemble the constant mode is zero. In both cases one can use a real space-time white noise integrated in time, \(\mathcal W_t(w)\), with covariance \(\mathbb E\mathcal W_t(w)\mathcal W_u(v)=(t\wedge u)\int wv\), independent of \(Y_0\), such that
\[
 \begin{split}
 C_t(w)&=D_\theta\int_0^t Y_a(w')\,da+
                              \sqrt{2K_\theta}\mathcal W_t(w),\\
 Y_t(\varphi)-Y_0(\varphi)&=C_t(\varphi').
 \end{split}\tag{6}
\]
With this sign convention the field equation is \(dY=D_\theta\Delta Y\,dt-\sqrt{2K_\theta}\partial_x d\mathcal W\); changing the sign of the white noise gives the usual equivalent OU equation. In particular the limiting winding current \(B=C(1)\) is Brownian with variance \(2K_\theta t\), independent of the entire energy field.

**Theorem 2 (microscopic cuts).** Fix finitely many macroscopic cut locations \(x_i\in\mathbb T\) and any corresponding bond sequences \(z_i^N\) with \((z_i^N+1)/N\to x_i\). The vector of individual crossing currents \((A_{z_i^N}^N)\) converges jointly with \((Y^N,C^N)\) in path space to the continuous Gaussian vector
\[
 A_x(t)=B_t-\{Y_t(\sigma_x)-Y_0(\sigma_x)\},\qquad
 \sigma_x(u)=(u-x\bmod1)-1/2. \tag{7}
\]
The field evaluation at the sawtooth in (7) is initially defined by the \(L^2(dx)\) white-noise extension at each deterministic time, and admits the jointly continuous time version in (7). No evaluation of a general \(H^{-s}\) distribution on a discontinuous test is presumed. The same result holds for internal bond currents at converging macroscopic locations with the same orientations.

Let \(p_v(x)=\sum_{k\in\mathbb Z}e^{-(2\pi k)^2v}e^{2\pi ikx}\), \(v>0\), be the circle heat kernel. The limiting cut family has stationary increments and exact covariance
\[
 \mathbb E[A_x(t)A_y(u)]
  =K_\theta\left(\int_0^t+\int_0^u-\int_0^{|t-u|}\right)
                    p_{D_\theta a}(x-y)\,da . \tag{8}
\]
In particular for each cut
\[
 V(t)=\mathbb E A_x(t)^2
  =2K_\theta t+
      2\chi_\theta\sum_{k\ne0}
          \frac{1-e^{-D_\theta(2\pi k)^2t}}{(2\pi k)^2} . \tag{9}
\]
The covariance is the same in the two equilibrium ensembles. In fact fixed-time microscopic cut covariances also converge, by uniform integrability shown below.

**Corollary 3 (two exact crossover regimes after the macroscopic limit).** For the processes in Theorem 2,
\[
 V(t)\sim 2\chi_\theta\sqrt{D_\theta t/\pi}\quad(t\downarrow0),
 \qquad
 V(t)=2K_\theta t+\chi_\theta/6+o(1)\quad(t\to\infty). \tag{10}
\]
For any finite set of distinct cut locations, \(\varepsilon^{-1/4}A_{x_i}(\varepsilon\,\cdot)\) converge jointly in continuous path space as \(\varepsilon\downarrow0\) to independent fractional Brownian motions with Hurst exponent \(1/4\) and variance at time one \(2\chi_\theta\sqrt{D_\theta/\pi}\). Conversely \(T^{-1/2}A_{x_i}(T\,\cdot)\) converge jointly as \(T\to\infty\) to a *single common* Brownian motion with variance \(2K_\theta t\). These are successive limits, not a theorem allowing arbitrary \(N\)-dependent microscopic short or long times.

Gao [3] identifies an accumulated current including circulation at the hydrodynamic law-of-large-numbers scale. [2] proves the stationary Fourier law for the same kernel, including the Green–Kubo-type coefficient. [5] gives the equilibrium field CLT (not point current evaluation on discontinuous functions). Standard one-dimensional conservative fluctuation models, including exclusion, have classical fractional-Brownian current limits [6]; our exact result concerns the degenerate ball–piston jump chain and the finite-circle crossover with physical conductivity. Lecomte, Imparato and van Wijland [7] also study current fluctuation relations for SSEP and KMP, including an exact equilibrium/nonequilibrium current mapping for those models. No first-general-fractional-current claim is made.

## 2. Weighted current martingales

It suffices first to work at temperature one, writing \(\chi=3/2,D=K/\chi\); scale energies by \(\theta\) and time by \(\sqrt\theta\) at the end. Use the jump Hilbert space with norm \(\|v\|^2=\sum_a\mathbb E\int Q_a v_a^2\); write \(b^*=\operatorname{Proj}_{\mathcal G^\perp}J\) where \(\mathcal G\) is the local gradient closure. Prior [4, Theorem 1] gives polynomial correctors \(f_n\) and polynomial dual divergences \(h_{n,a}\) with
\[
 \begin{gathered}
 c_n=J+\mathscr D f_n\to b^*,\quad b_n\to b^*,\quad
 \|b^*\|^2=2K,\\
 \int Q_a b_{n,a}=h_{n,a},\quad
 R_a h_{n,a}=0,\quad
 h_{n,I}+h_{n,X}=\zeta_n-\tau_1\zeta_n.
 \end{gathered}\tag{11}
\]
Here \(R_a\) is the pair conditional expectation, and \(b_n\) is the exact centered angular Poisson inverse gradient. The local polynomial \(\zeta_n\) is the literal divergence witness. In particular \(\langle b_{n,a},D_a F\rangle=-2\mathbb E h_{n,a}F\). The preceding OU proof [5, Sections 2–4] proved the following two estimates for the same torus, included here to specify precisely the inputs.

First, for the reversible Dirichlet form \(\mathcal D_N(F)=\frac12\sum_{z,a}\mathbb E\int Q_{z,a}(D_{z,a}F)^2\), any square-integrable additive observable \(V\) satisfies the maximal estimate
\[
 \mathbb E\sup_{t\le t_*}\left|\int_0^t V(\eta(a))da\right|^2
       \le C t_*N^{-2}\|V\|_{-1,N}^2,\quad
 \|V\|_{-1,N}^2=\sup_F\{2\langle V,F\rangle-\mathcal D_N(F)\}.
\tag{12}
\]
It follows from the forward/backward stationary martingale decomposition and spectral approximation; a nontrivial invariant kernel is allowed. If \(V=\sum_{z,a}\int Q_{z,a}u_{z,a}\) is the outgoing divergence of an antisymmetric field then \(\|V\|_{-1,N}^2\le\frac12\sum_{z,a}\mathbb E\int Q_{z,a}u_{z,a}^2\) by reversible integration by parts and Cauchy–Schwarz. We only use this when \(V\in L^2\), a consequence of the polynomial outgoing integrals or polynomial jump fields.

Second, for any local polynomial \(\zeta\), its integrated equilibrium Boltzmann–Gibbs replacement against a uniformly bounded array \(\vartheta_z^N\) with uniformly \(O(N^{-1})\) neighbor increments is
\[
 \frac1{\sqrt N}\sum_z\vartheta_z^N[\tau_z\zeta-\mathbb E\zeta]
 \ \longmapsto\
 \frac{c(\zeta)}{\chi}\frac1{\sqrt N}\sum_z\vartheta_z^N(e_z-\chi),
\quad c(\zeta)=\sum_j\operatorname{Cov}(\zeta,e_j), \tag{13}
\]
with the integrated difference going to zero in expected maximal square on every finite time interval. [5] proves (13) through the actual fixed-block shell gap of [2, Lemma 2], weighted Cauchy–Schwarz, and the exact conditional mixed-Gamma polynomial moments, taking \(N\to\infty\) before the block length tends to infinity. The divergence witness in (11) satisfies
\[
 c(\zeta_n)=\mathbb E h_{n,X}p_0=\tfrac12\langle J,b_n\rangle
                         \longrightarrow K. \tag{14}
\]
Indeed the first spatial moment of the cell-energy covariance of \(h_{n,I}+h_{n,X}=\zeta_n-\tau_1\zeta_n\) is \(-c(\zeta_n)\), whereas the internal centered pair contributes zero and the crossing contributes \(\mathbb E h_{n,X}b_1=-\mathbb E h_{n,X}p_0\).

Fix a smooth real \(w\) and correct (5) by
\[
 Z^{N,n}_t(w)=C_t^N(w)+
       N^{-3/2}\sum_z w(z/N)
              [\tau_z f_n(\eta(t))-\tau_z f_n(\eta(0))].\tag{15}
\]
For fixed \(n\) its correction tends to zero in expected maximal square: its stationary \(p\)-norm without the initial subtraction is \(O_{n,p}(N^{-1/2})\), and the expected number of jumps in a diffusive interval with magnitude exceeding \(a\) is bounded, using the stationary rate and reversibility at both endpoints, by \(C N^3 O_{n,p}(N^{-p/4}a^{-p/2})\), as in [5, Eq. (22)]. Here the total rate has \(L^2\) norm \(O(N)\). Integrate the tail for \(p>12\) above any fixed threshold and then send the threshold to zero. Equation (15) is an additive jump functional whose increment on \((z,a)\) is
\[
 N^{-3/2}w_z\tau_z c_{n,a}+\epsilon_{z,a},\qquad
 \epsilon_{z,a}=N^{-3/2}\sum_k(w_{z+k}-w_z)
                                     D_{z,a}\tau_{z+k}f_n .\tag{16}
\]
There are finitely many offsets for fixed \(n\). Hence \(N^2\sum_{z,a}\mathbb E\int Q_{z,a}\epsilon_{z,a}^2=O_n(N^{-2})\). In the drift of the compensated jump martingale, remove \(\epsilon\) and replace \(c_n\) by \(b_n\) using (12). Their integrated maximal-square costs are respectively \(O_n(N^{-2})\) and \(C\|c_n-b_n\|^2\). The remaining accelerated drift is exactly
\[
 N^{1/2}\sum_z w_z(\tau_z h_{n,I}+\tau_z h_{n,X})
     =N^{-1/2}\sum_z N(w_z-w_{z-1})\tau_z\zeta_n .\tag{17}
\]
Its constant mean cancels, and (13)–(14), together with the uniform convergence of \(N(w_z-w_{z-1})\) to \(w'(z/N)\), identify the drift as \(D\int_0^tY_a^N(w')\,da\) up to a uniform vanishing error, first for \(N\to\infty\) at fixed \(n\) and then taking \(n\to\infty\).

The martingale in (15) has predictable cross bracket for tests \(w,v\) converging, at fixed \(n\) uniformly in time in \(L^1\), to \(t\|c_n\|^2\int wv\). Terms involving \(\epsilon\) vanish by Cauchy–Schwarz and the rate square estimate; the leading term is the canonical spatial average of the finite-support polynomial-growth observable \(\sum_a\int Q_a c_{n,a}^2\) with bounded deterministic weights \(w_z v_z\). This average has variance \(O_n(N^{-1})\) at each stationary time by independence of disjoint supports, and integration yields the uniform-time assertion. The expected fourth jump sum is \(O_n(N^{-3})\), since a jump has polynomial-growth magnitude times \(O_n(N^{-3/2})\) and there are \(2N\) rate terms at speed \(N^2\). This gives the martingale Lindeberg condition. Jointly with energy corrected martingales from [5, Eq. (23)] use the same \(f_n\): their leading jump coefficient is \(N^{-3/2}N(\varphi_{z+1}-\varphi_z)\tau_z c_{n,a}\). Consequently the limiting cross brackets of the current and energy martingales are \(2Kt\int w\varphi'\).

Choose a slow deterministic diagonal \(n(N)\to\infty\) making all fixed-\(n\) errors above and those of the prior field proof vanish for every fixed finite collection of real Fourier modes and their pairs, as in [5, Section 5]. The \(c_n-b_n\) bounds are uniform in \(N\) once local supports fit, and (14) holds. The standard martingale CLT with initial sigma-field included now gives joint Brownian noises with precisely the brackets in (6), independent of the limiting initial field. The field coordinates are jointly identified by the linear integral equations of [5]. The integrated current drift has continuous tightness, from uniform stationary second moments of \(Y^N(w')\), by the Cauchy–Schwarz time-integral modulus bound. Hence the processes for each finite joint collection of smooth Fourier tests converge continuously to (6). The constant mode of the current is a Brownian noise independent of the energy-field martingales and the initial field, since \(\int\varphi'=0\).

For full current-distribution tightness no higher spatial derivative estimate is needed. Use the uncorrected additive current (5). Its jump is \(N^{-3/2}w_z J_X\) so the martingale maximal square is bounded by \(C t_*N^2 N^{-3}\sum_z w_z^2\le C\sup|w|^2\). Its outgoing drift is bounded by the same constant in integrated maximal square by (12). Thus for every Fourier mode \(w_k\) of \(L^2\)-norm one,
\[
 \sup_{k,N}\mathbb E\sup_{t\le t_*}|C_t^N(w_k)|^2<\infty .
\tag{18}
\]
It follows that the expected square uniform tail in \(H^{-r}\) of the modes \(|k|>m\) is bounded by \(C\sum_{|k|>m}(1+k^2)^{-r}\to0\) for \(r>1/2\). Combine this with the energy-tail estimate of [5, Eq. (35)] for \(s>3/2\). Finite joint modes and the uniform projection tails give joint convergence in the stated Hilbert Skorokhod space and a continuous limit. This proves Theorem 1 in the canonical ensemble at temperature one.

## 3. Exact conservation reduces a cut to a sawtooth

For a cut \(z\) between cells \(z,z+1\), choose the discrete, mean-zero sawtooth
\[
 \sigma_z^N(j/N)=\frac{(j-z-1\bmod N)}N-\frac{N-1}{2N},
 \quad j\in\mathbb Z/N\mathbb Z.
\tag{19}
\]
Its forward difference on bond \(i\) is \(1/N-{\bf1}_{i=z}\). From (4) we have the **exact pathwise identity**
\[
 A_z^N(t)= B_t^N-\left(Y_t^N(\sigma_z^N)-Y_0^N(\sigma_z^N)\right).
\tag{20}
\]
This identity is simply summation by parts and holds at every jump, not merely in distribution. In order to take its limit we must justify time-path convergence of the unbounded-frequency sawtooth projection. The direct energy-field \(H^{-s}\) topology is insufficient for this purpose.

For fixed \(z_N\) with \((z_N+1)/N\to x\), smooth the sawtooth at its jump on a circle arc of length \(O(\delta)\), for \(1/N\le\delta\le1/8\). More explicitly choose a fixed nonnegative smooth mollifier on \([-1,1]\) of integral one, rescale it to \(\delta\) and convolve the continuous sawtooth centered at \((z_N+1)/N\), then sample on the grid and add the constant \(1/(2N)\) if desired to match (19) away from the smoothing arc. Use the non-added mean convention equivalently since constants make no time increments. The resulting array \(f_\delta^N\) has magnitude \(O(1)\), equals (19) outside an arc of \(O(N\delta+1)\) sites up to a constant \(O(N^{-1})\), and for every fixed \(q\ge2\)
\[
 \begin{split}
 N^{-1}\sum_j |\sigma_z^N(j/N)- f_\delta^N(j/N)|^2&\le C\delta,\\
 \sum_j|f_\delta^N((j+1)/N)-f_\delta^N(j/N)|^q
             &\le C_q N^{1-q}\delta^{1-q}.
 \end{split}\tag{21}
\]
The derivative of the smoothed sawtooth is one outside the smoothing arc and at most \(C/\delta\) everywhere, which gives the second inequality after counting affected grid intervals. The first follows from bounded magnitude and the small arc plus the \(O(N^{-1})\) constant. For the unsmoothed array itself, the exact forward difference in (19) gives sum of powers \(O_q(1)\).

We use the following estimates for arbitrary deterministic real arrays \(f_j\). If \(F^N(\eta)=N^{-1/2}\sum_j f_j(e_j-\chi)\), an even integer \(p\ge4\) and independent canonical centered cell energies give
\[
 \|F^N\|_{L^p(\mu_1)}\le C_p (N^{-1}\sum_j f_j^2)^{1/2} .\tag{22}
\]
For example expand the even power; only patterns without singleton indices remain, and for each \(q\ge2\), \(\sum |f_j|^q\le(\sum f_j^2)^{q/2}\). All fixed moments of \(e_j-\chi\) are finite. This gives (22) even for arrays supported on a single site.

The time-increment estimate, for \(0<h\le t_*\), is
\[
 \mathbb E\sup_{0\le a\le h}|F^N(\eta(t+a))-F^N(\eta(t))|^p
 \le C_p\left[
      \big(hN\sum_j|\nabla f_j|^2\big)^{p/2}
     +hN^{\,2-p/2}\sum_j|\nabla f_j|^p\right], \tag{23}
\]
where \(\nabla f_j=f_{j+1}-f_j\). The constants may depend on temperature, but here \(\theta=1\). To prove (23), apply the stationary time-reversal (forward/backward) martingale identity on the interval \([t,t+h]\), as for [5, Eq. (34)]. This bounds the maximal increments by a constant times the maxima of forward and reversed compensated martingales on that interval; reversibility gives the same law for both. For a real jump martingale the elementary Burkholder bound
\(\mathbb E\sup|M|^p\le C_p\{\mathbb E\langle M\rangle_h^{p/2}+\mathbb E\sum|\Delta M|^p\}\)
applies (equivalently the predictable quadratic-variation and jump-moment version for compensated point-process integrals). Its hypotheses hold since the rate and all polynomial energy moments on the stationary law are finite; one may first stop at bounded shell energy, then use monotone/Fatou bounds. On crossing bond \(j\), the jump of \(F^N\) is \(\nabla f_j d_X/\sqrt N\), and no internal jump contributes. For every fixed \(q\ge2\), \(\int Q_X |d_X|^q\) is bounded by a constant times \((b+p)^{q+1/2}\), hence has every finite stationary moment. Minkowski bounds the bracket \(L^{p/2}\) norm by \(C_p hN\sum|\nabla f_j|^2\), and the expected \(p\)-jump sum by \(C_p hN^{2-p/2}\sum|\nabla f_j|^p\), using the speed \(N^2\). This proves (23). The reversed path at a jump uses its left-limit convention; a countable dense set of times and càdlàg paths give exactly the stated supremum bound.

Let \(G_t^N=Y_t^N(\sigma_z^N)\). For \(N^{-2}\le h\le1/64\) choose \(\delta=\sqrt h\) in (21). At two fixed times, the replacement error between \(G^N\) and \(Y^N(f_\delta^N)\) has \(p\)-norm at most \(C_p\delta^{1/2}\) by (21),(22) and stationarity. For the smoothed array (23), the first term is bounded by \(C_p(h/\delta)^{p/2}=C_p h^{p/4}\). The second term is
\[
 C_p hN^{\,3-3p/2}\delta^{1-p}
   =C_p\delta^{p/2}(N\delta)^{3-3p/2}\le C_p h^{p/4}.
\tag{24}
\]
The last inequality uses \(N\delta\ge1\), \(p\ge4\). Thus
\[
 \mathbb E|G_{t+h}^N-G_t^N|^p\le C_{p,t_*}h^{p/4}
          \qquad (N^{-2}\le h\le t_*). \tag{25}
\]
For \(h>1/64\) use the stationary moment bound (22) twice and enlarge the constant. At mesh scale \(h=N^{-2}\), apply (23) directly to the unsmoothed array, whose gradient \(q\)-power sums are bounded uniformly for \(q\ge2\). Both terms in (23) are bounded by \(C_pN^{-p/2}\). Hence on the grid of spacing \(N^{-2}\) up to \(t_*\),
\[
 \mathbb P\left( \max_{\text{grid intervals}}
       \sup_{a\text{ in interval}}|G_a^N-G_{\text{left endpoint}}^N|>\eta\right)
           \le C_{p,t_*}\eta^{-p}N^{\,2-p/2}\to0\quad(p>4).
\tag{26}
\]

For completeness, let \(\widehat G^N\) be the linear interpolation of \(G^N\) on this grid (extend to the first grid point after the horizon, which adds one interval). If two interpolation times differ by at least \(N^{-2}\), their increment is a sum of at most three grid increments of length at most a constant times their time difference; use (25), with zero-length increments interpreted as zero. If their difference \(h<N^{-2}\), the interpolation uses portions of at most two grid intervals. A portion of length \(\ell\) multiplies its grid increment by \(\ell N^2\); using (25) on that grid step gives its \(p\)-norm at most \(C_p \ell N^2 N^{-1/2}=C_p\ell N^{3/2}\le C_p\ell^{1/4}\), since \(\ell\le N^{-2}\). Therefore
\[
 \mathbb E|\widehat G^N_t-\widehat G^N_u|^p
            \le C_{p,t_*}|t-u|^{p/4}
\tag{27}
\]
for all times. The initial array is uniformly bounded in \(p\)-th moment by (22). Kolmogorov's criterion for these continuous interpolations with \(p>4\) gives tightness in continuous path space; (26) shows that the original càdlàg \(G^N\) is uniformly close in probability to its interpolation. These estimates are all uniform in the location of the cut. They prove joint continuous-limit tightness for finitely many cut locations.

To identify the finite-dimensional limits, first smooth at a *fixed* \(\delta>0\) centered at the limiting \(x\), use Theorem 1 for the resulting smooth test and then send \(\delta\downarrow0\). The discrete arrays \(\sigma_{z_N}^N\) converge in discrete mean square to this fixed-smoothed test with error \(O(\delta)+o_N(1)\): the moving discontinuity affects only \(o(N)\) grid sites since \((z_N+1)/N\to x\), and the constant \(1/(2N)\) is harmless. Formula (22) at \(p=2\) controls the error at every finite collection of times. The limiting stationary white-noise field has the corresponding \(L^2(dx)\) isometric extension (mean-zero projection for microcanonical, no difference for zero-mean tests). Thus smooth approximation identifies the joint finite-time law with \(Y_t(\sigma_x)\). Combined with (26)–(27) and the prior field/current tightness this selects the continuous version of that family. Exact (20) proves (7) at all times in distribution on path space.

The internal current through \(I_z\) differs from the crossing current through \(X_z\) by \(p_z(t)-p_z(0)\), by conservation of piston energy in cell \(z\). For a sequence of individual pistons, \(\sup_{t\le t_*}|p_z(t)|/\sqrt N\to0\) in probability. At a jump this follows by the same stationary compensator and reversible endpoint bound used in (15), using the Gamma tail or arbitrarily high stationary moments of \(p_z\); the initial value is also negligible. Therefore the internal current has the same path limit.

The uniform integrability of fixed-time cut covariance products requires a little care because the winding current limits were obtained only from a martingale CLT. Use the *uncorrected* winding additive process \(B_t^N\), whose increments at jumps are \(d_X/N^{3/2}\). For an antisymmetric additive functional \(U_t\) on a reversible path, its forward martingale is \(U_t-\int_0^t V(\eta_a)da\), where \(V\) is the outgoing accelerated drift. The reversed path current over the same full interval \([0,t]\) is exactly \(-U_t\), with the same drift integral. Subtracting the two martingale identities gives \(U_t=(M_t-\widehat M_t)/2\). Endpoints with a jump at \(t\) have zero probability at deterministic \(t\) under the nonexplosive process. This identity applies to \(B_t^N\). The forward and reverse martingales each have uniformly bounded moments of every fixed even order \(p\ge4\): their bracket \(L^{p/2}\) norm is \(O(t)\) by Minkowski and the rate bound, and expected \(p\)-jump sum is \(O_p(tN^{3-3p/2})\). The same Burkholder bound as in (23) proves the assertion. Thus (20) and (22) yield uniform fourth moments of fixed-time cut currents. Their covariance products are uniformly integrable, proving convergence of microscopic two-time covariances.

## 4. Exact Gaussian covariance and temperature scaling

At temperature one the sawtooth \(\sigma_x\) has zero mean and for \(k\ne0\) Fourier coefficient \(-e^{-2\pi ikx}/(2\pi ik)\). The sign follows by integrating \(u-1/2\) against \(e^{-2\pi iku}\) on \([0,1)\), and the shifted phase is the usual Fourier translation. The stationary OU covariance is \(\chi\langle f,e^{D|t-u|\Delta}g\rangle\) on \(L^2\) tests. The Gaussian Brownian winding is independent of this OU field. It follows from (7) that
\[
 \mathbb E A_x(t)A_y(u)=2K(t\wedge u)+\chi
 \sum_{k\ne0}\frac{e^{2\pi ik(x-y)}}{(2\pi k)^2}
 \left(1-e^{-D(2\pi k)^2t}-e^{-D(2\pi k)^2u}
                          +e^{-D(2\pi k)^2|t-u|}\right).
\tag{28}
\]
The series is absolutely convergent and real, with conjugate terms paired. Replacing each \((1-e^{-D(2\pi k)^2v})/(2\pi k)^2\) with \(D\int_0^v e^{-D(2\pi k)^2a}da\) yields (8). The constant Fourier term accounts for the winding Brownian covariance exactly. The heat-kernel integral is finite including \(x=y\), since \(p_v(0)=O(v^{-1/2})\) near zero. Interchange of series and integral follows from the summable integrals of the absolute values of its nonconstant Fourier terms. Setting \(x=y,t=u\) gives (9). Stationary increments follow directly from (7), since the OU field is jointly stationary and Brownian increments are stationary and independent of it; equivalently (28) proves this for the centered Gaussian joint family.

At temperature \(\theta\), the path scaled from unit temperature is \(\theta X_1(\sqrt\theta t)\); both the energy field and all integrated signed currents scale by a factor \(\theta\) with this same time change. Replacing \(\chi\) by \(\chi_\theta=\theta^2\chi\), \(D\) by \(D_\theta=\sqrt\theta D\), \(K\) by \(K_\theta=\theta^{5/2}K\) gives all equations (6)–(10) exactly.

For deterministic-total microcanonical equilibrium use the same coupling from [5, Corollary 2]: with a canonical total \(S_N\), \(r_N=S_N/(N\bar e_\theta)\) and path \(X_{\rm mic}^N(t)=r_N^{-1}X_{\rm can}^N(t/\sqrt{r_N})\). Conditional on \(S_N\), the whole scaled path has one fixed microcanonical law, independent of \(S_N\). A transfer increment scales by \(r_N^{-1}\), so in this coupling \(\widetilde C_t^N=r_N^{-1}C_{t/\sqrt{r_N}}^N\) and \(\widetilde A_z^N(t)=r_N^{-1}A_z^N(t/\sqrt{r_N})\). The energy field additionally subtracts its conserved canonical zero component as in [5, Eq. (38)]. Since \(r_N\to1\) in probability and all joint limits are continuous, applying the canonical joint functional limit on a doubled horizon gives the microcanonical joint limit and removes only the energy zero mode. For covariance uniform integrability in this case one cannot simply use independence of a fixed-time \(A_{\rm mic}(t)\) and the canonical fixed-time \(A_{\rm can}(t)\) at different random times. Instead the microcanonical path itself is stationary/reversible and has uniform local polynomial moments: each fixed set of sites has the mixed-Gamma Dirichlet moments
\[
 \mathbb E_{\rm mic}\prod_{i\in A}x_i^{d_i}
   = (N\bar e_\theta)^{\sum d_i}\frac{\prod_i(k_i)_{d_i}}
                                       {(3N/2)_{\sum d_i}},
\]
uniformly bounded for fixed nonnegative integer degrees (half powers by Hölder). For the sawtooth projection at fixed time, use the independent shell-normalization argument of [5, Corollary 2], giving a uniform fourth moment. For winding use the forward/backward additive-current martingale identity just proved; Minkowski needs only the uniform local moments above, not independent sites. Equation (20) gives the uniform fourth moments of microcanonical fixed-time cut currents. Their covariance products converge as claimed. This establishes Theorems 1–2 in both ensembles.

## 5. Small-time fractional and long-time Brownian limits

The periodized real Gaussian identity
\[
 p_v(x)=\sum_{m\in\mathbb Z}(4\pi v)^{-1/2}
                       e^{-(x+m)^2/(4v)} \tag{29}
\]
follows by Fourier evaluation of the periodized Gaussian. For \(x=0\), \(p_v(0)\sim(4\pi v)^{-1/2}\) as \(v\downarrow0\). Equation (8) with equal locations and times gives \(V(t)=2K_\theta\int_0^t p_{D_\theta a}(0)da\), hence the first asymptotic in (10) using \(K_\theta=\chi_\theta D_\theta\). For distinct \(x,y\) modulo one, (29) is \(O(v^{-1/2}e^{-c(x,y)/v})\) at small \(v\); therefore their cross-covariances in (8) are negligible under the short-time rescaling by \(\varepsilon^{-1/2}\).

For the same location, stationary increments imply covariance \( [V(t)+V(u)-V(|t-u|)]/2\), so the short-time rescaled finite-dimensional distributions converge, being Gaussian, to the stated fractional Brownian covariance of Hurst index \(1/4\). Distinct locations have zero limiting cross-covariance, hence independent Gaussian limit processes. For each even \(p>4\), the rescaled increment \(p\)-th moments are bounded by \(C_p|t-u|^{p/4}\) on compact time horizons, uniformly for small \(\varepsilon\), directly from \(V(h)\le C\sqrt h\) at small \(h\) and the Gaussian moment formula. The continuous version and Kolmogorov tightness give the joint short-time path limit.

For large time (9) and dominated summation yield
\(V(t)-2K_\theta t\to 2\chi_\theta\sum_{k\ne0}(2\pi k)^{-2}=\chi_\theta/6\).
The nonzero-mode terms in every cross-covariance (28) are uniformly bounded, so after rescaling by \(T^{-1}\) the joint covariances converge to \(2K_\theta(t\wedge u)\) for every pair of cut locations, that of a single common Brownian motion. Path tightness follows again from the Gaussian moment criterion: \(V(h)\le C(\sqrt h+h)\) for all \(h>0\), so \(T^{-1}V(T|t-u|)\le C(|t-u|+|t-u|^{1/2})\) for \(T\ge1\). On a compact time horizon this yields the same \(p/4>1\) increment moment exponent. This proves Corollary 3.

The contrast is physically useful: local fine-time fluctuations come from conservative redistribution, while the large-time common winding is the net transported energy around the circle. The exact conductivity determines both amplitudes. Equation (20) is the finite-system conservation origin of the contrast.

## References

[1] P. Bálint, T. Gilbert, P. Nándori, D. Szász, I. P. Tóth, *On the limiting Markov process of energy exchanges in a rarely interacting ball-piston gas*, arXiv:1510.06408, Eq. (30). https://arxiv.org/abs/1510.06408

[2] S. Peng, C. Deng, Y. Zou, *Fourier’s law in the rare-collision limit of a ball–piston chain with stochastic boundary baths*, arXiv:2612.23908v2, 2026. https://arxiv.org/pdf/2612.23908v2

[3] Y. Gao, *Nonlinear heat transport in alternating energy-exchange chains*, aiXiv:2610.01405, 2026, Eqs. (2.1)–(2.3), Theorems 2.1–2.2. This is the hydrodynamic LLN and accumulated-current antecedent.

[4] B. Stone, *Exact certified conductivity hierarchies for the stochastic ball–piston chain*, January 1, 2027. https://github.com/blakestone-x/math/blob/37581355e88b038784ebdd61f3eff2feec449148/Mathematical-Physics/GaspardGilbert-BalintGaoPeng-BallPistonThermalConductivity-PeriodicMixedGamma-ExactCertifiedThomsonHierarchy-20270101/paper.md

[5] B. Stone, *Equilibrium fluctuations of the stochastic ball–piston energy-exchange chain*, January 1, 2027, Theorem 1 and Corollary 2, companion OU manuscript (Sections 2–5, Eqs. (13), (16), (29), (35), (38)). Immutable version: https://github.com/blakestone-x/math/blob/c8d027d61bd3d6cf496557bd28a581b1626c4ef1/Mathematical-Physics/BalintGaoPeng-BallPistonStochasticEnergyExchange-EquilibriumFluctuationField-ExactOrnsteinUhlenbeckLimit-20270101/paper.md.

[6] M. Peligrad and S. Sethuraman, *On fractional Brownian motion limits in one dimensional nearest-neighbor symmetric simple exclusion*, arXiv:0711.0017v1, 2007; explicitly proves the functional Hurst-1/4 current limit for equilibrium symmetric exclusion on the line. https://arxiv.org/abs/0711.0017. See also the nongradient fluctuation methodological antecedents credited in [5]. The present proof does not assume an exclusion gradient structure.

[7] V. Lecomte, A. Imparato, F. van Wijland, *Current Fluctuations in Systems with Diffusive Dynamics, in and out of Equilibrium*, Progress of Theoretical Physics Supplement 184 (2010), 276–289, https://doi.org/10.1143/PTPS.184.276. Distinct diffusive current-fluctuation results and exact mappings for SSEP/KMP.

### Scope and audit status

The stochastic kernel and exact microscopic current convention are those in [2–3]. The variational polynomial correction and Boltzmann–Gibbs inputs are [4–5]. The proof of the integrated-current martingale brackets, joint winding independence, sawtooth path-tightness and cut covariance is supplied here. The source current LLN and classical fractional-current literature are explicitly distinguished. Current targeted searches ball–piston equilibrium current fluctuations and fractional Brownian limits yielded the original [1–2] and unrelated fluctuation sources. Raw WRS 14,045/AIRR 5,181 records on ball–piston and energy-exchange/current fluctuation synonyms yielded no matching theorem. Three separate cold mathematical reconstructions passed the joint martingale covariance, independent winding, exact discrete cut identity, sawtooth path tightness, canonical/microcanonical scaling and uniform integrability, and Gaussian crossover. The reproducible `diagnostic.py` and `diagnostic.txt` record the discrete identity and illustrative covariance check (not a computed physical conductivity).
