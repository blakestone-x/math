# Brownian entropy-production fluctuations at the macroscopic transport scale in a self-consistent anharmonic reservoir chain

Blake Stone — 1 January 2027

## Abstract

In the one-dimensional uniformly convex anharmonic crystal with a Langevin reservoir at every site, we prove an exact finite-bias fluctuation limit on observation times proportional to system length. On its previously constructed fixed-small-bias self-consistent branch, the integrated inverse-temperature-gradient-weighted physical heat current converges as a process to Brownian motion with positive drift, with variance rate precisely twice the drift rate. The coefficient is the nonlinear Fourier current multiplied by the boundary inverse-temperature difference. The full stationary logarithmic likelihood ratio under momentum-reversed time reversal has the same limit at fixed times and in all finite-dimensional distributions: its remaining endpoint density terms vanish by the proven global local-Gibbs relative entropy estimate. The proof uses exponentially localized past-noise approximations to obtain uniform space-time covariance and an independent-block functional central limit theorem, and computes the variance by transferring the local stationary current correlations to the exact equilibrium Green–Kubo row. This is a finite-time mesoscopic fluctuation theorem for the specified bulk-reservoir chain, not a limit of scaled long-time cumulant-generating functions or a theorem for chains with only boundary reservoirs.

## 1. Statement and scope

Use the one-dimensional model of [1] and the two prior results [2,3]. There are \(L=2N+1\) sites indexed \(0,\ldots,n\), \(n=L-1\), with fixed zero exterior positions, Hamiltonian
\[
 H=\tfrac12\sum_i p_i^2+\sum_i W(q_i)+\sum_{i=0}^{n-1}V(q_{i+1}-q_i)
          +\tfrac12[V(q_0)+V(q_n)] .
\tag{1}
\]
The potentials are even, smooth, uniformly strictly convex with bounded Hessians and bounded higher derivatives, quadratic at infinity. Common friction \(\gamma>0\) satisfies \(\gamma^2>K\), where K uniformly bounds the position Hessian of (1). The physical currents are \(j_i=-\frac12(p_i+p_{i+1})V'(q_{i+1}-q_i)\). At each site
\[
 dq_i=p_i dt,\quad dp_i=-\partial_i U(q)dt-\gamma p_i dt
                                  +\sqrt{2\gamma T_i}\,dB_i .
\tag{2}
\]
These are the bulk self-consistent stochastic reservoirs of [1], not the different boundary-only Hamiltonian model.

Fix \(T_l=T_0+\delta/2,\ T_r=T_0-\delta/2\) with \(0<\delta\le\delta_0\) independent of N, using the uniform small-bias bound of [3]. Let \(T_i^{(N)}\) be the layer temperature profile on its constructed self-consistent branch, \(J_N=E j_i\) its constant mean current, and \(\mu_N\) its stationary law. We use the exact statements of [3]:
\[
 \|\nabla T^{(N)}\|_\infty\le C\delta/n,\qquad nJ_N\to I_\delta ,
\quad I_\delta=\int_{T_r}^{T_l}\kappa(T)\,dT>0 ,
\tag{3}
\]
\[
 T_*:[0,1]\to(0,\infty),\qquad
       -\kappa(T_*)T_*'=I_\delta,\quad T_*(0)=T_l,\ T_*(1)=T_r,
\]
\[
 \max_i|T_i^{(N)}-T_*(i/n)|\to0,\qquad
 \sum_{i=0}^{n-1}|T_{i+1}^{(N)}-T_i^{(N)}
                 -T_*((i+1)/n)+T_*(i/n)|\to0.
\tag{4}
\]
Here \(\kappa\) is the positive locally Lipschitz infinite equilibrium Green–Kubo conductivity of [2,3]. Define inverse temperatures \(\beta_i=1/T_i^{(N)}\), \(\beta_*=1/T_*\), \(g_i=\beta_{i+1}-\beta_i\), and
\[
 m_\delta=I_\delta(\beta_r-\beta_l)>0,\qquad
 \beta_l=1/T_l,\quad\beta_r=1/T_r .
\tag{5}
\]
Let \(X_t^{(N)}=(q(t),p(t))\) be the actual process in stationarity. For \(u\ge0\) define the bulk entropy current integral
\[
 A_N(u)=\int_0^{nu}\sum_{i=0}^{n-1}g_i j_i(X_t^{(N)})\,dt .
\tag{6}
\]
Let \(P_{N,t}\) be its stationary full state path law on [0,t], \({\cal R}(q,p)=(q,-p)\) momentum reversal, and \(\Theta_t X(s)={\cal R}X(t-s)\) the reversed path. Define the stationary total time-reversal entropy
\[
 {\cal S}_N(u)=\log\frac{dP_{N,nu}}{d(P_{N,nu}\circ\Theta_{nu}^{-1})}
                (X^{(N)}|_{[0,nu]}) .
\tag{7}
\]
This is the standard stationary path likelihood-ratio convention of entropy production, not the reservoir heat alone with an omitted system endpoint term.

**Theorem.** For each fixed \(U\in(0,\infty)\),
\[
 \{A_N(u):0\le u\le U\}
    \ \Longrightarrow\ \{m_\delta u+\sqrt{2m_\delta}\,B_u:0\le u\le U\}
       \quad\text{in }C([0,U])
\tag{8}
\]
with \(B\) a standard real Brownian motion. Further, for every finite collection of fixed observation times \(u_1,\ldots,u_k\in[0,U]\),
\[
 ({\cal S}_N(u_1),\ldots,{\cal S}_N(u_k))
       \ \Longrightarrow\
 (m_\delta u_j+\sqrt{2m_\delta}B_{u_j})_{j=1}^k .
\tag{9}
\]
The path laws in (7) are mutually absolutely continuous at each fixed finite N and time. For each fixed u, the entropy generating function on the closed fluctuation interval satisfies
\[
 \lim_{N\to\infty}\log E\exp(-\lambda{\cal S}_N(u))
        =m_\delta u\,\lambda(\lambda-1),\qquad 0\le\lambda\le1 ,
\tag{10a}
\]
uniformly in \(\lambda\) on this interval. This generating function is at the simultaneous length-proportional observation time, not the fixed-N long-time SCGF. The limiting variance rate is twice the mean entropy-production rate, and the latter is determined by the nonlinear Fourier conductivity integral, not just its value at \(T_0\). Formula (9) is a finite-dimensional assertion; we do not assert uniform-in-time negligibility of the endpoint density terms or full process tightness for (7). Beyond the closed fluctuation interval in (10a) we do not assert convergence of exponential moments, and we do not compute the long-time rate functions. The finite-time fluctuation identity associated with time reversal is classical [5]; the contribution here is the exact simultaneous large-length/time Gaussian law at a fixed macroscopic bias.

## 2. Uniform heterogeneous space-time localization

We first derive the necessary time and space covariance estimates for the actual stationary profiles. In the transformed coordinates \(r=q+p/\gamma,\ u=p/\gamma\), a same-noise difference satisfies the stable segment-Hessian equation of [3, §2]:
\(\dot r=-A(t)(r-u)/\gamma,\ \dot u=-A(t)(r-u)/\gamma-\gamma u\),
where \(mI\le A(t)\le KI\) is symmetric and has range one. The norm \(\|r\|^2+\|u\|^2\) contracts at a strictly positive deterministic rate. Conjugation by either exponential site weight \(e^{\pm\xi |x-y|}\) preserves a uniform positive margin for some \(\xi>0\), since the operator norm change from conjugating the nearest-neighbor matrix is \(O(e^\xi-1)\), as shown in [3]. The dissipative Itô estimate in the decaying-weight norm supplies uniform all-order local stationary moments, independent of N, time and all profiles in the compact temperature range. In particular the bounds also apply with some of the noise coordinates set to zero and zero initial condition.

Use the stationary pullback from the two-sided independent Brownian noise at every site. For each time t and current bond i define a truncated current \(j_i^{(M)}(t)\): start the same finite drift at zero at time \(t-M\), run to t using only Brownian increments on sites within distance M of that bond, and set all other noise inputs to zero. The drift outside the noise mask is kept, but introduces no other randomness. For every fixed p,
\[
 \|j_i(t)-j_i^{(M)}(t)\|_{L^p}\le C_p e^{-c M}
\tag{10}
\]
uniformly in N,i,t and integers M≥1, with c>0 possibly depending on p. To justify this precisely, first compare the full-noise stationary solution with a zero-start full-noise solution at \(t-M\); their weighted initial difference has bounded L^p moments and contracts exponentially. Then compare full and restricted-noise zero-start solutions. Their difference has the same segment-Hessian drift and additive noise only on removed sites, whose covariance trace in the decaying spatial weight is \(O(e^{-c'M})\), since the weighted tail sum is geometric. Applied to the difference, the weighted Itô moment argument gives its L^p weighted norm \(O(e^{-c''M})\) uniformly over the time window. This controls the two endpoint coordinates of the current. Its local Lipschitz growth is bounded by a constant times one plus the magnitude of those coordinates; Hölder and their uniformly bounded moments give (10). All arguments use ordinary progressive SDEs, not a stochastic integral with anticipative tangent coefficients.

The variable \(j_i^{(M)}(t)\) is measurable in the Brownian increments on the bond's radius-M spatial set and time window [t−M,t]. As a function of t it can be made jointly measurable (in fact paths continuous at fixed M), because the additive Brownian path integral equation after subtracting the continuous additive noise has a globally Lipschitz drift and continuous dependence on the translated finite noise increments. For fixed t its law is independent of t by stationary increments of two-sided Brownian motions. This suffices for the time integrations below.

Define the actual centered covariance
\[
 C_{ij}^N(t)=\operatorname{Cov}_{\mu_N}(j_i(X_t),j_j(X_0)),
 \quad t\in\mathbb R .
\]
For sufficiently large spatial separation or time separation the corresponding truncated variables in (10) are independent, by their disjoint spatial noise sets or disjoint increments in time. Choose \(M\) a sufficiently small integer multiple of \(\max(|i-j|,|t|)\), up to an additive constant, so at least one kind of separation holds. Cauchy–Schwarz, (10), and the uniform moments then give
\[
 |C_{ij}^N(t)|\le C e^{-c(|i-j|+|t|)}
\tag{11}
\]
uniformly. Here \(\max(a,b)\ge(a+b)/2\), and the finitely bounded separations use just the uniform moment bound. For negative times the same estimate follows by stationarity and exchange of indices. In particular the time-integrated covariance matrix has uniformly bounded absolute row and column sums, including the time first-moment integral \(\int |t||C_{ij}^N(t)|dt\).

## 3. Exact stationary covariance row from the equilibrium Green–Kubo law

For each bond i compare the stationary physical process at \(T^{(N)}\) to the stationary Gibbs process in the same finite cylinder with *all* thermostats set to \(t_i=T_i^{(N)}\), using the same two-sided Brownian noise. The latter is the ordinary uniform-temperature equilibrium process. Their noise amplitude differences at site x are bounded by
\(C|T_x^{(N)}-t_i|\le C\delta|x-i|/n\).
In the decaying exponential weight centered at i, the weighted noise covariance trace of the difference is \(O(\delta^2/n^2)\). Using the segment-Hessian weighted contraction and Itô moment estimates for their same-noise pullback difference, as in [3, §7], gives for every fixed p the uniform moment bound on that weighted norm \(\|\,\text{difference}\,\|_{L^p}\le C_p\delta/n\), at every time. This is a simultaneous stationary coupling of both trajectories, not merely a comparison of the one-time marginals. For a fixed spatial distance \(R\), all coordinate differences at x within R of i are \(O_R(\delta/n)\). Hence, for fixed R,
\[
 \sup_{\substack{|j-i|\le R,\ |t|\le R\\0\le i,j<n}}
 \left|C_{ij}^N(t)-C_{ij}^{eq,N,t_i}(t)\right|\longrightarrow0,
\tag{12}
\]
using products of local currents, Hölder, and the same current moment estimates as for (10). The equilibrium covariance matrices also satisfy (11) uniformly, since the same truncation argument applies to any uniform temperature in the compact box. Alternatively their uniform equilibrium decay was proved in [2].

Write \(K_N(T)\) for the equilibrium layer current-resolvent matrix of [2,3]. In one dimension a layer has one longitudinal bond. The exact equilibrium time reversal under momentum reversal and oddness of each current imply
\[
 \sum_j\int_{\mathbb R} C_{ij}^{eq,N,T}(t)\,dt
     =2T^2(K_N(T)1)_i .
\tag{13}
\]
Indeed time reversal gives the positive-time current covariance symmetry in i,j, and stationarity converts negative times into the exchanged positive-time covariance. The source Green–Kubo normalization in [2] is \(T^{-2}\int_0^\infty C\,dt\). Both signs and the factor two in (13) are thus fixed.

The exponential summability (11) uniformly bounds the discarded portions of each row outside \(|j-i|\le R,\ |t|\le R\) by \(C e^{-c'R}\), for both processes. Therefore first take N→∞ in (12) for fixed R, then R→∞; (13) yields
\[
 \sup_i\left|\sum_j\int_{\mathbb R} C_{ij}^N(t)dt
         -2t_i^2(K_N(t_i)1)_i\right|\longrightarrow0 .
\tag{14}
\]
The prior exact row comparison [3, Eq. (27)] states, uniformly for T in the box,
\[
 |(K_N(T)1)_i-\kappa(T)|
      \le C e^{-c\rho_i}+o_N(1),\quad
 \rho_i=\min(i,n-1-i).
\tag{15}
\]
It follows that actual time-integrated rows converge to \(2t_i^2\kappa(t_i)\), up to the stated boundary error and a uniform vanishing term. Thus the local nonequilibrium covariance transfer uses the correct infinite equilibrium conductivity without replacing the whole NESS by an average-temperature Gibbs law.

## 4. Variance and drift on length-proportional time

Let \(Z_N(u)=A_N(u)-E A_N(u)\). The deterministic mean is exactly
\(E A_N(u)=nu\,J_N\sum_i g_i=nu\,J_N(\beta_r-\beta_l)\), tending uniformly on compact u intervals to \(m_\delta u\) by (3).

The derivative bound of (3) gives \(\|g\|_\infty\le C\delta/n,\ \|g\|_1\le C\delta,\ \sum_i g_i^2\le C\delta^2/n\). Define the macroscopic sampled gradients
\(h_i=\beta_*((i+1)/n)-\beta_*(i/n)\).
Then
\[
 \|g-h\|_1=o(1),\qquad \|h\|_\infty\le C\delta/n,\qquad
 |h_i-h_j|\le C\delta^2 |i-j|/n^2 .
\tag{16}
\]
For the first part, express inverse-temperature gradients as \(-\nabla T/(T_iT_{i+1})\), use the \(\ell^1\) gradient convergence in (4) and its uniform profile convergence, and sum the error, noting that \(\sum|\nabla T_*|\le C\delta\). The last bound follows because \(T_*'=-I_\delta/\kappa(T_*)\), with \(\kappa\) Lipschitz and bounded below, so \(T_*'\) is Lipschitz with constant \(O(\delta^2)\); the same is true of \(\beta_*'\) by the positive temperature box and chain rule. The middle bound is immediate as well.

Stationarity gives for every \(u\ge0\)
\[
 \operatorname{Var} Z_N(u)
  =\sum_{ij}g_i g_j\int_{-nu}^{nu}(nu-|t|)C_{ij}^N(t)dt .
\tag{17}
\]
Using the first-moment time integral in (11) and Schur's bound, the error replacing the triangular indicator by \(nu\) on all times is \(O(\sum_i g_i^2)=O(1/n)\), uniformly in u. In fact for the tail outside |t|>nu, \(nu\le|t|\) provides the same estimate. Let \(M_{ij}^N=\int_{\mathbb R} C_{ij}^N(t)dt\). The difference of \(nu\sum g_iM_{ij}^N g_j\) and the same expression with h is at most
\(C nu(\|g\|_\infty+\|h\|_\infty)\|g-h\|_1=o(1)\)
for bounded u, by absolute row/column sums and (16). Replacing then \(h_j\) by \(h_i\) has error \(O(1/n)\), using (11) with the weighted spatial distance and (16). Thus
\[
 \operatorname{Var} Z_N(u)=nu\sum_i h_i^2\sum_j M_{ij}^N+o(1).
\tag{18}
\]
The zero-or-small depth boundary rows contribute negligible error: by (14)–(15) and \(|h_i|\le C/n\),
\(n\sum_i h_i^2(e^{-c\rho_i}+o_N(1))=o(1)\).
Uniform profile convergence in (4), Lipschitz \(\kappa\), and the Riemann sum for continuous \(\beta_*'\) give
\[
 \begin{split}
 \operatorname{Var} Z_N(u)
   &\longrightarrow 2u\int_0^1
           \kappa(T_*(x))T_*^2(x)\,(\beta_*'(x))^2 dx\\
   &=2u I_\delta\int_0^1\beta_*'(x)dx
     =2m_\delta u .
 \end{split}
\tag{19}
\]
The identity in the second line uses \(\beta_*'=I_\delta/(\kappa(T_*)T_*^2)\), directly from the nonlinear Fourier profile. This establishes the exact factor-two variance relation at fixed δ. It is not inferred from a fluctuation theorem or a formal Gaussian approximation.

## 5. Functional central limit theorem

We prove the centered functional CLT using independent time blocks with a quantitative spatial-moment bound, so no volume-uniform strong mixing theorem is taken on faith.

Fix U>0. Choose \(M_n=\lceil C_0\log n\rceil\) large enough for the error below, and \(\ell_n=\lfloor n^{1/8}\rfloor\); for sufficiently large n, \(\ell_n>4M_n+4\). Truncate the current as in (10) and center by its own mean. Define
\[
 S_n(t)=\sum_i g_i\big(j_i^{(M_n)}(t)-E j_i^{(M_n)}(t)\big),
 \quad \widetilde Z_N(u)=\int_0^{nu} S_n(t)\,dt .
\]
By (10), Minkowski, centering and \(\sum_i|g_i|\le C\delta\),
\[
 \left\|\sup_{0\le u\le U}|Z_N(u)-\widetilde Z_N(u)|\right\|_{L^p}
       \le C_p nU\,e^{-c_p M_n}=o(1)
\tag{20}
\]
for p=2,4, choosing C_0 after those orders.

At a fixed time t, color the i indices by their residue modulo \(2M_n+4\). Within a color, the truncated currents are independent because their spatial noise masks are disjoint. Their centered fourth moments are uniformly bounded. For independent centered real variables with bounded fourth moment, direct expansion of the fourth power shows
\(\|\sum_i a_i X_i\|_4\le C(\sum_i a_i^2)^{1/2}\).
Each color has at most \(C n/M_n\) indices for large n, and \(|g_i|\le C/n\). Taking the \(\ell^4\) norm of each color sum and then using Minkowski across all colors gives
\[
 \sup_t\|S_n(t)\|_4\le C\sqrt{M_n/n}.
\tag{21}
\]
This bound is only for the truncated aggregate; that is enough for the independent-block proof. For any interval of length b,
\(\|\int_{\rm interval}|S_n(t)|dt\|_4\le C b\sqrt{M_n/n}\),
also controlling the maximum absolute partial integral on that interval.

Partition [0,nU] into successive kept intervals of length \(\ell_n\), separated by gaps of length \(d_n=2M_n+2\). The possible final incomplete interval has length at most \(\ell_n+d_n\). Values of \(\widetilde Z_N\) integrated over distinct kept intervals depend on disjoint Brownian time windows, since each truncated current uses exactly the preceding M_n time units and the gap exceeds M_n. Their centered integrals are independent (independence in space is not needed for this step). Likewise the integrals over the gaps are mutually independent, since successive gaps have a kept interval longer than M_n separating them.

Let \(Y_{n,k}\) be the integrated centered current over the k-th complete kept interval, and form the step process \(P_n(u)\) accumulating these independent increments when their intervals complete (on the u scale divided by n). By (21)
\[
 \sum_k E|Y_{n,k}|^4
    \le C(n/\ell_n)\ell_n^4 M_n^2/n^2
    =C\ell_n^3 M_n^2/n\longrightarrow0 .
\tag{22}
\]
The same bound by a union argument shows that the maximum absolute within-interval partial integral, over all kept intervals, gaps and the possible incomplete interval, tends to zero in probability; replace each interval's length by at most \(\ell_n+d_n\le2\ell_n\).

The omitted gap cumulative process vanishes uniformly in probability. To see its variance, let \(S(t)=\sum_i g_i(j_i(t)-J_N)\) be the untruncated stationary centered aggregate. From (11) and Schur,
\[
 |\operatorname{Cov}(S(t),S(s))|\le C n^{-1}e^{-c|t-s|}.
\]
Its integral over any gap of length d_n has variance \(\le C d_n/n\). By (10) the L² error of replacing it by the truncated S_n integral over a gap is at most \(C d_n e^{-cM_n}\), so each truncated gap variance is bounded by \(C d_n/n+C d_n^2 e^{-2cM_n}\). Summing over \(O(n/\ell_n)\) independent gap integrals gives total variance \(o(1)\); Kolmogorov's maximal inequality for independent centered sums handles the cumulative gap sums. Within-gap partial paths are already handled by (22). This shows
\[
 \sup_{u\le U}|\widetilde Z_N(u)-P_n(u)|\longrightarrow0
                  \quad\text{in probability}.
\tag{23}
\]
For every fixed u the difference also converges in L²: the cumulative independent gap variance is \(o(1)\), and the last partial interval's L² norm is at most \(C\ell_n\sqrt{M_n/n}=o(1)\). Together with (20) and the bounded variances (19), this gives \(\operatorname{Var}P_n(u)\to 2m_\delta u\).

The step process is an independent centered triangular array with deterministic cumulative variance function. That function is nondecreasing in u and converges pointwise to the continuous function \(2m_\delta u\); hence convergence is uniform on [0,U]. The Lindeberg condition follows from (22). The classical independent-array functional central limit theorem (or the martingale functional CLT with deterministic quadratic variance sum, Lindeberg, and time mesh tending to zero) now gives \(P_n\Rightarrow\sqrt{2m_\delta}B\) in the Skorokhod space on [0,U]. The maximal block size on this scale is \(O(\ell_n/n)\to0\). For clarity its finite-dimensional Gaussian increments follow by ordinary Lindeberg–Feller on disjoint sets of independent blocks and the variance convergence; tightness is the standard martingale array tightness criterion using the uniformly convergent deterministic predictable variance and the Lindeberg bound. Since the limit is continuous, (20),(23) transfer the convergence to the continuous functions \(Z_N\) in the uniform-path topology. Adding the deterministic mean from §4 proves (8). In particular the variance identity (19) enters the full process limit, not merely a fixed-time approximation.

## 6. Exact time-reversal entropy and vanishing endpoints

The additional global Gibbs comparison paper [4] defines
\(\rho_N=Z^{-1}\exp(-\sum_i\beta_i E_i)\) on the full finite chain and proves
\[
 H(\mu_N\mid\rho_N)+H(\rho_N\mid\mu_N)
                    \le C\delta^2/n .
\tag{24}
\]
Here \(E_i\) are the source local energies including their respective half-bonds, so the position factor \(U_\beta=\sum_i\beta_i E_i-\sum_i\beta_i p_i^2/2\) depends only on q. Its reference auxiliary dynamics has force
\(\bar F_i(q)=-T_i\partial_iU_\beta(q)\), the same friction and the same noises as (2). It preserves \(\rho_N\) exactly and is reversible under momentum reversal (the energy-preserving drift is skew-adjoint and the momentum Ornstein–Uhlenbeck generator self-adjoint in \(\rho_N\)). We use this exact reversible path reference, not an assumption that the actual NESS is reversible.

To establish the path identity (7), denote the actual force \(F=-\nabla U\), difference \(b(q)=F(q)-\bar F(q)\), and let \(\bar P_{N,t}\) be the stationary reference path law on [0,t]. The laws of the actual and reference diffusions at a fixed finite N and time are mutually absolutely continuous. Their initial laws are mutually absolutely continuous by (24). For the drift part this follows by localized Girsanov for the momentum noise: the force difference is globally Lipschitz and of at most linear growth, the noise coefficients are nonzero on every momentum coordinate, and both full SDEs are nonexplosive. More explicitly stop both laws at increasing state-norm radii where the drift-difference control is bounded; the stopped exponential change of measure identifies the laws on the event of no stop before the fixed observation time by uniqueness of the SDE up to that stop. Taking the union of these increasing events, which has probability one under both nonexplosive laws, proves mutual absolute continuity and the usual path likelihood formula on the full interval. Thus no global Novikov assumption on an arbitrarily long finite observation time is needed.

Put \(r_N(z)=\log(d\mu_N/d\rho_N)(z)\), finite almost everywhere under both equivalent measures. The Girsanov formula, written as a path functional using the reference drift and noise variance \(2\gamma T_i\), is
\[
 \log\frac{dP_{N,t}}{d\bar P_{N,t}}(X)
    =r_N(X_0)+
      \sum_i\int_0^t \frac{b_i(q_s)}{2\gamma T_i}
            [dp_i(s)-\bar F_i(q_s)ds+\gamma p_i(s)ds]
        -\frac12\int_0^t\sum_i \frac{b_i(q_s)^2}{2\gamma T_i}ds .
\tag{25}
\]
Although originally a stochastic-integral likelihood, its \(b(q)\cdot dp\) terms are unambiguous path functionals: q is continuously differentiable with derivative p, b is smooth, hence the Ito integration by parts is just
\(\int b_i(q)dp_i=b_i(q_t)p_i(t)-b_i(q_0)p_i(0)-\int p_i\,\nabla b_i(q)\cdot p\,ds\),
with zero quadratic covariation of b(q) and p. These terms are invariant under reversing time and flipping all p, as inspection of the displayed formula shows. The terms involving \(\bar F(q)\) and \(b(q)^2\) are also invariant, whereas the \(\gamma p_i ds\) term changes sign. Because \(\bar P_{N,t}\) is invariant under the path involution \(\Theta_t\), the likelihood ratio defining the entropy is exactly the difference of (25) and its composition with \(\Theta_t\), almost surely. It follows that
\[
 {\cal S}_N(u)
     = r_N(X_0)-r_N({\cal R}X_{nu})
          +\int_0^{nu}\sum_i p_i(s)b_i(q_s)/T_i\,ds .
\tag{26}
\]
This is the exact stationary time-reversal likelihood identity, including both endpoints.

The last integrand is precisely the physical weighted bond current. Indeed
\(b_i/T_i=-\beta_i\partial_i U+\partial_i U_\beta\).
The Hamiltonian vector field \(A=p\cdot\nabla_q-\nabla U\cdot\nabla_p\) applied to the source weighted local energy \(\sum_i\beta_i E_i\) is
\(\sum_i p_i(\partial_i U_\beta-\beta_i\partial_i U)\).
By the exact local continuity relation of [1, Eq. (2.6)], its Hamiltonian part is also \(\sum_i(\beta_{i+1}-\beta_i)j_i\), with exterior currents absent. Thus (26) becomes
\[
 {\cal S}_N(u)=A_N(u)+r_N(X_0)-r_N({\cal R}X_{nu}) .
\tag{27}
\]
The plus sign on the current is consistent with positive hot-to-cold entropy production, because the cold right inverse temperature is larger.

Finally (24) and Pinsker imply \(\|\mu_N-\rho_N\|_{\rm TV}\to0\). If \(f_N=d\mu_N/d\rho_N\), this is \(L^1(\rho_N)\) convergence of \(f_N\) to one. For every \(\epsilon>0\), the condition \(|\log f_N|>\epsilon\) implies \(|f_N-1|\ge\min(1-e^{-\epsilon},e^\epsilon-1)>0\). Hence \(r_N\to0\) in \(\rho_N\)-probability and also in \(\mu_N\)-probability by the vanishing TV distance. The reference \(\rho_N\) is invariant under momentum reversal, so the same holds in \({\cal R}_*\mu_N\)-probability. At any deterministic observation time the actual marginal is \(\mu_N\) by stationarity. Thus the two endpoint terms in (27) vanish in probability at each fixed u and jointly at any finite collection of u's by a union bound. Combining with (8) gives (9). This also handles u=0, for which the entropy is the one-time momentum reversal likelihood and the current integral is zero. We do not pass the same argument to a supremum over a growing set of times; this is why (9) has the stated finite-dimensional scope.

For each finite N the usual finite-time time-reversal fluctuation relation for (7) follows algebraically from the involution and equivalence of its two path laws, as in [5]. The limiting Gaussian law at any positive u has mean \(m_\delta u\) and variance \(2m_\delta u\) and therefore satisfies \(p(s)/p(-s)=e^s\) for its Gaussian density. That relation is consistent with, but not used to derive, the exact variance calculation (19). The weak limit alone would not establish exponential-moment convergence. Here the finite exact path likelihood supplies precisely the extra integrability on the fluctuation interval. Since \({\cal S}_N=\log(dP/dP^\Theta)\) for equivalent probability laws, \(E_P e^{-{\cal S}_N}=1\), and Hölder gives \(E_P e^{-\lambda{\cal S}_N}\le1\) for \(0\le\lambda\le1\). For \(0<\lambda<1\), choose \(p>1\) with \(p\lambda\le1\). Then these same exact bounds give uniformly bounded \(L^p\) norms of \(e^{-\lambda{\cal S}_N(u)}\). Uniform integrability and (9) imply convergence of their expectations to the Gaussian value
\[
 \exp(-\lambda m_\delta u+\lambda^2 m_\delta u).
\]
At \(\lambda=0,1\) the expectations are identically one, agreeing with the limit. This proves pointwise (10a). The logarithms are finite convex functions of λ on [0,1], nonpositive with equal zero endpoint values, and converge pointwise to the continuous quadratic displayed in (10a). Uniform convergence on compact interior intervals is the elementary convex-function convergence theorem. Near zero, for \(0\le\lambda\le\epsilon<1/2\), monotonicity of secant slopes bounds the function below by
\(f_N(\epsilon)-(\epsilon-\lambda)[f_N(2\epsilon)-f_N(\epsilon)]/\epsilon\)
where \(f_N(\lambda)=\log E e^{-\lambda{\cal S}_N(u)}\). Its limit is uniformly \(O(\epsilon)\) there, while the upper bound is zero. The same argument reflected at one proves uniform convergence on the closed interval. This establishes (10a) without asserting moment convergence beyond the fluctuation interval or interchanging the fixed-volume infinite-time limit.

## References and current scope

[1] F. Bonetto, J. L. Lebowitz, J. Lukkarinen and S. Olla, *Heat conduction and entropy production in anharmonic crystals with self-consistent stochastic reservoirs*, J. Stat. Phys. 134 (2009), 1097–1119, https://arxiv.org/pdf/0809.0953v2. Exact local-energy and current identities, stationary entropy production and linear-response setting.

[2] B. Stone, *Linear-response Fourier law for uniformly convex anharmonic crystals with self-consistent reservoirs*, 1 January 2027, https://github.com/blakestone-x/math/blob/c808375f1fbc133c1c7a56d52d0c74baef7c2a50/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-UniformlyConvexAnharmonicSelfConsistentReservoirs-ExactLinearResponseFourierLimit-20270101/paper.md. Exact Green–Kubo row formula and spatial comparison.

[3] B. Stone, *Nonlinear Fourier law at fixed small bias for uniformly convex anharmonic crystals with self-consistent reservoirs*, 1 January 2027, https://github.com/blakestone-x/math/blob/283a84e4b7ed348323c06114e384844cc388ced5/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-StrongFrictionAnharmonicSelfConsistentReservoirs-FixedSmallBiasNonlinearFourierLaw-20270101/paper.md. Strong-friction weighted contraction, profile/current limit, and fixed-window local equilibrium; specifically Eq. (27) uniform row comparison and §6 \(\ell^1\) gradient consistency.

[4] B. Stone, *Global local-Gibbs equivalence and its sharp dimension threshold in strongly damped anharmonic heat conduction*, 1 January 2027, separate companion, https://github.com/blakestone-x/math/blob/9ef903a9cfd503838c22b24d613e506162518cfb/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-UniformlyConvexReservoirs-GlobalLocalGibbsEquivalence-SharpEntropyDimensionPhase-20270101/paper.md. The global two-sided relative entropy bound in d=1, plus the exact reversible local-Gibbs reference, are the only new results from that paper needed in §6.

[5] J. L. Lebowitz and H. Spohn, *A Gallavotti–Cohen-type symmetry in the large deviation functional for stochastic dynamics*, J. Stat. Phys. 95 (1999), 333–365, https://arxiv.org/abs/cond-mat/9811220. Classical stationary path action/entropy production and fluctuation symmetry. J.-P. Eckmann, C.-A. Pillet and L. Rey-Bellet's anharmonic chains and L. Rey-Bellet and L. E. Thomas, *Fluctuations of the entropy production in anharmonic chains*, Ann. Henri Poincaré (2002), arXiv:math-ph/0110025, https://arxiv.org/abs/math-ph/0110025, provide finite-chain entropy fluctuation antecedents for the different end-reservoir framework. The classical independent-array/martingale functional central limit theorem used in §5 is not re-claimed as new.

The result concerns the full length-proportional-time current and stationary entropy path likelihood, for the stated uniformly convex, strongly damped bulk self-consistent Langevin chain at fixed small positive macroscopic bias. It is distinct from taking fixed-N infinite observation time and then seeking an N-scaled large-deviation generating function. In particular it does not solve the boundary-only chain thermodynamic-limit fluctuation problem formulated in the wider literature. Current source and own broad exact queries returned the classical finite fluctuation relations and the previous model-specific linear/nonlinear Fourier work, not this mesoscopic all-finite-horizon drift-variance law. The general fluctuation-theorem identities, block CLT machinery and entropy control are credited; the new model-specific result is the actual fixed-bias Brownian law and nonlinear Green–Kubo coefficient calculation.
