# Critical-window SIR: fast removed class and exact QSD/lifetime scaling

Two-internal-audit companion in the same Schreiber–Huang–Jiang–Wang program, no extra named solve. It depends on the exact critical SIS editorial manuscript 15577B SHA256 93d70392d7d9400cd733cc922b24b9e604b2f0caf6f73260718576637762f133 frozen manuscript for its shared diffusion/QSD tools and subcritical/supercritical manuscript 26113B SHA256 373072c6cb795b2bd5b169d0a183b436539363f2886d94e9b046eb392a8513b5 for the source model. Both independent mathematical audits passed; priority provisional. Pure mathematical model, no medical or empirical prediction.

## 1. Statement; source and prior distinctions

Published source DOI10.1137/20M1339015, SIAM J. Appl. Math. 81 (2021) 2195–2217, [author PDF Eq(5.1) p2202](https://schreiber.faculty.ucdavis.edu/wp-content/uploads/sites/568/2021/10/20m1339015.pdf#page=8), SIR with mortality/replenishment. Use parameters mu_N,gamma_N≥0, beta_N>0 converging to finite limits mu>0, gamma≥0, beta>0, and define
$$q_N=e^{-\mu_N},\ a_N=e^{-\mu_N-\gamma_N},\ c_N=q_N-a_N,\ b_N=q_N\beta_N,\ \alpha_N=a_N+b_N,$$
limits q,a,c,b with q<1. Assume m_N=sqrt N, m_N(alpha_N−1)→theta∈R. Hence a+b=1, 0<a<1, b>0. Set
$$h_N=\frac{c_N}{1-q_N},\quad h=\frac{c}{1-q},\quad
\kappa_{\rm SIR}=b(1+h)+q\beta^2/2,\qquad v=a(1-a)+b.$$
Both kappa_SIR and v positive.

Let (I_k,R_k) be actual infected and removed counts, with susceptible count N−I−R. Conditional on (i,r), N−i−r susceptibles each become infected independently with probability B_N(i/N)=q_N(1−e^{−beta_N i/N}); each of the i infected independently survives as infected with probability a_N, becomes removed with probability c_N, or dies/is replaced by susceptible with probability 1−q_N; each of r removed survives with probability q_N. All individual choices independent; categories within infected individual mutually exclusive. Infection extinction time tau_N first I=0. Let pi_N be any Perron probability QSD of the killed finite transition matrix at spectral radius lambda_N. The proof permits gamma_N=0 (reducible situation); the earlier criticism of positive mass in every state remains.

**Theorem.** For deterministic initial i_N/m_N→y≥0, r_N/m_N bounded, the infected path I_floor(m_N t)/m_N converges in D([0,T]) to
$$dY_t=(\theta Y_t-\kappa_{\rm SIR}Y_t^2)dt+\sqrt{vY_t}\,dB_t,$$
absorbed at zero. For every fixed t>0,
$$\frac{R_{\lfloor m_Nt\rfloor}-h_N I_{\lfloor m_Nt\rfloor}}{m_N}\to0\quad\hbox{in probability}.$$
These results hold also for tight random initial scaled count pairs with infected marginal converging, as made precise below. No continuous R path convergence through zero time unless its initial mismatch vanishes.

Let nu and Lambda>0 be the unique QSD and exponential killing parameter of this logistic Feller diffusion. Then under pi_N the scaled pairs (I/m_N,R/m_N) converge in law and all positive mixed moments to (Y,hY), Y∼nu, and
$$m_N(1-\lambda_N)\to\Lambda,\qquad E_{\pi_N}\tau_N/m_N\to1/\Lambda.$$
The rescaled QSD lifetime has Exp(Lambda) limit with all positive moments. At exactly critical alpha=1 this is theta=0. No zero-mortality SIR regime: q<1 is essential for fast-class relaxation; if mu_N tends to zero with N then a different time-scale analysis is needed.

Prior: source SIR Eq(5.1), Theorem 5.2 gives fraction QSD bounds away from critical, and §6 the subcritical mean conjecture. The separate critical SIS editorial credits Dolgoarshinnykh–Lalley arXiv:math/0512252 continuous-time SIS diffusion, Nåsell continuous-time critical-window QSD approximation, and demographic SI/SIS/SIR/SIRS QSD/lifetime approximations Math Biosci179 (2002)1–19 DOI10.1016/S0025-5564(02)00098-6 and TPB67 (2005)203–216 DOI10.1016/j.tpb.2005.01.002, and Cattiaux et al. (2009) unique logistic Feller QSD, arXiv:math/0703781 Theorem 8.2 with (HH) and integrable inverse quadratic drift. Classical epidemic diffusion/fast-variable elimination and martingale problem methods are prior, not claimed new. The distinctive theorem here is the simultaneous critical scaling for the source's exact discrete-time demographic SIR model, including microscopic QSD and Perron killing constant, explicit adjustment kappa_SIR from the fast removed class. This note inherits preliminary priority screening of same source program; exact SIR-critical specialist prior is provisional and should be checked before release.

## 2. Uniform bounds and fast averaging for finite observation windows

Write m=sqrt N, Y=i/m,Z=r/m. Conditional infected mean is
$$M_N(i,r)=a_N i+(N-i-r)B_N(i/N).$$
Globally M_N≤alpha_N i≤(1+C/m)i. On compact scaled pair sets, Taylor expansion gives
$$M_N(i,r)-i=\theta_N Y-(b_N+q_N\beta_N^2/2)Y^2-b_N YZ+o(1),\qquad \theta_N=m(\alpha_N-1)\to\theta,$$
uniformly on each compact with i+r≤N. Infected variance cond. state is i a_N(1-a_N)+(N-i-r)B_N(i/N)(1-B_N(i/N)), equal to m[a_N(1-a_N)+b_N]Y+O(1) on compacts. The infected conditional fourth moment of I'−i is O(m²) there by the same centered independent-Bernoulli expansion as in SIS. Removed mean is q_N r+c_N i, removed variance≤q_N r+c_N i. Infected and removed increments need not be conditionally independent (an infected individual cannot enter both categories), but their variance/covariance bounds below require only variance sums.

Compact containment for I/m follows exactly as in critical SIS §2 from the nonnegative supermartingale (1+C/m)^−k I_k/m, so for deterministic bounded initial scaled count its running supremum on [0,T] is tight. For R/m, first restrict to I≤K m, and choose M large enough that all considered initial r≤M m and q_N M+c_N K≤M−eta for fixed eta>0 uniformly large N, possible since q<1. While both bounds hold, E R'≤(M−eta)m. R' is a sum of independent Bernoullis involving at most (K+M)m individuals, so Hoeffding bounds P(R'>M m)≤exp(-c m) uniformly there. Union over at most floor(Tm)+1 steps, conditional on histories before first exits, gives a negligible extra probability of R-bound failure before I exceeds K m. Choose K large, then M correspondingly; both scaled processes have compact containment. For random tight initial pair laws first truncate initial counts to a bounded scaled compact.

Define D=r−h_N i. Because q_N h_N+c_N=h_N, its conditional next-step mean is exactly
$$E D'=q_N D+h_N(i-M_N(i,r)).$$
Conditional centered second moment of D' is at most C(i+r): bound Var(R'−h_N I')≤2 Var R'+2h_N² Var I' and use above means/variances with h_N bounded. On compact scaled states |i−M_N|=O(1), so by Young's inequality, for some rho<1 and C depending on compact,
$$E[(D')^2|i,r]\le \rho D^2+C m.$$
Choose rho strictly between q² and 1, and absorb the bounded mean correction; q_N²<rho eventually.

Let sigma be first discrete time when i>K m or r>M m. On histories before sigma apply the conditional inequality, ignoring paths that exit at next step (nonnegative square discarded). It follows inductively
$$E[D_k^2; k<\sigma]\le \rho^k D_0^2+C m/(1-\rho).$$
For bounded scaled starts D0=O(m), so at k=floor(mt) with t>0, E[D_k²; k<sigma]/m²→0. Let compact bounds tend to infinity using compact containment to get the claimed endpoint tracking for each t>0. For averaging over k≤Tm, Cauchy–Schwarz gives
$$\frac1m\sum_{k<Tm}E\left[\frac{|D_k|}{m};k<\sigma\right]
\le\frac{|D_0|}{m^2}\sum_{k\ge0}\rho^{k/2}+O_T(m^{-1/2})\to0.$$
This estimate permits an arbitrary bounded initial mismatch D0/m. There is a fast initial relaxation on a negligible fraction of the scaled time, not an assumption of exact equilibrium at time zero. All estimates after initial truncation also hold for random tight initial pair laws.

## 3. Infected diffusion with averaged removed feedback

Write infected step Delta=(I'−i)/m, time increment 1/m. On compact scaled pair states the covariance expansion, fourth moment and drift above show
$$m E[\Delta|i,r]=\theta_N Y-(b_N+q_N\beta_N^2/2+b_Nh_N)Y^2-b_NY D/m+o(1),$$
$$m E[\Delta^2|i,r]\to vY$$
uniformly, with the conditional mean-square term negligible. The drift-error term b_NY D/m has vanishing sum-time integral in L¹ on stopped compacts by §2 averaging. It is not asserted small uniformly at each instant before the initial layer.

Tightness of I_floor(mt)/m follows from the stopped drift and martingale variance bounds O(1/m) per step on compact pair states, Aldous and compact containment, with maximum jumps tending to zero by the uniform fourth moment and union over O(m) steps. This is the same stopped argument as SIS §2, now stopping both coordinates. For smooth bounded tests, the conditional generator converges locally in integrated time to
$$({\cal L} f)(y)=(\theta y-\kappa_{\rm SIR} y^2) f'(y)+(vy/2)f''(y):$$
Taylor residual after time rescaling uniformly o(1) on pair compacts, and the only additional drift discrepancy is bounded by C |D|/m, whose integrated absolute expectation tends to zero. Discrete test-function martingales are with respect to the FULL pair history, so this integrated generator passage legitimately establishes the limiting martingale problem for the infected coordinate; no finite-N autonomy claim. Remove compact stops via bounds. The unique continuous nonnegative nonexplosive solution of the logistic Feller SDE (square-root noise and locally Lipschitz drift, absorbed zero, as in SIS) identifies every limit. Thus the finite-window diffusion and positive-time tracking are proved, including random tight initial pairs with infected marginal convergence by initial truncation. For deterministic sequences with bounded r/m and converging i/m but no convergence of r/m, the argument or subsequence compactness applies uniformly, since limiting infected law depends only on y and the mismatched removed class disappears.

## 4. Perron eigenvalue lower bound at the critical scale

Use a finite compact for scaled pairs
$$J=\{1\le i/m\le2,\ 0\le r/m\le M\}$$
where M>2h+1 (increase to ensure M>1.75h+1). It is nonempty for large N. The diffusion started from y∈[1,2] has uniformly positive probability to end inside (1.25,1.75) at time 1, with paths confined to (0.5,3), by the positive Brownian kernel/bounded-drift square-root transform argument in the critical SIS §4. The finite SIR infected path convergence and tracking R'/m−h_N I'/m at time floor(m) yield a uniform positive lower bound for probability of endpoint in J from every lattice pair in J. Specifically, if failure of such bound along a sequence initial in J, take a subsequence whose two scaled coordinates converge by compactness. The infected endpoint enters the open interval (1.25,1.75) with limiting positive probability bounded below uniformly over initial y; tracking error tends to zero in probability, and margin M−1.75h>0 makes removed endpoint ≤M with high probability on that event. Since infection positive at endpoint entails no prior extinction, Q_N^{floor(m)} 1_J≥c_0 1_J. The nonnegative spectral radius formula yields lambda_N^{floor(m)}≥c_0>0 and hence 0≤1−lambda_N≤C/m. No irreducibility beyond existence of Perron QSD needed.

## 5. Uniform scaled QSD moments and actual removed equilibrium

Infected mean is globally bounded by
$$M_N(i,r)\le\alpha_N i-b_Ni(i+r)/N\le(1+C/m)i-c i^2/N,$$
with c fixed positive sufficiently small (indeed b_N bounded away from zero). Independent Bernoulli factorial moment bounds then give precisely the critical SIS §5 inequalities. Since I^p vanishes at infection extinction, all positive scaled infected moments under pi_N uniformly bounded using lambda_N≥1−C/m and recursive moment drift.

For removed p≥1 integer, the conditional Bernoulli sum R' of mean q_N r+c_N i satisfies
$$E[(R')^p|i,r]\le(q^p+\epsilon)r^p+C_{p,\epsilon}(1+i^p)$$
for all sufficiently large N, by factorial-moment expansion and Young's inequality (q_N→q, choose eps larger than its asymptotic discrepancy). Here use the appropriate killed QSD identity:
$$\lambda_N E R^p=E[(R')^p;I'>0]\le E[(R')^p].$$
The inequality rather than equality with unrestricted moment is essential, since removed class can persist upon infection extinction. Choose epsilon>0 with q^p+epsilon<1, infer E R^p≤C(1+E I^p)=O(m^p) for every p. Hölder yields bounds on all mixed scaled moments and uniform integrability at all finite real positive powers.

Global (not just compact) tracking under QSD follows from same D mean identity. For i+r≤N,
$$|i-M_N(i,r)|\le C[i/m+(i^2+ir)/N].$$
Indeed alpha_N−1=O(1/m), and 0≤u−(1−e^{-u})≤u²/2 for u=beta_N i/N gives global bound on discrepancy between linear infection birth b_N i and actual susceptible term. The moments just proved imply E_{\pi_N}|i-M_N(i,r)|²=O(1). Also E_{\pi_N}(i+r)=O(m). Variance bound and Young applied to mean q_ND+h_N(i-M_N) therefore give E[(D')²]≤rho E D²+C m under QSD, rho<1 as before. Again the correct killed relation is lambda_N E D² = E[(D')²;I'>0]≤E (D')², since D' may equal R' on extinction. Thus E D²=O(m), and D/m→0 in L² under pi_N. Higher scaled moments plus uniform integrability give convergence of D/m to zero in every finite L^p if desired. Any subsequential joint weak limit of scaled pi_N is supported on z=h y, including potential atom (0,0) which will be excluded.

## 6. Extinction-sensitive QSD limit

The same dominating branching process as critical SIS gives for any i,r
$$P_{i,r}(\tau_N>\lfloor mt\rfloor)\le\min(1,C_t i/m), \quad t>0.$$
Proof uses susceptible count N−i−r≤N−i only; each infection Bernoulli dominated by Poisson(q_N beta_N i/N), independent retained infected sum, and dominating GW monotonicity. Root survival recursion and near-critical alpha_N bound are identical to SIS §3. No assumption of constant susceptible fraction in this domination.

Take subsequence along which scaled QSD pair→law (Y,hY) with Y marginal pi on [0,infinity), and m(1−lambda_N)→Lambda∈[0,infinity). The finite-window infected diffusion convergence with random initial tight scaled pair (proved in §3) gives limiting logistic Feller started pi. Under QSD, survival at floor(mt) is exactly lambda_N^{floor(mt)}→e^{-Lambda t}. The midpoint argument using the branching small-start bound yields for eta>0
$$e^{-\Lambda t}\le P_\pi(Y_{t/2}\ge\eta)+C_t\eta.$$
Let eta decrease to zero, then t↓0; since zero absorbed and positive starts remain positive for a pathwise positive duration, this forces pi({0})=0. No discontinuous indicator weak limit asserted without justification.

For any bounded continuous f on [0,infinity) with f(0)=0, the QSD identity on infected coordinate gives E f(I_floor(mt)/m)=lambda_N^{floor(mt)} E f(I_0/m). Passing via diffusion convergence yields
$$E_\pi f(Y_t)=e^{-\Lambda t}\int f\,d\pi.$$
Such tests determine the finite measure on positive states and pi is probability there, so it is QSD with killing parameter Lambda. The classical Cattiaux et al. theorem applies exactly as in SIS: h_growth(y)=theta y−kappa_SIR y², C¹, (HH), negative quadratic confinement with ∫^\infty (-h_growth)^−1 finite. The unique QSD nu and killing Lambda>0 identify marginal and exponent. Joint support relation from §5 yields pair limit (Y,hY). Hence all subsequences agree, and uniform higher moments give all positive mixed moments; QSD lifetime geometric with exact mean and all rescaled moment convergence follows from lambda_N rate.

This completes source-model critical SIR theorem including the fast-class correction, with actual demographic update and mortality limit strictly positive. It is distinct from continuous-time critical epidemic diffusion theory and relies explicitly on its standard tools and the already known logistic Feller QSD. No claim for deterministic SIR global stability at every supercritical parameter, no wider near-critical mortality changes, and no new named-source count.
