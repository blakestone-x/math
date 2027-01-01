# Global local-Gibbs equivalence and its sharp dimension threshold in strongly damped anharmonic heat conduction

Blake Stone — 1 January 2027

## Abstract

We establish a dimension-sharp global local-equilibrium theorem for the uniformly convex anharmonic crystal with self-consistent stochastic reservoirs. For arbitrary positive thermostat profiles in a fixed compact range, assume uniform strict convexity, bounded Hessians, and sufficiently strong common friction. The stationary law and an explicit inhomogeneous local Gibbs law have two-sided relative entropy bounded by a constant times the squared discrete inverse-temperature gradient, uniformly in system size. The proof uses a modified reversible Langevin reference preserving the local Gibbs law, synchronous contraction of the actual dynamics, and a controlled position-and-momentum interpolation upgrading quadratic transport cost to relative entropy. On the fixed-small-bias self-consistent branch constructed previously, the forward entropy has a matching lower bound, obtained from the nonzero weighted physical current and an exponential moment estimate under local Gibbs. Consequently global total variation equivalence holds in dimension one, fails maximally in dimension three and higher, and has a genuinely nontrivial critical regime in dimension two. Local finite-window equilibrium can still hold in all these dimensions. This distinguishes global and local equilibrium in the specific bulk-reservoir model, without claiming a result for Hamiltonian chains coupled only at their ends.

## 1. Model, exact reference, and theorem

Use the cylinder and Hamiltonian of Bonetto–Lebowitz–Lukkarinen–Olla [1, Eq. (2.1)], with \(L=2N+1\), first direction fixed zero exterior positions and others periodic. Bonds oriented in positive coordinate directions, counted once; \({\cal B}_N\) consists of interior bonds only. Put
\[
 H_N(q,p)=\tfrac12\sum_x p_x^2+U_N(q),\qquad
 U_N(q)=\sum_x W(q_x)+\sum_{(x,y)\in{\cal B}_N}V(q_y-q_x)
                 +\tfrac12\sum_{|x_1|=N}V(q_x).
\tag{1}
\]
Let \(E_x\) be the source local energy, with full on-site term \(W(q_x)\), \(p_x^2/2\), half of each incident interior bond potential and the stated endpoint half-bond term on the corresponding site. Thus \(\sum_x E_x=H_N\). The source current is \(j_e=-\frac12(p_x+p_y)V'(q_y-q_x)\) for \(e=(x,y)\). 

Assume exactly the smooth even uniformly convex subclass of [2,3]: \(0<w_-\le W''\le w_+\), \(0<v_-\le V''\le v_+\), smooth with all higher derivatives bounded, quadratic at infinity. The latter additional smoothness is used for the prior nonlinear profile; the stationary entropy comparison itself needs only the uniform Hessian bounds and evenness. Let \(mI\le \nabla^2 U_N\le KI\) uniformly in N, \(m>0\). Impose common friction \(\gamma^2>K\), as in the strong-friction companion [3]. For any thermostat temperatures \(T_x\) in a fixed compact interval \([T_-,T_+]\subset(0,\infty)\), the actual process is
\[
 dq_x=p_xdt,\qquad dp_x=-\partial_x U_N(q)\,dt-\gamma p_xdt
                            +\sqrt{2\gamma T_x}\,dB_x .
\tag{2}
\]
It has the unique stationary law \(\mu_{\boldsymbol T}\) established by [3, §2]; the pathwise contraction proof and local moment bounds there apply to every such temperature profile, not just to self-consistency. Let \(\beta_x=1/T_x\). Define the explicit inhomogeneous local Gibbs measure
\[
 \rho_{\boldsymbol T}(dq\,dp)=Z_{\boldsymbol T}^{-1}
      \exp\!\left(-\sum_x\beta_x E_x(q,p)\right)dq\,dp.
\tag{3}
\]
This specifies exactly how each interaction is weighted (half assigned to each endpoint, as in the source energy), avoiding ambiguity between nonequivalent local-equilibrium references. It is a genuine probability on the full finite system. Its momentum conditional law is independent of the positions and consists of independent centered Gaussians with variances T_x. Its position law has potential
\[
 U_\beta(q)=\sum_x\beta_x W(q_x)
    +\sum_{(x,y)\in{\cal B}_N}\tfrac12(\beta_x+\beta_y)V(q_y-q_x)
    +\tfrac12\sum_{|x_1|=N}\beta_x V(q_x).
\tag{4}
\]
The Hessian of this potential is uniformly bounded above and below by positive constants because all weights are bounded above and below and the on-site terms are strictly convex. It is even, so the position mean is zero. In particular all one-site second moments are uniformly bounded by the Brascamp–Lieb variance inequality.

Denote
\[
 D(\boldsymbol T)=\sum_{e=(x,y)\in{\cal B}_N}g_e^2,\quad
 g_e=\beta_y-\beta_x .
\tag{5}
\]
For probability measures, use \(H(\nu\mid\eta)=\int\log(d\nu/d\eta)\,d\nu\) (infinite if absolute continuity fails), and the convention \(\|\nu-\eta\|_{\rm TV}=\sup_A|\nu(A)-\eta(A)|\).

**Theorem 1 (global Gibbs comparison for arbitrary profiles).** Uniformly in N and all the above temperature profiles,
\[
 W_2(\mu_{\boldsymbol T},\rho_{\boldsymbol T})^2
     +H(\mu_{\boldsymbol T}\mid\rho_{\boldsymbol T})
     +H(\rho_{\boldsymbol T}\mid\mu_{\boldsymbol T})
 \le C D(\boldsymbol T).
\tag{6}
\]
The Wasserstein metric here is ordinary full-system Euclidean distance in (q,p), without dividing by the number of sites. The constant depends on the fixed model, friction, d and compact positive temperature interval, not volume or profile. Consequently if \(D(\boldsymbol T)\to0\), the entire stationary law is asymptotic to (3) in total variation, not only its individual fixed-window marginals. No self-consistency is needed for (6).

**Theorem 2 (sharp dimension phase on the fixed-bias branch).** On the self-consistent longitudinal profiles \(\boldsymbol T^{(N)}\) of [3], take fixed \(T_l=T_0+\delta/2,\ T_r=T_0-\delta/2\), where \(0<\delta\le\delta_0\) is chosen sufficiently small independently of N. The prior theorem [3] gives
\[
 |\nabla T_i^{(N)}|\le M\delta/(L-1),\qquad
 c\delta/(L-1)\le J_N\le C\delta/(L-1),
\tag{7}
\]
where \(J_N\) is the common mean longitudinal current per bond; the first bound is the branch's defining class, and the current bounds follow from its quantitative linear-response comparison, reducing \(\delta_0\) if needed. Write \(\mu_N,\rho_N\) for the actual and local Gibbs measures. Then
\[
 c\,\delta^2 L^{d-2}\ \le\ H(\mu_N\mid\rho_N)\
      \le\ H(\mu_N\mid\rho_N)+H(\rho_N\mid\mu_N)\
      \le C\,\delta^2 L^{d-2}.
\tag{8}
\]
Thus the order of the global relative entropy is sharp. At each fixed sufficiently small positive bias,
\[
 \begin{array}{c|c}
 d&\text{global total variation phase}\\ \hline
 1&\|\mu_N-\rho_N\|_{\rm TV}\le C\delta L^{-1/2}\longrightarrow0;\\
 2&0<c_\delta\le\liminf_N\|\mu_N-\rho_N\|_{\rm TV}
             \le\limsup_N\|\mu_N-\rho_N\|_{\rm TV}\le C\delta<1;\\
 d\ge3&\|\mu_N-\rho_N\|_{\rm TV}\longrightarrow1 .
 \end{array}
\tag{9}
\]
In fact for d≥3 the distance is at least \(1-C/(\delta^2 L^{d-2})\). The middle line is a genuine intermediate regime, not a claim of existence of its exact limiting distance. At δ=0 the two laws are identical in all dimensions; the separation statements require fixed nonzero bias. The local finite-window equilibrium convergence previously proved in [3] is compatible with all three global phases. The proof of (9) exhibits a single physical weighted-current statistic distinguishing the measures.

## 2. A reversible inhomogeneous reference

Define the auxiliary Langevin process with the same individual temperature noises and friction, but a modified force:
\[
 d\bar q_x=\bar p_xdt,\qquad
 d\bar p_x=-T_x\partial_x U_\beta(\bar q)\,dt
             -\gamma\bar p_xdt+\sqrt{2\gamma T_x}\,dB_x .
\tag{10}
\]
This is an auxiliary reference, not the self-consistent physical dynamics. Its drift is globally Lipschitz with a Euclidean Lipschitz constant uniform in N and profile, since \(\nabla^2 U_\beta\) has uniform operator bound and T_x are bounded. The weighted energy in (3) decomposes as \(\sum_x p_x^2/(2T_x)+U_\beta(q)\), which the deterministic drift
\(p\cdot\nabla_q-\sum_x T_x\partial_xU_\beta\,\partial_{p_x}\)
preserves and whose Lebesgue divergence is zero. It is therefore skew-adjoint in \(\rho_{\boldsymbol T}\). Each momentum Ornstein–Uhlenbeck generator is self-adjoint in its corresponding \(N(0,T_x)\), independently of q. This proves invariance of (3) and reversibility under momentum reversal for (10); the adjoint generator is its momentum-reversed generator. In finite dimension one may obtain invariance by testing the generator against the smooth confining density and using uniqueness of the forward equation for globally Lipschitz coefficients, or equivalently by integrating the semigroup derivative. No invariant distribution of (10) needs to be determined by an approximation. We use its stationary version initialized exactly with (3).

Let \(F(q)=-\nabla U_N(q)\) be the actual force and \(\bar F_x(q)=-T_x\partial_x U_\beta(q)\). Their difference \(b(q)=F(q)-\bar F(q)\) is local and small in the gradient sense:
\[
 b_x(q)=\frac{T_x}{2}\sum_{y\sim x}(\beta_y-\beta_x)
                         \partial_{q_x}V(q_y-q_x) .
\tag{11}
\]
Here each incident interior bond derivative is understood in its own orientation; because V is even one may use the displayed \(V(q_y-q_x)\) for either orientation. At an on-site term or fixed-boundary half-bond, its weight is exactly \(\beta_x\), so multiplying by T_x cancels and gives zero force difference. At an interior bond the difference coefficient is \(T_x(\beta_x+\beta_y)/2-1=T_x(\beta_y-\beta_x)/2\). This proves (11) including boundary sites. Since each site has bounded degree, T are bounded and \(V'(r)\) grows at most linearly with \(V'(0)=0\),
\[
 \|b(q)\|^2\le C\sum_{(x,y)\in{\cal B}_N}g_{xy}^2|q_y-q_x|^2 .
\tag{12}
\]
The one-site second moments under \(\rho_{\boldsymbol T}\) are uniformly bounded by (4) and Brascamp–Lieb. Under \(\mu_{\boldsymbol T}\) they are uniformly bounded by the weighted dissipative Lyapunov argument of [3, §2], recalled in §5 below. Consequently
\[
 E_{\rho_{\boldsymbol T}}\|b(q)\|^2+E_{\mu_{\boldsymbol T}}\|b(q)\|^2
                   \le C D(\boldsymbol T) .
\tag{13}
\]
There is no hidden factor of the volume in this estimate.

## 3. Full-system quadratic transport bound

We recall exactly the strong-friction contraction from [3]. In coordinates \(r=q+p/\gamma,\ u=p/\gamma\), a difference of two synchronously driven actual solutions, with the same temperature profile, satisfies the linear equation for the difference vector
\(\dot r=-A(t)(r-u)/\gamma,\ \dot u=-A(t)(r-u)/\gamma-\gamma u\), where A(t) is the segment average of the position Hessian. Its symmetry and bounds imply
\[
 \frac{d}{dt}(\|r\|^2+\|u\|^2)
 \le -2a_0(\|r\|^2+\|u\|^2),\quad
 a_0=\min(m/\gamma,\gamma-K/\gamma)>0 .
\tag{14}
\]
Couple an actual solution X and auxiliary solution \(\bar X\) by common noises, starting at the same initial point distributed as \(\rho_{\boldsymbol T}\). For the difference in these coordinates, the same actual Hessian contraction holds with the extra ordinary forcing \(b(\bar q)\) in both r,u divided by γ: decompose the force difference as
\(F(q)-F(\bar q)+b(\bar q)\). Young's inequality then gives
\[
 \frac{d}{dt}E(\|r-\bar r\|^2+\|u-\bar u\|^2)
      \le -a_0 E(\|r-\bar r\|^2+\|u-\bar u\|^2)+C D(\boldsymbol T)
\tag{15}
\]
by (13) and stationarity of the auxiliary \(\bar X\). The initial difference is zero. Hence the ordinary full-system mean squared difference is bounded by \(C D(\boldsymbol T)\) for all times; the fixed coordinate transformation has dimension-independent norm equivalence. At fixed N, the actual law converges to its stationary law by the same synchronous contraction: couple a solution from the reference initial law with one from \(\mu_{\boldsymbol T}\); both have finite second moments for that fixed volume. The difference tends to zero exponentially in mean square. Along times tending to infinity, the joint reference-actual coupling is tight, and a subsequential weak limit has marginals \(\mu_{\boldsymbol T},\rho_{\boldsymbol T}\) and cost at most \(C D(\boldsymbol T)\) by lower semicontinuity of squared distance. This proves the first term of (6) and provides an actual coupling with that cost. No contraction of the auxiliary drift was required.

## 4. Entropy upgrade by finite-energy controlled coupling

We give all details because a long observation time compared with a small per-site force error would otherwise accumulate an uncontrolled entropy bound. The entropy comparison uses a fixed time interval of length one, regardless of volume.

Start X at stationarity \(\mu_{\boldsymbol T}\), \(Y_0\) with law \(\rho_{\boldsymbol T}\), using the coupling from §3 for their initial random states and independent future Brownian increments. Let \(\eta_q(t)\) on [0,1] be the cubic Hermite polynomial (coordinatewise) satisfying
\[
 \eta_q(0)=Y_{q,0}-X_{q,0},\quad
 \dot\eta_q(0)=Y_{p,0}-X_{p,0},\quad
 \eta_q(1)=\dot\eta_q(1)=0 .
\tag{16}
\]
Put \(\eta_p=\dot\eta_q\) and \(Y_t=X_t+(\eta_q(t),\eta_p(t))\). These polynomial coefficients are linear in the initial difference; hence
\[
 \sup_{0\le t\le1}(\|\eta_q(t)\|^2+\|\eta_p(t)\|^2+
                  \|\dot\eta_p(t)\|^2)
       \le C\|Y_0-X_0\|^2 .
\tag{17}
\]
The constructed Y follows the reference equation (10) with an additional progressively measurable momentum forcing
\[
 c_t=F(X_{q,t})-\bar F(Y_{q,t})+\gamma\eta_p(t)+\dot\eta_p(t) .
\tag{18}
\]
Indeed the q equation has the correct velocity because \(\dot\eta_q=\eta_p\); the p equation follows by adding the derivative to X's equation. Write \(F(X)-\bar F(Y)=b(X)+\bar F(X)-\bar F(Y)\), and use the uniform Lipschitz bound of \(\bar F\), (17), (13) for stationary X, and the initial coupling cost. Since every \(T_x\ge T_->0\), for the diagonal noise coefficient \(\sigma_x=\sqrt{2\gamma T_x}\),
\[
 E_P\int_0^1\|\sigma^{-1}c_t\|^2dt\le C D(\boldsymbol T).
\tag{19}
\]
By construction \(Y_1=X_1\), whose law is \(\mu_{\boldsymbol T}\). 

Here is the entropy argument for this controlled process, including removal of any hidden Novikov requirement. Write \(\zeta_t=\sigma^{-1}c_t\) and stop the control when its accumulated squared norm first reaches M. Define \(Y^M\) to agree with Y until that stop and afterwards follow the uncontrolled auxiliary dynamics with the same Brownian noise, from the state at the stop. Under P it solves the reference SDE with the stopped progressive control \(\sigma\zeta_t1_{t<\tau_M}\). The exponential martingale
\[
 \frac{dQ_M}{dP}=\exp\left(-\int_0^1 1_{t<\tau_M}\zeta_t\cdot dB_t
                 -\tfrac12\int_0^1 1_{t<\tau_M}\|\zeta_t\|^2dt\right)
\]
has expectation one by Novikov since the energy is bounded by M. It has conditional expectation one also given the initial pair (the same bound permits the conditional martingale argument), so under \(Q_M\) the initial Y marginal is still \(\rho_{\boldsymbol T}\). Girsanov makes \(Y^M\) an uncontrolled solution of (10) under \(Q_M\), with terminal law \(\rho_{\boldsymbol T}\) by invariance. The entropy on the underlying probability space in the relevant direction is
\[
 H(P\mid Q_M)=\tfrac12 E_P\int_0^1 1_{t<\tau_M}\|\zeta_t\|^2dt;
\]
the stopped stochastic integral has mean zero. Entropy contraction under the terminal-value map gives
\(H(\mathcal L_P(Y_1^M)\mid\rho_{\boldsymbol T})\le H(P\mid Q_M)\).
By (19) the accumulated control energy is almost surely finite, so \(Y^M_1=Y_1\) for all sufficiently large M along each path. Lower semicontinuity of relative entropy under weak limit then proves
\[
 H(\mu_{\boldsymbol T}\mid\rho_{\boldsymbol T})\le C D(\boldsymbol T).
\tag{20}
\]
The argument is a finite-time controlled coupling of the standard entropy-cost/log-Harnack type, but with its cost estimated from the gradient force difference. In particular no exponential moment of the untruncated control was assumed.

The identical argument in the reverse direction starts X with the stationary reference law, \(Y_0\) with the actual stationary law, using the same initial coupling with roles reversed. Construct the same Hermite interpolation to meet X at time one, but now Y follows the actual equation with added momentum control \(\bar F(X)-F(Y)+\gamma\eta_p+\dot\eta_p\). Its expected energy has the same bound because \(F\) is uniformly Lipschitz and the force error along reference X is bounded by (13). Changing measure yields the uncontrolled actual terminal law \(\mu_{\boldsymbol T}\) and again gives the appropriate entropy direction:
\[
 H(\rho_{\boldsymbol T}\mid\mu_{\boldsymbol T})\le C D(\boldsymbol T).
\tag{21}
\]
This finishes (6), including mutual absolute continuity whenever the gradient energy is finite (as it is in each finite system). The coupling by change of measure is classical, e.g. [6]; the explicit control above gives its volume-independent quantitative cost without requiring an additional general theorem.

## 5. Uniform local concentration in the actual process

For the sharp lower dimension claims we need a uniform spatial covariance estimate under the heterogeneous actual stationary law, not just equilibrium. The strong-friction argument of [3] supplies it directly; we spell out the finite-noise approximation.

Use a graph cylinder distance \(d_N(x,y)\), with nearest-neighbor structure and periodic distances transversely. For any site y, the diagonal weights \(D_y^\pm(x)=e^{\pm \xi d_N(x,y)}\) applied to both r,u coordinates preserve a strictly positive contraction rate in (14), for some fixed \(\xi>0\) uniformly in N and temperature profile. This is the conjugation estimate of [3, §2]: the Hessian is nearest-neighbor and has uniformly bounded row/column sums, so conjugating by weights changes its Euclidean operator norm by \(O(e^\xi-1)\), which is absorbed by the strict margin \(a_0\). For the actual drift applied to the state itself (not a difference) use that its force vanishes at zero by evenness. The decaying weight has noise covariance trace bounded by \(C\sum_x e^{-2\xi d_N(x,y)}\le C\), uniformly in N, and at most that operator norm. The dissipative Itô inequality for every integer k,
\[
 \frac{d}{dt}E|D_y^-z_t|^{2k}\le
       -c_k E|D_y^-z_t|^{2k}+C_k E|D_y^-z_t|^{2k-2},
\tag{22}
\]
for zero initial state gives uniform local moments at all sites, all times, and at stationarity by the pullback construction. More explicitly the covariance rate in the Itô correction is bounded by C, the quadratic drift derivative is strictly negative, and Young's inequality turns the lower moment into half the negative term plus a constant. Stopping to justify the moment calculation and then Fatou removes localization. This also proves (13) under the actual law.

Realize the stationary process using the two-sided Brownian pullback from zero at time minus-infinity, as in [3]. For an oriented bond e and integer radius \(M\ge1\), approximate \(j_e(0)\) by \(j_e^{(M)}(0)\), computed by starting the actual finite drift at zero at time \(-M\) and running to zero using only the Brownian noises at sites at distance at most M from e; all other noise inputs are set to zero, but the drift is unchanged. The finite-time path is measurable only in those Brownian paths on the prescribed window. At endpoints of e the following bound holds for every fixed finite p:
\[
 \|j_e(0)-j_e^{(M)}(0)\|_{L^p}\le C_p e^{-cM}.
\tag{23}
\]
For the initialization error first keep all noises and compare the stationary state at \(-M\) to zero in the decaying weighted norm centered at an endpoint; its uniform moments follow from (22), and contraction gives exponential reduction to time zero. Next compare the two zero-start solutions with all versus restricted noises. Their state difference solves the same segment-Hessian stable equation, with additive noise only on removed sites. The decaying weighted covariance trace for that noise is \(\le C e^{-c'M}\), since the number of sites at radius r has a fixed polynomial bound; its operator norm is at most the trace. Applying the same Itô moment estimate as in (22) to the difference, with this smaller covariance and zero start, bounds its weighted L^p norm by \(C_p e^{-c''M}\). Current j_e is a local product of a linear momentum and a Lipschitz force of at most linear growth. Hölder with the uniform coordinate moments proves (23). The same proof works for every e, including bonds near the fixed boundaries.

If two bonds e,f are distant, choose \(M=\lfloor d_N(e,f)/3\rfloor\) (reduce by a fixed constant for very small distances), so their radius-M noise sets are disjoint. Their truncated currents are then independent; the deterministic drift outside these noise sets does not use other independent randomness, since the entire initial condition is zero. By (23) and Cauchy–Schwarz, using uniform second moments of currents,
\[
 |\operatorname{Cov}_{\mu_{\boldsymbol T}}(j_e,j_f)|
                 \le C e^{-c d_N(e,f)} .
\tag{24}
\]
The finitely many nearby distances are covered by the moment bound. Uniformly bounded graph degree and the polynomial growth of cylinder balls imply uniform absolute row and column sums of this covariance kernel. For any deterministic real bond vector h, Schur's inequality then gives
\[
 \operatorname{Var}_{\mu_{\boldsymbol T}}
       \left(\sum_e h_e j_e\right)\le C\sum_e h_e^2 .
\tag{25}
\]
This argument establishes heterogeneous stationary spatial concentration, rather than transferring equilibrium covariance without justification.

## 6. Local Gibbs exponential moment and the sharp entropy lower bound

Take \(Y=\sum_e g_e j_e\) with g the inverse-temperature gradient in (5). Under \(\rho_{\boldsymbol T}\), its mean is zero since the momenta are independent centered Gaussians. Conditional on q it is a Gaussian linear form in the momenta. By the bounded-degree and \(V'\) Lipschitz estimates, its conditional variance is at most
\(C\sum_e g_e^2(q_y-q_x)^2=C\|D_g q\|^2\),
where \((D_g q)_e=g_e(q_y-q_x)\) is the weighted incidence matrix. Thus
\[
 E_{\rho_{\boldsymbol T}}e^{\theta Y}\le
       E_{\rho_{\boldsymbol T}}e^{C\theta^2\|D_g q\|^2}.
\tag{26}
\]
We show that this estimate has the correct volume scale, not a bound growing with \(\|q\|^2\) indiscriminately. The centered position Gibbs law with potential (4) has Hessian bounded below by \(m_\beta I>0\). For any vector v, its linear exponential tilt preserves this Hessian bound. Applying the Brascamp–Lieb variance inequality to the tilted law yields that the second derivative in t of \(\log E e^{t v\cdot q}\) is at most \(\|v\|^2/m_\beta\). Its first derivative at zero is zero by evenness. Finite exponential integrals follow from strong convexity. Integrating twice gives
\[
 E e^{v\cdot q}\le \exp(\|v\|^2/(2m_\beta)).
\tag{27}
\]
Introduce a standard Gaussian vector Z in bond dimension, independently of q. The elementary Gaussian transform and (27) give
\[
 \begin{split}
 E e^{C\theta^2\|D_g q\|^2}
 &=E_Z E_q e^{\sqrt{2C}\theta Z^\top D_g q}\\
 &\le E_Z e^{C'\theta^2\|D_g^\top Z\|^2}.
 \end{split}
\tag{28}
\]
The positive matrix \(D_g D_g^\top\) has trace \(2\sum_e g_e^2=2D(\boldsymbol T)\), and operator norm at most \(C \max_e g_e^2\) by bounded degree and \(|q_y-q_x|^2\le2(q_x^2+q_y^2)\). The latter is uniformly bounded for all profiles in the compact temperature box. Therefore for sufficiently small fixed \(|\theta|\le\theta_0\), independent of N and profile, the Gaussian determinant on the right of (28) is finite and
\[
 \log E_{\rho_{\boldsymbol T}} e^{\theta Y}
       \le C''\theta^2 D(\boldsymbol T).
\tag{29}
\]
For completeness use the eigenvalue representation
\(-\frac12\sum_j\log(1-2C'\theta^2\lambda_j)\), where the eigenvalues are nonnegative and all \(2C'\theta^2\lambda_j\le1/2\); bound each term by a constant times \(\theta^2\lambda_j\) and sum the trace. This proves (29) even if the number of bonds grows, and conditionally also gives the simpler variance bound \(\operatorname{Var}_{\rho}Y\le C D(\boldsymbol T)\).

On the self-consistent layer profiles of [3], all transverse gradients g vanish, and the common longitudinal mean current per bond is \(J_N\). Each of the \(L-1\) bond layers has \(L^{d-1}\) parallel bonds. Telescoping the inverse-temperature gradient thus yields
\[
 E_{\mu_N}Y=J_N L^{d-1}(\beta_r-\beta_l)
                    \ge c\delta^2 L^{d-2},\qquad
 |E_{\mu_N}Y|\le C\delta^2 L^{d-2},
\quad
 D(\boldsymbol T^{(N)})\le C\delta^2 L^{d-2}.
\tag{30}
\]
Here \(\beta_r-\beta_l=\delta/(T_l T_r)\) is positive and comparable to δ uniformly in the compact interval, and (7) controls the current and individual gradient. Constants absorb \(L/(L-1)\) for N≥1. The relative entropy variational bound, using the exponential test \(\theta Y\), is
\[
 H(\mu_N\mid\rho_N)\ge \theta E_{\mu_N}Y
                         -\log E_{\rho_N}e^{\theta Y}.
\tag{31}
\]
The test is integrable under \(\mu_N\) by local moments, and (29) proves exponential integrability under \(\rho_N\); (31) follows from the usual entropy inequality or its bounded-test truncation. Apply (29),(30). For \(\theta>0\) sufficiently small fixed, the linear positive term dominates the quadratic upper correction, giving \(H(\mu_N\mid\rho_N)\ge c'\delta^2 L^{d-2}\). The upper bound comes from (6),(30), proving (8). This lower bound is not an assertion that entropy is exactly equal to the stationary physical entropy-production rate; it uses that rate's weighted-current mean as a distinguishing statistic.

## 7. Total variation in the three regimes

Write \(m_N=E_{\mu_N}Y\), so \(E_{\rho_N}Y=0\) and (30) bounds m_N above and below. Equations (25) and (26), or directly the conditional variance estimate and the reference coordinate moments, give
\[
 \operatorname{Var}_{\mu_N}Y+\operatorname{Var}_{\rho_N}Y
       \le C D(\boldsymbol T^{(N)})
       \le C\delta^2 L^{d-2}.
\tag{32}
\]
In dimension one, Pinsker and (8) yield the first line (9). In dimension at least three, the event \(Y>m_N/2\) is likely under \(\mu_N\) and unlikely under \(\rho_N\). Indeed the sum of their two error probabilities is bounded by
\[
 4[\operatorname{Var}_{\mu_N}Y+\operatorname{Var}_{\rho_N}Y]/m_N^2
                       \le C/(\delta^2 L^{d-2})
\]
by Chebyshev, proving the lower distance tending to one. This is an actual total variation separation despite any given fixed local window having an equilibrium limit.

For d=2, (30),(32) give \(m_N\ge c_0\delta^2\) and second moments \(E_{\mu_N}Y^2+E_{\rho_N}Y^2\le C(\delta^2+\delta^4)\), uniformly in N. To obtain a bounded distinguishing test, let \(\phi_M(y)=\max(-M,\min(y,M))\). Its expectation differs from that of y under either law by at most \(E Y^2/M\). Choose a fixed M sufficiently large, independently of N and for \(0<\delta\le\delta_0\), so the total truncation error is at most \(c_0\delta^2/2\). Therefore the difference of the two \(\phi_M\) expectations is at least \(c_0\delta^2/2\). Since \(|\phi_M|\le M\), this proves a lower bound \(c'\delta^2>0\) on the total variation distance. The upper bound \(C\delta\) follows again by Pinsker from (8). Shrinking the already uniform \(\delta_0\) if necessary makes this upper bound strictly less than one. This proves the critical nontrivial regime as stated, without asserting an exact limiting constant or a complete statistical experiment limit in d=2.

## References and scope

[1] F. Bonetto, J. L. Lebowitz, J. Lukkarinen and S. Olla, *Heat conduction and entropy production in anharmonic crystals with self-consistent stochastic reservoirs*, J. Stat. Phys. 134 (2009), 1097–1119, arXiv:0809.0953v2, https://arxiv.org/pdf/0809.0953v2. Actual local energy/current and reservoir model.

[2] B. Stone, *Linear-response Fourier law for uniformly convex anharmonic crystals with self-consistent reservoirs*, 1 January 2027, https://github.com/blakestone-x/math/blob/c808375f1fbc133c1c7a56d52d0c74baef7c2a50/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-UniformlyConvexAnharmonicSelfConsistentReservoirs-ExactLinearResponseFourierLimit-20270101/paper.md. Exact equilibrium coercivity and Green–Kubo limit.

[3] B. Stone, *Nonlinear Fourier law at fixed small bias for uniformly convex anharmonic crystals with self-consistent reservoirs*, 1 January 2027. https://github.com/blakestone-x/math/blob/283a84e4b7ed348323c06114e384844cc388ced5/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-StrongFrictionAnharmonicSelfConsistentReservoirs-FixedSmallBiasNonlinearFourierLaw-20270101/paper.md. Its strong-friction contraction and heterogeneous local moment estimates, branch gradient and current bounds, and local finite-window equilibrium theorem are used here explicitly.

[4] F. Bonetto, J. L. Lebowitz and J. Lukkarinen, *Fourier's law for a harmonic crystal with self-consistent stochastic reservoirs*, J. Stat. Phys. 116 (2004), 783–813, https://arxiv.org/abs/math-ph/0307035. Classical harmonic local equilibrium and conductivity antecedent.

[5] H. J. Brascamp and E. H. Lieb, *On extensions of the Brunn–Minkowski and Prékopa–Leindler theorems, including inequalities for log concave functions, and with an application to the diffusion equation*, J. Funct. Anal. 22 (1976), 366–389. Classical strongly log-concave variance bound, including its application to the linear tilts in (27).

[6] F.-Y. Wang, *Harnack inequalities for stochastic partial differential equations*, SpringerBriefs in Mathematics (2013), DOI 10.1007/978-1-4614-7934-5. Classical entropy-cost coupling by change of measure; the finite-energy control and exact model-dependent error are derived in this paper.

The theorem concerns global entropy and total variation on a cylinder whose every site has its own Langevin reservoir. The reference local Gibbs law is precisely (3), not a global equilibrium at an average temperature, a mixture over different profiles, or a law chosen after optimizing the entropy. The comparison bound is valid for arbitrary profiles in the stated box; the lower bound and dimension phase apply only to the small fixed-bias self-consistent branch already constructed. The result neither claims a local-equilibrium failure in dimensions d≥2 nor covers unpinned, nonconvex or boundary-only Hamiltonian models. Prior/current targeted source searches found the classical harmonic local-window equilibrium and other nonequilibrium models' local Gibbs approaches, but no exact global entropy-gradient bound and dimension-sharp separation in this anharmonic self-consistent model. This is a scoped priority check; the general coupling and entropy methods are antecedents.
