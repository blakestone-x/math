# Finite-second-moment empty-start solution of Zwart's Problem 1: uniform state-space collapse for arbitrary symmetric queues

Status: independently internally audited research manuscript; neither externally peer reviewed nor formally verified. Priority remains provisional. Source: B. Zwart, Conjectures on symmetric queues in heavy traffic, Queueing Systems 100 (2022), 369–371, DOI 10.1007/s11134-022-09746-x, arXiv:2202.02366v1, https://arxiv.org/pdf/2202.02366 ; author institutional copy https://ir.cwi.nl/pub/31575/31575.pdf . Problem 1 requests the process limit under finite service-time second moment for general symmetric service disciplines. The discussion identifies state-space collapse as the potential mechanism and proposes the phase-type special case as a first step. The intended empty-start diffusion (explicit in the source's discussion of marginal convergence) is fully resolved by the theorem below. No claim is made for Problem 2 (infinite variance) or arbitrary ill-prepared initial conditions.

## 1. Theorem and model

Let S be independent, identically distributed service requirements, independent of a rate lambda_r Poisson arrival stream. Assume m=E S is strictly positive and finite, E S² is finite. Work is measured in units of service time, so the total server rate is one whenever the system is nonempty. Let m_e=E S²/(2m). For each positive queue size n and each ordered position i, let gamma(n,i)>=0, sum_i gamma(n,i)=1. At an arrival to n customers the new customer inserts at position i with probability gamma(n+1,i); the previous customers at positions >=i move up one. At a departure the remaining positions are compressed. At size n the remaining services decrease at their respective rates gamma(n,i). Insertion choices are sampled independently of service and arrival marks conditional on queue size. This is exactly the source's symmetric discipline. The proof even permits the arrays to depend on r, but this extra uniformity is not necessary for the source.

Let Q_r(t) denote the number of customers and W_r(t) the total remaining workload, with both initially zero. Suppose lambda_r ->1/m and r(1-lambda_r m)->theta in R. Then, for every finite T,

    sup_{0<=t<=T} | W_r(r² t)/r - m_e Q_r(r² t)/r | -> 0 in probability.     (1)

Consequently Q_r(r² .)/r converges weakly in the Skorokhod J1 space on compact time intervals to a reflected Brownian motion started at zero, with drift -theta/m_e and variance rate E S²/(m m_e²)=2/m_e. In particular the limit does not depend on the discipline gamma.

We first assume S>0 almost surely. If P(S=0)>0, its arrivals depart instantly, leave the existing order unchanged, and spend no service time, hence may be removed by independent thinning. The positive conditional service law has mean m/P(S>0) and second moment E S²/P(S>0), preserving rho=lambda m, m_e, and the limiting compound-Poisson variance rate. This proves the same statement for S>=0 with the natural post-event convention. A finite number of arrivals on a bounded interval and at most initial count plus arrivals departures make the model nonexplosive.

## 2. The single stationary input: classical product form

Choose the auxiliary stable rates lambda'_r=(1-1/r)/m for r>1. The corresponding equilibrium queue has
    P(Q=n)=(1-rho')rho'^n,  rho'=1-1/r,
and conditional on Q=n the ordered remaining service requirements R_1,...,R_n are independent copies of the equilibrium residual R, with
    q(x)=P(R>x)=E[(S-x)_+]/m,
    E R=m_e.
This is the classical symmetric-queue product form of F.P. Kelly, Reversibility and Stochastic Networks (Wiley, 1979), section 3.3, Theorem 3.10 and Eq. (3.19), p.78–79, author's copy https://www.statslab.cam.ac.uk/~fpk1/BOOKS/book/ch3.pdf#page=22 . The reversed process property identifies attained and remaining work; the displayed stationary joint density gives independent pairs of size-biased service and uniform attained service, yielding the residual law above. Kelly's exercises 6–7 (p.81, https://www.statslab.cam.ac.uk/~fpk1/BOOKS/book/ch3.pdf#page=25) explicitly record the residual mean and workload geometric-sum law. This stationary input is valid for arbitrary S, not just densities or phase-type S. The equilibrium initial state can be chosen independent of the future Poisson marks and insertion randomization. The product law also follows by stationary generator integration by parts: the residual density is P(S>x)/m, whose distributional derivative is -F(dx)/m. The drift in position i has coefficient -gamma(n,i); the boundary flux at zero matches the departure state and the interior term matches the arrival insertion gamma(n,i) from size n-1, since pi_n/m=lambda' pi_(n-1). This is not a new stationary-law claim. In particular E Q=r-1 and E W=m_e(r-1).

We prove a stationary path estimate with auxiliary rates first. Write Q,W and R_i for their stationary versions and H=T r², with fixed finite T. The only needed facts about path dynamics are:
(a) Q can increase only by arrivals, each by one;
(b) residuals of existing customers never increase;
(c) W decreases at rate one while nonempty;
(d) for fixed K, W_K=sum_i min(R_i,K) decreases between arrivals at total rate at most one, and an arrival adds at most K.
These hold even if some gamma(n,i) vanish and even if several jobs complete simultaneously.

## 3. Uniform tightness of the stationary queue length

The stationary W(0)/r is tight by its expectation. The work-conserving workload is the reflection at zero of W(0)+A_S(t)-t, where A_S is the cumulative compound-Poisson service input. The classical finite-variance functional central limit theorem for marked Poisson processes, together with lambda'_r m=1-1/r and continuity of the one-dimensional Skorokhod reflection map, implies tightness of sup_{0<=t<=H} W(t)/r. Indeed the centered input divided by r and run over time r² converges to Brownian motion with variance rate E S²/m. This version of the FCLT follows directly from the iid Donsker theorem plus independent Poisson random time change and the usual Poisson CLT.

At any deterministic time the product law gives W as a sum of n iid residuals given Q=n. Choose u>0 sufficiently small so that b=e^{u m_e/2} E exp(-uR)<1, possible because the right derivative of this expression at zero is -m_e/2. Therefore
    P(W <= (m_e/2)Q, Q>=Cr) <= b^{Cr}
for any C>0, by the exponential Markov bound conditional on Q. No second moment of R is used.

Given zeta>0, choose K_0 with limsup P(sup W>K_0 r)<zeta. Take C sufficiently large that C>2 K_0/m_e and C exceeds twice an eventual upper bound on lambda'_r plus one. At deterministic grid times j r in [0,H] (including the endpoint), on sup W<=K_0r a count at least Cr would imply the preceding lower-tail event. The union over O_T(r) grid times has probability o(1). For t between grid points s and s+r, Q(t)<=Q(s)+A(s,s+r), where A counts arrivals. Poisson means are at most lambda_max r and the probability that any of O(r) such increments exceeds Cr is o(1), by exponential Chernoff bounds. Thus limsup P(sup Q>2Cr)<zeta. Relabeling the constant proves
    sup_{0<=t<=H} Q(t)/r is tight.                                      (2)
The argument does not presume the conclusion of state-space collapse.

## 4. The key finite-mean residual tail estimate on the entire diffusion time interval

We show
    lim_{K->infty} limsup_{r->infty}
    P(sup_{t<=H}(W(t)-W_K(t))/r>delta)=0                                (3)
for every delta>0. This is the step that avoids imposing a third or fourth service moment.

Fix a count cap C, write M_r=ceil(Cr), and define N_x(t)=#{i:R_i(t)>x} for x>0. It cannot increase between arrivals, and an increase at an arrival is possible only when its independent service mark S>x, in which case the increase is at most one. At a stationary deterministic time, conditional on Q=n, N_x is a Binomial(n,q(x)) variable. Hence for any real b>=0, the event that N_x(t)>b at some t<=H while Q(s)<=Cr for all s<=H is contained in either an initial exceedance with Q(0)<=M_r or a marked arrival crossing the level from a pre-state with N_x>=floor(b), Q<=M_r. Count these witnesses by expectation (the arrival process is marked Poisson, and the pre-state is predictable, independent of the fresh mark). The stationary pre-state distribution at a deterministic time is the stationary state law because there is no jump at a fixed time except on a null event; equivalently use the compensator and stationarity almost everywhere. Therefore, with X~Binomial(M_r,q(x)),
    P(sup N_x>b, sup Q<=Cr)
       <= P(X>b)+lambda'_r H P(S>x) P(X>=floor(b)).                    (4)
No conditioning on Qsup is involved in the expectation; the cap is only required of each witnessing pre-state. A simultaneous departure cannot create an upward crossing.

Take K>0 fixed and r>2K. Define dyadic x_l=r 2^{-l} for l=0,...,L=floor(log_2(r/K)), so K<=x_L<2K. Fix epsilon>0 and set mu_l=M_r q(x_l),
    s_l=epsilon 2^l/(l+1)^2,   b_l=2 mu_l+s_l.
For all sufficiently large l (depending on epsilon), s_l>=2, and floor(b_l)>=mu_l+s_l/2. The finite residual mean implies q(x)<=m_e/x, hence mu_l<= (C+1)m_e 2^l for large r. For a binomial with mean mu_l, the standard Bernstein-Chernoff bound yields
    P(X>=floor(b_l)) <= exp(-s_l²/[8(mu_l+s_l/6)])
                     <= exp(-c 2^l/(l+1)^4),                         (5)
for c>0 depending only on C, epsilon and m_e; the same bound holds for P(X>b_l). Also lambda'_r H P(S>x_l) <= lambda_max T E S² 4^l, via second-moment Markov. Thus for l>=l_0 the sum of (4) over l<=L is at most the tail of the convergent series
    sum_l (1+lambda_max T E S² 4^l) exp(-c 2^l/(l+1)^4).
Its tail vanishes as l_0 tends to infinity, uniformly in r and K.

For each fixed l, a stronger estimate follows simply by counting all initial residuals and arrivals capable of ever making N_{x_l} nonzero. Since E R<infty, x q(x)->0 (because xP(R>x)<=E[R 1_{R>x}]->0). Since E S²<infty, x²P(S>x)->0. Hence
    P(sup N_{x_l}>=1) <= (r-1)q(x_l)+lambda'_r H P(S>x_l) ->0          (6)
for every fixed l. In particular no residual exceeds r=x_0 anywhere in the interval, with probability tending to one. Combining (5) and (6), first keeping l_0 fixed as r grows and then increasing it, gives
    P(sup Q<=Cr and (some sup N_{x_l}>b_l or sup N_r>=1)) ->0.         (7)
Here the probability in (7) refers to l from 1 to L. The l=0 bound is (6).

On the good event in (7) together with the count cap, every remaining service above 2K lies in at least one of the disjoint bins (x_l,x_{l-1}], 1<=l<=L, and the number in that bin is at most N_{x_l}. Each such residual is at most 2x_l, so uniformly in time
    (W-W_(2K))/r <= (1/r) sum_i R_i 1_{R_i>2K}
         <= (1/r) sum_{l=1}^L 2x_l N_{x_l}
         <= (4M_r/r) sum_{l=1}^L x_l q(x_l)
             +2epsilon sum_{l=1}^L (l+1)^(-2).                        (8)
The last inequality follows by substituting 2mu_l+s_l. The intervals [x_l/2,x_l] are disjoint up to endpoints and lie above K/2, so monotonicity of q implies
    sum_{l=1}^L x_l q(x_l) <= 2 integral_{K/2}^infty q(x) dx.
The integral tends to zero by finite E R. Given delta,zeta>0, first choose C by (2) so the exceptional count-cap probability has limsup <=zeta. Choose epsilon sufficiently small and then K sufficiently large that the deterministic bound (8) is <delta for all sufficiently large r (M_r/r<=C+1). For these fixed C,epsilon,K the bad event in (7) vanishes. Therefore limsup probability of exceeding delta is <=zeta for this K and all larger K (monotonicity). As zeta is arbitrary this proves (3). This proof uses no moment of R beyond its mean; its two distinct tail facts are precisely E R<infty and E S²<infty.

## 5. Truncated uniform collapse by a two-sided deterministic interpolation

For fixed K>0 let m_K=E min(R,K). At deterministic times, conditional on Q=n<=M_r, the summands of W_K are independent bounded variables in [0,K] of mean m_K. For every eta>0, Hoeffding's inequality gives
    P(|W_K-m_K Q|>eta r, Q<=Cr)
       <= 2 exp(-2 eta² r²/(M_r K²)).
When Q=0 the event is impossible. For any fixed mesh delta r, O_T(r/delta+1) grid points suffice to cover [0,H], so the union of the deterministic-time exceptions tends to zero.

It is important that an arbitrary discipline can cause numerous departures in a short time. Do not bound departure counts by a Poisson process. Instead put D(t)=m_K Q(t)-W_K(t). For s<=t,
    Q(t)<=Q(s)+A(s,t),   W_K(t)>=W_K(s)-(t-s).
The second inequality uses total processing capacity one and the fact that min(R,K) is 1-Lipschitz nondecreasing in R; a residual is zero at departure so removing it cannot cause a discontinuous drop. Thus
    D(t)<=D(s)+m_K A(s,t)+(t-s).
Taking u>=t gives likewise
    D(t)>=D(u)-m_K A(t,u)-(u-t).
For successive grid points s<=t<=u of spacing at most delta r, both errors are bounded by m_K A(s,u)+delta r. Poisson Chernoff and a union bound show that for any fixed delta>0, eventually all interval arrival counts are <= B delta r with probability tending to one, for fixed B>lambda_max (rounding can be absorbed). Taking delta sufficiently small for the desired tolerance, the left grid controls the positive deviations and the right grid controls the negative deviations. On the event count cap and all grid deviations <=eta r, this proves uniform truncated collapse (with limsup error at most the count-cap exceptional probability). Letting C grow in (2),
    sup_{t<=H}|W_K(t)-m_K Q(t)|/r ->0 in probability.                    (9)
This proof needs no continuity of the service allocations and no upper bound on the number of completions.

Finally,
    |W-m_e Q| <= |W_K-m_K Q| + (W-W_K)+(m_e-m_K)Q .
Use (9), (3) and (2), with m_K increasing to m_e. We have proved (1) for the auxiliary stationary queue.

## 6. Transfer from stationarity to the empty initial state

For the auxiliary rate, choose a fixed K_0 sufficiently large that P(W(0)<=K_0r)>=1/2 for all large r, using the stationary expectation. With any fixed T_0>0 the unreflected future input netput Z_r=A_S(T_0r²)-T_0r², divided by r, converges in law to a Gaussian of mean -T_0 and strictly positive variance T_0 E S²/m. Therefore P(Z_r<-(K_0+1)r) has positive liminf. The future Poisson marks are independent of W(0). On the intersection of these two events, the reflected workload must have hit zero by time T_0r²: otherwise the workload equals W(0)+netput throughout before the end and would be negative at the endpoint. The netput paths have only upward jumps and downward continuous movement, so reaching zero indeed produces the empty queue under S>0. Thus with tau its first empty hitting time (zero if initially empty),
    liminf P(tau<=T_0r²) >= c_0>0. 
At the stopping time tau the full state is empty, and the future Poisson service marks and insertion randomization regenerate by the strong Markov property. The stationary path bad event up to (T+T_0)r² contains the event that tau<=T_0r² and that a fresh empty-start system fails the collapse estimate in its next Tr² units. Consequently
    P_empty(bad up to Tr²) <=
    P_stationary(bad up to (T+T_0)r²)/P_stationary(tau<=T_0r²) ->0 .
This is a constant-probability regeneration transfer, not a rare-conditioning step. It works for any fixed symmetric discipline and uniformly for arrays depending on r, since all estimates and the denominator use only the product law and service input.

## 7. Transfer from the stable auxiliary arrival rates to any heavy-traffic sequence

Even when theta<=0, the auxiliary empty-start estimate extends by a finite-window change of Poisson measure. Write H=Tr² and lambda=lambda_r, lambda'=lambda'_r. Both positive eventually; lambda-lambda'=O(1/r). On marked arrival paths up to H the likelihood of the target relative to the auxiliary law is
    L_r = exp(-(lambda-lambda')H)(lambda/lambda')^{A(H)} .
The service marks' law and the independent uniforms for insertion are identical under both; the likelihood on this augmented space is the same L_r. The empty-start system path is a measurable deterministic function of these inputs. Direct application of the Poisson probability generating function gives
    E_{lambda'} L_r² = exp(H (lambda-lambda')²/lambda'),
bounded for each T. Hence every auxiliary probability tending to zero on the finite time horizon still tends to zero under the target law by Cauchy-Schwarz. This proves (1) for all theta in R; no stability assumption on the target rates.

## 8. Identification of the limit

For the target work-conserving queue starting empty, the reflected workload representation holds exactly. The marked-Poisson FCLT gives
    (A_S(r²t)-r²t)/r => sqrt(E S²/m) B(t)-theta t .
For completeness, split into the centered iid service partial sums over A(r²t) arrivals and the term m(A(r²t)-lambda_r r²t); the first independent sequence satisfies Donsker and the second is the centered Poisson FCLT. The random time change A(r²t)/r² tends uniformly on compact intervals to t/m. Joint convergence of the independent service and count primitives and the continuous random time-change theorem yield the stated variance (Var S + m²)/m. The deterministic drift follows from r(1-lambda_r m)->theta. Reflection is Lipschitz in the uniform norm on compact intervals and is J1-continuous at continuous paths, so W_r(r² .)/r converges to a reflected Brownian motion with that variance and drift -theta. By (1), the queue length converges to this same process divided by m_e. Scalar division commutes with reflection, giving the desired drift and variance rates. This answers Problem 1 in its empty-start setting with no further moment restriction. Q and W joint process convergence is also immediate. The stationary version of (1) has already been proved, but arbitrary nonempty initial-state limits are not asserted: they require appropriate initial collapse and an initial workload limit.

## 9. Scope, proof audit targets and prior status

The mathematical advantage is the monotone residual tail-count witness bound (4). It lets long residuals be controlled on O(r²) times by the combination of a stationary residual tail and the rate of only those fresh arrivals large enough to cross the threshold. The dyadic weights make the full finite-second-moment assumption suffice. Together with the one-sided interpolation from both grid endpoints, this replaces the need for discipline-specific fluid equations. Neither regeneration nor likelihood transfer assumes a positive target drift.

Internal independent audit checked: (i) product-form source and remaining-service law; (ii) exact crossing bound for arbitrary gamma and possible coincident departure; (iii) binomial dyadic estimates and order of quantifiers in (3); (iv) truncated interpolation signs; (v) uniform stationary hitting lower bound, strong Markov; (vi) likelihood second moment and diffusion parameters. No numerical proof or simulation is substituted.

Prior: Direct primary text checked 2026-12-26. The source credits LCFS and processor-sharing special cases, including earlier process-limit work and pointwise invariant marginals. Kelly's product law is expressly credited. Conventional indexed searches for exact title, source ID, symmetric queue process limit, state-space collapse and heavy traffic returned the 2022 question and related discipline-specific works; no identical general finite-second-moment proof was identified. Specialist prior art not exhaustively checked; no first-priority or external acceptance claim. This candidate is not a claim about infinite-variance Problem 2, generalized renewal arrivals, load-dependent capacity, or arbitrary initial conditions.
