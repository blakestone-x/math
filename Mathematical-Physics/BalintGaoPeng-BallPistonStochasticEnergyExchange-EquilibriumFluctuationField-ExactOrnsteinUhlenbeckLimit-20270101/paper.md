# Equilibrium fluctuations of the stochastic ball–piston energy-exchange chain

## Exact Ornstein–Uhlenbeck process and Green–Kubo normalization from local dual certificates

Blake Stone — January 1, 2027

### Abstract

We prove a full functional equilibrium central limit theorem for the actual alternating ball–piston stochastic energy-exchange process, with its physically motivated degenerate redistribution rate. On the periodic chain of \(N\) cells with independent canonical Gamma energies at any fixed positive temperature, the diffusive-time energy fluctuation field converges in negative Sobolev space to the stationary conserved Ornstein–Uhlenbeck process. Its drift and noise strength are determined by exactly the conductivity in the existing stationary and hydrodynamic Fourier laws. The proof uses convergent local divergence certificates to eliminate the nongradient transport drift, a fixed-block conditional-Gamma Boltzmann–Gibbs replacement, and a stationary Dirichlet-form maximal bound; it needs no uniform mixing rate for the full torus. We also identify the conserved Gaussian zero mode, the precise finite-temperature covariance, and the corresponding two-time equilibrium energy correlations against macroscopic tests. The result is an equilibrium fluctuation theorem for the stipulated stochastic jump dynamics, not a microscopic billiard limit or a nonequilibrium fluctuation theorem.

## 1. Model and statement

For \(z\in\mathbb Z/N\mathbb Z\), write \(b_z,p_z\) for ball and piston energies, and \(e_z=b_z+p_z\). There are two bonds per cell, the internal bond \(I_z=(b_z,p_z)\) and the crossing bond \(X_z=(p_z,b_{z+1})\). On either bond with energies \(b,p\), replace the pair by \((b+p-y,y)\), with new piston energy \(y\) and rate measure
\[
 Q(b,p;dy)=\frac{\max(\sqrt p,\sqrt y)}
                    {\sqrt{y(b-y)}}{\bf1}_{0<y<b}\,dy. \tag{1}
\]
This is exactly the normalization of Peng–Deng–Zou [2, Eq. (1.1)], and Gao's [3, Eq. (2.1)] normalization \(g=1\). In [1] it is derived from a rare-interaction billiard approximation with an overall geometric prefactor; we study the stipulated jump process. Write \(L_N\) for the sum of its \(2N\) bond generators, \(D_{z,a}F=F(\eta')-F(\eta)\) for a single jump on bond \(a=I,X\). Energy \(S_N=\sum_z e_z\) is conserved. The total exit rate is bounded on each energy shell by \(2\pi N\sqrt{S_N}\), so the finite-volume process is nonexplosive. At temperature \(\theta>0\), the invariant reversible law is
\[
 \mu_{\theta,N}=\bigotimes_z\Gamma(1,\theta)\otimes\Gamma(1/2,\theta),\qquad
 \bar e_\theta=3\theta/2,\qquad
 \chi_\theta=\operatorname{Var}_{\mu_\theta}(e_0)=3\theta^2/2.
\tag{2}
\]
The Gamma second parameter is scale. Reversibility follows also directly from symmetry of the old/new piston conductance conditional on their conserved pair total. All expectations below refer to a process started in this canonical product law.

Put \(\mathbb T=\mathbb R/\mathbb Z\), and run the generator \(N^2L_N\). For smooth real test functions \(\varphi\) on \(\mathbb T\), define
\[
 Y_t^N(\varphi)=N^{-1/2}\sum_z\varphi(z/N)
                       (e_z(t)-\bar e_\theta). \tag{3}
\]
Time is already accelerated in this notation. Fix the infinite-volume equilibrium unit-temperature law \(\mu_1\). For a local \(f\), let \(\mathscr D_a f=\sum_{z\in\mathbb Z}D_{0,a}\tau_z f\), using the translation \(\tau_z e_0=e_z\). The jump Hilbert space uses norm
\[
 \|u\|^2=\sum_{a=I,X}\mathbb E_{\mu_1}\int Q_a u_a^2.
\tag{4}
\]
Let \(\mathcal G\) be the closure of these local gradients. The rightward energy increments are \(d_I=y-p_0\), \(d_X=p_0-y\). Define the crossing-current drive \(J=(0,d_X)\) and the two normalizations
\[
 K_X=\tfrac12\inf_f\|J+\mathscr D f\|^2,\qquad
 K_{\rm BP}=\tfrac14\inf_f\|(d_I,d_X)+\mathscr D f\|^2 . \tag{5}
\]
Bounded local functions or local polynomials give the same infima by [4, Theorem 1]. The second coefficient is exactly Peng–Deng–Zou's [2, Eq. (1.3)] constant. Since \(\mathscr D p_0=(d_I,-d_X)\), we have
\[
 K_X=K_{\rm BP}/2>0. \tag{6}
\]
The factor \(1/2\) is important: our macroscopic coordinate labels cells, not the \(2N\) individual sites, and the generator is accelerated by \(N^2\). Gao's [3, Eq. (2.3)] conductivity at temperature one is \(K_X\) for \(g=1\).

**Theorem 1.** For every \(\theta>0\), finite time horizon \(t_*>0\) and \(s>3/2\),
\[
 Y^N\Longrightarrow Y
 \quad\hbox{in } D([0,t_*],H^{-s}(\mathbb T))
\tag{7}
\]
with the usual \(J_1\) topology, and the limit is supported on continuous paths. Here \(H^{-s}\) is the usual real Fourier Sobolev space. The limiting field is the unique stationary Gaussian solution of
\[
 dY=D_\theta \Delta Y\,dt+\sqrt{2K_X\theta^{5/2}}\,\partial_x dW,\qquad
 D_\theta=\frac{K_X\theta^{5/2}}{\chi_\theta}
          =\frac{K_{\rm BP}}{3}\sqrt\theta ,
\tag{8}
\]
where \(W\) is space-time white noise and \(Y_0\) is an independent spatial white noise of variance \(\chi_\theta\), *including* its constant Fourier component. In particular
\[
 \mathbb E[Y_t(\varphi)Y_u(\psi)]
 =\chi_\theta\int_{\mathbb T}\varphi\,e^{D_\theta |t-u|\Delta}\psi\,dx.
\tag{9}
\]
For each fixed \(t,u,\varphi,\psi\), the finite-volume covariance of (3) converges to (9). The constant mode is precisely conserved and remains an independent \(N(0,\chi_\theta)\) scalar in the limiting field.

If the geometric collision convention multiplies (1) by \(g>0\), then both \(D_\theta\) and the squared noise coefficient in (8) are multiplied by \(g\). If one instead uses the speed \((2N)^2\) on the same unit circle, the diffusivity and squared noise coefficient are multiplied by four. These are just exact time rescalings.

Gao [3, Theorems 2.1–2.2] gives the nonlinear law of large numbers and identifies the conductivity for this stochastic model. Peng–Deng–Zou [2, Theorem 1] gives the boundary-driven stationary Fourier law. Neither assertion itself is a central limit theorem for the equilibrium fluctuation process: their methods control the empirical field at order \(N^{-1}\), not the present order \(N^{-1/2}\). Hernández [5] proves the analogous OU limit for a different nongradient energy-conserving *diffusion* with random rotations, a direct methodological antecedent. Huveneers [8, Theorem 1, Corollary 1 and Theorem 2] treats stochastic weakly coupled map lattices with auxiliary internal states, including uniform pair sharing and, under further assumptions on internal dynamics, an equilibrium OU limit at fixed small coupling. Those are further antecedents for energy fluctuations in other models. Our result concerns the degenerate alternating Gamma jump kernel (1). It does not assert a first general nongradient fluctuation principle.

## 2. Exact local dual inputs and stationary additive estimates

By homogeneity, the change \(\eta=\theta\tilde\eta\), \(y=\theta\tilde y\) sends (1) to \(\sqrt\theta Q(\tilde b,\tilde p;d\tilde y)\), and (3) to \(\theta\tilde Y^N_{t\sqrt\theta}\). Therefore it suffices to prove (7)–(9) for \(\theta=1\), where \(\chi=3/2\) and \(D=K_X/\chi\).

Use the jump space (4) and let \(b^*=\operatorname{Proj}_{\mathcal G^\perp}J\). The precise content of [4, Theorem 1, Eqs. (6)–(14)] needed here is this simultaneous approximability: there are local real polynomials \(f_n,h_{n,I},h_{n,X},\zeta_n\) satisfying
\[
 \begin{split}
  c_n&=J+\mathscr D f_n\longrightarrow b^*,\\
  R_a h_{n,a}&=0,\qquad
  h_{n,I}+h_{n,X}=\zeta_n-\tau_1\zeta_n,\\
  b_n&=b(h_n)\longrightarrow b^*,\qquad
  b_{n,a}=-S_a^{-1/2}D_a(A_a^{-1}h_{n,a}).
 \end{split}\tag{10}
\]
The two convergences are strong in (4). Here \(R_a\) is conditional expectation at fixed pair total \(S_a\) and outside variables, and \(A_a\) is the nonnegative conditional angular generator with the factor \(\sqrt {S_a}\) removed. The centered inverse is bounded by the conditional angular spectral gap. In particular, these antisymmetric jump fields have finite norm and
\[
 \int Q_a b_{n,a}=h_{n,a},\qquad
 \langle b_{n,a},D_a F\rangle=-2\mathbb E_{\mu_1}h_{n,a}F .
\tag{11}
\]
The identities follow from the pointwise angular Poisson equation in \(L^2\) at a.e. fixed total/outside configuration and reversible polarization. For a polynomial \(h_{n,a}\), both sides of the pairing are well-defined for bounded local \(F\), and for the particular linear energy tests used below. We will not require pointwise boundedness or higher moments of \(b_n\).

On the finite torus, denote the unaccelerated reversible Dirichlet form by
\[
 \mathcal D_N(F)=\tfrac12\sum_{z,a}\mathbb E\int Q_{z,a}(D_{z,a}F)^2 . \tag{12}
\]
For a square-integrable \(V\), let
\(\|V\|_{-1,N}^2=\sup_F\{2\langle V,F\rangle-\mathcal D_N(F)\}\), with the supremum over the form domain. A divergence \(V\) used below is orthogonal to the invariant kernel automatically. The stationary reversible maximal inequality gives
\[
 \mathbb E\sup_{t\le t_*}\left|\int_0^t V(\eta(r))\,dr\right|^2
       \le C t_* N^{-2}\|V\|_{-1,N}^2
\tag{13}
\]
for accelerated dynamics. This standard form, including possible nontrivial kernels, follows from the resolvent forward/backward martingale decomposition: approximate \(V\) in the negative norm by \(-L_N F\), use the forward and time-reversed martingales for \(F\) on \([0,t_*]\), whose sum represents \(-2N^2\int_0^t L_N F\), and Doob's inequality with bracket \(2 N^2 t_*\mathcal D_N(F)\). The range of \((-L_N)^{1/2}\) is dense in the kernel complement; the spectral resolvent gives the approximation and the same bound for \(V\). Equivalently apply the decomposition to the resolvent and let its positive parameter decrease to zero. For fixed \(N\), \(V\in L^2\) makes the actual time integral the \(L^2\) limit in this argument. Square-integrability of the two types of drift below holds explicitly.

For any finite-support antisymmetric bond field \(u_a\in L^2(\mu_1 Q_a)\), translated to a sufficiently large torus, and deterministic coefficients \(w_{z,a}\), set \(V=\sum_{z,a} w_{z,a}\int Q_{z,a} u_{z,a}\). Whenever \(V\in L^2\), reversible symmetrization yields
\[
 |\langle V,F\rangle|
 =\tfrac12\left|\sum_{z,a}\mathbb E\int Q_{z,a}w_{z,a}u_{z,a}D_{z,a}F\right|
 \le \left(\tfrac12\sum_{z,a}w_{z,a}^2\|u_a\|^2\right)^{1/2}
              \mathcal D_N(F)^{1/2}.
\tag{14}
\]
It follows that the square negative norm is at most the coefficient in parentheses. Bounded functions in the form domain suffice initially; their truncations converge in the form norm and extend the inequality. We use (14) only for \(u\) whose outgoing integrals are polynomial \(h\), or outgoing integrals of polynomial jump fields. The latter are in \(L^2\): bounded support in the energy variables of a single jump and the rate bound \(\pi\sqrt{b+p}\) give polynomial-growth majorants. No moment beyond the \(L^2(\mu_1 Q_a)\) norm of the angular inverse in (10) is required. 

## 3. Fixed-block Boltzmann–Gibbs replacement

Let \(\zeta\) be any local polynomial. Put \(m=\mathbb E\zeta\) and
\[
 c(\zeta)=\sum_{j\in\mathbb Z}\operatorname{Cov}(\zeta,e_j),
 \qquad a(\zeta)=c(\zeta)/\chi .
\tag{15}
\]
Only finitely many terms contribute. We show, uniformly over deterministic arrays \(v^N_z\) with bounded magnitude and with \(\max_z|v^N_{z+1}-v^N_z|=O(N^{-1})\), that
\[
 \lim_{N\to\infty}
 \mathbb E\sup_{t\le t_*}\left|
 \int_0^t\frac1{\sqrt N}\sum_z v^N_z
       [\tau_z\zeta(\eta(r))-m-a(\zeta)(e_z(r)-\chi)]\,dr
 \right|^2=0.
\tag{16}
\]
The uniformity here uses fixed bounds on the magnitude and \(N\) times the neighbor difference. In the later application only a fixed test function (its discrete Laplacian) is needed.

**Fixed-shell estimate.** Let \(B\) consist of \(\ell\) consecutive complete cells, containing the support of \(\zeta\), and \(S_B=\sum_{z\in B} e_z\). Conditional on \(S_B\) and the exterior, the shell law is the Dirichlet law with alternating shapes \(1,1/2\), scaled to sum \(S_B\). On this open block the physical kernel has Poincaré inequality
\[
 \operatorname{Var}_{S_B,B}(F)\le C_\ell S_B^{-1/2}
            \mathcal D_{S_B,B}(F).
\tag{17}
\]
This fixed-volume assertion is prior. It follows directly from Peng–Deng–Zou [2, Lemma 2 and its proof of the fixed-energy-shell minorization, pp.4–5]: on the unit simplex their uniformized finite-block kernel has a fixed iterate with a common lower measure of positive mass; the proof uses the two-step pair redistribution and a sweep. The common measure need not be the full shell law: the corresponding reversible iterate has Dirichlet form at most its step number times the one-step form, while the lower measure gives an integrated squared difference at least its mass times shell variance (integrate first in the stationary variable). Rescaling gives (17). Alternatively this is weaker than the full quantitative open-block gap [3, Eq. (3.5)] citing Gao [6], with \(\lambda(\ell,S_B)\ge c_g\sqrt {S_B}\ell^{-5/2}\). We use only (17), not a full system gap or any limit in a growing block before the torus limit.

Write \(B_z=z+B\), \(r_z=\tau_z\zeta-\mathbb E[\tau_z\zeta\mid S_{B_z}]\). It has zero conditional mean given both \(S_{B_z}\) and the exterior. Conditional covariance Cauchy–Schwarz and (17) give
\[
 |\langle r_z,F\rangle|
 \le \big(C_\ell\,\mathbb E[r_z^2 S_{B_z}^{-1/2}]\big)^{1/2}
            \mathcal D_{N,B_z}(F)^{1/2}.
\tag{18}
\]
The weighted expectation is finite: \(\zeta\) polynomial is bounded by a fixed polynomial in \(S_{B_z}\), and the total has Gamma shape \(\ell\chi\ge3/2\). Each edge belongs to at most \(2\ell\) blocks. Summing (18) by Cauchy–Schwarz proves that the negative norm squared of \(N^{-1/2}\sum v^N_z r_z\) is bounded by a constant depending on \(\ell,\zeta\), but not \(N\). Through (13) this term vanishes at speed \(N^2\), for fixed \(\ell\).

**Exact equivalence of ensembles to first order.** Increase \(\ell\), keeping the support of \(\zeta\) fixed. For a monomial \(M=\prod_{i\in A}x_i^{d_i}\) of degree \(d\), let \(q=\mathbb E M=\prod_{i\in A}(k_i)_{d_i}\) (rising factorials, with \(k_i=1\) or \(1/2\)). Its conditional expectation is
\[
 \mathbb E[M\mid S_B]=q\frac{S_B^d}{(\ell\chi)_d},\qquad
 c(M)=d q. \tag{19}
\]
The second identity follows by differentiating the polynomial expectation at a common temperature, or directly from the Gamma recurrence \(\operatorname{Cov}(x^d,x)=d\,\mathbb E x^d\) at unit scale. Set \(u=(S_B-\ell\chi)/(\ell\chi)\). The exact finite polynomial expansion of \(S_B^d/(\ell\chi)_d\) is \(1+d u\) plus an error of \(L^2\) norm \(O_d(\ell^{-1})\): the normalization \((\ell\chi)^d/(\ell\chi)_d=1+O_d(\ell^{-1})\), and for each fixed integer \(k\ge2\), \(\|u^k\|_2=O_k(\ell^{-k/2})\). The moment bound follows by expanding the centered even moments of the sum of \(\ell\) independent cell Gamma variables; only terms in which each distinct index occurs at least twice survive. Summing finitely many monomials, and noting that the mean of the residual is exactly zero, gives
\[
 \left\| \mathbb E[\zeta\mid S_B]-m-
        \frac{a(\zeta)}{\ell}(S_B-\ell\chi) \right\|_2^2
                  \le C_\zeta \ell^{-2}. \tag{20}
\]
The block residuals at disjoint blocks are independent under the canonical equilibrium law at every time. Thus the spatially weighted normalized sum of the residuals in (20) has variance at most \(C_\zeta/\ell\). By stationarity and the elementary bound \(\sup_{t\le t_*}|\int_0^t Z|^2\le t_*\int_0^{t_*}|Z|^2\), the same assertion with constant \(t_*^2\) holds for the integrated maximal square.

Finally the block linear part in (20), after summation, is obtained by averaging the translations of \(v^N\) by the \(\ell\) block displacements. For fixed \(\ell\), its coefficient differs from \(v^N_z\) by \(O_\ell(N^{-1})\) uniformly. Independent centered cell energies then give a vanishing variance bound, also for its maximal time integral. First \(N\to\infty\) at fixed \(\ell\), then \(\ell\to\infty\), proves (16). This establishes exactly the needed BG principle without pretending that the rates in (1) have a strictly positive pointwise lower bound.

## 4. Exact corrected drift and matching Einstein coefficient

Fix \(\varphi\in C^\infty(\mathbb T)\), write \(\varphi_z=\varphi(z/N)\), \(g_z=\varphi_{z+1}-\varphi_z\), and for a fixed polynomial \(f_n\) from (10) define
\[
 Z^{N,n}(\varphi)=Y^N(\varphi)+
                 N^{-1/2}\sum_z g_z\tau_z f_n .
\tag{21}
\]
The correction is negligible even uniformly on diffusive time intervals:
\[
 \mathbb E\sup_{t\le t_*}|Z^{N,n}_t(\varphi)-Y^N_t(\varphi)|^2
                    \longrightarrow0 \quad(n\text{ fixed}).\tag{22}
\]
Indeed at any stationary time its \(p\)-th moment is \(O_{n,p}(N^{-p/2})\), by the triangle inequality in \(L^p\) and \(|g_z|\le C/N\). For the supremum, the process is piecewise constant. Use its value at zero and the values just before/after all jumps. The compensator plus detailed balance bounds the probability of exceeding \(a>0\) at a jump by
\(2t_*N^2\mathbb E[R_N(\eta){\bf1}_{|\text{correction}|>a}]\),
where \(R_N=\sum_{z,a}\int Q_{z,a}\). By the sharper individual pair rate bound and Minkowski, \(\|R_N\|_2=O(N)\). Cauchy–Schwarz and the moment bound give \(C_{p,n}N^{3-p/4}a^{-p/2}\), plus the initial tail. Integrating this estimate for \(a\ge\varepsilon\), using \(p>12\), gives (22) by sending first \(N\to\infty\) then \(\varepsilon\downarrow0\). 

The jump of (21) on bond \((z,a)\) equals
\[
 D_{z,a}Z^{N,n}(\varphi)
   =\frac{g_z}{\sqrt N}\tau_z c_{n,a}+\epsilon_{z,a}^{N,n},
\quad
 \epsilon_{z,a}^{N,n}
   =\frac1{\sqrt N}\sum_{k}(g_{z+k}-g_z)
                        D_{z,a}\tau_{z+k}f_n .
\tag{23}
\]
The sum comprises a fixed finite set of offsets for fixed \(n\), and \(|g_{z+k}-g_z|\le C_n/N^2\). This identity is exact, with the first term containing \(J\): a jump inside a cell leaves \(e_z\) unchanged, and a crossing energy transfer \(d_X\) increases \(e_{z+1}\) and decreases \(e_z\). As each polynomial has finite jump norm and moments, we obtain
\[
 N^2\sum_{z,a}\mathbb E\int Q_{z,a}
           |\epsilon_{z,a}^{N,n}|^2=O_n(N^{-2}). \tag{24}
\]
All finite-support fields periodize faithfully for sufficiently large \(N\), regarding wrap bonds as translates on the torus.

Use the compensated martingale for (21). By (23), its accelerated drift has an error from \(\epsilon\) estimated by (13)–(14) and (24), tending to zero in integrated maximal square. Replacing \(c_n\) with \(b_n\) in the main drift gives another integrated maximal-square error at most
\[
 C t_* N^2\sum_z(g_z^2/N)\|c_n-b_n\|^2
              \le C_{\varphi,t_*}\|c_n-b_n\|^2. \tag{25}
\]
Here we used the square-integrable outgoing integrals described after (14), including the exact polynomial divergence (11). The main drift left after both replacements is **exactly** the discrete gradient of the local witness, by (10)–(11):
\[
 \begin{split}
 \frac{N^2}{\sqrt N}\sum_{z,a}g_z\tau_z h_{n,a}
  &=\frac1{\sqrt N}\sum_z
          N^2(g_z-g_{z-1})\tau_z\zeta_n .
 \end{split}\tag{26}
\]
This is not an approximate closed-form claim; it is a literal polynomial identity. Put \((\Delta_N\varphi)_z=N^2(\varphi_{z+1}-2\varphi_z+\varphi_{z-1})\). This array sums to zero, is uniformly bounded, has neighbor differences \(O(N^{-1})\), and converges uniformly, with error \(O(N^{-2})\), to \(\varphi''(z/N)\). Apply (16) to (26). The constant \(\mathbb E\zeta_n\) cancels exactly, and the integrated drift equals
\[
 a_n\int_0^t Y^N_r(\varphi'')\,dr
          +\text{error tending to zero in maximal square at fixed }n ,
 \qquad a_n=c(\zeta_n)/\chi .
\tag{27}
\]
For replacement of the discrete Laplacian by \(\varphi''\), the field error has variance bounded by \(\chi N^{-1}\sum_z|(\Delta_N\varphi)_z-\varphi''(z/N)|^2\), so its integrated maximal square also vanishes.

The coefficient \(a_n\) is determined by the dual current pairing alone. To see this, take covariances of \(H=h_{n,I}+h_{n,X}=\zeta_n-\tau_1\zeta_n\) with cell energies and sum with weights \(j\). As all polynomial supports are finite,
\[
 \sum_j j\operatorname{Cov}(H,e_j)=-c(\zeta_n). \tag{28}
\]
Pair centering makes the internal term uncorrelated with every \(e_j\): for cell zero the energy is exactly the pair total, and otherwise it lies outside the pair. The crossing term can correlate only with \(e_0,e_1\); its two covariances sum to zero since the pair total and the outside energies are unchanged by the conditional projection \(R_X\). Thus the left side of (28) equals \(\mathbb E[h_{n,X}b_1]=-\mathbb E[h_{n,X}p_0]\). By \(J_X=-D_Xp_0\) and (11),
\[
 c(\zeta_n)=\mathbb E[h_{n,X}p_0]=\tfrac12\langle J,b_n\rangle
 \longrightarrow \tfrac12\|b^*\|^2=K_X . \tag{29}
\]
In the limit, \(a_n\to K_X/\chi\), exactly the Einstein coefficient. The derivation does not identify a local current observable with its mean-field gradient; the divergence-certified correction is essential.

## 5. Martingale noise, diagonal choice and tightness

For fixed \(n\), denote by \(M_t^{N,n}(\varphi)\) the Dynkin martingale for (21), using the accelerated generator \(N^2L_N\). Its integrability follows from all polynomial growth rate bounds under the stationary product law. Its predictable cross bracket with the test \(\psi\) is
\[
 \langle M^{N,n}(\varphi),M^{N,n}(\psi)\rangle_t
  = \int_0^t N^2\sum_{z,a}\int Q_{z,a}
              D_{z,a}Z^{N,n}(\varphi)D_{z,a}Z^{N,n}(\psi)\,dr .
\tag{30}
\]
By (23)–(24), the terms involving \(\epsilon\) vanish in integrated absolute first moment by Cauchy–Schwarz, uniformly up to \(t_*\). The remaining term is the spatial average of a fixed local observable \(B_n=\sum_a\int Q_a c_{n,a}^2\) with smooth deterministic weights \(N g_z^\varphi\, N g_z^\psi\), divided by \(N\). Here \(B_n\in L^2(\mu_1)\) by the polynomial jump-rate majorants. At any stationary time its covariance between nonoverlapping supports is zero, giving variance \(O_n(N^{-1})\) for the average. Stationarity and integration of absolute differences thus give convergence in \(L^1\), uniformly in time, to
\[
             t\|c_n\|^2\int_{\mathbb T}\varphi'\psi'\,dx .
\tag{31}
\]
The limit is deterministic. Also, for each fixed \(n,\varepsilon>0\), the Lindeberg expectation of the squared jumps larger than \(\varepsilon\) on \([0,t_*]\) tends to zero. In fact the expected sum over jumps of their fourth powers is \(O_n(N^{-3})\): each fixed local polynomial jump in (23) has coefficients \(O_n(N^{-3/2})\), the fourth rate moment is finite, and there are \(2N\) bonds at speed \(N^2\). This implies the asserted Lindeberg condition by bounding large squared jumps by \(\varepsilon^{-2}\) times the fourth power.

Take the real Fourier basis on \(\mathbb T\), consisting of the constant and sine/cosine modes with \(L^2(dx)\) norm one. Choose a deterministic diagonal \(n=n(N)\to\infty\) slowly enough that (22), (24), all fixed-\(n\) vanishing errors in (27), the bracket convergence (31) and the expected fourth-jump sum hold with errors tending to zero simultaneously for every fixed finite collection of Fourier modes. This uses an elementary diagonal construction: fix \(n\), take \(N_n\) so large that all of these errors for the first \(n\) modes and their pairs are at most \(1/n\) for all \(N\ge N_n\), with enough room for their local supports to periodize; then set \(n(N)=\max\{n:N_n\le N\}\) with \(N_n\) strictly increasing tending to infinity. Constants depending on a test pair may be absorbed in this choice. The error (25) is uniform over \(N\) after fixed supports fit, and vanishes by (10). Likewise \(\|c_n\|^2\to\|b^*\|^2=2K_X\); and \(a_n\to D\) by (29). Thus for each fixed Fourier test \(\varphi\), with \(M^N=M^{N,n(N)}\),
\[
 Y_t^N(\varphi)=Y_0^N(\varphi)+M_t^N(\varphi)
         +D\int_0^t Y_r^N(\varphi'')\,dr+o_{\mathbb P}(1)
\tag{32}
\]
uniformly in \(0\le t\le t_*\). The error tends to zero in integrated maximal square (including the field correction itself). The drift coefficient difference is controlled by the canonical variance of \(Y^N(\varphi'')\). The martingales have asymptotically deterministic covariations
\[
 \langle M^N(\varphi),M^N(\psi)\rangle_t
            \longrightarrow 2K_X t\int\varphi'\psi'\,dx
\tag{33}
\]
in \(L^1\) uniformly in time, and their expected fourth jump sums tend to zero.

For a finite Fourier vector, the standard continuous-limit martingale central limit theorem (deterministic predictable covariance convergence and Lindeberg) gives tightness of the martingales with continuous Gaussian Brownian limits. For joint convergence with the initial field, this theorem applies with any additional time-zero random vector tight in law: along a subsequence the joint limit is a Brownian martingale relative to the filtration enlarged by that initial vector. To see the independence assertion directly, the bounded predictable-characteristic martingale proof of the theorem tests against a bounded function of the initial vector, which is measurable at time zero. The deterministic limiting covariance then gives the same conditional Gaussian increments, independent of the enlarged initial sigma-field. Here the Lindeberg and bracket convergence even hold in expected value, eliminating any exceptional time-zero mixture. A direct alternative is to localize at bounded predictable bracket, apply the conditional martingale characteristic exponential expansion (its jump remainder tends to zero by Lindeberg), and remove the localization using (33). These standard martingale CLT hypotheses are precisely (33) and the preceding fourth-moment estimate, rather than a formal invocation of independence.

The uncorrected finite-mode fields are tight with continuous limits by (32). Their integrated drift terms have uniformly bounded expected square Hölder-\(1/2\) seminorm on \([0,t_*]\), because for \(r<t\) the difference is bounded by \(|t-r|^{1/2}(\int_0^{t_*}|Y_a^N(\varphi'')|^2da)^{1/2}\), and the latter factor has bounded square expectation by stationarity. This, initial tightness, and the martingale tightness yield the assertion including the vanishing uniform errors.

To pass from finite modes to \(H^{-s}\), let \(\varphi_k\) be a real Fourier mode of frequency \(k\) (or \(k=0\)). Reversibility and the forward/backward martingale identity for the *uncorrected* \(Y^N(\varphi_k)\) give
\[
 \mathbb E\sup_{t\le t_*}|Y_t^N(\varphi_k)|^2
                   \le C_{t_*}(1+k^2),\qquad\text{all }k,N.
\tag{34}
\]
Indeed its initial variance is bounded by a constant. For \(F=Y^N(\varphi_k)\), write
\(F(\eta_t)-F(\eta_0)=\tfrac12[M_t-\widehat M_{t_*}+
\widehat M_{t_*-t}]\) at all deterministic times, where \(\widehat M\) is the reversed-process martingale on the full interval. This follows by subtracting forward and reversed drift decompositions; the sign choice of reversed martingale increments is immaterial for the bound. At jumps the reversed filtration uses the standard càdlàg reversed version; the equality at a countable dense set of times yields the same supremum bound for the forward càdlàg process. Both martingale brackets have expectation \(2t_*N^2\mathcal D_N(F)\). On a crossing bond \(D_{z,X}F=(\varphi_{k,z+1}-\varphi_{k,z})d_X/\sqrt N\), and internal jumps contribute zero. The derivative bound \(|\varphi_{k,z+1}-\varphi_{k,z}|\le C|k|/N\) proves \(N^2\mathcal D_N(F)\le C k^2\). Doob's inequality gives (34); for the constant mode the field is exactly conserved.

For \(P_m\) the projection onto all modes \(|k|\le m\), (34) implies
\[
 \sup_N \mathbb E\sup_{t\le t_*}\|(I-P_m)Y_t^N\|_{H^{-s}}^2
       \le C\sum_{|k|>m}(1+k^2)^{-s}(1+k^2)
                        \longrightarrow0 \quad(s>3/2). \tag{35}
\]
Each finite-volume path is càdlàg as an \(H^{-s}\)-valued path because delta masses belong to \(H^{-s}\) for \(s>1/2\), and on its finite shell the jump rate is bounded. Finite-mode convergence plus (35) is the usual converging-together criterion in the Skorokhod space of a separable Hilbert space; one may prove tightness by a sequence of finite-mode compact sets and the uniform projection error, or use that the Skorokhod distance is bounded by the uniform distance on a common interval. Any limit is continuous because it is uniformly approximated in probability by continuous finite-mode limits, with the same tail bound. This proves the required full path tightness without assuming a microscopic current correlation decay rate.

## 6. Identification and covariance

For finitely many Fourier modes, \(Y_0^N\) converges to the corresponding vector of white noise of variance \(\chi\) by the triangular independent-array CLT: cell energies are iid canonical and centered, the coefficients are bounded by \(C/\sqrt N\), and discrete inner products converge to the continuous ones. For each vector of eigenmodes, \(\varphi_k''=-(2\pi k)^2\varphi_k\), so (32) is a finite-dimensional linear integral equation with a uniform error tending to zero. Its solution depends continuously on the initial value and the path of the martingale when the latter has a continuous limit: either use the explicit integrating-factor formula with ordinary integration, or Gronwall. The joint martingale central limit theorem and (33) then identify the entire vector as independent stationary Gaussian OU modes. Their drift is \(-D(2\pi k)^2\), and their squared Brownian diffusion coefficient is \(2K_X(2\pi k)^2\), zero for \(k=0\); the invariant variance for \(k\ne0\) is exactly \(K_X/D=\chi\). The constant mode retains its independent initial normal value. All finite Fourier mode vectors are uniquely identified, which by (35) determines the \(H^{-s}\)-valued process. The Gaussian OU process with these coordinates has a continuous version in this space, also following from the finite-mode approximation argument; this is the solution of (8). Fourier expansion gives (9), followed by the temperature rescaling at the start of Section 2.

For finite-volume covariance convergence, the uniform fourth moment of \(Y_t^N(\varphi)\) for each fixed test follows at every deterministic time from stationarity and the independent canonical cell law: expand the fourth power of the centered sum, keeping only the all-equal and double-pair indices. The product \(Y_t^N(\varphi)Y_u^N(\psi)\) is therefore uniformly integrable by Cauchy–Schwarz with bounded second moment. Evaluation at \(t,u\) is continuous at the limiting continuous process, and its covariance converges to (9).

The noise and diffusion coefficients in this result use the full conductivity, not the static one-jump estimate \(\sqrt{2\pi}\) in the normalization of [2]. The exact local dual polynomials used in (26) are the new bridge from the conductivity certificate theorem [4] to equilibrium path fluctuations. Neither the stationary Fourier law nor the nonlinear hydrodynamic LLN alone supplies (26)–(33).

## 7. Exact microcanonical companion

The canonical theorem implies a corresponding functional theorem on every deterministic equilibrium shell with the same temperature, by the exact rate homogeneity. This is a useful distinction: the constant mode in (8) is not a freely fluctuating temperature in the microcanonical ensemble.

**Corollary 2.** Under the uniform mixed-Gamma microcanonical shell law on the torus with total \(N\bar e_\theta=3N\theta/2\), run the same generator \(N^2L_N\) and define (3) as before. Then (7) holds with the same \(D_\theta\) and noise, but \(Y_0\) is spatial white noise of variance \(\chi_\theta\) restricted to its mean-zero part; \(Y_t(1)=0\) for all time. The covariance is
\[
 \chi_\theta\left(\int\varphi\, e^{D_\theta|t-u|\Delta}\psi
                       -\int\varphi\int\psi\right). \tag{36}
\]
Finite-volume two-time covariances converge to this expression as well.

**Proof.** Couple using a canonical path \(X^N\) with conserved random total \(S_N\), and put \(r_N=S_N/(N\bar e_\theta)\). The canonical Gamma law has its normalized vector of energies independent of the total, with exactly the Dirichlet shell law. Define
\[
 \widetilde X^N(t)=r_N^{-1}X^N(t/\sqrt{r_N}). \tag{37}
\]
Given \(S_N\), scaling the energies by \(1/r_N\) scales the transition rate measure by \(1/\sqrt{r_N}\). Evaluating the *original* path at \(t/\sqrt{r_N}\) therefore gives exactly the normalized-energy generator \(N^2L_N\) in the new coordinates. Its conditional initial law is the fixed desired shell law. Thus the conditional distribution of the entire normalized path given \(S_N\) is a single fixed law, independent of \(S_N\). Nonexplosion applies on each shell as before. We have \(r_N\to1\) in probability, directly from the Gamma total or the iid variance.

Write \(m_N=N^{-1}\sum_z\delta_{z/N}\). The fields on the coupling satisfy the exact identity in \(H^{-s}\)
\[
 \widetilde Y^N_t
   =r_N^{-1}\left(Y^N_{t/\sqrt{r_N}}-Y^N_0(1)m_N\right).
\tag{38}
\]
In this identity the scalar \(Y^N_0(1)=\sqrt N\,\bar e_\theta(r_N-1)\) is conserved. The discrete probability measures \(m_N\) converge to \(dx\) in \(H^{-s}\) for \(s>1/2\): every Fourier coefficient converges and is at most one in magnitude, and the Sobolev sum is summable. Apply the canonical theorem on the doubled horizon. The event \(r_N\ge1/4\) has probability tending to one; on it the time argument in (38) stays in that horizon. The random time changes converge uniformly to the identity in probability. Since the limiting path is continuous, composition converges by the continuous-mapping theorem at continuous paths (equivalently uniform modulus of continuity in probability for C-tight paths). Thus (38) converges to \(Y_t-Y_0(1)\,dx\) with the stated covariance from (9).

For the microcanonical fourth-moment bound, at time zero the right-hand parenthesis in (38), tested against a fixed \(\varphi\), is \(r_N\widetilde Y^N_0(\varphi)\). The two factors are independent. Its fourth moment is bounded by the canonical fourth-moment estimates, and \(\mathbb E r_N^4\ge(\mathbb E r_N)^4=1\). Therefore \(\mathbb E|\widetilde Y^N_0(\varphi)|^4\) is uniformly bounded; shell stationarity gives the same bound at each fixed time. The argument for uniform integrability of covariance products in Section 6 applies, proving (36) at the microscopic limit. \(\square\)

## References

[1] P. Bálint, T. Gilbert, P. Nándori, D. Szász, I. P. Tóth, *On the limiting Markov process of energy exchanges in a rarely interacting ball-piston gas*, arXiv:1510.06408, Eq. (30). https://arxiv.org/abs/1510.06408

[2] Peng, Deng, Zou, *Fourier’s law in the rare-collision limit of a ball–piston chain with stochastic boundary baths* (2026), arXiv:2612.23908v2, Eq. (1.1), Eq. (1.3), Theorem 1, Lemma 2. https://arxiv.org/pdf/2612.23908v2

[3] Y. Gao, *Nonlinear heat transport in alternating energy-exchange chains* (2026), aiXiv:2610.01405, Eqs. (2.1)–(2.3), Eq. (3.5), Theorems 2.1–2.2. Source manuscript and its supplements: https://aixiv.online/pdf/2610.01405

[4] B. Stone, *Exact certified conductivity hierarchies for the stochastic ball–piston chain: General periodic mixed-Gamma energy exchange with reversible angular kernels, including forbidden transfers*, Theorems 1–2 and Corollary 3, January 1, 2027. Immutable repository version: https://github.com/blakestone-x/math/blob/37581355e88b038784ebdd61f3eff2feec449148/Mathematical-Physics/GaspardGilbert-BalintGaoPeng-BallPistonThermalConductivity-PeriodicMixedGamma-ExactCertifiedThomsonHierarchy-20270101/paper.md.

[5] F. Hernández, *Equilibrium fluctuations for a nongradient energy conserving stochastic model*, arXiv:1006.5861v1, 2010. https://arxiv.org/pdf/1006.5861v1. The dynamics here are continuously rotating velocities, not (1).

[6] Y. Gao, *Diffusive spectral gap for the ball–piston energy-exchange process*, aiXiv:2610.01293v2, 2026, https://aixiv.online/pdf/2610.01293v2; used through the exact statement recalled in [3, Eq. (3.5)].

[7] C. Kipnis, C. Landim, *Scaling Limits of Interacting Particle Systems*, Springer, 1999. Stationary reversible additive-functional estimates and equilibrium fluctuation framework.

[8] F. Huveneers, *Energy fluctuations in simple conduction models*, Stochastic Processes and their Applications 123 (2013), 3753–3769, https://arxiv.org/pdf/1112.0512 (actual Model 3, Theorem 1, Corollary 1 and Theorem 2). The pair sharing is uniform with a separate internal-state-dependent exchange rate; Theorem 2 uses the energy-independent auxiliary internal dynamics and fixed sufficiently small coupling. This is not the alternating ball–piston kernel (1).

### Scope and verification

The argument uses the exact variational and polynomial-dual density theorem [4] as a previously checked mathematical input, and the established fixed-shell inequality [2, Lemma 2] (also the weaker consequence of the gap quoted explicitly in [3]). The proof of every other replacement, drift normalization, bracket and negative-Sobolev tightness appears above. This is a canonical equilibrium path limit for a periodic stochastic jump system. The microcanonical equilibrium companion follows from the exact scaling and remains at constant temperature. It does not prove a rare-collision limit from deterministic Hamiltonian dynamics, fluctuations under a nonequilibrium temperature profile, or a microscopic current decay exponent.

Primary-scope check: actual [2] PDF Lemma 2 pp.4–5 and Eqs. (1.1),(1.3), actual [3] manuscript pp.3–5 Eqs. (2.1)–(2.3),(3.5), and [5] PDF first two pages were inspected. The prior conductance hierarchy is explicitly credited. Broad registry checks of WRS (14,045 records) and AIRR (5,181 records), with ball-piston, energy-exchange fluctuation and nongradient fluctuation synonyms, yielded no matching theorem. Own-repository broad searches returned prior transport/gap material but no equilibrium OU statement for (1). Current targeted primary searches returned the original Bálint et al. source and the distinct Hernández diffusion model. No first-general-fluctuation or first-Fourier-law claim. Independent cold mathematical reconstruction of the complete canonical and microcanonical theorem passed twice, including the drift sign and conductivity factor, BG replacement, stationary martingale bounds, path tightness, random shell recoupling and constant mode. No numerical approximation is used.
