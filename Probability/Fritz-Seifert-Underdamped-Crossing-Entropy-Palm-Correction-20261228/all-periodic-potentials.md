# Periodic-potential underdamped diffusion: exact Palm correction and sharp spatially resolved crossing-frequency divergence

Two independent internal mathematical/source audits passed; priority provisional. Mathematical stochastic model, not an experimental claim.

## 1. Source, previous result and precise extension

Fritz–Seifert [arXiv:2603.05170v2](https://arxiv.org/html/2603.05170v2), PRE 114, 034109 (2026), DOI 10.1103/zj2b-w93z, Eq. (18) proves a crossing-frequency entropy lower bound for overdamped dynamics; Section V proposes studying the approach for underdamped systems. Meyberg–Degünther–Seifert [arXiv:2402.18155v1](https://arxiv.org/html/2402.18155v1) concluding paragraph already forewarns a non-Markovian sign-only milestone obstruction in underdamped dynamics. The separately frozen free-particle manuscript `frozen manuscript` proves explicit unbounded error, exact correction and fine-mesh coefficient for constant force on a free ring. Here we prove the corresponding general theorem for every smooth periodic potential on that ring, including genuine spatial inhomogeneity, with explicit Gaussian density/log control. Same source program, not a separate named open-question claim. Related underdamped estimator DOI10.1088/1751-8121/acdf98 uses a different no-momentum-flip convention; distinguished in audit. Classical kinetic Gaussian kernel estimates, Girsanov, Rice/coarea, odd-variable reversibility, and relative entropy lsc are known tools, not new. Direct source latest and prior gates performed in the parent; follow-up conventional search for underdamped periodic-potential crossing Palm entropy correction found related odd-variable inference and 2024 qualitative warning but no matching exact formula. No complete historical priority assertion.

## 2. Theorem

Let L>0, U a smooth L-periodic real function, f real, and X on R/LZ. The dimensionless underdamped diffusion is
    dX=V dt,    dV=[f-U'(X)-V]dt+sqrt(2)dB.                  (1)
Physical reversal sends (x,v) to (x,-v). It has unique stationary probability density rho(x,v), positive smooth, normalized against dx dv. For all x,v there are model-dependent constants c,C>0 such that
    c exp[-C(1+v²)] <= rho(x,v) <= C exp[-c v²].             (2)
In particular the log-ratio rho(x,v)/rho(x,-v) is absolutely bounded by C'(1+v²).

Write sigma=f E_rho[V] for its finite stationary path entropy-production rate. At mesh delta=L/N (N>=3), observe every crossing of sections x_j=j delta mod L, j=0,...,N-1; record section, sign of V and inter-crossing duration. Define pair-intensity KL B_N exactly as in the free-particle parent. Let
    c(x)=integral_R |v| rho(x,v) log[rho(x,v)/rho(x,-v)] dv,
    C_N=sum_j c(x_j).
Then c(x) is continuous nonnegative; and the full phase-marked excursion-pair intensity M_N satisfies the exact identity
    D(M_N||M_N^R)=sigma+C_N.                                (3)
Therefore B_N<=sigma+C_N, and subtracting C_N gives a valid lower bound when the crossing-velocity parity correction is accessible. More importantly, for the original uncorrected estimator,
    delta B_N -> integral_0^L c(x) dx.                       (4)
This limiting coefficient is strictly positive for every f!=0, for every smooth periodic U. Hence arbitrary improvement of section resolution makes the naive Eq. (18) transfer overestimate finite true entropy production without bound. At f=0 both the true entropy and B_N vanish for all N. The dense result keeps spatial section labels; no equality of the leading coefficient after discarding the spatial labels is asserted in the inhomogeneous case.

The correction in (3) is determined by *crossing* intensity, whose local velocity weighting is |v|rho(x,v), not the ordinary time-stationary velocity law.

## 3. Stationarity, smooth density and elementary Gaussian bounds

Put F(x)=f-U'(x), a bounded periodic smooth force, with bounded derivative. Strong existence and Feller property follow from globally Lipschitz drift on the lifted phase space. Starting v=0, the variation-of-constants formula gives
    V_t= integral_0^t exp[-(t-s)]F(X_s)ds + sqrt(2) integral_0^t exp[-(t-s)]dB_s .
The first term uniformly bounded by ||F||∞, the second a centered Gaussian of variance <=1 (independence not needed). For every eta<1/2, sup_t E exp(eta V_t²)<∞, by the usual small slack in (a+b)^2. Compact position and these bounds make Cesaro occupation laws tight. Feller/Krylov–Bogoliubov gives a stationary probability mu with the same exponential velocity moment bound by Fatou. The kinetic Hörmander bracket condition is immediate from the noise direction partial_v and its commutator with v partial_x+(F-v)partial_v, which generates partial_x. Hence the transition law and stationary density are smooth (stationary distribution solves the hypoelliptic adjoint equation). Positivity and uniqueness can also be seen directly from the kernel lower bound below; smooth strong Feller plus everywhere positive transition density implies at most one invariant probability, or use uniqueness of ergodic invariant measures under mutual absolute continuity of all transition laws. The resulting stationary process is ergodic.

We give the density estimates to avoid relying on an unstated stationary tail or on a bounded log-ratio hypothesis. In the following, small fixed t>0 will be chosen depending on F; write s for time in [0,t] and use a lift of position. Under reference F=0, endpoints (D,V_t)=(X_t-X_0,V_t) from (x,u) have Gaussian mean (a_t u,b_t u), a_t=1-exp(-t), b_t=exp(-t), nonsingular covariance entries of orders t³,t²,t, respectively. Indeed
    V_s=e^-s u+sqrt(2) integral_0^s e^{-(s-r)}dB_r,
    D=a_t u+sqrt(2) integral_0^t (1-e^{-(t-r)})dB_r.
The covariance scaled by diag(t^-3/2,t^-1/2) tends to the fixed positive definite covariance of (sqrt(2) integral_0^1 (1-r)dB_r, sqrt(2)B_1). Its eigenvalues are bounded above and below for sufficiently small t. Write D'=D-a_tu, v'=v-b_tu. The Gaussian kernel k_t^0 is bounded above by
    C_t exp[-c_0(D'^2/t³+v'^2/t)]
and below by C_t' exp[-C_0(D'^2/t³+v'^2/t)]. Constants c_0,C_0 uniform for small t, C_t,C_t' positive normalization constants.

Condition on both endpoints under this reference Gaussian law. The velocity bridge has mean m(s) and centered Gaussian G_s whose covariance is independent of the endpoints. Gaussian regression and the scaled covariance bound give
    |m(s)| <= C (|u|+|v'|+|D'|/t),      Var G_s<=2t.
For clarity the covariance of V_s's noise with D's noise is O(t²), and with V_t's noise O(t); multiplication by scaled inverse covariance gives coefficient O(1/t) on D' and O(1) on v', uniformly for 0<=s<=t. Thus integral m(s)^2 ds <= C[t u²+t v²+D'^2/t]. For any fixed K and sufficiently small t,
    E exp(K integral_0^t G_s² ds)
       <= (1/t) integral_0^t E exp(K t G_s²) ds <=2,
by Jensen and the elementary Gaussian square moment generating function. This proves
    E exp(K integral V_s² ds) <= 2 exp(C_K[t(u²+v²)+D'^2/t])
possibly decreasing the small-time range.

For drift F vs reference zero, Girsanov likelihood over fixed time t has
    log L=(1/2) integral F(X_s)(dV_s+V_s ds) -(1/4) integral F(X_s)^2 ds.
Because X has finite variation and F is smooth, integration by parts gives
    integral F(X)dV = F(X_t)v-F(x)u - integral F'(X_s)V_s² ds.
In particular
    |log L| <= C[|u|+|v|+t+integral_0^t V_s² ds]
where C depends only on force and derivative (absorbing |V|<=1+V²). Conditional Gaussian bridge expectation yields the driven transition kernel on the lift as k_t^0 E[L|D,v]. Its upper bound, using the preceding exponential estimate and t small enough to absorb C D'^2/t into c_0 D'^2/t³, is
    C_t exp[-c_1 D'^2/t³-c_1(v-b_tu)^2/t
             +C_1 t(u²+v²)+C_1(|u|+|v|+t)].               (5)
The lower bound by Jensen E L>=exp(E log L), and the bridge squared-moment bound, gives for bounded u and bounded D a lower estimate c_t exp[-C_t(1+v²)]. (All constants may depend on t, but finite.) These estimates hold first almost everywhere for conditional Gaussian endpoints, then for smooth transition density by continuity; wrapping to the ring sums over lifted displacements D=y-x+k L. The sum of the Gaussian D' factor in (5) is bounded uniformly in its translate. A single lift with |D|<=L/2 gives the required lower estimate uniformly for x,y and bounded u.

Fix eta in (0,1/2) for the stationary velocity moment. Choose t sufficiently small that C_1 t<eta/32, and absorb the linear terms in (5) by another eta/32 times (u²+v²) plus constant. The exponent after wrapping is bounded by
    -c_1(v-b_tu)^2/t + (eta/16)(u²+v²)+C_t.
Using v²<= 2(v-b_tu)^2+2u², for small enough t this is <= -eta v²/8 + eta u² + C_t. Integrate against mu, which has finite exponential eta velocity moment, to get the stationary Gaussian upper bound. Integrating the kernel lower bound over any compact u-range with positive mu mass gives the stationary Gaussian lower bound. Smooth stationary density then obeys these inequalities pointwise. In particular absolute log-ratio bounds and all needed weighted velocity integrals follow. These are standard types of kinetic kernel bounds; the explicit proof here is for bounded smooth force on the ring only.

## 4. Crossing point process: exact intensity and no critical tangencies

The stationary position marginal has bounded density by (2). For any fixed section, probability of a time in a compact interval with X=section and V=0 is zero. One elementary Bulinskaya proof: on the event that the modulus of continuity of V over mesh h is at most epsilon, a putative such time has nearest mesh position within epsilon h of the section. Uniform bounded density of stationary X and union over O(T/h) mesh times bounds probability by C(T+1)epsilon. Continuity of V makes the complement probability vanish as h->0 for fixed epsilon; then send epsilon->0. Thus all crossings transverse and finitely many on compacts (an accumulation implies a critical tangency). Apply over countably many compact intervals and sections.

The mean crossing intensity with velocity mark b is the kinetic flux formula
    nu_j(b)=integral |v| rho(x_j,v) b(v) dv.               (6)
For completeness the usual Rice formula can be proved here by elementary dyadic approximation. On a finite interval lift X to R. The number of crossings of the periodic copies of x_j detected from the two endpoints of each dyadic subinterval equals the absolute change of the integer strip index floor((X-x_j)/L). Summing over finer dyadic subdivisions is monotone by triangle inequality, and tends almost surely to the exact number because the true crossings are finite, isolated, transverse, and endpoints do not coincide with sections almost surely. (On a sufficiently fine grid, each actual crossing lies in its own subinterval and is detected.) The Markov increment from initial x,v over a step h has
    |X_h-x-vh| <= C h²(1+|v|)+C h sup_{s<=h}|B_s|=:E_h(v,B)
by variation-of-constants and integration by parts in the OU Brownian convolution. The right side is independent of initial x, and B is independent of the stationary initial state. Compared with straight ballistic endpoint x+vh, a change in integer strip-index difference can occur only for each lattice point between x+vh−E_h and x+vh+E_h. Integrating over one full period in initial x, for any fixed v,B the total count of such lattice locations integrated in x is at most 2 E_h (for one section) by periodicity. The uniform Gaussian upper bound for rho makes the error in expected detected count <=C integral e^{-cv²} E E_h(v,B) dv=O(h^1.5). The ballistic endpoint expected count divided by h tends to integral |v|rho(x_j,v) dv, by continuity and dominated convergence (uniform upper bound C e^{-cv²}|v| after integration in x). Therefore stationarity and monotone convergence yield E exact crossing count over T = T nu_j(1). This establishes integrability without assuming it to justify the Rice formula.

For a bounded continuous velocity test b, use the detected count on each small interval multiplied by b(V at its left endpoint). Pathwise convergence to the weighted crossing sum follows by continuity and finite number of crossings; dominated by ||b|| times the integrable exact crossing count, so expectation converges. Repeating the ballistic computation with mark b(v) gives (6). Bounded Borel tests follow by measure identity; positive and negative direction tests are included. This establishes also the signs and full Palm initial velocity distribution. It is stationary, finite, positive, and the strong Markov argument at successive crossing times as in the parent gives the stopped-segment conditional law from the marked initial phase. Both starting and ending phase marginals of pair intensity are the same flux measure, by stationarity/mass transport. Ergodicity and positive intensity give successive crossing times finite in both directions almost surely; the empirical intensity agrees with the stationary intensity. Relative entropy can be defined for pair-duration measures whether or not one explicitly chooses a density, and the data-processing proof applies unchanged.

## 5. Exact entropy and local correction

Let reference equilibrium be the same model but f=0, with Gibbs density rho_0(x,v)=Z^-1 exp[-U(x)-v²/2]. Its Hamiltonian streaming part v partial_x−U' partial_v is skew-adjoint under Gibbs and changes sign under velocity parity, while OU dissipative part is self-adjoint and parity invariant. Hence its stationary path law is invariant under physical reversal, and the full stationary consecutive-crossing segment intensity M_{N,0} is invariant under reversal. Put ell=log(rho/rho_0). It has absolute at most C(1+v²) by (2).

Against this reference and conditional on the same marked initial phase, the constant added drive f has likelihood over time t
    log L_t=(f/2)[v_t-v_0+integral_0^t U'(X_s)ds+Delta X]−f²t/4.
This is the constant drift-change Girsanov formula. It holds for the stopped next-crossing segment on {tau<=K} by finite-time optional stopping; send K to infinity using increasing union of segment measures as in the free parent. The ratio of starting crossing intensities is rho/rho_0 since both contain the same |v| factor. Therefore
    log(dM_{N,f}/dM_{N,f}^R)
      = f Delta X + ell(x_0,v_0)−ell(x_1,−v_1).             (7)
The integral of U' is parity-even, as is v_1−v_0 under reversal, so cancels exactly; lifted displacement reverses sign. The same identity for full fixed-time stationary trajectory has endpoint ell terms with no flux factor. Their expectations are finite and bounded uniformly in T by stationarity and Gaussian log bounds, so expected log reversal density/T tends to sigma=f E V. This verifies the path convention rather than relying on a separate dissipation formula.

Over complete consecutive-crossing segments, lifted displacements telescope with endpoint discrepancy bounded by 2delta; hence their intensity integral is E V. The identical endpoint phase marginals from (6), and rho_0(x,v)=rho_0(x,-v), give
    integral [ell(x_0,v_0)−ell(x_1,−v_1)] dM_{N,f}
      = sum_j integral |v|rho(x_j,v) log[rho(x_j,v)/rho(x_j,-v)]dv
      = C_N.
Integrating (7) proves (3), with all terms integrable by (2). Coarsening to section/sign/duration commutes with reversal, so the log-sum inequality gives B_N<=sigma+C_N. Nonnegativity and continuity of c(x) follow from equal masses of the two mirrored local flux measures and Gaussian domination/positivity. If its spatial integral vanishes, continuity and KL equality imply rho(x,v)=rho(x,-v) everywhere (first for almost every v, then continuity). In that case the stationary Fokker–Planck equation separates under v parity:
    even: partial_v(v rho+partial_v rho)=0;
    odd: -v partial_x rho-F(x) partial_v rho=0.
The even equation and Gaussian decay force rho(x,v)=a(x)e^-v²/2, since integrating in v yields a constant velocity current and an even rho gives an odd velocity current, necessarily zero. Substituting into odd part gives a'(x)=F(x)a(x). Positivity and periodicity require integral_0^L F dx=fL=0. Hence for every f!=0 the spatial coefficient is strictly positive, without assuming a sign or explicit value of the stationary mean velocity.

## 6. Sharp fine-resolution coefficient

Let r_N=sum_j integral |v|rho(x_j,v)dv. Then delta r_N->r=E|V|>0, by Riemann sums, as does delta C_N->C=integral c(x)dx. The Palm initial phase probability mu_N has weights |v|rho(x_j,v)dv/r_N at x_j. It converges weakly on ring times R to the probability mu(dx,dv)=|v|rho(x,v)dx dv/r. Indeed continuous x-dependence, Gaussian domination, and Riemann sums give convergence for every bounded continuous test (truncate velocities on compact first). Uniform high and low speed tail control follows as well; in particular mu_N(|v|<epsilon)=O(epsilon²) and high speeds have Gaussian tails.

Retain starting and ending spatial positions, signs, and scaled duration tau/delta; these are exactly the original observations after invertible re-encoding for each fixed N. Under Palm initial data, for |v| between any fixed positive bounds a,b, the future velocity remains within o_P(1) of v on times of order delta, uniformly over starting x. To see this, the explicit OU variation formula bounds the deterministic drift by C_{a,b} times the horizon and the random deviation by C sup Brownian magnitude, which tends to zero in probability. On this event it keeps sign and stays bounded away from zero; by time 2delta/a it crosses the adjacent section before any return to the starting section. The displacement equals sign(v)delta, endpoint sign equals initial sign, and tau/delta differs from 1/|v| by o_P(1) uniformly. The near-zero and large-velocity exceptional masses can be made arbitrarily small uniformly in N. Thus the observed probability laws q_N converge weakly to
    (X,X,sign V,sign V,1/|V|), (X,V)~mu.
Reversal (swap spatial endpoints and signs, flip both signs, preserve scaled time) is continuous, so q_N^R converges to the reversed limit. The limiting map is a measurable bijection on v!=0 to its image, under which reversal corresponds to (x,v)->(x,-v). Joint lower semicontinuity of relative entropy yields
    liminf D(q_N||q_N^R) >= D(mu||mu^R)=C/r.
The equal-mass pair estimator is exactly r_N D(q_N||q_N^R). Multiplying by delta gives liminf delta B_N>=C, while (3) and delta C_N->C give matching limsup. This proves (4) for every smooth periodic U, with no unproved time-uniform L likelihood or crossing approximation assumption.

## 7. Limits of the result

The proof treats fixed temperature, mass and friction (scaled to one), one-dimensional ring with arbitrary smooth periodic potential and constant drive, stationary law and spatially resolved crossing sign and duration. It neither asserts a generic underdamped impossibility theorem for all corrected estimators, nor extends the overdamped theorem by ignoring velocity parity. The full phase correction and dense divergence mechanism are mathematically exact; all Gaussian tail constants are model dependent. No practical sensor validation or device claim.
