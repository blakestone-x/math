# Exact quasi-stationary extinction asymptotics for the discrete SIS and SIR models

Two independent internal mathematical and source audits passed; priority remains provisional. Pure stochastic model, not medical advice or predictions. No external acceptance or Lean status claimed.

## 1. Source, statements and parameter conventions

Schreiber, Huang, Jiang and Wang, Extinction and Quasi-Stationarity for Discrete-Time, Endemic SIS and SIR Models, SIAM J. Appl. Math. 81 (2021), 2195–2217, DOI 10.1137/20M1339015, arXiv:2005.08312, [author's published PDF](https://schreiber.faculty.ucdavis.edu/wp-content/uploads/sites/568/2021/10/20m1339015.pdf). Equation (3.1) p2198 is the SIS transition; Eq (5.1) p2202 is SIR. Theorem 3.2 p2199 bounds the SIS persistence eigenvalue lambda_N by alpha in the subcritical regime and directly conjectures its intrinsic mean extinction time limit 1/(1-alpha); Section 6 p2204 explicitly states this same conjecture for BOTH models. Section 6 p2205 asks for the exact positive exponent c in the supercritical intrinsic mean extinction asymptotic exp(cN), which the source only bounds from below exponentially. Theorem 2.1 and Theorem 3.2 establish the global positive fixed-point attraction and QSD concentration in supercritical SIS; these are used as explicit prior.

Use q=e^{-mu}, a=e^{-mu-gamma}, b=q beta, alpha=a+b; beta>0, mu,gamma≥0, mu+gamma>0. For SIR require mu>0, as in the source's natural parameter space P p2201. Write c=q-a≥0 for the recovery category, but use V for the supercritical extinction exponent. For SIS the proof allows mu=0,gamma>0 too. For SIR the zero-mortality boundary mu=0 is distinctly discussed below and cannot be included in the natural endemic SIR theorem. Population size N, time discrete, infected count I (not fraction here except in §5); removed count R for SIR. Extinction is first I=0; the killed matrix on I≥1 has spectral radius lambda_N and choose a probability left eigenvector at this eigenvalue, a Perron QSD. The intrinsic mean is exactly (1-lambda_N)^−1 (geometric survival under QSD). In reducible cases e.g. SIR gamma=0, positive stationary mass on every transient state is not required or asserted; spectral radius and Perron probability eigenvector exist for any finite nonnegative matrix and the relevant communicating class is enough. The source's ordinary parameter range mu>0,gamma>0 gives its usual QSD.

**Theorem A.** For both source models, alpha<1 and SIR mu>0,
$$\lambda_N\longrightarrow\alpha,\qquad (1-\lambda_N)^{-1}\longrightarrow (1-\alpha)^{-1}.$$
This answers the subcritical conjecture for both models. Moreover the infected COUNT, under the finite-N Perron QSD, tends in distribution and all positive moments to the finite-mean Yaglom law of a Galton–Watson process with offspring generating function
$$\varphi(s)=(1-a+as)\exp(b(s-1)).$$
In SIR the joint (infected,removed) COUNT QSD converges in distribution and all positive mixed moments to the unique finite-mixed-moment QSD at eigenvalue alpha of the limiting two-type chain in §2. Its infected marginal is the same Yaglom law. In SIS the one-coordinate statement applies. These are microscopic limits, stronger than the source fraction limit.

**Theorem B.** For supercritical SIS (alpha>1), let x_* be its unique positive, globally attracting deterministic equilibrium. Define the explicit one-step entropy cost L(x,y) in §5 and the finite-path infimum
$$V=\inf_{t\ge1,\ x_0=x_*,\ x_t=0,\ x_1,\ldots,x_{t-1}\in(0,1]}
\sum_{j=0}^{t-1}L(x_j,x_{j+1}).$$
Then 0<V<infinity and
$$\lim_{N\to\infty}\frac{1}{N}\log\frac{1}{1-\lambda_N}=V.$$
The same logarithmic mean extinction limit holds from any deterministic initial fractions tending to x>0. This gives an exact variational characterization of the source supercritical rate for SIS, not an elementary closed form or a multiplicative asymptotic prefactor. No assertion for all supercritical SIR parameters or its potentially more complicated attractor structure. No critical alpha=1 scaling in this manuscript.

Prior gate: source published PDF directly verified lines 190–217, 252–288, 474–525, 556–585, 665–697. Live repository exact search DOI 20M1339015 returned zero; broader arXiv/author gate to repeat before release. Conventional and indexed specialty queries (Schreiber–Huang–Jiang–Wang extinction conjecture/Yaglom/quasipotential; WRS, aiXiv, certXiv, AI Proof Watch) returned the original article, general branching/QSD literature and continuous-time SIS approximations, not an exact matching later discrete-time result. This is not a comprehensive specialist archive certificate. Classical Perron–Frobenius, branching Yaglom (Yaglom 1947; Heathcote–Seneta–Vere-Jones 1967; Athreya–Ney 1972), and Freidlin–Wentzell/Kifer small-noise action and excursion method are mandatory prior, not novel mechanisms claimed. In particular Faure–Schreiber, Quasi-stationary distributions for randomly perturbed dynamical systems, Ann. Appl. Probab. 24 (2014), arXiv:1101.3420, provides the general concentration/exponential lower-bound framework cited in the source, and we use the source's established concentration. The distinctive proposed contribution is the exact eigenvalue and count-QSD limit for these particular two discrete-time population chains, plus full exact logarithmic SIS exponent via the actual Bernoulli transition costs and elementary explicit boundary control. Recent continuous-time result DOI10.1137/25M1805321 obtains exact time-dependent/large-population SIS extinction in another setup, not the source binomial update; no claim of new general quasipotential mechanism.

## 2. Exact transitions and finite-time microscopic limits

SIS: conditional on I=i,
$$I'\ \sim\ {\rm Bin}(i,a)+{\rm Bin}(N-i,q(1-e^{-\beta i/N})),$$
independent summands. SIR: conditional on (I,R)=(i,r), the susceptible N-i-r variables each become infected with probability q(1-e^{-\beta i/N}); each infected goes to infected with probability a, removed with probability c=q-a, or susceptible with probability 1-q, mutually exclusive independently across individuals; each removed remains removed with probability q. All individual transitions independent. This is exactly the source's conditional binomial specification, since its infected survival Y conditional on mortality X is equivalent to the infected multinomial split.

For every fixed finite count state (i,r), as N tends to infinity these transitions converge in total variation to the following integer chain (SIS drops R):
- births of new infections are Poisson(b i), independent of the rest;
- i infected make independent multinomial choices with probabilities a,c,1-q as above;
- r removed survive independently with probability q.
The infected coordinate of the limiting chain has the branching offspring distribution Bernoulli(a)+Poisson(b): the sum of independent Poisson(b) offspring across i parents gives exactly Poisson(bi). It is autonomous and does not depend on removed counts. State I=0 is the killing set. Poisson convergence of the susceptible binomial for fixed i,r follows from its probability tending to zero and mean tending to bi; the other finitely many Bernoulli/multinomial distributions are identical. Inductively, from a fixed initial state, every fixed finite-time transition probability of the killed count chains converges to the corresponding probability in the limiting killed chain. For a precise induction, use total variation of input distributions and first truncate to finitely many count states carrying all but epsilon limiting probability; on that finite set transition convergence is uniform. One may equivalently do the argument on full chains with infection zero absorbing (for infected coordinate; removed may still decline); if I at the terminal time is positive then no earlier infection extinction occurred.

## 3. Subcritical Perron eigenvalue: exact return lower bound

The finite source chains satisfy E[I'|i,r]≤alpha i, since 1-e^{-u}≤u and susceptible count≤N; for SIS ignore r. Under the Perron QSD, test I (zero on extinction) to get lambda_N E I≤alpha E I, hence lambda_N≤alpha as in source.

For the limiting branching infected process from I_0=1, its mean is alpha^t and its second moment is ≤C alpha^t. Indeed finite offspring variance sigma² gives
$$E I_{t+1}^2=\alpha^2 E I_t^2+\sigma^2 E I_t,$$
and geometric summation since alpha<1. Paley–Zygmund/Cauchy–Schwarz gives P(I_t>0)≥c_0 alpha^t, while P(I_t>K)≤alpha^t/K. In SIS this already proves that with probability at least c_0 alpha^t/2, 1≤I_t≤K for a fixed sufficiently large K.

For SIR start (1,0). Conditional on (i,r), the expectation of I'R' is at most E I' E R': the only individual-level dependence in the sum is the negative cross term from an infected individual being exclusively I or R. The means are alpha i and c i+q r. Therefore
$$E[I_{t+1}R_{t+1}]\le\alpha q E[I_tR_t]+\alpha c E[I_t^2].$$
Because q<1 and E I_t²≤C alpha^t, iteration gives E I_t R_t≤C' alpha^t. Hence P(I_t>0,R_t>K)≤E I_tR_t/K≤C'alpha^t/K. Choosing K fixed sufficiently large, we have
$$P(1\le I_t\le K,\ R_t\le K)\ge c_0\alpha^t/2.$$
This argument does not assume unconditional E R_t decays as alpha^t; it controls its product with survival.

From any of these finitely many states the next-step probability to return to the starting state 1 (SIS), or (1,0) (SIR), has a strictly positive uniform lower bound: require one infected survivor, no new infection, and all other infected die (in SIS become noninfected) and all original removed die. In SIR mortality 1-q>0 ensures this even when c>0, and in SIS 1-a>0 suffices. Thus for some C_0>0 the limiting killed t+1 step return probability is ≥C_0 alpha^t. Its upper bound is ≤alpha^{t+1} by first moment infection survival. Its (t+1)th root tends to alpha.

For any finite nonnegative matrix Q, spectral radius rho(Q)≥((Q^u)_{zz})^{1/u}: concatenating the return u-step path gives (Q^{u\ell})_{zz}≥((Q^u)_{zz})^\ell and use the spectral radius formula. Apply this to the finite killed count matrix at starting state z as above. At each fixed u, finite-time convergence from §2 gives liminf_N lambda_N≥(P_z(limiting chain returns z at time u))^{1/u}. Let u→∞, then combine with the first-moment upper. This proves lambda_N→alpha and the mean lifetime conjecture for both models.

## 4. Microscopic QSD convergence and all moments

In either finite chain given (i,r), I' is a sum of independent Bernoulli variables of mean at most alpha i. For each integer p≥2 its factorial moments satisfy E[(I')_l]≤(alpha i)^l, by expanding products of distinct Bernoulli indicators. Thus its ordinary pth moment is at most (alpha i)^p+C_p(1+i^{p-1}), by the Stirling-number expansion, with sharper p=2 bound alpha²i²+alpha i. Since I^p vanishes at extinction, the Perron QSD identity yields
$$(\lambda_N-\alpha^2)E I^2\le\alpha E I.$$
For large N the left coefficient is ≥a positive constant, and (E I)²≤E I² gives E I, E I² uniformly bounded. For every p≥3 similarly
$$(\lambda_N-\alpha^p)E I^p\le C_p(1+E I^{p-1}),$$
and lambda_N→alpha>alpha^p so induction gives bounded moments all orders.

For SIR let p≥1 integer. The individual transition variables are independent across individuals and the I' and R' categories inside each individual are disjoint. For any individual indicator A_j of becoming infected, conditioning on A_j=1 forces its own removed indicator to vanish; other removed indicators unaffected. Therefore E[A_j(R')^p]≤E A_j E[(R')^p], and summing j yields
$$ E[I'(R')^p|i,r]\le E[I'|i,r]E[(R')^p|i,r].$$
R' is a sum of independent Bernoulli indicators of mean c i+q r. Its factorial moments are bounded by powers of this mean. For every epsilon>0 there exists C_{p,epsilon} with
$$E[(R')^p|i,r]\le(q^p+\epsilon)r^p+C_{p,\epsilon}(1+i^p).$$
For p=1 this is immediate. For p>1 expand the leading (q r+c i)^p and lower powers, use Young inequalities r^{p-j} i^j≤epsilon' r^p+C i^p and r^l≤epsilon' r^p+C for l<p, choosing the finitely many epsilon' small. Multiplying by E I'≤alpha i and applying QSD to the function i r^p (zero at killing), we obtain
$$[\lambda_N-\alpha(q^p+\epsilon)]E[IR^p]\le C E[I(1+I^p)].$$
Choose epsilon>0 with q^p+epsilon<1; lambda_N→alpha. The RHS is uniformly bounded by infected moments, so E R^p≤E IR^p is uniformly bounded on I≥1, and E IR^p likewise. Hölder gives uniform bounds of every mixed polynomial moment and higher moments, thus uniform integrability for all finite positive powers/mixed products.

Consequently Perron QSD laws in count space are tight and any subsequence has a further weak limit supported on I≥1. The finite-time fixed-state kernel convergence in §2, tightness and lambda_N→alpha imply the limiting QSD equation at eigenvalue alpha: for every bounded test f on positive infection states extended by zero upon killing, truncate to a fixed finite set of initial count states to pass E K_N f→E K f. Limit moments all finite by the bounds and Fatou.

For SIS and the infected marginal in SIR, uniqueness follows directly from the usual Yaglom generating-function argument. Let Q(s)=E s^I for a finite-mean limiting QSD at eigenvalue alpha. Then
$$1-Q(\varphi(s))=\alpha(1-Q(s)).$$
Indeed E s^{I'} includes mass 1-alpha at zero and alpha Q(s) upon survival. Since phi^t(s)→1 for s∈[0,1] (subcritical branching, E I_t→0), iterate and divide by 1-phi^t(s) for s<1. Finite mean m gives (1-Q(u))/(1-u)→m as u↑1. At s=0, Q(0)=0 fixes m via the limit of alpha^{-t}(1-phi^t(0)); lower and upper survival bounds from §3 ensure that this normalization is positive finite. Dividing the iteration for s by its value at zero gives the unique function
$$1-Q(s)=\lim_{t\to\infty}\frac{1-\varphi^{\circ t}(s)}{1-\varphi^{\circ t}(0)}.$$
Existence here already follows from the finite-N subsequential limit, and this is exactly the Yaglom limit of the branching count conditioned on survival from one parent (its pgf has the displayed complement). Classical general Yaglom theory is credited, not new.

For the limiting SIR chain, suppose two probability QSDs at eigenvalue alpha have finite E IR and infected marginal equal to that Yaglom law. Couple their initial I identically and choose their initial R counts from their respective conditional laws given I (arbitrary independent coupling suffices). The limiting I process and removed immigration from its infected individuals may be generated identically in both chains, because new infections and infected transitions do not depend on R in the limiting chain. Couple all later removed immigrants and their survival clocks identically. Any discrepancy at time t arises only from initial removed individuals surviving t steps, each with probability q^t independently of the infected history conditional on initial states. Conditional on I_0=i, survival of infection to time t is at most i alpha^t. Thus the probability of infection survival AND any initial-removed discrepancy at time t is at most
$$q^t\alpha^t E[I_0(R_0^{(1)}+R_0^{(2)})].$$
The infection-survival probability is alpha^t under either QSD, identically under the coupling because infected paths are identical. Dividing, the conditional probability of discrepancy tends to zero. But both conditional time-t distributions are the original QSDs, so they coincide. This proves uniqueness in the finite E IR class with finite-mean infected marginal, sufficient for our subsequential limits. All finite-N limits therefore agree in SIS and SIR, and higher-moment uniform integrability proves all asserted positive mixed moment convergence.

Boundary note: the source's SIR parameter space P p2201 takes mu>0, although the wording of Theorem 5.2 only repeats mu+gamma>0. If one extrapolates to mu=0,gamma>0 (outside P), susceptible count is nonincreasing, and with susceptible count unchanged infected count is nonincreasing. The killed transition matrix can be ordered triangular by these two counts. Diagonal probability at counts s,i>0 infection is a^i exp(-beta i s/N), since no new cases and all infected survive; thus spectral radius is a, attained at s=0,i=1, independently of beta. This contradicts alpha as a limit whenever beta>0. The endemic SIR conjecture is established on its actual natural mu>0 parameter space; a literal extension to zero mortality is false rather than silently included.

## 5. Actual one-step entropy cost for SIS

Use density x=i/N, y=j/N in [0,1]. Write B(x)=q(1-e^{-beta x}), F(x)=ax+(1-x)B(x). For x>0 define
$$L(x,y)=\min_{\max(0,y-1+x)\le z\le\min(x,y)}
\{xD(z/x\Vert a)+(1-x)D((y-z)/(1-x)\Vert B(x))\},$$
with the conventional zero contribution from a group of size zero and its success count zero. Here D(u||p)=u log(u/p)+(1-u)log((1-u)/(1-p)), including endpoint conventions. At x=0 set L(0,0)=0 and L(0,y)=infinity for y>0. Equivalently for x>0,
$$L(x,y)=\sup_{\theta\in\mathbb R}
\{\theta y-x\log(1-a+ae^\theta)-(1-x)\log(1-B(x)+B(x)e^\theta)\}.$$
For 0<y<1 the derivative of the log-mgf in theta strictly increases from 0 to1 and the optimizing theta gives the two tilted success fractions; substitution yields the same minimum. Endpoints follow by limits. This also works at x=1 where only one group has positive mass.

For every fixed delta>0 the function is finite continuous on [delta,1]×[0,1]. Indeed both Bernoulli probabilities stay in a compact subinterval of (0,1); use continuous extended perspective terms at zero group mass (D is bounded on this compact probability range), and feasible z interval endpoints continuous, so minimum continuous, for instance by choosing projection of any minimizing z to the nearby intervals. Exact method-of-types bounds for lattice x,y: binomial mass at count k in m trials with success p lies between (m+1)^−1 exp[-mD(k/m||p)] and exp[-mD(k/m||p)]. These follow from the binomial coefficient entropy bounds (at empirical p=k/m the mass mode ≥1/(m+1), and probability≤1). For m=0 use point mass at zero. Summing over the possible first-group counts gives the upper
$$P_N(x,y)\le (N+1)e^{-NL(x,y)}.$$
For x≥delta, take continuous minimizing split z, round its count Nz to the nearest feasible lattice integer (interval endpoints are integer multiples of 1/N), cost changes by uniform o(1) from continuity of perspective cost on compact domain. Hence
$$P_N(x,y)\ge (N+1)^{-2}\exp[-N(L(x,y)+o(1))]$$
uniformly x≥delta, y∈[0,1] on the lattice. The o(1) may depend on delta and parameters. No uniform lower claim near x=0 is needed.

Also L(x,F(x))=0 and L(x,y)≥2|y-F(x)|²: apply binary Pinsker D(u||p)≥2(u-p)² in each group and the squared convex combination inequality. For x≥0,
$$L(x,0)=-x\log(1-a)-(1-x)\log(1-B(x))\le Cx.$$
Indeed B(x)≤b x and its maximum is strictly less than one. The one-step probability of exact extinction is exactly exp[-N L(x,0)] on the lattice, including x=0. These last two facts provide explicit control of the singular absorbing boundary.

## 6. Positivity and finiteness of V

By source Theorem 2.1, alpha>1 implies a globally asymptotically stable x_*∈(0,1), the latter strict because F(1)=a<1. Also F'(x)>a-q≥-1 (strict >-1 because a>0 and q≤1). F is strictly concave: F''(x)=-q beta e^{-beta x}[2+beta(1-x)]<0. Thus F'(x_*)<1, by strict concavity and the secant slope (F(x_*)-F(0))/x_*=1. Consequently |F'(x_*)|<1 and there exist radius r>0 and kappa<1 such that |F(x)-x_*|≤kappa|x-x_*| for |x-x_*|≤r; choose r<x_*.

For any path from x_* to zero, let u be its first exit step from this ball, and e_j=|x_{j+1}-F(x_j)| for j<u. Recursion and Cauchy–Schwarz imply
$$r\le |x_u-x_*|\le\sum_{j=0}^{u-1}\kappa^{u-1-j}e_j
\le(1-\kappa^2)^{-1/2}(\sum_{j=0}^{u-1}e_j^2)^{1/2},$$
so total action ≥2r²(1-kappa²)>0 by Pinsker. Finiteness follows by the one-step path x_*→0, with finite L(x_*,0).

## 7. Upper exponential bound on mean extinction

Write tau_N for first hitting zero. Fix epsilon>0 small; choose a finite path x_*=x_0, x_1,...,x_t=0 all intermediate points positive, with total action ≤V+epsilon/4. Choose a sufficiently small open interval A around x_* such that replacing initial x_* by any x∈A changes the first action by at most epsilon/4, using continuity away from zero. Approximate all other intermediate points by nearest lattice points, leaving terminal zero; their positive minimum stays bounded below for large N. The uniform type lower bound gives, for all initial lattice x∈A, probability of this prescribed path ≥exp[-N(V+3epsilon/4)] for all sufficiently large N, absorbing the fixed polynomial factors and uniform rounding errors.

Choose delta>0 small with C delta≤epsilon/4 and [0,delta] disjoint from A. From any lattice x≤delta the exact one-step extinction probability is ≥exp(-N epsilon/4). From any x∈[delta,1], deterministic iterates of F enter a smaller interval A' compactly inside A in a uniformly bounded number R of steps. Justification: global attraction and local contraction at x_* imply uniform convergence on compact [delta,1] by finite subcover of neighborhoods whose trajectories reach the contracting ball, then a uniform finite additional number of contraction steps. Fix R large e.g. to put all F^R(x) in A'. Uniform Hoeffding for the actual Bernoulli sums gives sup_x P(|X_{j+1}-F(X_j)|>eta)≤2exp(-2N eta²). Uniform continuity/Lipschitz of F on [0,1] for this finite R ensures with probability 1-o(1) the stochastic chain starting x≥delta reaches A at time R (or if extinct earlier the desired event is already achieved). This is uniform over x≥delta and the event can be weakened to reaching A or extinct. 

By Markov and concatenating the near-optimal path after reaching A, all initial states have probability ≥exp[-N(V+epsilon)] of extinction by a fixed number R+t+1 of steps, for sufficiently large N. Iterate at deterministic blocks using the Markov property: sup_x E_x tau_N ≤(R+t+1)exp[N(V+epsilon)]. This yields the upper exponential bound for arbitrary initial distributions, including QSD.

## 8. Lower exponential bound using excursions

Take epsilon>0, say epsilon<V/4. Shrink A around x_* so that sup_{x∈A} L(x_*,x)≤epsilon/8, and choose delta>0 with C delta≤epsilon/8 and B=[0,delta] disjoint from A. For ANY finite path starting in A and ending in B, with intermediate positive coordinates (stop at first B hit), prepend x_*→initial x, append terminal y→0 unless y=0 already. Its augmented action is at least V by definition, so the original action ≥V-epsilon/4. This is a deterministic bound uniform in path length, no need for an optimal path.

Let a stochastic excursion from A begin at a lattice point x∈A at time 0 and consider its hitting B before its first RETURN to A at some time ≥1. If it stays in \(C=[\delta,1]\setminus A\) for R successive steps including endpoints, it must have at least one deviation |X_{j+1}-F(X_j)|>eta for some eta>0 fixed. Indeed uniform deterministic attraction from [delta,1] places F^R anywhere in a compact subset of A, and paths with all step deviations ≤eta stay uniformly close to those deterministic trajectories over the fixed R. Therefore, starting from any C state, probability to remain in C through R steps is at most 2R exp(-2N eta²). The same bound applies to subpaths avoiding both A and B, whose states lie in C. Repeating this Markov block estimate, a path avoiding A and B for J such blocks after the first step has probability at most (2R)^J exp(-2N eta² J). Choose integer J fixed sufficiently large that 2 eta² J>V+epsilon. A successful excursion of length greater than 1+JR has necessarily avoided A and B during those blocks; its probability is at most exp[-N(V+epsilon/2)] for large N.

For successful excursions of length at most 1+JR, enumerate their lattice intermediate states and lengths. The number of paths is polynomial in N of fixed degree; each path probability, conditional on its exact initial x, is at most (N+1)^{1+JR} exp[-N(V-epsilon/4)], by the one-step upper cost and the deterministic action bound above. All transitions before terminal B are from positive states, so the bound is valid. Thus uniformly in x∈A∩lattice the probability of ever hitting B before next A-return is at most exp[-N(V-epsilon/2)] for large N, enlarging N to absorb fixed polynomial factors and the long-path bound.

If starting in A and B has been hit by an integer horizon H, consider the last visit to A before that first B hit. There exists a time s<H with X_s∈A and the subsequent excursion hits B before its next return to A. By the Markov property at each deterministic s and union bound, the probability of this event is at most H exp[-N(V-epsilon/2)]. Choose H=floor(exp[N(V-epsilon)]). This tends to zero. Since tau_N≥ first B hit,
$$\inf_{x\in A\cap{\rm lattice}}P_x(\tau_N>H)\longrightarrow1.$$
For QSD, source Theorem 3.2 yields pi_N(A)→1, so P_pi_N(tau_N>H)→1 and E_pi_N tau_N≥H(1-o(1)). From any deterministic x_N→x>0, uniform finite-step attraction as in §7 places chain in A with probability tending to one (choose delta<x/2), so same lower bound on expected extinction by Markov at that time. Combine §7 upper, lower and let epsilon decrease to zero. This proves Theorem B. The law from QSD is exactly geometric; no assertion of a prefactor for its mean, nor exponential limit from arbitrary starts, is needed or made.

## 9. Audit scope

Verify actual source transition and distinction of microscopic QSD vs fraction concentration. Check Perron spectral radius return argument including reducible gamma=0; SIR q<1 product moment estimate and uniqueness coupling conditioned on identical infected survival. For supercritical SIS check type bound at x=1, continuity away from zero, V positivity, source global stability/concentration prior, long-excursion truncation using deterministic uniform attraction, and boundary exact extinction cost. Source p2204 conjunction (both models) is fully covered in subcritical natural parameter domain; supercritical p2205 exact logarithmic variational answer here only SIS. Priority provisional; no general FW novelty claimed.
