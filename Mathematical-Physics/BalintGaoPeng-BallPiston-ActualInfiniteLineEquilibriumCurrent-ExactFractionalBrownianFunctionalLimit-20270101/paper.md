# Infinite-line equilibrium heat current in the stochastic ball–piston chain

## Exact microscopic fractional Brownian functional limit, by growing-ring transport and a graphical construction

Blake Stone — January 1, 2027

### Abstract

We establish the actual infinite-line, long-microscopic-time functional central limit theorem for the equilibrium heat current across any fixed bond of the alternating stochastic ball–piston energy-exchange chain. The normalized current converges to fractional Brownian motion of Hurst exponent \(1/4\), with explicit variance determined by the full, nongradient thermal conductivity. Joint limits for finitely many cuts at diffusive spatial separations have an explicit real-line heat-kernel covariance. This is not an inference that exchanges the two successive limits in the earlier torus crossover theorem. We construct the infinite stationary jump process pathwise from nested periodic systems despite its unbounded rates, quantify the graphical influence probability on a ring growing faster than the diffusive observation time, identify the fluctuation field on such growing rings by time-dependent backward heat tests, and reduce the microscopic cut current to compact piecewise-linear field tests with a uniformly small averaged-current remainder. All transport estimates use exact local polynomial divergence certificates and the actual fixed-block conditional Gamma laws. No deterministic mechanical limit or nonequilibrium fluctuation assertion is made.

## 1. Model and precise statement

The spatial cells are \(z\in\mathbb Z\) with ball and piston energies \(b_z,p_z\ge0\), and conserved cell energy \(e_z=b_z+p_z\). Internal bonds connect \(b_z,p_z\); crossing bonds connect \(p_z,b_{z+1}\). The jump on either ball–piston pair replaces \((b,p)\) by \((b+p-y,y)\) with rate
\[
 Q(b,p;dy)=\frac{\max(\sqrt p,\sqrt y)}{\sqrt{y(b-y)}}
                         {\bf1}_{0<y<b}\,dy .
\tag{1}
\]
This is the normalization of [2, Eq. (1.1)] and [3, Eq. (2.1), \(g=1\)]. At temperature \(\theta>0\) the stationary product law has independent \(b_z\sim\Gamma(1,\theta)\), \(p_z\sim\Gamma(1/2,\theta)\), with the second argument scale. Write \(\bar e_\theta=3\theta/2\) and \(\chi_\theta=3\theta^2/2\). At unit temperature use the Hilbert norm on the two representative jump fields
\[
 \|v\|^2=\sum_{a=I,X}\mathbb E_{\mu_1}\int Q_a v_a^2,\qquad
 J_I=0,\quad J_X=p_0-y,\qquad
 K=\tfrac12\inf_f\|J+\mathscr D f\|^2 .
\tag{2}
\]
Here \(\mathscr D_af=\sum_{z\in\mathbb Z}D_a\tau_z f\) is the translated local gradient. Bounded local trials or local polynomials give the same infimum [4]; the full conductivity in [2, Eq. (1.3)] is \(K_{\rm BP}=2K>0\), as shown by the coboundary of the single piston energy [5]. Set
\[
 K_\theta=K\theta^{5/2},\qquad
 D_\theta=K_\theta/\chi_\theta=K_{\rm BP}\sqrt\theta/3.
\tag{3}
\]
The time variable of (1) is microscopic and labels cells, not individual sites.

Let \(U_z(t)\) be the sum of the signed, rightward energy increments \(p_z-y\) of crossing jumps on bond \(X_z=(p_z,b_{z+1})\) up to microscopic time \(t\). The infinite equilibrium process used here is specified by the graphical construction in Section 2.

**Theorem 1.** The product equilibrium stochastic process with kernel (1) can be constructed as a locally stabilizing pathwise limit of periodic canonical systems on nested rings using common marked Poisson clocks. It is stationary, reversible, and unique among stationary canonical graphical solutions driven by the same marks and initial coordinates. For every finite set of points \(x_i\in\mathbb R\), any sequences of crossing bonds \(z_i^N\) with \((z_i^N+1)/N\to x_i\), and every \(t_*>0\),
\[
 \left(N^{-1/2}U_{z_i^N}(N^2\,\cdot)\right)_i
 \Longrightarrow (A_{x_i})_i
 \quad\hbox{in }D([0,t_*],\mathbb R^k)
\tag{4}
\]
with the usual \(J_1\) topology. The limit is a continuous centered Gaussian process with stationary joint increments and covariance
\[
 \mathbb E[A_x(t)A_y(u)]
   =K_\theta\left(\int_0^t+\int_0^u-\int_0^{|t-u|}\right)
     \frac{\exp(-(x-y)^2/(4D_\theta a))}
          {\sqrt{4\pi D_\theta a}}\,da .
\tag{5}
\]
Fixed-time microscopic covariance products converge to (5). The same theorem holds for rightward internal bond currents at converging macroscopic locations.

**Corollary 2.** For a single fixed crossing or internal bond, writing its microscopic integrated current as \(U(t)\), as \(T\to\infty\) through arbitrary positive real times,
\[
       T^{-1/4}U(T\,\cdot)\Longrightarrow \sigma_\theta B^{1/4}(\cdot),
 \qquad \sigma_\theta^2=2\chi_\theta\sqrt{D_\theta/\pi}.
\tag{6}
\]
Here \(B^{1/4}\) is standard fractional Brownian motion with Hurst exponent \(1/4\). In particular \(\operatorname{Var} U(T)\sim 2\chi_\theta\sqrt{D_\theta T/\pi}\). This is an asymptotic for the fixed infinite microscopic model, with no preceding or subsequent torus-size limit.

The current FCLT for equilibrium symmetric exclusion on the line is classical [7]; current fluctuation results and fluctuating hydrodynamics for KMP and other models have a long history [8–10]. The actual ball–piston source [2] proves a stationary boundary-driven conductivity law and [3] proves nonlinear stochastic hydrodynamics, including the accumulated current LLN. Our companion [6] proves the torus's finite-size joint current fluctuation process and its subsequent small-time fractional-Brownian and large-time winding limits. Those successive limits do not by themselves prove (4)–(6). Here the interacting process lives on the genuine infinite line from the outset, and we justify the growing-domain passage at the microscopic time \(N^2t\). This is specific to the energy-exchange kernel (1).

Throughout most of the proof take \(\theta=1\), write \(\chi=3/2\), \(D=K/\chi\), and restore general temperature by exact rescaling at the end.

## 2. Infinite equilibrium graphical realization and long-time comparison

Put \(\nu(du)=du/(\pi\sqrt{u(1-u)})\) on \(0<u<1\). Independently on each nearest-neighbor bond of the infinite alternating graph take a marked Poisson point measure of intensity \(dt\,\nu(du)\,dw\), \(w\ge0\). At a mark \((t,u,w)\) on a pair with left-limit ball/piston energies \(b,p\), accept precisely if
\[
             w\le\pi\max(\sqrt p,\sqrt{bu}),
\tag{7}
\]
and then replace the pair by \((b+p-bu,bu)\). The accepted rate is exactly (1) under \(y=bu\); rejected marks do nothing. This graphical representation has locally finite intensity after any finite bound on the energy variables.

For a positive even integer \(L\), use the ring of \(L\) cells indexed by \([-L/2,L/2-1]\cap\mathbb Z\), with all ordinary bonds and one wrap crossing. Initialize it with the restriction of a single infinite independent canonical array; use the same marks on every ordinary included bond, and separate marks for the wrap edge. The finite ring is nonexplosive since its conserved total \(S_L\) bounds the acceptance threshold by \(\pi\sqrt {S_L}\). Its invariant law is the canonical product (the symmetric conductance and reversibility follow from [2], or by the change to pair total and piston fraction in [4]). Hence its law at every deterministic time is product, irrespective of its coupling with other rings.

We record two uniform estimates.

**Energy cap.** For any set of \(m\) sites in a ring, including their incident edges, time horizon \(H\) and cap \(M\ge1\),
\[
 \mathbb P\left(\exists t\in[0,H],\ \exists\text{selected site }i:
                          x_i(t)>M\right)
                    \le C m(1+H)e^{-cM}. \tag{8}
\]
The constants depend only on the fixed temperature. At time zero this follows from the Gamma tail and a union bound. Subsequently a new high value can arise only at an accepted incident jump. Count jumps for which one of the selected incident endpoints after the jump exceeds \(M\). By the compensator and detailed balance this expectation is bounded by \(C Hm\,\mathbb E[(1+\sqrt{b+p}){\bf1}_{b\vee p>M}]\le C H m e^{-cM}\), with adjustment of constants for the two site types. In the last estimate use the Gamma exponential moment and Cauchy–Schwarz. There are at most two incident bonds per site. This proves (8), also for a subset with fixed boundary incident edges. Time-zero and accepted-jump values suffice by nonexplosion on the finite ring.

**Influence.** Suppose two graphical realizations have identical initial coordinates and ordinary-bond marks on an interval of sites containing a target subinterval, and may differ beyond its two boundary sites. Stop the comparison if any energy in that interval (in either realization) exceeds \(M\). On the remaining event all accepted internal marks have \(w\le\lambda_M=\pi\sqrt M\), so they belong to the common bounded-rate candidate clocks of rate exactly \(\lambda_M\) per bond. A disagreement can spread inward only across an internal candidate mark having an already discrepant neighboring site; if both endpoints are equal before a mark, their updates and acceptances coincide. We can pessimistically declare the two boundary sites discrepant from time zero and retain every subsequently infected site forever. In one dimension, for an infection from a boundary to enter the target at distance at least \(d\) bonds, candidate marks on the \(d\) consecutive bonds between them must occur in increasing time order before \(H\). For each direction these are distinct independent Poisson processes; the expected number of ordered mark tuples is \((\lambda_M H)^d/d!\), by integrating over \(0<t_1<\cdots<t_d<H\). Therefore, excluding cap failure,
\[
 \mathbb P(\text{any disagreement reaches target by }H)
                       \le 2(\lambda_M H)^d/d!.
\tag{9}
\]
This bound works for the whole target subinterval: a first entrance from either side already requires its corresponding ordered chain. It also guarantees equality of accepted jump histories on bonds with both endpoints in the interior of the target, if those endpoints are not infected. The geometric bound uses candidate marks before stopping, so it does not assume conditional independence given the cap event; the bad ordered-clock event is bounded unconditionally. A clock at an exterior boundary may be arbitrary, as the boundary was declared infected initially.

Use rings of sizes \(L_m=2^m\) and \(L_{m+1}\) coupled as above. For a fixed finite target and a fixed integer horizon \(H\), use cap \(M=L_m^{1/2}\) and shared interval equal to the smaller ring minus its seam edges. Equations (8)–(9) bound the discrepancy probability by
\[
 C L_m(1+H)e^{-c L_m^{1/2}}
          +2(\pi L_m^{1/4}H)^d/d!,\qquad d\ge c_0 L_m
\tag{10}
\]
for all sufficiently large \(m\) with \(c_0>0\) fixed for this target. Both series over \(m\) converge: in the second term use \(d!\ge(d/e)^d\). By Borel–Cantelli, the smaller and next larger ring paths, including their accepted bond histories in the fixed target, agree exactly for all sufficiently large \(m\). On a countable intersection over all finite target windows and integer horizons, the local paths consequently stabilize. Their compatible càdlàg limits and accepted jump histories define the infinite process on all finite targets and bounded times. It obeys (7) at every local accepted jump: on each finite time interval, the relevant neighborhood and histories have already stabilized in a finite ring. No local explosion or accumulation of accepted jumps is possible on that interval, for the same reason. At deterministic times the limit law is the product canonical law. Its stationary and reversible finite-window path laws follow by passing the corresponding identities from large stationary reversible rings. Translation invariance follows likewise. The path is adapted to the common marks and initial array, as a pointwise local limit of adapted paths. Thus the accepted local jump counts have the compensators specified by (7).

For completeness, among stationary canonical graphical solutions driven by the same initial array and marks, this construction is pathwise unique. Indeed the energy-cap estimate (8) holds for such a process on every finite interval of sites, since its time marginals are product, its local jump compensators are (7), and both incoming and outgoing high-energy endpoints are bounded using the two-site equilibrium reversible conductance (or the fact that a high outgoing energy is bounded by the incoming pair total, giving the same exponential estimate). Compare this process to the successive finite rings on their shared intervals and repeat (9)–(10). On every finite target and bounded time they agree eventually almost surely. This proves uniqueness in the stated equilibrium graphical class. We make no claim about arbitrary nonstationary infinite-energy initial configurations.

We shall transfer a fluctuation theorem on a very large ring to this infinite process. For each integer \(N\to\infty\), let \(L_N\) be a power of two in \([N^6,2N^6)\). Give the ring its shared canonical coordinates and marks as before. Compare its path and that of the infinite process for the original microscopic horizon \(H=N^2 t_*\), on the ring's ordinary-site interval. Use cap \(M=N^2\) in (8) and (9). For any target consisting of cells \(|z|\le A N+2\) with fixed \(A<\infty\), the graph distance to the boundary is \(d\ge c_0 L_N\) for sufficiently large \(N\), and
\[
 \mathbb P(\text{some discrepancy in this target by }N^2t_*)
 \le C L_N(1+N^2t_*)e^{-cN^2}
           + 2(\pi t_*N^3)^d/d!\longrightarrow0.
\tag{11}
\]
The same holds for the entire accepted histories of its interior bonds. This is a quantitative comparison at the actual microscopic time scale, not just a fixed-time infinite-volume limit. The large exponent 6 is used for convenience and no optimal graphical bound is asserted.

## 3. Fluctuation tests on a growing ring

Now work on this finite ring of \(L_N\) cells but accelerate by \(N^2\), rather than \(L_N^2\). Its macroscopic circumference is \(P_N=L_N/N\to\infty\). For a real Schwartz function \(\varphi\) on \(\mathbb R\), let \(\varphi^{[N]}(x)=\sum_{m\in\mathbb Z}\varphi(x+mP_N)\) be the smooth \(P_N\)-periodization, and define the linear fluctuation test on this ring by
\[
       Y_t^N(\varphi)=N^{-1/2}\sum_{z=-L_N/2}^{L_N/2-1}
            \varphi^{[N]}(z/N)(e_z(t)-\chi).
\tag{12}
\]
The time variable of (12) already uses the speed \(N^2\). We show the joint finite-dimensional convergence
\[
      \mathbb E_{\rm limit}[Y_t(\varphi)Y_u(\psi)]
                =\chi\int_{\mathbb R}\varphi\, e^{D|t-u|\partial_x^2}\psi\,dx
\tag{13}
\]
to the centered Gaussian stationary real-line OU field. We need only these test laws; no path-valued topology on the entire real-line distribution-valued field will be assumed. Obtaining (13) for the growing circumference is not a consequence of a fixed-ring convergence in which space was scaled by \(L_N\).

First we list uniform deterministic test bounds. A time family \(h(a,x)\) smooth in time on a fixed bounded interval with uniformly bounded Schwartz seminorms for all needed space and time derivatives has periodizations \(h^{[N]}\). If \(h_z(a)=h^{[N]}(a,z/N)\), then for each fixed \(q\ge1\)
\[
 \frac1N\sum_z|\partial_a^j\partial_x^\ell h^{[N]}(a,z/N)|^q\le C,\qquad
 \sum_z |g_z(a)|^q\le C N^{1-q},
 \quad g_z=h_{z+1}-h_z .
\tag{14}
\]
The same difference bound for a further spatial difference gains one power \(N^{-q}\), and also holds for any needed time derivative. Riemann sums of products of these periodized smooth functions (or their discrete derivatives scaled by \(N\)) converge to the real-line integrals uniformly in time. To see these facts, on \([-P_N/2,P_N/2]\) the translated copies with \(m\ne0\) sum in absolute value to at most \(C_A P_N^{-A}\) for any fixed power \(A>1\), uniformly for all the indicated derivatives, by their rapid decay. The central Schwartz copy gives summable tails, and its mesh Riemann sum converges uniformly because the time family has uniform derivative and decay bounds. The derivative differences follow by the integral of the derivative over the grid step (or repeated such integrals). The periodized functions make this valid at the seams. In particular no bound in (14) is proportional to \(L_N\); the effective weight-square sum is \(O(N)\).

We next record the needed time-dependent additive-functional bound on the growing ring. Write \(A_N=-L_{L_N}\) for the nonnegative self-adjoint operator of the unaccelerated reversible finite-volume process on its canonical \(L^2\) space, with form \(\mathcal D_N(F)=\langle F,A_N F\rangle\). For a deterministic family \(V_a\in L^2\) orthogonal to the invariant kernel, \(\|V_a\|_{-1,N}^2=\|A_N^{-1/2}V_a\|^2\), with the usual extended interpretation. If both \(\int_0^{t_*}\|V_a\|^2da\) and \(\int_0^{t_*}\|V_a\|_{-1,N}^2 da\) are finite, then
\[
 \mathbb E\left|\int_0^{t_*} V_a(\eta(a))\,da\right|^2
          \le \frac{2}{N^2}\int_0^{t_*}\|V_a\|_{-1,N}^2da.
\tag{15}
\]
Here and below time functions multiply fixed local observables, so measurability is automatic. For a direct proof, stationarity and the self-adjoint transition semigroup give the two-time covariance
\(\langle V_a, e^{-N^2|a-b|A_N}V_b\rangle\).
Write \(U_a=A_N^{-1/2}V_a\), extend it by zero outside the time interval, and first restrict the spectral parameter \(\lambda\) of \(A_N\) to a compact interval in \((0,\infty)\). The covariance integral becomes the \(L^2(da)\) pairing with the convolution kernel \(\lambda e^{-N^2\lambda|a-b|}\) in each spectral fiber. This kernel has \(L^1(\mathbb R)\) norm exactly \(2/N^2\) for every \(\lambda>0\); hence Young's inequality and the spectral theorem give (15) for the restricted observable. Removal of the spectral cutoffs follows by strong \(L^2\) convergence integrated in time, using the given ordinary \(L^2\) integrability and stationarity to identify the actual additive integral; the right side converges by the negative-norm assumption. This proof uses no system-size spectral gap. For an outgoing antisymmetric jump divergence \(V_a\), reversible integration by parts still gives
\[
 \|V_a\|_{-1,N}^2\le\tfrac12\sum_{z,b}\mathbb E\int Q_{z,b}
                                            |v_{a,z,b}|^2 .
\tag{16}
\]
The nontrivial invariant kernel causes no problem in either formula: (16) or the conditional block argument below gives orthogonality automatically. We also use the stationary reversible *maximal* version for time-independent \(V\), as in [5, Eq. (13)], \(C t_*N^{-2}\|V\|_{-1,N}^2\), to control the averaged cut-current remainder in Section 4.

Use the previously verified polynomial conductivity theorem [4] in the exact form of [5, Eq. (10)]: choose local polynomial correctors \(f_n\) and centered polynomial \(h_{n,I},h_{n,X},\zeta_n\), with
\[
 \begin{gathered}
 c_n=J+\mathscr D f_n\longrightarrow b^*,\quad
 b_n\longrightarrow b^*,\quad
 \|b^*\|^2=2K,\\
 h_{n,I}+h_{n,X}=\zeta_n-\tau_1\zeta_n,\qquad
 \int Q_a b_{n,a}=h_{n,a},\qquad R_a h_{n,a}=0 .
 \end{gathered}\tag{17}
\]
Convergence is strongly in the unit-temperature jump norm, and \(b_n\) is the exact inverse-angular Poisson gradient. In particular \(\langle b_{n,a},D_aF\rangle=-2\mathbb E h_{n,a}F\). The coefficient identity of [5, Eqs. (28)–(29)] is
\[
 c(\zeta_n):=\sum_j\operatorname{Cov}(\zeta_n,e_j)
         =\mathbb E[h_{n,X}p_0]=\tfrac12\langle J,b_n\rangle\to K .
\tag{18}
\]
It uses the first spatial moment of the exact divergence in (17) and pair centering, independently of any ring length.

We spell out why the Boltzmann–Gibbs replacement used for smooth tests in [5] is uniform on our growing ring, including time-dependent tests. For a local polynomial \(\zeta\), take a fixed block \(B_z\) of \(\ell\) complete cells translated to enclose the local support, with shell total \(S_{B_z}\). The fixed-shell gap of [2, Lemma 2] gives \(\operatorname{Var}_{S_{B_z},B_z}(F)\le C_\ell S_{B_z}^{-1/2}\mathcal D_{S_{B_z},B_z}(F)\); the proof of this source lemma explicitly derives it by a fixed-step uniformized common measure and energy scaling. It is also stated as a weaker consequence of the full gap in [3, Eq. (3.5)]. Thus for \(r_z=\tau_z\zeta-\mathbb E[\tau_z\zeta\mid S_{B_z}]\),
\[
 |\mathbb E r_zF|\le
 (C_\ell\mathbb E[r_z^2S_{B_z}^{-1/2}])^{1/2}
                         \mathcal D_{N,B_z}(F)^{1/2}.
\tag{19}
\]
The expectation is finite since \(r_z\) has polynomial growth in the block total and the shell Gamma shape is \(3\ell/2>1/2\). For any deterministic array \(v_z(a)\) with \(N^{-1}\sum_z v_z(a)^2\le C\), the outgoing shell-centered sum \(V_a=N^{-1/2}\sum_z v_z(a)r_z\) has negative norm squared bounded by \(C_{\ell,\zeta}\), by summing (19) with Cauchy–Schwarz and noting that each bond occurs in at most \(2\ell\) blocks. Its time integral vanishes in \(L^2\) by (15), for fixed \(\ell\).

The exact conditional Gamma moments from [5, Eq. (19)] give, for \(d=\sum_i d_i\) and \(M=\prod x_i^{d_i}\),
\[
 \mathbb E[M\mid S_B]=(\mathbb E M)\frac{S_B^d}{(\ell\chi)_d},
 \qquad c(M)=d\,\mathbb E M.
\]
Expanding this finite polynomial around \(S_B=\ell\chi\), with centered \(2k\)-th moments of the iid cell sum of order \(O_k(\ell^k)\), proves [5, Eq. (20)]:
\[
 \left\|\mathbb E[\zeta\mid S_B]-\mathbb E\zeta-
       \frac{c(\zeta)}{\ell\chi}(S_B-\ell\chi)\right\|_2^2
          \le C_\zeta\ell^{-2}. \tag{20}
\]
The residual has exact mean zero. At a stationary time its translates at disjoint blocks are independent. Thus the variance of the normalized weighted sum of residuals is at most \(C_\zeta\ell^{-1}(N^{-1}\sum_z v_z(a)^2)\), by at most \(O(\ell)\) overlapping neighbors and the Cauchy inequality for products of weights. This bound transfers to the integrated square by Cauchy in time. Finally block averaging the linear part changes \(v_z(a)\) into the average of its finitely many shifted arrays. For the discrete derivatives of the smooth test families in (14), at fixed \(\ell\) the normalized square norm of this change is \(O_\ell(N^{-2})\), from the space derivative difference estimate in (14); independent centered cell energies and stationarity then make its integrated linear-field error vanish. First \(N\to\infty\) at fixed \(\ell\), and then \(\ell\to\infty\), establish the time-integrated replacement
\[
 \frac1{\sqrt N}\sum_z v_z(a)(\tau_z\zeta-\mathbb E\zeta)
  \ \longmapsto\  \frac{c(\zeta)}{\chi}\frac1{\sqrt N}
                       \sum_z v_z(a)(e_z-\chi)
\tag{21}
\]
in \(L^2\) for the indicated deterministic time-dependent arrays. The proof shows explicitly that every estimate depends on the macroscopic weight-square sum, not the total ring length. At fixed \(n,\ell\) the local supports fit in the ring for all sufficiently large \(N\), including their periodic translates across the seam.

For \(h(a,x)\) as in (14), correct its time-dependent linear statistic by
\[
 Z^{N,n}_a=Y_a^N(h(a,\cdot))
             +N^{-1/2}\sum_z g_z(a)\tau_z f_n,\qquad
 g_z=h_{z+1}-h_z. \tag{22}
\]
The \(L^2\) norm of its correction at any fixed time is \(O_n(N^{-1/2})\) by Minkowski and \(\sum_z|g_z|\le C\) from (14). Its partial time derivative, excluding the derivative of the energy field's test \(h\) itself, has the same bound by \(\sum_z|\partial_a g_z|\le C\). Therefore the endpoint corrections and integrated correction derivative vanish at fixed \(n\). The jump on \((z,b)\) has the exact expression
\[
 D_{z,b}Z_a^{N,n}=\frac{g_z(a)}{\sqrt N}\tau_z c_{n,b}
                         +\epsilon_{a,z,b},\quad
 \epsilon_{a,z,b}=\frac1{\sqrt N}\sum_k(g_{z+k}(a)-g_z(a))
                                   D_{z,b}\tau_{z+k}f_n.
\tag{23}
\]
The sum has finitely many offsets at fixed \(n\), and
\(N^2\sum_{z,b}\mathbb E\int Q_{z,b}|\epsilon_{a,z,b}|^2=O_n(N^{-2})\)
uniformly in \(a\), by the second spatial difference estimate in (14). The drift errors when removing \(\epsilon\) and replacing \(c_n\) by \(b_n\) are bounded in integrated square by (15)–(16), respectively \(O_n(N^{-2})\) and \(C\|c_n-b_n\|^2\). Indeed their unaccelerated outgoing observables are in \(L^2\), by polynomial jump rate bounds and the exact polynomial divergences of \(b_n\). The acceleration factor \(N^2\) in the integrals cancels the scale \(N^{-2}\) of the norm estimate in (15); for the \(c_n-b_n\) estimate one uses \(N^{-1}\sum_z g_z^2=O(N^{-2})\). No high moment of the inverse angular field \(b_n\) is needed.

The remaining accelerated drift is exactly
\[
 \frac{N^2}{\sqrt N}\sum_{z,b} g_z(a)\tau_z h_{n,b}
   =\frac1{\sqrt N}\sum_z N^2(g_z(a)-g_{z-1}(a))\tau_z\zeta_n.
\tag{24}
\]
Its constant mean vanishes because the array sums to zero on the ring. The array \(v_z=N^2(g_z-g_{z-1})\) satisfies the hypotheses of (21) by (14) and converges in normalized square norm to the sampled periodized \(h''(a,\cdot)\), by the Taylor formula and uniform rapidly decreasing derivatives. Thus its integrated contribution is
\((c(\zeta_n)/\chi)\int Y_a^N(h''(a,\cdot))da\)
up to an error vanishing in \(L^2\) at fixed \(n\). By (17)–(18) the only remaining nongradient drift error can be made vanishing by a deterministic slow choice \(n=n(N)\to\infty\). Replacing \(c(\zeta_n)/\chi\) by \(D\) costs a vanishing integrated square since the linear-statistic variance is uniformly bounded by (14) and stationarity.

The compensated time-dependent martingales have leading predictable cross bracket for tests \(h_i,h_j\)
\[
 \int_0^t \frac{1}{N}\sum_z
       (N g_{i,z}(a))(N g_{j,z}(a))\,
      \tau_z\left(\sum_b\int Q_b c_{n,b}^2\right)\, da.
\tag{25}
\]
At fixed \(n\), the observable in parentheses has all moments by local polynomial growth. Terms involving \(\epsilon\) are negligible uniformly in time in \(L^1\) by its jump-square estimate and Cauchy–Schwarz. For the leading integrand the centered weighted average has stationary variance \(O_n(N^{-1})\): finite-range covariance and (14), applied to the square of the product weights, bound the double sum by \(C_n\sum_z |(N g_{i,z})(N g_{j,z})|^2/N^2=O_n(N^{-1})\). Its mean converges by (14) to \(\|c_n\|^2\int_{\mathbb R}h'_i(a,x)h'_j(a,x)\,dx\). Integrating absolute error yields uniform-time \(L^1\) bracket convergence. Also the expected fourth jump sum on the fixed time horizon is \(O_n(N^{-3})\), since the leading fourth coefficients sum to \(N^{-2}\sum_z g_{i,z}^4=O(N^{-5})\) and the speed is \(N^2\); the finitely many \(\epsilon\) terms are smaller by (14). This is the Lindeberg condition for the martingale CLT.

We can now identify all finite-time linear-test laws without an infinite-dimensional martingale-problem argument. Given finitely many \(t_i\in[0,t_*]\) and real Schwartz \(\varphi_i\), choose backward heat tests
\[
       h_i(a,x)=e^{D(t_i-a)\partial_x^2}\varphi_i(x),
                        \qquad 0\le a\le t_i. \tag{26}
\]
These families and the needed derivatives have uniformly bounded Schwartz seminorms on their compact time intervals, by the Gaussian convolution (including the endpoint at zero heat time) and the heat equation. In addition \(\partial_a h_i+D h_i''=0\) exactly, also after periodization. Apply the preceding corrected martingale drift and bracket calculation to each test and stop its martingale at \(t_i\). Choose the common diagonal \(n(N)\) slowly so that every fixed-\(n\) vanishing error for this finite family tends to zero, and use (17)–(18) for the residual estimates uniform in \(N\). We obtain
\[
 Y_{t_i}^N(\varphi_i)
       =Y_0^N(h_i(0,\cdot))+ M_{t_i}^{N,i}+o_{L^2}(1).
\tag{27}
\]
The predictable cross brackets of the stopped martingales converge uniformly in \(L^1\) to the deterministic matrices
\[
 2K\int_0^{t\wedge t_i\wedge t_j}
          \int_{\mathbb R} h'_i(a,x)h'_j(a,x)\,dx\,da. \tag{28}
\]
The corresponding Lindeberg expectations vanish. The standard martingale central limit theorem, with the initial sigma-field included, therefore gives the joint Gaussian martingale limits independent of the initial-field vector. Both hypotheses are exactly the bracket and fourth-jump bounds just established. The initial vector is Gaussian in the limit with covariance \(\chi\int h_i(0)h_j(0)\): this is the independent triangular-array CLT since the weights divided by \(\sqrt N\) have maximum \(O(N^{-1/2})\), normalized square sums converging by (14), and the cell law has every fixed moment. Testing the martingale CLT against bounded initial events makes the independence statement explicit.

To compute the covariance in (27), for \(t_i\ge t_j\) use self-adjointness of the heat semigroup and differentiate the function \(a\mapsto\int h_i(a,x)h_j(a,x)dx\) on \([0,t_j]\). Since both tests obey the backward heat equation, its derivative is \(2D\int h_i'h_j'\). With \(K=D\chi\), the sum of the initial covariance and (28) at the terminal times is \(\chi\int h_i(t_j)\varphi_j=\chi\int\varphi_i e^{D(t_i-t_j)\partial_x^2}\varphi_j\). This proves (13) for every finite collection on the growing rings.

## 4. Microscopic cut approximation by compact fields

On the growing ring let \(U_z^N(t)\) be the crossing current using accelerated time \(N^2t\), and \(A_z^N=U_z^N/\sqrt N\). For a deterministic array \(w_z\), define \(C^N_t(w)=N^{-3/2}\sum_z w_zU_z^N(t)\) on this ring. The uncorrected jump martingale and stationary maximal negative-norm estimate in [5, Eq. (13)], or [6, Eq. (18)], yield
\[
 \mathbb E\sup_{t\le t_*}|C_t^N(w)|^2
                 \le \frac{C_{t_*}}{N}\sum_z w_z^2. \tag{29}
\]
For clarity the martingale bracket is bounded in expectation by \(N^2N^{-3}\sum_z w_z^2\mathbb E\int Q_X J_X^2\), and the integrated uncorrected drift is bounded by the same order via antisymmetric integration by parts (16) and the stationary reversible maximal estimate. The outgoing integrals are square-integrable and the kernel is orthogonal as above. The estimate is uniform in the circumference and needs no spatial regularity of \(w\).

For a positive integer \(R\) use the compact wedge
\[
       f_R(x)={\bf1}_{0\le x\le R}(1-x/R).
\tag{30}
\]
For a given cut \(z\), place its jump at \(x_z=(z+1)/N\), using the shifted samples \(f_{R,z}(j/N)=f_R((j-z-1)/N)\) on the ring as periodic arrays. When all desired supports fit inside the ordinary ring interval (which holds for fixed \(R\) and macroscopic positions bounded independently of \(N\)), these arrays have discrete forward difference one across the cut \(z\), \(-1/(RN)\) on the \(RN\) consecutive crossing bonds from \(z+1\) to \(z+RN\), and zero elsewhere. Conservation therefore gives the following exact pathwise identity:
\[
 A_z^N(t)=Y_t^N(f_{R,z})-Y_0^N(f_{R,z})
                      + C_t^N(w_{R,z}),\qquad
 w_{R,z}(j)=\frac1R{\bf1}_{z+1\le j\le z+RN}. \tag{31}
\]
Here \(Y^N\) for these arrays means the sampled linear statistic as in (12); since the supports fit there is no ambiguity about periodic wrapping. Equation (29) gives
\[
        \sup_N\mathbb E\sup_{t\le t_*}|C_t^N(w_{R,z})|^2
                 \le C_{t_*}/R \tag{32}
\]
once the supports fit. We do not need the limiting current distribution of this non-smooth test or the independence of its remainder.

For fixed \(R\), the fields on the wedge have continuous-limit path tightness, uniformly for shifts with bounded macroscopic centers. We detail the appropriate estimates to ensure that evaluation on the discontinuous wedge is justified beyond (13). For any deterministic array \(f_j\), let \(F(\eta)=N^{-1/2}\sum_j f_j(e_j-\chi)\). Canonical independent centered Gamma cells and expansion of a fixed even power \(p\ge4\), retaining only multiplicities at least two, give
\[
 \|F\|_{L^p}\le C_p(N^{-1}\sum_j f_j^2)^{1/2}. \tag{33}
\]
On a stationary reversible time interval of length \(h\), the forward/backward martingale representation for increments, followed by the predictable-bracket-plus-jump-moment Burkholder inequality, gives
\[
 \mathbb E\sup_{0\le a\le h}|F(\eta(t+a))-F(\eta(t))|^p
 \le C_p\left[(hN\sum_j|\nabla f_j|^2)^{p/2}
                          +hN^{\,2-p/2}\sum_j|\nabla f_j|^p\right].
\tag{34}
\]
These are exactly the estimates proved in [6, Eqs. (22)–(23)], and are independent of total ring length: the only jumps of \(F\) are crossing-bond increments \(\nabla f_j d_X/\sqrt N\); \(\int Q_X|d_X|^q\) has every finite stationary moment, bounded by a constant times \((b+p)^{q+1/2}\). Minkowski therefore gives the bracket \(L^{p/2}\) bound \(C hN\sum|\nabla f|²\) and the expected \(p\)-jump sum \(C_p hN^{2-p/2}\sum|\nabla f|^p\). For the reversible representation on the whole interval, subtract forward and reversed drift decompositions and apply the martingale maxima; equality at a dense set of deterministic times yields the càdlàg supremum. These arguments hold on this stationary canonical finite ring with speed \(N^2\), even though its length is \(L_N\).

Smooth \(f_{R,z}\) by a fixed smooth symmetric compactly supported convolution kernel of width \(\delta\), for \(1/N\le\delta\le1/8\), and sample on the same grid. The smoothed array \(f_\delta\) equals the piecewise-linear original away from width-\(O(\delta)\) neighborhoods of its two corners, and has bounded magnitude. Its derivative is at most \(C_R/\delta\) near the jump, and bounded by \(C_R\) elsewhere. Counting the grid intervals gives
\[
 N^{-1}\sum_j|f_\delta(j/N)-f_{R,z}(j/N)|^2\le C_R\delta,\qquad
 \sum_j|\nabla f_\delta(j/N)|^q
          \le C_{R,q}N^{1-q}\delta^{1-q}\quad(q\ge2).
\tag{35}
\]
For the raw wedge, \(\sum|\nabla f_{R,z}|^q\le C_{R,q}\). Let \(G_t^N=Y_t^N(f_{R,z})\). For increments of length \(h\ge N^{-2}\) with \(h\le1/64\), use (33) at the two deterministic times to replace the raw wedge by its smoothing with \(\delta=\sqrt h\), incurring \(L^p\) error at most \(C_{p,R}\delta^{1/2}\). The first term of (34) for the smoothing is \(C_{p,R}(h/\delta)^{p/2}=C_{p,R}h^{p/4}\). The second is
\[
 C_{p,R}hN^{\,3-3p/2}\delta^{1-p}
   =C_{p,R}\delta^{p/2}(N\delta)^{3-3p/2}
   \le C_{p,R}h^{p/4}.
\]
Thus \(\mathbb E|G_{t+h}^N-G_t^N|^p\le C_{p,R,t_*}h^{p/4}\) for \(h\ge N^{-2}\), using stationary (33) for larger \(h\). For intervals of length \(N^{-2}\), the unsmoothed array itself in (34) gives maximal \(p\)-th moment \(O_{p,R}(N^{-p/2})\). Taking a union bound over \(O(N^2)\) such grid intervals implies that the maximum within-grid error tends to zero in probability if \(p>4\). The linear interpolation on the grid obeys
\(\mathbb E|\widehat G_t^N-\widehat G_u^N|^p\le C_{p,R,t_*}|t-u|^{p/4}\)
at all time differences: for differences at least one grid step use at most three grid increments or portions, and for shorter differences use the portion factor \(\ell N^2\) times the fixed grid-step \(L^p\) bound \(C N^{-1/2}\), at most \(C\ell^{1/4}\) for \(\ell\le N^{-2}\). This is the complete interpolation argument of [6, Eqs. (24)–(27)]; it is independent of the spatial circumference. Kolmogorov's criterion for the continuous interpolations and the vanishing within-step difference prove continuous-limit tightness of the original wedge tests.

For a fixed \(R\) and a sequence of shifted cuts \(x_z\to x\), their finite-time laws are identified from (13) by smooth compact approximations to \(f_R(\cdot-x)\). The discrete squared weight error divided by \(N\) is \(O_R(\delta)+o_N(1)\) for fixed smoothing width \(\delta\), by (35) and the movement of the jump (only \(o(N)\) sites affected by the translating discontinuity; the remaining continuous parts are Lipschitz). The stationary \(L^2\) version of (33) gives the identical field variance bound. For the limiting real-line white-noise OU field, evaluation at this \(L^2\) wedge is defined by isometry at each deterministic time and smooth approximation, not by arbitrary distribution pairing. Tightness and the finite-time identification thus give joint convergence for every finite collection of these wedge processes to continuous, centered Gaussian processes \(Y_t(f_R(\cdot-x))\) with covariance (13). Subtracting the initial values preserves the path convergence.

Equations (31)–(32) now transfer the limit as \(R\to\infty\): for any fixed finite vector of cuts, the averaged current remainders have uniform squared path supremum \(O(1/R)\). In particular the cut processes are tight with continuous limits, because for each \(R\) they are uniformly close in probability to a C-tight finite wedge vector, with the limsup error tending to zero as \(R\to\infty\). To see this directly for continuity, use the deterministic modulus inequality comparing each path to its wedge component plus twice the uniform remainder; choose \(R\) large for the remainder, then the time modulus small for that fixed wedge. Tightness of the path sup follows the same way. It remains only to determine the limit of the finite-time Gaussian covariances of the wedge differences.

## 5. Exact real-line Gaussian covariance

Use real-line Fourier convention \(\widehat f(\xi)=\int_{\mathbb R}f(x)e^{-i\xi x}dx\), with Plancherel factor \(1/(2\pi)\). The distributional derivative of (30) is
\[
 f'_R=\delta_0-R^{-1}{\bf1}_{(0,R)},\qquad
 \widehat f_R(\xi)=\frac{1-R^{-1}\int_0^R e^{-i\xi s}ds}{i\xi},
                         \quad \xi\ne0. \tag{36}
\]
The numerator is bounded in magnitude by two and tends to one for each \(\xi\ne0\) as \(R\to\infty\). The covariance of the centered OU field difference
\(G^R_x(t)=Y_t(f_R(\cdot-x))-Y_0(f_R(\cdot-x))\)
and \(G^R_y(u)\), from (13), is
\[
 \frac{\chi}{2\pi}\int_{\mathbb R}e^{i\xi(x-y)}
           |\widehat f_R(\xi)|^2
 \big(1-e^{-D t\xi^2}-e^{-D u\xi^2}
                        +e^{-D|t-u|\xi^2}\big)\,d\xi. \tag{37}
\]
The phase sign can equally be reversed since the integrand is even apart from the phase and the covariance is real. The expression in parentheses equals
\((1-e^{-Dt\xi^2})+(1-e^{-Du\xi^2})-(1-e^{-D|t-u|\xi^2})\)
and is bounded in absolute value by \(C\min(\xi^2,1)\) for fixed times. By (36) the integrand in (37) is bounded by \(C\min(1,\xi^{-2})\), so dominated convergence applies. Replace \(|\widehat f_R|^2\) by \(\xi^{-2}\) and express
\((1-e^{-Dv\xi^2})/\xi^2=D\int_0^v e^{-Da\xi^2}da\).
Fubini is justified by the integrable Gaussian integral in \(a\) near zero. Using the inverse Gaussian Fourier transform and \(D\chi=K\), this gives exactly
\[
 K\left(\int_0^t+\int_0^u-\int_0^{|t-u|}\right)
       \frac{e^{-(x-y)^2/(4Da)}}{\sqrt{4\pi Da}}\,da.
\tag{38}
\]
The finite-time laws of the wedge-difference vectors are Gaussian, so this covariance convergence, the uniform remainder (32), and the established cut tightness identify the joint growing-ring cut path limits as a centered Gaussian vector with continuous paths. Its joint increments are stationary because covariance (38) has the standard stationary-increment form with spatially dependent increment variance kernel, or by passage from stationary microscopic additive increments. In particular at one cut its variance is
\[
  2K\int_0^t(4\pi Da)^{-1/2}\,da
            =2\chi\sqrt{Dt/\pi}. \tag{39}
\]
The covariance then equals the defining covariance of fractional Brownian motion of Hurst \(1/4\) with that multiplier. Distinct macroscopic cut locations have joint heat-kernel covariance (38), not in general independence.

We also record a uniform fourth-moment bound for fixed-time cut currents, which supplies covariance convergence rather than only weak convergence. Set \(R=1\) in (31). The wedge statistics have bounded fourth moment by (33). For \(C_t^N(w_{1,z})\), an antisymmetric additive jump current on a stationary reversible path, its forward martingale over \([0,t]\) is \(U-\int V\), where \(U\) is the additive current and \(V\) its accelerated outgoing drift. On the reversed path the additive current is \(-U\) and the drift integral is unchanged. Subtraction gives \(U=(M_t-\widehat M_t)/2\). This identity holds at deterministic times almost surely, since a jump at any prescribed time has probability zero; both martingales have the same law by reversibility. For our weighted current the jump amplitude is \(N^{-3/2}w_z d_X\), and \(\sum_z|w_{1,z}|^q=N\) for \(q\ge1\). Minkowski bounds the bracket \(L^2\) norm at fixed \(t\) by \(C t\), and the expected fourth jump sum by \(C tN^{-3}\), from the rate moments and speed \(N^2\). The Burkholder bound of (34) gives bounded fourth moments for the two martingales, hence for \(C_t^N(w_{1,z})\). The wedge identity proves
\[
       \sup_{N,z}\mathbb E|A_z^N(t)|^4\le C_{t_*}
\tag{40}
\]
on every ring large enough to contain the fixed unit wedge, at times \(t\le t_*\). The argument remains valid for any ring length at least \(2N+4\), independently of its circumference. Thus all fixed-time microscopic covariance products of the growing-ring cut limits are uniformly integrable.

## 6. Transfer to the actual infinite process and temperature

For the finitely many cut sequences in (4), their distances from the origin are \(O(N)\) as \(N\to\infty\). Choose a fixed \(A\) to enclose them and their neighboring cells in the target of (11). Under our graphical coupling, with probability tending to one, the entire crossing-current histories in the target are equal between the actual infinite process and the growing ring up to microscopic time \(N^2t_*\). Therefore their normalized path vectors have the same weak limit. This proves (4)–(5) at unit temperature, since the Gaussian covariance of the growing-ring limit is (38). No exchange of a fixed-torus scaling limit with a subsequent small-time limit appears in this argument; the large-ring approximation is justified at time \(N^2t\) before taking the limit.

For the fourth-moment bound on the infinite process, at each fixed \(N\) the local cut histories up to \(N^2t_*\) stabilize almost surely on the nested rings from Section 2. The ring bound (40) is uniform over all sufficiently large ring lengths at that fixed \(N\). Fatou's lemma gives the same fourth-moment bound for the normalized infinite cut current, uniformly in \(N\), including the varying cut sequence (at each fixed \(N\) this remains a finite location). Cauchy–Schwarz supplies uniform integrability of covariance products, which therefore converge to (5).

Internal bond currents differ from the adjacent crossing current by the change of one piston energy, by local conservation. This change divided by \(\sqrt N\) tends to zero uniformly in probability up to physical time \(N^2t_*\), even for finitely many moving chosen pistons: use the single-site version of (8) with \(M=\varepsilon\sqrt N/2\), giving \(O((1+N^2)e^{-c\varepsilon\sqrt N})\) plus an initial tail. The estimate holds directly in the infinite process by the compensator as proved in Section 2. For fourth-moment uniform integrability at fixed times, the piston difference divided by \(\sqrt N\) has bounded fourth moment by stationary Gamma marginals. Thus (4)–(5) extend to the internal currents.

For arbitrary temperature, scaling all energies of the unit-temperature process by \(\theta\) multiplies the measure of accepted rates (1) by \(\sqrt\theta\), so the temperature-\(\theta\) path law is \(\theta X_1(t\sqrt\theta)\). This also multiplies every signed current increment by \(\theta\). Hence its normalized current path limits are \(\theta A^{(1)}_x(t\sqrt\theta)\). In (38) this replaces \(D\) by \(D_\theta=D\sqrt\theta\) and \(K\) by \(K_\theta=K\theta^{5/2}\), precisely (3). The same rescaling proves all the stated covariance and functional conclusions at temperature \(\theta\).

Finally for a fixed bond with arbitrary \(T\to\infty\), take \(N=\lfloor\sqrt T\rfloor\). Then \(T/N^2\to1\), and \(\sqrt N/T^{1/4}\to1\). The process in (6) is the path in (4) composed with the time change \(t\mapsto Tt/N^2\) and multiplied by this latter deterministic factor. Continuous-limit tightness on a doubled time horizon makes the composition continuous in the limit. This gives (6), including the variance asymptotic by the proved covariance convergence. The normalized limit \(B^{1/4}\) is the standard one with covariance \((t^{1/2}+u^{1/2}-|t-u|^{1/2})/2\), and (39) gives its exact variance multiplier. This completes the proof.

## References and exact scope

[1] P. Bálint, T. Gilbert, P. Nándori, D. Szász, I. P. Tóth, *On the limiting Markov process of energy exchanges in a rarely interacting ball-piston gas*, arXiv:1510.06408, Eq. (30). https://arxiv.org/abs/1510.06408. This supplies the physically motivated rate up to a fixed geometric time factor.

[2] S. Peng, C. Deng, Y. Zou, *Fourier’s law in the rare-collision limit of a ball–piston chain with stochastic boundary baths*, arXiv:2612.23908v2, Eqs. (1.1), (1.3), Theorem 1 and Lemma 2. https://arxiv.org/pdf/2612.23908v2. Actual fixed-shell proof p.5 derives a common lower measure for a fixed uniformized iterate and the shell gap by scaling. The prior stationary Fourier law and mechanical source are not claimed here.

[3] Y. Gao, *Nonlinear heat transport in alternating energy-exchange chains*, aiXiv:2610.01405 (October 2026), https://aixiv.online/pdf/2610.01405; Eqs. (2.1)–(2.3), (3.5), Theorems 2.1–2.2. The accumulated current LLN, full open-shell gap and earlier explicit conductivity bounds are antecedents.

[4] B. Stone, *Exact certified conductivity hierarchies for the stochastic ball–piston chain*, Theorem 1 and Corollary 3, January 1, 2027. https://github.com/blakestone-x/math/blob/37581355e88b038784ebdd61f3eff2feec449148/Mathematical-Physics/GaspardGilbert-BalintGaoPeng-BallPistonThermalConductivity-PeriodicMixedGamma-ExactCertifiedThomsonHierarchy-20270101/paper.md. Exact polynomial dual density including forbidden angular transfers.

[5] B. Stone, *Equilibrium fluctuations of the stochastic ball–piston energy-exchange chain*, January 1, 2027. Companion canonical/microcanonical torus OU theorem; exact BG and dual coefficient identity cited by equation in the proof. https://github.com/blakestone-x/math/blob/c8d027d61bd3d6cf496557bd28a581b1626c4ef1/Mathematical-Physics/BalintGaoPeng-BallPistonStochasticEnergyExchange-EquilibriumFluctuationField-ExactOrnsteinUhlenbeckLimit-20270101/paper.md

[6] B. Stone, *Equilibrium current fluctuations of the stochastic ball–piston chain: Joint winding and energy field, individual cut currents, and the exact fractional-to-Brownian crossover*, January 1, 2027. Companion fixed-torus current limit; maximal current and sawtooth estimates cited in the proof. Its successive limits are not used as a substitute for the growing-ring coupling. https://github.com/blakestone-x/math/blob/9e331db3a9549e088b1b971f3bc8fb2bed86950a/Mathematical-Physics/BalintGaoPeng-BallPiston-EquilibriumIntegratedCurrentField-CutCurrentGaussianCrossover-20270101/paper.md

[7] M. Peligrad and S. Sethuraman, *On fractional Brownian motion limits in one dimensional nearest-neighbor symmetric simple exclusion*, arXiv:0711.0017v1, 2007. https://arxiv.org/abs/0711.0017. The actual abstract and paper establish a functional Hurst-1/4 current limit for equilibrium simple exclusion on the line, a central methodological antecedent.

[8] V. Lecomte, A. Imparato, F. van Wijland, *Current Fluctuations in Systems with Diffusive Dynamics, in and out of Equilibrium*, Progress of Theoretical Physics Supplement 184 (2010), 276–289. https://doi.org/10.1143/PTPS.184.276. Fluctuating hydrodynamics and exact current mapping in SSEP/KMP, not (1).

[9] F. Hernández, *Equilibrium fluctuations for a nongradient energy conserving stochastic model*, arXiv:1006.5861v1, 2010. https://arxiv.org/pdf/1006.5861v1. Equilibrium OU fluctuation limit in a rotation diffusion model.

[10] F. Huveneers, *Energy fluctuations in simple conduction models*, SPA 123 (2013), 3753–3769. https://arxiv.org/pdf/1112.0512. Actual Model 3 uniform sharing with auxiliary internal states, Theorem 1/Corollary 1 weak-coupling limit and Theorem 2 fixed sufficiently small coupling under energy-independent auxiliary dynamics.

The primary ball–piston sources and the named equilibrium/current antecedents were inspected directly. Raw title/semantic searches of WRS and AIRR and own-repository broad searches found no exact infinite-line current Hurst-1/4 theorem for (1); the own fixed-torus and conductivity companions are explicitly identified and used. Current primary broad searches returned the original Bálint et al. rare-collision source, PDZ stationary law, Gao accumulated-current LLN and the adjacent different-model energy/current fluctuation literature above. The theorem here specifically treats the canonical stationary stochastic jump process on the infinite line at fixed strictly positive temperature. It is not a first-general conservative-current scaling theorem, a deterministic billiard limit, an arbitrary-initial-data construction, or a result for different microscopic energy-exchange laws. Three separate cold mathematical reconstructions passed the complete graphical construction, long-time ring comparison, time-dependent spectral additive estimate, growing-ring BG and backward heat martingale limits, cut path tightness and Fourier covariance, uniform moments and arbitrary-time rescaling. The reproducible diagnostic checks the wedge covariance and ordered-clock bound with illustrative parameters, not a computed physical conductivity.
