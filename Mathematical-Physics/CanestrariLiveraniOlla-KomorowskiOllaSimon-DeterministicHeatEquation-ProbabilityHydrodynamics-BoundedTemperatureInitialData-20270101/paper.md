# From deterministic chaotic harmonic dynamics to the heat equation in probability

Blake Stone — January 1, 2027

## Abstract

Canestrari, Liverani and Olla proved that, in a pinned planar harmonic chain with a rapidly evolving deterministic chaotic magnetic force, the expected empirical energy profile follows the heat equation, but expressly left a law of large numbers beyond their result. We establish a probability-level hydrodynamic law for inhomogeneous bounded-temperature initial states, including energy-shell normalized Gaussian local Gibbs states and bounded-fourth-moment independent coordinates acted on by a bounded deterministic linear map. For \(\varepsilon_N\le N^{-\alpha}\), \(\alpha>12\), the energy profiles converge in mean square uniformly in individual time marginals on compact intervals; for Gaussian initial states and \(\alpha>18\) we obtain convergence in probability of the entire macroscopic path uniformly on compact intervals. Two ingredients overcome the higher-moment obstacle: a dimension-uniform smooth-observable weak homogenization estimate using the source invariant standard families and a uniform-in-time stochastic energy concentration bound from a low-rank commutator martingale and its Hilbert–Schmidt dissipative identity. We do not claim the general deterministic LLN for arbitrary initial states, fixed fast parameter, unpinned dynamics or autonomous nonlinear Hamiltonian models.

## 1. Source, exact scope and theorems

The direct source is Canestrari–Liverani–Olla [1], *Heat equation from a deterministic dynamics*, Inventiones Mathematicae **245**, 1437–1504 (2026). We use corrected November 2026 arXiv version 5, particularly the normalization of \(\gamma\) in (2.5) and grid-time domain of Theorem 4.9. Source Theorem 2.7 proves the heat equation for the **expectations** of empirical energy when \(\varepsilon_N\le N^{-\alpha}\), \(\alpha>6\), in their class of initial laws with convergent expected profiles. Their discussion at printed page 12 expressly identifies the missing law of large numbers (convergence in probability) and the higher-moment obstacle.

A mandatory recent antecedent is Komorowski–Olla–Simon [2], *The hydrodynamic limit for the energy transport in a stochastically perturbed harmonic chain of oscillators* (September 2026). Their Theorem 2.7 and Corollary 2.8 give time-integrated probability-level hydrodynamics for the pinned scalar harmonic chain with stochastic velocity **flips**, under appropriate fourth-moment assumptions. Their actual introduction p. 2 explicitly identifies extension to other random or chaotic energy-conserving velocity exchanges, citing [1], as an expected direction. Our theorem concerns the different planar rotation noise and its deterministic chaotic counterpart, with explicit restricted initial and fast-scale assumptions. No first general stochastic harmonic-chain LLN claim is made.

Let \(x\in\mathbb T_N=\mathbb Z/N\mathbb Z\). The positions and momenta \(q_x,p_x\in\mathbb R^2\) follow the deterministic source Eqs. (2.1)–(2.2):
\[
 \dot q_x=p_x,\qquad
 \dot p_x=\Delta q_x-\omega_0^2q_x+
             \varepsilon^{-1/2}b(\theta^\varepsilon_x(s))Jp_x,\qquad
 \theta^\varepsilon_x(s)=f^{\lfloor s/\varepsilon\rfloor}(\theta_x).
 \tag{1}
\]
We use their fixed \(\omega_0>0\), periodic nearest-neighbor Laplacian, skew quarter-turn \(J\), smooth uniformly expanding circle map \(f\), smooth scalar \(b\), invariant density \(\rho_\star\), centering \(\int b\rho_\star=0\), and positive-variance condition (2.6). In their corrected Eq. (2.5),
\[
 \gamma=\tfrac12\int b^2\rho_\star+
      \sum_{j\ge1}\int b(\theta)b(f^j\theta)\rho_\star(\theta)d\theta>0 .
 \tag{2}
\]
Define the normalized conserved energy as in their Eq. (2.7):
\[
 e_x=\tfrac12 |p_x|^2+\tfrac12|q_x-q_{x-1}|^2+
                  \tfrac12\omega_0^2|q_x|^2,\qquad \sum_x e_x=N.
 \tag{3}
\]
Put \(K_N=\omega_0^2 I-\Delta\), acting on the two position components, and use energy coordinates
\[
 X=(K_N^{1/2}q,p)\in\mathbb R^{4N},\quad
 \tfrac12\|X\|^2=N,\qquad Y=X/\sqrt N .
 \tag{4}
\]
The sphere for \(Y\) has radius \(\sqrt2\). At macroscopic time \(t\) define
\[
 \Xi_N(t,\varphi)=\frac1N\sum_x\varphi(x/N)e_x(q(N^2t),p(N^2t)).
 \tag{5}
\]

**Initial laws.** The initial chaotic coordinates are independent of the mechanical state with product law \(\prod_x \rho_{x,N}(\theta_x)d\theta_x\), the smooth positive \(C^1\) densities satisfying the uniformly bounded logarithmic-derivative condition (2.10) of [1]. Invariant densities \(\rho_\star\) are allowed. These are exactly the product initial distributions in their Definition 2.2, included in the standard-family class by their Lemma 4.8. Take \(g_N=L_N Z_N\), where \(Z_N\) has independent centered real coordinates with uniformly bounded fourth moments, \(L_N\) is deterministic with uniformly bounded Euclidean operator norm, and
\[
 C_N=E(g_N g_N^{\mathsf T}),\qquad
 \operatorname{Tr}C_N=2N.
 \tag{6}
\]
The number of coordinates of \(Z_N\) may be any finite number. Normalize to \(X(0)=\sqrt{2N}\,g_N/\|g_N\|\), with an arbitrary fixed shell vector on the event \(g_N=0\). Formula (4) then specifies the mechanical law. The covariance norm \(\|C_N\|_{\rm op}\) is uniformly bounded. The Gaussian subcase comprises every centered Gaussian \(g_N\) satisfying (6) with bounded covariance operator norm (take \(L_N=C_N^{1/2}\)); singular covariances are permitted. Assume the expected initial energy profile tends weakly to \(E_0\in\mathcal P(\mathbb T)\) as in [1, Eq. (2.11)]. Section 6 gives explicit inhomogeneous Gaussian local Gibbs and kinetic examples. Write \(E(t,du)\) for the heat solution with this initial data and source diffusivity, exactly [1, Eq. (2.14)],
\[
 \partial_t E=\frac{D}{2\gamma}\partial_u^2 E,\qquad
 D=\frac{2}{2+\omega_0^2+\omega_0\sqrt{\omega_0^2+4}} .
 \tag{7}
\]

**Theorem 1 (deterministic probability-level hydrodynamics).** Under these assumptions, if \(\varepsilon_N\le N^{-\alpha}\) with \(\alpha>12\), then for every real \(\varphi\in C(\mathbb T)\) and finite \(T\),
\[
 \sup_{0\le t\le T} E\left|\Xi_N(t,\varphi)-
                        \int\varphi(u)E(t,du)\right|^2\longrightarrow0 .
 \tag{8}
\]
The supremum here is **outside** the expectation. In particular the empirical measures converge weakly in probability at every deterministic macroscopic time, jointly at any finite set of times, and in the time-integrated weak sense. For Gaussian initial states and the sufficient stronger regime \(\alpha>18\),
\[
 \sup_{0\le t\le T}\left|\Xi_N(t,\varphi)-\int\varphi(u)E(t,du)\right|
                      \longrightarrow0\quad\text{in probability}.
 \tag{9}
\]
Equivalently the empirical probability-measure paths converge in probability to \(E(t,\cdot)\) uniformly on compact time intervals in a metric generating weak convergence. Neither fast exponent is claimed optimal.

Two quantitative theorems imply Theorem 1. In energy coordinates the Brownian rotation comparator of [1, Stratonovich Eq. (2.17)] is
\[
 dX=A_N X\,ds+\sqrt{2\gamma}\sum_x B_xX\circ dW_x(s).
 \tag{10}
\]
Here
\[
 A_N=\begin{pmatrix}0&K_N^{1/2}\\-K_N^{1/2}&0\end{pmatrix},
 \qquad B_x=\begin{pmatrix}0&0\\0&J_x\end{pmatrix},
\]
where \(J_x\) is \(J\) on the momentum subspace at site \(x\), zero elsewhere. These matrices are real skew-symmetric; \(\|A_N\|\le\sqrt{\omega_0^2+4}\), each \(B_x\) has rank two and the latter act on mutually orthogonal subspaces.

**Theorem 2 (uniform stochastic concentration).** For any real symmetric matrix \(M\) of the mechanical dimension, with the initial law constructed as above independent of the Brownian motions,
\[
 \sup_{s\ge0}\operatorname{Var}\big[N^{-1}X(s)^{\mathsf T} M X(s)\big]
 \le C\|M\|_{\rm op}^2/N .
 \tag{11}
\]
In the Gaussian subcase, for fixed upper bound on \(\|M\|_{\rm op}\) and fixed \(\eta>0\), there are \(c,C>0\) such that uniformly in \(s\ge0,N,M\)
\[
 P\big(\left|N^{-1}X(s)^{\mathsf T} M X(s)-
        E[N^{-1}X(s)^{\mathsf T} M X(s)]\right|>\eta\big)\le Ce^{-cN}.
 \tag{12}
\]
These are uniform individual-time estimates, not maxima over infinite time.

**Theorem 3 (smooth weak homogenization).** Suppose the deterministic initial law is in the actual source standard-pair class \(\mathcal M_{\mathrm{init}}(N,\varepsilon,C_0)\), Definition 4.7 of [1], for a fixed sufficiently large \(C_0\), and \(0<\varepsilon<N^{-6}\) sufficiently small. Start (10) with the identical mechanical marginal, independent of its Brownian noise. Then for every real \(C^3\) function \(H\) on an open neighborhood of the closed radius-two ball of \(\mathbb R^{4N}\),
\[
 |E_{\rm det}H(Y(s))-E_{\rm stoch}H(Y(s))|
 \le C\|H\|_{C^3}(1+s)\varepsilon^{1/6}(1+\log(1/\varepsilon))^2,
 \quad s\ge0.
 \tag{13}
\]
The norm uses suprema on the ball of derivatives of orders zero to three in Euclidean multilinear operator norms. The constant depends only on the fixed model and standard-pair constant. This dimension-uniform weak estimate is not a claim of universal long-time mixing. It applies to squares and smooth bounded functions of macroscopic energy observables, whereas [1, Theorem 4.2] is explicitly formulated for quadratic observables.

## 2. Orthogonal flow and stochastic variance

The decomposition in (10) implies
\[
 \left\|\sum_x u_x B_x\right\|\le\max_x|u_x|,
 \quad \sum_x\|B_xy\|^2\le\|y\|^2,\quad
 \left\|\sum_x B_x^2\right\|\le1 .
 \tag{14}
\]
Both the deterministic flow in energy coordinates and (10) are orthogonal maps: the deterministic linear coefficient on each cell in (1) is skew, and the stochastic fundamental matrix \(U_s\) of (10) satisfies \(d(U_s^{\mathsf T}U_s)=0\) by the Stratonovich product rule. The finite-dimensional linear SDE is global. This norm conservation holds for any initial vector, not just on the chosen sphere.

For real symmetric matrices \(M\) define the quadratic matrix semigroup \(\mathscr T_sM=E[U_s^{\mathsf T}M U_s]\). The generator follows by differentiating \(x^{\mathsf T}M x\) along skew linear fields:
\[
 \mathscr GM=[M,A_N]+\gamma\sum_x[[M,B_x],B_x],
 \quad [M,B]=MB-BM .
\]
The commutator with a skew matrix maps symmetric matrices into symmetric matrices and is skew-adjoint there in the Hilbert–Schmidt inner product \(\langle L,M\rangle=\operatorname{Tr}(LM)\), by trace cyclicity. Consequently
\[
 \frac{d}{ds}\|\mathscr T_s M\|_{\rm HS}^2=
 -2\gamma\sum_x\|[\mathscr T_s M,B_x]\|_{\rm HS}^2,\qquad
 2\gamma\int_0^t\sum_x\|[\mathscr T_s M,B_x]\|_{\rm HS}^2ds
 \le\|M\|_{\rm HS}^2.
 \tag{15}
\]
Also \(\|\mathscr T_sM\|_{\rm op}\le\|M\|_{\rm op}\) by orthogonality and convexity.

### 2.1. Fluctuations of the conditional initial mean

Temporarily use the unnormalized \(g_N\). Given the stochastic environment, its conditional expected normalized quadratic at time \(t\) is
\[
 m_t(U)=N^{-1}\operatorname{Tr}(M U_t C_N U_t^{\mathsf T}).
\]
Write \(C_s=U_s C_N U_s^{\mathsf T}\). The process
\[
 Z_s=N^{-1}\operatorname{Tr}((\mathscr T_{t-s}M)C_s),
 \quad 0\le s\le t
\]
is a martingale by the Markov property or Itô's formula. In detail the covariance flow has Stratonovich coefficients \([A_N,C_s]\) and \(\sqrt{2\gamma}[B_x,C_s]\), and Itô drift
\([A_N,C_s]+\gamma\sum_x[B_x,[B_x,C_s]]\).
Trace duality with \(\mathscr G\) cancels the backward derivative of \(\mathscr T_{t-s}M\). Thus
\[
 [Z]_t=\frac{2\gamma}{N^2}\int_0^t\sum_x
 \left(\operatorname{Tr}([\mathscr T_{t-s}M,B_x]C_s)\right)^2ds .
 \tag{16}
\]
This continuous martingale has deterministic uniform bracket bound. Indeed \([M',B_x]\) has rank at most four, whence its trace norm is at most twice its Hilbert–Schmidt norm; \(\|C_s\|_{\rm op}=\|C_N\|_{\rm op}\). Apply trace duality and (15):
\[
 [Z]_t\le\frac{8\gamma\|C_N\|_{\rm op}^2}{N^2}
             \int_0^t\sum_x\|[\mathscr T_{t-s}M,B_x]\|_{\rm HS}^2ds
 \le \frac{4\|C_N\|_{\rm op}^2\|M\|_{\rm HS}^2}{N^2}
 \le \frac{16\|C_N\|_{\rm op}^2\|M\|_{\rm op}^2}{N}.
 \tag{17}
\]
There is no elapsed-time factor. Both the rank bound and dissipation identity here are essential. Since \(Z_t=m_t(U)\) and \(Z_0\) is deterministic, the martingale isometry gives a variance bound of order \(\|M\|_{\rm op}^2/N\). The continuous-martingale exponential supermartingale inequality, using the deterministic bracket bound \(v_N\) in (17), gives
\(P(|m_t(U)-Em_t(U)|>\eta)\le 2\exp(-\eta^2/(2v_N))\), with deterministic interpretation if \(v_N=0\). No stationarity of \(C_s\) is needed.

### 2.2. Conditional initial fluctuations and normalization

For independent centered real coordinates \(Z_i\) with uniformly bounded fourth moments and any real symmetric matrix \(L\), expansion using independence and centering gives
\[
 \operatorname{Var}(Z^{\mathsf T}LZ)=
 \sum_i L_{ii}^2\operatorname{Var}(Z_i^2)+
  4\sum_{i<j} L_{ij}^2 E(Z_i^2)E(Z_j^2)
 \le C\|L\|_{\rm HS}^2 .
 \tag{18}
\]
All unequal unordered off-diagonal pairs and diagonal/off-diagonal cross terms have a centered independent factor; the equality remains valid for asymmetric coordinate laws. Given \(U_t\), take \(L=L_N^{\mathsf T}U_t^{\mathsf T}M U_tL_N\). Its Hilbert–Schmidt norm is at most \(\|L_N\|_{\rm op}^2\|M\|_{\rm HS}\), even for rectangular \(L_N\). Thus the conditional variance of \(N^{-1}g_N^{\mathsf T}U_t^{\mathsf T}M U_tg_N\) is at most \(C\|M\|_{\rm op}^2/N\), uniformly in the environment. The law of total variance and (17) prove the same unconditional bound.

For Gaussian \(g_N\), the conditional quadratic is diagonalizable as a weighted sum of independent Gaussian squares. Its matrix in standard normal coordinates has operator norm at most \(\|C_N\|_{\rm op}\|M\|_{\rm op}\) and sum of squared eigenvalues at most \(4N\|C_N\|_{\rm op}^2\|M\|_{\rm op}^2\). The identity
\[
 E\exp\!\left(\tau\sum_i b_i(\xi_i^2-1)\right)
 =\prod_i e^{-\tau b_i}(1-2\tau b_i)^{-1/2}
\]
for standard independent normals has logarithm at most \(C\tau^2\sum b_i^2\) when \(|2\tau b_i|\le1/2\). Chernoff's argument with a fixed small parameter gives \(O(e^{-cN})\) probability of fixed positive normalized deviation from the conditional mean, uniformly in \(U_t,t\). Combining with the exponential martingale bound following (17) yields the unconditional exponential tail about the deterministic unnormalized mean.

For every orthogonal map \(U\), normalization to \(X(0)\) gives the deterministic comparison
\[
 \left|N^{-1}X(0)^{\mathsf T}U^{\mathsf T}MU X(0)
 -N^{-1}g_N^{\mathsf T}U^{\mathsf T}MU g_N\right|
 \le\|M\|_{\rm op}\frac{|\|g_N\|^2-2N|}{N}.
 \tag{19}
\]
It also holds on \(g_N=0\) using the arbitrary shell assignment. By (6),(18) with \(L=L_N^{\mathsf T}L_N\), the right-hand side has mean-square \(O(\|M\|_{\rm op}^2/N)\), since \(\|L_N^{\mathsf T}L_N\|_{\rm HS}^2=\|L_NL_N^{\mathsf T}\|_{\rm HS}^2\le4N\|L_N\|_{\rm op}^4\). This transfers the unnormalized variance bound to (11), also showing \(P(g_N=0)=O(1/N)\). For Gaussian \(g_N\) the right-hand side of (19) has an exponentially small fixed-threshold tail by the same quadratic Chernoff computation, with \(M=I\). The means differ by \(O(N^{-1/2})\) for bounded \(\|M\|_{\rm op}\), so the unconditional Gaussian exponential bound transfers to (12). This proves Theorem 2.

## 3. Dimension-uniform smooth deterministic weak comparison

We now prove Theorem 3 independently. It is not an application of [1, Theorem 4.2] outside its quadratic-observable hypothesis. We use their standard-family invariance and one-dimensional fast-map transfer estimates and derive a general smooth short-block formula.

A standard pair is a graph \((q,p)=G(\theta)\) over a product of \(N\) fast intervals of lengths in \([\delta_\varepsilon/2,\delta_\varepsilon]\), \(\delta_\varepsilon=\delta_0\varepsilon^{16}\), with product of normalized one-site densities satisfying bounded logarithmic derivatives. These are [1, Section 4.3, Eqs. (4.11)–(4.13), Definitions 4.5–4.7]. Their graph bound (4.12) is \(\|\partial_{\theta_x}G\|\le C_0\sqrt{N\varepsilon}\). In the normalized coordinates (4) this gives \(\|\partial_{\theta_x}Y\|\le C\sqrt\varepsilon\), since the energy-coordinate map before normalization has bounded operator norm. The diameter in normalized mechanical coordinates of a standard-pair graph is at most
\[
 d_\varepsilon=C N\varepsilon^{33/2}
 \tag{20}
\]
by summing along its coordinate intervals. We may freeze the initial mechanical graph to one fixed value \(y_0\) on it, keeping the original product fast density. By orthogonality with the same fast orbit, the mechanical discrepancy remains at most \(d_\varepsilon\) at all times. Evaluation of a Lipschitz normalized observable changes by at most its Lipschitz constant times \(d_\varepsilon\). This is not conditioning on actual mechanical coordinates, which could destroy fast mixing.

The class \(\mathcal M_{\mathrm{init}}\) is the weak closure of finite convex combinations of these standard pairs. Their corrected Theorem 4.9 asserts invariance of this class under deterministic evolution at times in \(\varepsilon\mathbb N\) for sufficiently large fixed \(C_0\) and small \(\varepsilon\). We use it only at such grid times.

### 3.1. One-dimensional correlation estimates

Choose \(h\in\varepsilon\mathbb N\) with
\(\varepsilon^{5/6}\le h<2\varepsilon^{5/6}\), and put \(H_0=h/\varepsilon\in\mathbb N\). For sufficiently small \(\varepsilon\) such a choice exists. In the frozen pair, write \(b_x(s)=b(f^{\lfloor s/\varepsilon\rfloor}\theta_x)\). Across sites these are independent for the product fast preparation. The initial one-site density extended by zero to the circle has \(BV\) norm at most \(C\varepsilon^{-16}\), exactly [1, Lemma C.2]. Their Theorem A.2 and Eqs. (A.2)–(A.3) give the transfer decomposition
\[
 \|\mathcal L^j r-(\int r)\rho_\star\|_{BV}
          \le C\vartheta^j\|r\|_{BV},\qquad0<\vartheta<1 ,
 \tag{21}
\]
also for signed \(r\). This implies the uniform power bound on \(BV\); multiplication by the fixed smooth \(b\) is bounded on \(BV\). Using the centering of \(b\),
\[
 |E b_x(s)|\le C\min(1,\varepsilon^{-16}\vartheta^{\lfloor s/\varepsilon\rfloor}),\qquad
 |E b_x(u)b_x(s)|\le C\min(1,\varepsilon^{-16}
                  \vartheta^{\lfloor s/\varepsilon\rfloor-\lfloor u/\varepsilon\rfloor})
 \quad(s\ge u).
 \tag{22}
\]
For the second estimate apply (21) to \(b\,\mathcal L^{\lfloor u/\varepsilon\rfloor}r\) for the remaining lag and pair with \(b\), which kills its invariant projection. Additionally when \(u\ge h\), the two-time expectation differs from the stationary correlation \(c_j=\int b(\theta)b(f^j\theta)\rho_\star(\theta)d\theta\) at lag \(j=\lfloor s/\varepsilon\rfloor-\lfloor u/\varepsilon\rfloor\) by at most \(C\varepsilon^{-16}\vartheta^{H_0}\), simply by replacing the fast density at time \(u\) by \(\rho_\star\) in \(L^1\).

Hence for a single site the same-half triangle integral is
\[
 \begin{split}
 \varepsilon^{-1}\int_h^{2h}\!ds\int_h^s\!du\,E[b_x(u)b_x(s)]
 &=\varepsilon\left(\tfrac12H_0c_0+
          \sum_{j=1}^{H_0-1}(H_0-j)c_j\right)
               +O(h^2\varepsilon^{-17}\vartheta^{H_0})\\
 &=h\gamma+O(\varepsilon)+O(h^2\varepsilon^{-17}\vartheta^{H_0}).
 \end{split}
 \tag{23}
\]
The first equality counts diagonal half-cells and ordered distinct-cell pairs; the second uses the exponential summability of \(c_j\), with exactly the coefficient (2). The cross-half integral is bounded by (22):
\[
 \varepsilon^{-1}\int_h^{2h}\!ds\int_0^h\!du\,
        |E[b_x(u)b_x(s)]|
 \le C\varepsilon(1+\log(1/\varepsilon))^2 .
 \tag{24}
\]
Indeed the number of cross-half cell pairs at each positive lag \(j\) is at most \(j\); sum \(\varepsilon C\sum_{j\ge1}j\min(1,\varepsilon^{-16}\vartheta^j)\), splitting at \(C_1(1+\log(1/\varepsilon))\). For distinct sites and \(s\ge h\), the two-time expectation is at most \(C\varepsilon^{-16}\vartheta^{H_0}\) by site independence and the later factor's mean bound in (22).

### 3.2. Two-block chronological expansion

Define the differential operators \(\mathcal A H=DH[A_Ny]\), \(\mathcal B_xH=DH[B_xy]\). The stochastic generator is
\(\mathcal G=\mathcal A+\gamma\sum_x\mathcal B_x^2\).
On the closed radius-two ball, (14) and Cauchy-Schwarz imply dimension-free estimates
\[
 \sum_x|\mathcal B_xH|\le C\|H\|_{C^1},\qquad
 \sum_x|\mathcal B_x^2H|\le C\|H\|_{C^2},\qquad
 \sup_{x,x'}|\mathcal B_{x'}\mathcal B_xH|\le C\|H\|_{C^2},\quad
 \|\mathcal GH\|_{C^1}\le C\|H\|_{C^3}.
 \tag{25}
\]
For the first use orthogonal site projections of gradient and \(y\). For the second expand \(\mathcal B_x^2H=D^2H[B_xy,B_xy]+DH[B_x^2y]\); the first sum is bounded by the Hessian norm times \(\sum\|B_xy\|^2\), and the absolute sum of the second by projection Cauchy-Schwarz. The third is termwise. For the last differentiate the sum: the third-derivative terms use \(\sum\|B_xy\|^2\), cross terms use \(\sum\|B_xv\|\|B_xy\|\le\|v\|\|y\|\), and one can sum \(\sum B_x^2y\) before differentiating the first derivative terms. The bounded drift matrix is harmless. These estimates use individual derivate operator norms, not coordinate sums.

For the frozen trajectory use
\(\mathcal V_s=\mathcal A+\varepsilon^{-1/2}\sum_x b_x(s)\mathcal B_x\).
Successive integrations of \(dH(y_s)/ds=(\mathcal V_s H)(y_s)\) yield
\[
 H(y_\ell)=H(y_0)+\int_0^\ell(\mathcal V_s H)(y_0)\,ds
 +\int_{0<u<s<\ell}(\mathcal V_u\mathcal V_s H)(y_0)\,du\,ds
 +O(\|H\|_{C^3}\ell^3\varepsilon^{-3/2}),\quad\ell\le2h .
 \tag{26}
\]
This is the chronological expansion: for fixed \(s\), integrate \((\mathcal V_s H)(y_s)\) using state differentiation from time zero, giving the inner operator \(\mathcal V_u\mathcal V_s\) at \(u<s\); one further integration bounds the triple remainder. By (14) the linear coefficient matrix of every \(\mathcal V_s\) has operator norm at most \(C\varepsilon^{-1/2}\), and triple compositions involve at most three state derivatives on the ball. The sphere is preserved, so the remainder is dimension-free after integration over the triple time simplex. The time integrals are well defined across the discrete fast switches.

Subtract (26) for \(\ell=h\) from \(\ell=2h\) and average over the frozen product density. The surviving later time \(s\) lies in \([h,2h]\). The first integral gives \(h\mathcal A H(y_0)\) and an arbitrarily small polynomial error in \(\varepsilon\) for the noise mean by (22),(25). In the surviving second integral the terms with at least one drift give \(O(\|H\|_{C^2} h^2(1+\varepsilon^{-1/2}))\), using the bounded full linear coefficient of the unscaled noise. The pure-noise part has factors
\[
 \varepsilon^{-1}\sum_{x,x'}E[b_{x'}(u)b_x(s)]
                (\mathcal B_{x'}\mathcal B_xH)(y_0).
\]
For the same-site terms, (23) gives \(h\gamma\sum_x \mathcal B_x^2H(y_0)\), and (24) bounds their cross-half contribution. The integrated sum of their errors is at most
\(C\|H\|_{C^2}[\varepsilon(1+\log(1/\varepsilon))^2+
h^2\varepsilon^{-17}\vartheta^{H_0}]\)
by the dimension-free same-site bound (25).
The distinct-site terms are at most \(C\|H\|_{C^2}N^2h^2\varepsilon^{-17}\vartheta^{H_0}\), using the product estimate after (24). All terms containing \(\vartheta^{H_0}\), including their polynomial prefactors, are smaller than any fixed power of \(\varepsilon\) uniformly in the regime, since \(H_0\ge\varepsilon^{-1/6}\) and \(N\le\varepsilon^{-1/6}\). This is why the crude distinct-site sum costs no dimension-dependent algebraic rate.

The frozen expectation difference is thus \(h\mathcal GH(y_0)\) with error
\[
 C\|H\|_{C^3}
      (h^3\varepsilon^{-3/2}
             +\varepsilon(1+\log(1/\varepsilon))^2).
\]
Here \(h^2\varepsilon^{-1/2}\le h^3\varepsilon^{-3/2}\). Undo graph freezing in both evaluations of \(H\) using (20), and replace \(y_0\) in the generator term by the actual mechanical state at time \(h\). Its distance is at most \(d_\varepsilon+C h\varepsilon^{-1/2}\) by integrating the ODE on the sphere. The last line of (25) shows the additional error is
\(C\|H\|_{C^3}(d_\varepsilon+h(d_\varepsilon+h\varepsilon^{-1/2}))\), absorbed in the preceding bound under \(N\le\varepsilon^{-1/6}\). Therefore for every source standard pair,
\[
 \left|E_{\rm det}[H(Y(2h))-H(Y(h))]
     -h E_{\rm det}[(\mathcal GH)(Y(h))]\right|
 \le C\|H\|_{C^3}h\,\varepsilon^{1/6}(1+\log(1/\varepsilon))^2 .
 \tag{27}
\]
We used \(h^2\varepsilon^{-3/2}=O(\varepsilon^{1/6})\) and
\(\varepsilon/h\le\varepsilon^{1/6}\). By linearity it holds for standard families, and by continuity of the fixed-time deterministic trajectory and observables on the compact state space it holds on their weak closure. Invariance of that closure at grid times is the sole source standard-family dynamical theorem invoked. The previous block is crucial: immediate centering from a tiny fast interval in a one-block proof would be false at its first cells; the cross-half estimate (24) controls the price of looking back.

### 3.3. Telescoping via the stochastic semigroup

Let \(T_s H(y)=E[H(U_s y)]\) be the stochastic observable semigroup. Orthogonality gives directly by differentiation under the expectation
\(\|T_s H\|_{C^3}\le\|H\|_{C^3}\) for every \(s\). It also gives
\[
 \|T_hH-H-h\mathcal GH\|_\infty\le C\|H\|_{C^3}h^{3/2}.
 \tag{28}
\]
Indeed Itô's formula gives \(T_hH-H=\int_0^h T_s\mathcal GH\,ds\); the normalized stochastic trajectory stays in the ball, has bounded Itô linear drift \(A_N+\gamma\sum B_x^2\), and sum of squared diffusion coefficient norms at a point at most \(2\gamma\|y\|^2\). The Itô isometry and direct drift bound give \(E\|Y_s-y\|\le C(\sqrt s+s)\), uniformly in dimension; (25) bounds the generator difference by this times \(C\|H\|_{C^3}\).

At any \(jh\), \(j\ge1\), apply source invariance at \((j-1)h\) followed by (27) and (28). This gives
\[
 |E_{\rm det}H(Y((j+1)h))-
       E_{\rm det}(T_hH)(Y(jh))|
 \le C\|H\|_{C^3}h\varepsilon^{1/6}(1+\log(1/\varepsilon))^2 .
 \tag{29}
\]
The \(h^{3/2}\) term is smaller. For the first step \(j=0\), directly compare each evolution to its identical initial state, using deterministic displacement \(Ch/\sqrt\varepsilon\) and the stochastic generator bound \(Ch\). The error is \(O(\|H\|_{C^3}\varepsilon^{1/3})\). For terminal grid time \(Jh\) telescope (29) using the backward functions \(T_{(J-j-1)h}H\); their derivative norms stay bounded by that of \(H\). The first step is handled separately. The total error thereafter is bounded by \(C\|H\|_{C^3}Jh\varepsilon^{1/6}(1+\log(1/\varepsilon))^2\). At a terminal time between grid points, move to the previous grid point; the deterministic displacement is at most \(Ch/\sqrt\varepsilon\) and the stochastic expectation shift at most \(C\|H\|_{C^3}h\). This proves (13) at every physical time, with no assertion of standard-family invariance at intermediate nongrid times.

At physical time \(N^2t\), \(t\in[0,T]\) fixed, the resulting weak error is bounded by \(\|H\|_{C^3}R_N(T)\), where
\[
 R_N(T)=C(1+N^2T)\varepsilon_N^{1/6}
                    (1+\log(1/\varepsilon_N))^2 .
 \tag{30}
\]
If \(\varepsilon_N\le N^{-\alpha}\) with \(\alpha>12\), this tends to zero, and if \(\alpha>18\), \(N R_N(T)\to0\). The conclusion is valid for arbitrarily smaller \(\varepsilon_N\): the function \(x^{1/6}(1+\log(1/x))^2\) is eventually increasing near zero, so its supremum over the allowed interval is bounded by its value at \(N^{-\alpha}\). This completes Theorem 3.

## 4. Heat LLN at individual deterministic times

Write \(e_x=X^{\mathsf T}E_x X\) in energy coordinates (4). These matrices are positive semidefinite, \(\sum_x E_x=I/2\) by total energy, and
\[
 M_\varphi=\sum_x\varphi(x/N)E_x,\quad
 \|M_\varphi\|_{\rm op}\le\tfrac12\|\varphi\|_\infty,\quad
 \Xi_N(t,\varphi)=Y(N^2t)^{\mathsf T}M_\varphi Y(N^2t).
 \tag{31}
\]
For positive or signed tests the operator bound follows by quadratic-form ordering. Both this quadratic in \(Y\) and its square have uniformly bounded \(C^3\) norm on the radius-two ball, bounded respectively by \(C\|\varphi\|_\infty\) and \(C\|\varphi\|_\infty^2\), since the derivatives of a quadratic depend only on its operator norm. The observable is bounded by \(\|\varphi\|_\infty\) on the sphere. Apply (13) to these two functions, using (30), and use (11) for the stochastic comparator. Their means and second moments differ by at most the corresponding \(C\|\varphi\|_\infty^jR_N(T)\), \(j=1,2\), and boundedness controls the difference of the squared means. Therefore
\[
 \sup_{0\le t\le T}\operatorname{Var}[\Xi_N(t,\varphi)]
 \le C\|\varphi\|_\infty^2\left(N^{-1}+R_N(T)\right).
 \tag{32}
\]

The source mean heat theorem [1, Theorem 2.7] applies to our initial laws: Definition 2.2 and Lemma 4.8 give membership, (6)'s initial-profile assumption is exactly Definition 2.4, and our fast condition is stronger than \(\alpha>6\). Thus for \(\varphi\in C^7(\mathbb T)\),
\[
 \sup_{t\ge0}\left|E_{\rm det}\Xi_N(t,\varphi)-
                           \int\varphi(u)E(t,du)\right|\to0 .
 \tag{33}
\]
By smooth uniform approximation and the two probability masses one, it holds for every continuous \(\varphi\). Combining (32)–(33) proves (8). At time zero the same variance bound shows that the expected-profile condition in this initial class is equivalent to convergence of the random profile in probability, not just expectation. Time-integrated convergence on compact time intervals follows by Cauchy-Schwarz from (8) for each continuous space test, and for general continuous space-time tests by uniform approximation by finite sums of products of time and space functions, using total energy one. Joint convergence at finitely many times follows by a union bound, and weak convergence of the random probability measures by testing a countable dense family of bounded continuous functions. These arguments require no path tightness inference from individual-time concentration.

## 5. Uniform macroscopic paths in the Gaussian case

Suppose \(g_N\) is Gaussian and \(\alpha>18\). Fix real smooth \(\varphi\), \(\eta>0\), and finite \(T\). Write \(a_t=\int\varphi\,dE(t)\). By (33) and the weak comparison for the quadratic (31), the stochastic comparator mean is within \(o(1)\) of \(a_t\) uniformly on \(0\le t\le T\). Its probability of deviating from \(a_t\) by more than \(\eta/2\) is therefore at most \(C_\eta e^{-c_\eta N}\) for all large \(N\) by (12). Select a smooth scalar function \(j_\eta\) which is zero on \(|v|\le\eta/2\), one on \(|v|\ge\eta\), and between zero and one elsewhere. The tests
\(H_t(y)=j_\eta(y^{\mathsf T}M_\varphi y-a_t)\)
have uniformly bounded \(C^3\) norm (\(t\) is held fixed in each test). Apply (13) to each of these tests, with its corresponding fixed terminal time:
\[
 \sup_{0\le t\le T}P_{\rm det}(|\Xi_N(t,\varphi)-a_t|>\eta)
 \le C_\eta(e^{-c_\eta N}+R_N(T)).
 \tag{34}
\]
This is not yet a supremum inside the event.

For a uniform-in-time conclusion use the actual deterministic flux. Write \(r_x=q_x-q_{x-1}\). Differentiating (3) in (1) gives almost everywhere
\[
 \frac{d}{ds}e_x(q(s),p(s))=p_x\cdot r_{x+1}-p_{x-1}\cdot r_x
                   =j_x-j_{x-1},\qquad j_x=p_x\cdot r_{x+1}.
\]
The pin and same-site terms cancel, and the magnetic term vanishes identically as \(p_x\cdot Jp_x=0\). By Cauchy-Schwarz and energy \(N\), \(\sum_x|j_x|\le C N\). Hence the weighted empirical energy's physical-time derivative is bounded by \(C\|\varphi'\|_\infty/N\), using \(|\varphi(x/N)-\varphi((x+1)/N)|\le\|\varphi'\|_\infty/N\) and summation by parts. Across fast switching times the energies are absolutely continuous. In macroscopic time this gives the pathwise modulus
\[
 |\Xi_N(t,\varphi)-\Xi_N(t',\varphi)|\le
                          C N\|\varphi'\|_\infty|t-t'|.
 \tag{35}
\]
The deterministic heat test \(a_t\) has Lipschitz bound \(D\|\varphi''\|_\infty/(2\gamma)\) by (7). A deterministic time grid in \([0,T]\) of maximal spacing a sufficiently small multiple of \(\eta/[N(1+\|\varphi'\|_\infty+\|\varphi''\|_\infty)]\) has \(O_{\varphi,\eta,T}(N)\) points. If the absolute path discrepancy ever exceeds \(2\eta\), it exceeds \(\eta\) at one grid point by (35). Union bound (34) on that grid gives a probability bounded by \(C_{\varphi,\eta,T}N(e^{-c_\eta N}+R_N(T))\), tending to zero by \(\alpha>18\). This proves (9) for smooth tests and then for continuous tests by uniform approximation and total mass one. A bounded metric generating weak convergence can be defined using a countable dense family of real continuous tests of sup norm at most one, with summable positive weights; truncating the deterministic tail and a finite union of the preceding probability estimates yields the metric assertion uniformly on compact time intervals. No such path maximum assertion is deduced for the bounded-fourth-moment non-Gaussian class.

## 6. Explicit inhomogeneous starts

The initial class covers nonconstant, bounded-temperature macroscopic profiles rather than merely equilibrium. Two examples make its scope concrete.

First, for any continuous \(e_0\ge0\) on the torus with integral one, set \(q(0)=0\) before shell normalization, and take the two momentum coordinates at each site to be independent centered Gaussian with variance
\[
 v_{x,N}=e_0(x/N)\Big/(N^{-1}\sum_y e_0(y/N)).
\]
The denominator is eventually positive and tends to one. The vector in energy coordinates has bounded covariance of trace \(2N\). Its unnormalized expected local energy is \(v_{x,N}\); (19) changes expected empirical tests by \(O(N^{-1/2})\), so its normalized initial profile tends to \(e_0(u)\,du\). This also holds for independent centered momentum coordinates with bounded fourth moments and the indicated variances.

Second, for smooth strictly positive \(e_0\) of integral one consider the conventional inhomogeneous local Gibbs Gaussian mechanical law, proportional to \(\exp[-\sum_x\beta(x/N)e_x(q,p)]\) with \(T(u)=e_0(u)/2,\ \beta(u)=1/T(u)\). Let \(D_N\) be the periodic backward difference, so \(K_N=D_N^{\mathsf T}D_N+\omega_0^2 I\), and write \(M_v\) for sampled lattice multiplication by a scalar function \(v\). Its energy-coordinate precision matrix has blocks
\[
 Q_{\beta,N}=K_N^{-1/2}(D_N^{\mathsf T}M_\beta D_N+
                                 \omega_0^2 M_\beta)K_N^{-1/2},
 \qquad M_\beta .
\]
Both lie between \(\min\beta\) and \(\max\beta\) times the identity, so the covariance operator is uniformly bounded. The commutators of \(M_\beta\) with the periodic one-step shifts and with \(K_N\) have norm \(O(N^{-1})\) by the Lipschitz bound. The resolvent integral
\[
 K_N^{-1/2}=\pi^{-1}\int_0^\infty s^{-1/2}(K_N+sI)^{-1}\,ds
\]
gives the same bound for \([M_\beta,K_N^{-1/2}]\) by the inverse commutator identity and \(K_N\ge\omega_0^2 I\) (integrand bounded by \(C N^{-1}s^{-1/2}(\omega_0^2+s)^{-2}\)). Hence \(D_N^{\mathsf T}M_\beta D_N+\omega_0^2 M_\beta=M_\beta K_N+O_{\rm op}(N^{-1})\), and \(Q_{\beta,N}=M_\beta+O_{\rm op}(N^{-1})\). The covariance in energy coordinates differs by \(O_{\rm op}(N^{-1})\) from \(\operatorname{diag}(M_T,M_T)\), by the inverse formula and lower bounds.

Each local energy matrix \(E_x\) in (31) has rank at most six, from the two kinetic, two difference and two pin coordinates in (3), and norm at most \(1/2\). Thus this operator covariance difference changes each local mean by \(O(N^{-1})\) by trace/nuclear norm duality. Under \(\operatorname{diag}(M_T,M_T)\), the kinetic expectation is \(T(x/N)\). The potential expectation in physical positions corresponds to the two-component diagonal trace of
\[
 \tfrac12[D_N K_N^{-1/2}M_T K_N^{-1/2}D_N^{\mathsf T}
                +\omega_0^2 K_N^{-1/2}M_T K_N^{-1/2}].
\]
The same commutator estimates commute \(M_T\) to the left, up to \(O_{\rm op}(N^{-1})\); the remaining operator inside brackets is exactly \(I\), because the periodic difference commutes with \(K_N\) and \(D_ND_N^{\mathsf T}=D_N^{\mathsf T}D_N\). The local potential mean is therefore \(T(x/N)+O(N^{-1})\). Altogether the expected energy is \(2T(x/N)+O(N^{-1})=e_0(x/N)+O(N^{-1})\). The total energy-coordinate covariance has trace \(2N+O(1)\) by smooth Riemann sums. Multiplying it by a common factor \(1+O(N^{-1})\) to make the trace \(2N\) leaves the limiting profile unchanged and in fact leaves the ensuing shell normalization unaffected. By (19), the conventional local Gibbs Gaussian law normalized to the conserved shell has expected initial profile \(e_0\,du\) and meets all the theorem hypotheses. This verifies a genuinely inhomogeneous thermal start, not an assumed heat profile after evolution.

## 7. Scope and necessary initial concentration

The source's initial assumption (2.11) is only convergence of the *expected* initial profile; a literal arbitrary-law concentration theorem with this assumption alone cannot hold even at time zero, since a half-and-half mixture of two admissible mechanical laws with different concentrated profiles has expectation the averaged profile but retains a random choice of profile. Our theorem on the two components also shows that the profiles of such a mixture remain distinct at each finite diffusive time, by injectivity of the heat semigroup on finite measures (all its Fourier multipliers are nonzero). This observation is not a defect of the source mean theorem. It shows why a suitable concentration condition beyond expected-profile convergence is necessary. The bounded-temperature independent-coordinate construction is one sufficient class; we do not assert the LLN for every deterministic energy-shell vector just because its empirical initial profile is nonrandom.

The two new mechanisms are the low-rank trace covariance martingale and the dimension-free smooth two-block weak comparison, which together supply higher-moment control of the macroscopic empirical energy itself. We do not assert a separate uniform bound on each microscopic local fourth moment. The sufficient fast exponents \(12\) and \(18\) are not claimed optimal; the proof does not cover \(6<\alpha\le12\) in the original mean regime, or fixed \(\varepsilon\). It uses the external deterministic chaotic force of [1], not a closed autonomous nonlinear Hamiltonian chain. The pin is retained. No experimental validation is claimed.

## References and source scope

[1] G. Canestrari, C. Liverani, S. Olla, *Heat equation from a deterministic dynamics*, Inventiones Mathematicae **245**, 1437–1504 (2026), DOI 10.1007/s00222-026-01429-1, corrected version https://arxiv.org/abs/2310.13338v5 . Actual Eqs. (2.1)–(2.6), energy normalization (2.7)–(2.8), Definition 2.2 and (2.9)–(2.10), Definition 2.4 (2.11), (2.14) and Theorem 2.7 specify the model and mean result; printed p. 12 discussion explicitly leaves the probability law of large numbers unproved. Section 4.1 Eq. (4.1) gives the stochastic generator and Theorem 4.2 is quadratic; Section 4.3 Eqs. (4.11)–(4.13), Definition 4.7, Lemma 4.8 and corrected Theorem 4.9 provide standard-pair definitions, initial inclusion and invariance at fast-grid times. Appendix A Theorem A.2 and Eqs. (A.2)–(A.3), Lemma C.2 provide the fast-density bounds. The general standard-pair machinery and mean heat law are genuinely prior.

[2] T. Komorowski, S. Olla, M. Simon, *The hydrodynamic limit for the energy transport in a stochastically perturbed harmonic chain of oscillators*, arXiv:2609.11229v1, September 10, 2026, https://arxiv.org/abs/2609.11229 . Actual introduction p. 2 explicitly reports the probability-level law for a pinned scalar stochastic velocity-flip chain and expects extension to other random or chaotic velocity exchanges, citing [1]. Theorem 2.7 and Corollary 2.8, (2.22)–(2.23), give time-integrated \(L^1\) convergence for that different model under its own initial-data hypotheses using Wigner analysis, not claimed new here. Our theorem addresses the different planar rotational noise and its deterministic chaotic counterpart under the explicit initial and scale restrictions.

Source-aware current searches by the exact identifiers and authors and broad deterministic heat-law/probability-fourth-moment wording found [1,2] and earlier expected-profile results for other noises, not an exact deterministic chaotic-rotation extension of the kind established here. Own-repository exact-source and broad author/semantic screens were also negative for an equivalent theorem. The recent stochastic LLN is explicitly credited; the contribution is confined to this deterministic probability-strengthening with the stated assumptions and the specific concentration and smooth weak-comparison mechanisms, not the first general hydrodynamic or stochastic heat law.
