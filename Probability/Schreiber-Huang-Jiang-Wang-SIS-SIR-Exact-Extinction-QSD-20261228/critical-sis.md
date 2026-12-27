# Critical-window discrete-time SIS: exact QSD and intrinsic extinction scaling

Two independent internal mathematical audits passed for this companion to the source-specific SIS/SIR subcritical and SIS supercritical manuscript (26113B SHA256 373072c6cb795b2bd5b169d0a183b436539363f2886d94e9b046eb392a8513b5). Same model, no extra named solve. Priority remains provisional; no external acceptance. Mathematical epidemic model only.

## 1. Statement and prior

Source: Schreiber–Huang–Jiang–Wang, SIAM J. Appl. Math. 81 (2021), 2195–2217, DOI10.1137/20M1339015, arXiv:2005.08312, [published author PDF](https://schreiber.faculty.ucdavis.edu/wp-content/uploads/sites/568/2021/10/20m1339015.pdf), Eq (3.1) p2198. Theorem 3.2 treats fraction-scale limit at critical alpha=1 and exponential/subcritical mean bounds off critical. This companion addresses the natural missing critical count and lifetime scale, with tuning through its square-root window, not a separate source conjecture claim.

Let mu_N,gamma_N≥0, beta_N>0 converge to finite mu,gamma,beta with mu+gamma>0 and beta>0. Define q_N=e^{-mu_N}, a_N=e^{-mu_N-gamma_N}, b_N=q_N beta_N, alpha_N=a_N+b_N, limits q,a,b. Assume
$$\sqrt N(\alpha_N-1)\to\theta\in\mathbb R.$$
Hence a+b=1 with 0<a<1 and b>0. Let I_k be the actual source infected count with transition
$$I'\mid I=i\ \sim{\rm Bin}(i,a_N)+{\rm Bin}(N-i,q_N(1-e^{-\beta_N i/N}))$$
(independent summands). Let lambda_N be its finite positive-state killed transition spectral radius, pi_N its Perron QSD, tau_N first hitting zero. Write m_N=sqrt N (abbreviated m), and constants
$$\kappa=b+q\beta^2/2>0,\qquad v=a(1-a)+b>0.$$

For initial counts i_N/m→y≥0, the process I_floor(mt)/m converges in D([0,T]) for each T to the logistic Feller diffusion on [0,infinity), absorbed at 0,
$$dY_t=(\theta Y_t-\kappa Y_t^2)dt+\sqrt{vY_t}\,dB_t,\qquad Y_0=y.$$
Let nu_theta be its unique QSD and Lambda_theta>0 its exponential killing parameter. Then
$$\pi_N\circ(i\mapsto i/m)^{-1}\Rightarrow\nu_\theta,\qquad
m(1-\lambda_N)\longrightarrow\Lambda_\theta,\qquad
\frac{E_{\pi_N}\tau_N}{m}\longrightarrow\Lambda_\theta^{-1}.$$
All positive count moments at scale m converge. Under pi_N, tau_N/m⇒Exp(Lambda_theta), with all positive moments. This follows from exact finite geometric lifetime, not an arbitrary-start exponential law. In particular fixed source critical alpha=1 gives theta=0. No SIR critical or wider parameter scaling asserted.

Prior: Dolgoarshinnykh–Lalley (Critical Scaling for the Simple SIS Stochastic Epidemic, arXiv:math/0512252, [primary](https://arxiv.org/abs/math/0512252)) gives the critical SIS Feller/logistic diffusion scaling for its continuous-time simple epidemic; diffusion methodology itself is not claimed new. Nåsell, On the quasi-stationary distribution of the stochastic logistic epidemic, Math. Biosci. (1999), gives critical-window approximations in the continuous-time SIS birth-death model. Cattiaux–Collet–Lambert–Martínez–Méléard–San Martín, Quasi-stationary distributions and diffusion models in population dynamics, Ann. Probab. 37 (2009), 1926–1969, DOI10.1214/09-AOP451, [arXiv:math/0703781](https://arxiv.org/pdf/math/0703781), Theorem 8.2 and its condition (HH), §7 Theorem 7.3, already give existence, positive spectral exponent, and unique QSD attracting all initial laws for logistic Feller diffusion with quadratic negative drift at infinity. The present proposed result is the exact QSD/eigenvalue limit for the source's discrete-time binomial chain and the actual discrete-model coefficients. Conventional current search for Schreiber–Huang–Jiang–Wang critical-window QSD recovered the source and those adjacent continuous-time references, not this exact result; prior provisional. Classical martingale diffusion approximation, branching survival bound and diffusion QSD theorem are explicitly credited.

## 2. Diffusion approximation on finite windows

Put X_N(t)=I_floor(mt)/m. For i=m y with y in a fixed compact, write M_N(i)=E[I'|i] and V_N(i)=Var(I'|i). Taylor expansion uniformly on compact y gives
$$M_N(i)=\alpha_N i-(b_N+q_N\beta_N^2/2)i^2/N+O(i^3/N^2),$$
$$V_N(i)=i[a_N(1-a_N)+b_N]+O(i^2/N).$$
Thus with Delta=(I'-i)/m and the time step 1/m,
$$m E[\Delta|y]\to\theta y-\kappa y^2,\qquad
m E[\Delta^2|y]\to v y$$
uniformly on compact y. The squared conditional mean increment contributes only O(1/m) to the latter. For fourth moment, a sum of independent centered Bernoulli variables with variance O(m) has fourth moment O(m+m²) (expand the fourth power, only individual fourth powers and distinct pair variances survive). The conditional mean difference M_N(i)-i is O(1) for compact y, hence E[(I'-i)^4|i]=O(m²) uniformly there. Consequently for every eta>0
$$m E[\Delta^2 {\bf1}_{|\Delta|>\eta}\mid y]\le \eta^{-2}m E[\Delta^4\mid y]=O_\eta(m^{-1})\to0.$$
On compact y the third absolute moment term in the rescaled generator tends to zero by Hölder and the fourth moment. For bounded C³ smooth tests (extended on R if convenient), Taylor yields locally uniform generator convergence to drift (theta y−kappa y²) times first derivative plus (v y/2) times second derivative.

Compact containment: for all i, M_N(i)≤alpha_N i≤(1+C/m)i for fixed C and large N, since 1−e^-u≤u. Therefore (1+C/m)^−k I_k/m is a nonnegative supermartingale. For any finite T and bounded initial scaled mean, Doob's maximal inequality gives
$$P(\sup_{t\le T}X_N(t)>K)\le e^{CT+o(1)} E X_N(0)/K.$$
For arbitrary initial laws tight in scaled counts, first truncate initial values and condition, yielding the same compact-containment property.

For clarity the standard stopped martingale-problem argument applies as follows. Stop at first exceedance of a fixed K. While pre-step values are ≤K, the conditional mean increments are ≤C_K/m in absolute value and conditional centered variances ≤C_K/m; after stopping increments vanish. For a discrete stopping time and interval of at most m h+2 steps, the accumulated drift has absolute size O_K(h+1/m); the stopped centered martingale increment has second moment O_K(h+1/m) by conditional orthogonality, valid also for the overshooting step. These bounds give the Aldous tightness condition. The fourth-moment bound and union over O(m) steps imply maximum jump up to the stopped horizon tends to zero in probability; indeed probability of any jump >eta is ≤C_K T/(m eta^4). Together with compact containment this gives continuous subsequential limits. The discrete generator martingale tested against local smooth functions, stopped on compacts, passes to the corresponding continuous martingale problem by local generator convergence and bounded stopped integrands (or the standard localized martingale-problem convergence theorem). Localization levels can be chosen as continuity levels of the limit running maximum; compact containment removes them. The limiting SDE has a unique nonnegative nonexplosive solution: square-root coefficient satisfies the one-dimensional Yamada–Watanabe uniqueness condition locally, drift is locally Lipschitz, zero absorbed, and upper linear drift gives the expectation and nonexplosion bound by localization. Weak solutions via the martingale problem, or standard one-dimensional SDE existence, yield uniqueness in law. This proves finite-window convergence for deterministic convergent scaled starts. It also holds for arbitrary random scaled starts with tight weak limit, by conditioning on initial state and using uniformity over convergent sequences in each compact (equivalently the same martingale argument after initial truncation).

## 3. Uniform small-start survival control

For the finite source chain there is a stochastic domination in infected counts by a Galton–Watson process with offspring law Bernoulli(a_N)+Poisson(b_N). For a given i, couple each of the N-i susceptible Bernoulli infections to the indicator of a Poisson variable with mean q_N beta_N i/N, because
$$1-q_N+q_N e^{-u}\ge e^{-q_N u}$$
by convexity, so q_N(1-e^{-u})≤1-e^{-q_Nu}. Thus the susceptible infection sum is dominated by Poisson(q_N beta_N i)=Poisson(b_N i), after adding independent Poisson variables for the missing i slots if needed. Retained infected binomial agrees with the branching Bernoulli offspring. The branching transition is stochastically monotone in its current integer count, so conditional stepwise quantile coupling gives domination for all times, without requiring finite SIS transition monotonicity.

Let s_{N,k} be survival to generation k from one ancestor in the dominating branching process. Its offspring pgf is phi_N(s)=(1-a_N+a_N s) exp(b_N(s-1)); mean alpha_N≤1+C/m. On s∈[0,1], its second derivative is uniformly bounded below by some c_0>0 for large N, since a_N stays below one, b_N bounded below positive, and all parameters bounded. Thus
$$s_{N,k+1}\le\alpha_N s_{N,k}-c_1 s_{N,k}^2$$
with fixed c_1>0 sufficiently small. Reciprocate using 1/(1-u)≥1+u:
$$s_{N,k+1}^{-1}\ge \alpha_N^{-1}s_{N,k}^{-1}+c_1/\alpha_N^2.$$
Take k=floor(mt) for fixed t>0. The sum of alpha_N^{-j}, j≤k, is bounded below by constant_t m since alpha_N=1+O(1/m). Therefore s_{N,k}≤C_t/m, and survival from i ancestors ≤i s_{N,k} by independent branching lineages. We obtain
$$P_i(\tau_N>\lfloor mt\rfloor)\le\min(1,C_t i/m) \tag{S}$$
uniformly i,N sufficiently large. The same holds if the number of steps is ≥mt/2 by monotonicity, with adjusted constant. This quantitative estimate is essential because the absorption indicator is discontinuous at zero.

## 4. Perron eigenvalue close to one

We require a lower bound of scale 1/m. Fix a compact interval J=[1,2], and integer t_N=floor(m)≥1. The diffusion from any y∈J has positive probability, uniformly over y∈J, to be in (1.25,1.75) at time 1 while staying within (0.5,3). One direct verification is to apply the square-root transform U=2sqrt(Y/v) on (0.5,3), obtaining unit-noise Brownian SDE with smooth bounded drift up to exit. Brownian paths started in transformed J have uniformly positive probability to stay in transformed (0.5,3) and end in transformed subinterval (1.25,1.75) in unit time, by positive killed Brownian kernel and compactness. Bounded drift Girsanov (extend the drift boundedly outside, with exit times unchanged until exit) and Cauchy–Schwarz on inverse density give a uniform positive lower bound for the diffusion event. In particular its endpoint probability in the interior of J is uniformly bounded below.

Diffusion convergence from each convergent sequence i_N/m∈J implies, by compactness and open-interval portmanteau, a uniform lower bound c>0 for P_i(I_{t_N}/m∈J), all lattice i/m∈J and large N. Since positive terminal infected count means no earlier extinction, this is a killed transition probability. Let Q_N be killed matrix, v_N indicator of lattice J. The inequality Q_N^{t_N} v_N≥c v_N holds everywhere (outside J RHS zero). Iterate or use the nonnegative spectral radius formula to get lambda_N^{t_N}≥c. Consequently
$$0\le1-\lambda_N\le C/m.$$
This does not yet give an upper bound away from zero on the rescaled killing exponent; that follows below from the limiting QSD.

## 5. Uniform QSD scaled moments

The finite-chain conditional mean has the global bound
$$M_N(i)\le \alpha_N i-b_N i^2/N\le (1+C/m)i-c i^2/N,$$
where c>0 may be chosen smaller than both inf b_N and 1/2. For p=1 the QSD mean identity (test vanishes at extinction) and previous eigenvalue bound give
$$c E_{\pi_N} I^2/N\le(\alpha_N-\lambda_N)E_{\pi_N}I\le C' E_{\pi_N}I/m,$$
hence E I²≤C'' m E I and Jensen gives E I=O(m), E I²=O(m²).

For integer p≥2, factorial-moment expansion for Bernoulli sums gives E (I')^p≤M_N(i)^p+C_p(1+i^{p-1}). Put u=1+C/m, w=c i/N≤c. Since 0≤w≤u, (u−w)^p≤u^p−u^{p-1}w. With u^p≤1+C_p'/m we obtain
$$ E[(I')^p|i]\le(1+C'_p/m)i^p-c_p i^{p+1}/N+C_p(1+i^{p-1})$$
for some c_p>0 independent of N. The QSD identity then yields
$$E_{\pi_N} I^{p+1}\le C_p''[m E_{\pi_N} I^p+N(1+E_{\pi_N}I^{p-1})].$$
Divide by m^{p+1} and use N=m², proving by induction bounded moments of all orders under scaled QSD. In particular the scaled distributions are tight and every positive real moment uniformly integrable (take a larger integer moment).

## 6. Limiting QSD and exact Perron exponent

Take any subsequence along which scaled pi_N converges weakly to a probability pi on [0,infinity), and m(1−lambda_N)→Lambda∈[0,infinity), possible by §§4–5. With initial law pi_N, finite-window process convergence yields limiting logistic diffusion with initial law pi. For each fixed t>0 the finite extinction survival probability equals lambda_N^{floor(mt)}→e^{-Lambda t}, by QSD.

We must rule out an atom of pi at zero; ordinary weak convergence alone would not do this. Use the survival bound (S) at remaining time t/2 from the midpoint. For any eta>0,
$$P_{\pi_N}(\tau_N>\lfloor mt\rfloor)\le
 P_{\pi_N}(X_N(t/2)>\eta)+C_t\eta.$$
Integer rounding changes remaining time by at most one step, covered by (S) with a smaller positive time parameter. By portmanteau,
$$e^{-\Lambda t}\le P_\pi(Y_{t/2}\ge\eta)+C_t\eta.$$
Let eta↓0 through positive values, using sets [eta,infinity) increasing to (0,infinity), then t↓0. For y=0 the diffusion is absorbed, and for y>0 continuity keeps it positive for a pathwise positive initial duration, so P_pi(Y_{t/2}>0)→pi((0,infinity)). The left side tends to one. Hence pi({0})=0. This reasoning needs no assertion that all hitting-time distributions are continuous.

For any bounded continuous f on [0,infinity) vanishing at zero, the finite QSD identity is
$$E_{\pi_N} f(X_N(t))=\lambda_N^{\lfloor mt\rfloor}E_{\pi_N} f(X_N(0)).$$
By full-process convergence (continuous limit), taking limits gives
$$ E_{\pi} f(Y_t)=e^{-\Lambda t}\int f\,d\pi.$$
Tests of compact support in (0,infinity) determine finite measures there; using f(0)=0 these identities say that the killed diffusion semigroup sends pi to e^{-Lambda t}pi. Since pi is a probability on positive states, it is a QSD at killing exponent Lambda. We have neither passed a discontinuous survival indicator improperly nor assumed the no-atom statement.

Now invoke Cattiaux et al. (2009) Theorem 8.2, whose growth h(y)=theta y−kappa y² is C¹, h(0)=0, satisfies their (HH): h(y)/sqrt y→−infinity and y h'(y)/h(y)²→0. In addition ∫^infinity dy/(-h(y))<infinity, giving uniqueness/attraction for arbitrary positive initial laws (their Theorem 7.3 and §8 proof; logistic case explicitly included). The volatility coefficient v>0 is precisely their generalized Feller parameter. Their theorem identifies the unique positive killing exponent Lambda_theta and QSD nu_theta, with eventual absorption a.s. Thus every subsequential pair is (nu_theta,Lambda_theta), proving full convergence. Uniform higher moments from §5 give all positive scaled moments. Since finite QSD lifetime is geometric with parameter 1−lambda_N, its rescaled survival tends to e^{-Lambda_theta t}; positivity of Lambda_theta gives geometric tail uniform on this scale for large N and hence all positive lifetime moments. Exact intrinsic mean gives the asserted mean constant.

This completes the critical-window theorem. The limiting QSD existence/uniqueness and general diffusion machinery are classical prior. The finite-chain Perron estimate, count moments and absorption-sensitive passage to QSD are the actual model-specific content. No claim of critical law for SIR, no full fixed-time extinction from arbitrary start claimed (though diffusion approximation itself holds).
