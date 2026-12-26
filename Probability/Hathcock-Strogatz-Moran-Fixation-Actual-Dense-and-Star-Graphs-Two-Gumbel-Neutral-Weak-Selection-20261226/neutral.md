# Neutral Moran fixation time on dense and growing-degree Erdős–Rényi graphs: exact conditioned diffusion and all moments

Companion to the beneficial-fitness theorem for Hathcock–Strogatz, arXiv:1812.05652v3, DOI 10.1103/PhysRevE.100.012408, §VI.B.1, printed p12: actual random graph fixation time and range of validity of complete-graph approximations. The original paper already gives the neutral complete-graph limiting cumulants and spectral law (§IV.A, Eqs. 23–24); those exact formulas are prior, not new. Here we prove convergence of the *actual configuration-dependent neutral model* on a much broader class of asymptotically quasi-regular graphs, from an arbitrary single initial vertex conditioned on its rare fixation event, including the exact diffusion path limit and all fixation-time moments. No claim about deleterious rare fixation at fixed r<1 on irregular graphs. Candidate pending independent mathematical/priority audit.

## 1. Statement

Let G_n be a sequence of connected undirected simple graphs of n vertices. Assume d_n>0, ε_n→0 such that every degree is d_n(1+O(ε_n)) uniformly and every nontrivial subset S of size k has cut

e(S,S^c)=[d_n k(n−k)/(n−1)](1+O(ε_n))                      (1)

uniformly over S, with deterministic uniform constants. Run the standard neutral Moran birth–death process, each attempted update selecting a uniformly random reproducing vertex and replacing a uniformly selected neighbor by its type. Start a single mutant at any vertex. Let T_n count attempted updates to absorption, including unchanged attempts, and condition throughout on fixation of mutants at all vertices.

Then the exact conditional probability-weighted mutant mass process in time n² attempts converges to the diffusion Z started at the entrance boundary 0, absorbed at 1, with generator

L F(x)=x(1−x)F''(x)+2(1−x)F'(x).                            (2)

More precisely, for weights w_v=(1/deg(v))/sum_u(1/deg(u)), put h(S)=sum_{v∈S} w_v. The neutral unconditioned fixation probability from S is exactly h(S). Under the conditional fixation law the process h(S_{floor(n²t)}) converges in D([0,∞),[0,1]) to Z. The same holds under rate-n² Poissonized attempted updates.

In particular T_n/n² converges in law and in every positive integer moment conditionally on fixation, uniformly over the initial vertex, to

τ = sum_{j=1}^∞ E_j,    E_j independent exponential of rate j(j+1).       (3)

Thus E[T_n|fix]/n²→1, Var(T_n|fix)/n^4→π²/3−3, and its standardized law converges to the known neutral complete-graph law. For G(n,p_n), if n p_n/log n→∞, all these statements hold in probability conditionally on the sampled graph, uniformly over initial vertices. This is weaker than the n p_n/log³n condition in the beneficial-fitness result and needs no positive lower bound on p_n.

## 2. The exact harmonic mass and Doob conditioning

Because the neutral parent is uniform, with a Poisson attempted clock of rate n the transition along any oriented edge u→v has rate 1/deg(u). For a crossing edge u mutant, v wild, the two type-changing transitions have increments of h equal to +w_v, −w_u and respective rates 1/deg(u), 1/deg(v). Their contributions to the drift cancel exactly by the reciprocal-degree definition:

w_v/deg(u)−w_u/deg(v)=0.

Thus h of the configuration is a bounded martingale. For each finite connected graph, absorption is almost sure: from every nonabsorbing state there exists a finite sequence of positive probability updates that makes the population uniform (e.g. propagate a selected existing type along a spanning tree); the finite state space gives a positive uniform probability of absorption within some finite number of steps. Optional stopping at absorption, where h is 0 or 1, proves that h is the exact fixation probability. This harmonic mass is the familiar neutral reproductive-value martingale; we use it rather than the raw non-Markov mutant count.

For any nonzero S the exact law conditional on eventual fixation is the finite-state Doob transform of the configuration chain by positive harmonic function h. Its rate for S→S' is q(S,S') h(S')/h(S), where q is the original rate; any transition to the empty set has transformed rate zero. This follows directly from the Markov property and conditional probability of eventual fixation from S'. Holding unchanged updates are irrelevant in continuous time, and zero/full configurations are absorbing.

By the degree condition, uniformly over vertices w_v=(1+O(ε_n))/n. Writing x=h(S), we have x=(k/n)(1+O(ε_n)) and 1−x=((n−k)/n)(1+O(ε_n)), including near either endpoint.

## 3. Uniform drift, quadratic variation and diffusion limit

Use the above clock of rate n and then accelerate time by another factor n, giving rate n² attempted updates. Let q(S,S') still denote the rate at clock n, and let Δ=h(S')−h(S). Define the unconditioned quadratic jump intensity in the new time scale by

V_n(S)= n sum_{S'} q(S,S') Δ².

By the exact crossing-edge rates, (1), and the degree/weight approximations,

V_n(S)=n sum_{u∈S,v∉S,uv∈E} [w_v²/deg(u)+w_u²/deg(v)]
 = [2 e(S,S^c)/(n d_n)](1+O(ε_n))
 =2 x(1−x)(1+O(ε_n+1/n))                                  (4)

uniformly, including k=1 and k=n−1. In the conditioned chain the new drift of x is

b_n(S)=n sum q(S,S') (1+Δ/x) Δ =V_n(S)/x
 =2(1−x)(1+O(ε_n+1/n)),

because the unconditioned first moment cancels exactly. The new quadratic intensity is

V_n^h(S)=V_n(S)+(n/x) sum q(S,S') Δ³.

Since |Δ|≤w_max=O(1/n), the absolute difference is at most (w_max/x)V_n(S)≤C(1−x)/n, uniformly even for x~1/n. Thus V_n^h(S)=2x(1−x)+o(1) uniformly; b_n(S)=2(1−x)+o(1). Full fixation has x=1 and zero rates, consistent with these formulas. The conditioned process never reaches x=0. All jumps are at most C/n.

For any C³ F on [0,1], the exact accelerated conditioned generator applied to F(h(S)) is, by Taylor,

L_n^h F(h(S))=F'(x)b_n(S)+(1/2)F''(x)V_n^h(S)+R_n(S),
|R_n(S)|≤C_F w_max V_n^h(S)=O_F(1/n).

Hence the generator differs uniformly from (2) by o(1), with no need for h itself to be Markov.

Here are the standard martingale-problem arguments for rigor. The conditional mass is a semimartingale with drift integral of b_n bounded uniformly, martingale predictable bracket integral of V_n^h bounded uniformly, and vanishing jump bound. At bounded stopping times, the next interval of length a has drift at most Ca and conditional second martingale increment moment at most Ca; this is Aldous tightness in D on every compact time interval. Compact state space suffices for compact containment. Every subsequential limit is continuous by vanishing jump size. The finite-state generator martingales for F∈C³ have bounded coefficients and bounded values on compact times; uniform generator error and weak convergence to a continuous limit permit passage of the martingale identities against bounded continuous functions of any fixed finite collection of past times. Thus every limit solves the martingale problem for (2) and begins at zero, because one initial mutant gives h=w_v=O(1/n) uniformly.

The corresponding stochastic differential equation is

dZ=2(1−Z)dt+sqrt(2Z(1−Z)) dB.

The one-dimensional diffusion on [0,1] has a unique law: its drift is Lipschitz and diffusion coefficient is Hölder 1/2, satisfying the standard one-dimensional Yamada–Watanabe uniqueness criterion; weak existence follows already from tightness, or classical Jacobi diffusion theory. Pathwise uniqueness yields well-posedness in this class. It is absorbed at 1 where both coefficients vanish. From zero the positive drift is into the interval; the entrance-boundary interpretation is justified by the same unique solution (no absorbing zero), and the later Laplace calculation identifies its finite absorption time. Since every subsequence has the same limit, the path convergence holds, uniformly over starting vertices by the sequential criterion (all preceding estimates uniform).

## 4. Actual absorption times: endpoint control

Path convergence alone does not imply convergence of absorption time at an endpoint, so we give a uniform Lyapunov estimate for the exact conditioned configurations. Fix any α∈(0,1), and set F_α(x)=(1−x)^α. For x<1 it is concave and decreasing. For all large n, uniformly in nonabsorbing conditioned states,

L_n^h F_α(h(S))≤−c_α<0.                                   (5)

For x≤1/2, use the concavity tangent bound termwise to get L_n^h F_α≤ F'_α(x)b_n(S) ≤−c_α, since b_n≥c>0 and F'_α≤−α.

For x≥1/2, still x<1, there is at least one wild vertex, so 1−x≥w_min and w_max/(1−x)≤w_max/w_min≤2 for large n. Along a segment between x and any next state, the distance to 1 is at most (1−x)+w_max≤3(1−x). There, the second derivative F''_α(z)=−α(1−α)(1−z)^{α−2} is at most −c(1−x)^{α−2}, yielding the strong-concavity bound

F_α(x+Δ)−F_α(x) ≤ F'_α(x)Δ−c(1−x)^{α−2}Δ².

This holds also if x+Δ=1 by continuity from interior points; it is simply Taylor's integrated curvature bound. Now transformed quadratic intensity V_n^h≥(1−w_max/x)V_n≥c x(1−x), by the exact rate ratio. Summing the inequality gives L_n^h F_α≤F'_α b_n−c(1−x)^{α−2} V_n^h≤−c(1−x)^{α−1}≤−c. This proves (5) without any expansion of singular derivatives at the last vertex.

Let σ_n be the full fixation time in rate-n² attempted-clock units under the conditioned law. Apply Dynkin's formula to F_α up to absorption or a bounded time. Every finite state value is bounded and the exact generator applies, including F_α(1)=0. Letting the bound go to infinity gives

E_S σ_n≤C (1−h(S))^α.                                     (6)

The constant is uniform over all nonempty starting configurations and n large. Hence all these times have uniform exponential tails via Markov inequality at deterministic multiples of 2C and the strong Markov property. In particular their every fixed power is uniformly integrable.

For the limiting diffusion, integer-moment finiteness and absorption can also be proved directly, by exactly the same Lyapunov generator bound on F_α inside [0,1) (drift or curvature as above). Stop first at 1−a and at a bounded time; the derivative is finite on the stopped interval, so Itô gives the mean bound there. Let a↓0 and then the bounded time↑∞; monotone convergence and path continuity imply absorption at 1 occurs in finite mean with E_x τ≤C(1−x)^α. The exact value is calculated below.

For a fixed threshold 1−a in (0,1), the first passage time of the mass to [1−a,1] converges to the corresponding first passage time of the diffusion. Indeed the limiting paths are continuous; strictly below threshold before first hit; and immediately cross above the level after hitting it almost surely, by local nondegeneracy of the diffusion coefficient at that interior level (use the strong Markov property and local scale/time-change to Brownian motion). The standard pathwise continuity argument for such hitting times, using uniform-on-compacts convergence to a continuous limit in a Skorokhod representation, then applies. Finiteness follows from absorption at 1. Overshoot of the finite process is harmless by vanishing jumps. From that stopping time, (6) bounds the conditional expected remaining time by C a^α; the same bound holds in the limit. Letting a↓0 therefore proves σ_n⇒τ, the first hitting time of 1 by Z started at zero. The uniform exponential tails give convergence of every moment.

## 5. Exact limiting Laplace transform

This law is the neutral complete-graph law already identified in the source. We recover it explicitly from (2), now also for the general graph limit.

For s≥0 let a,b roots of a+b=1, ab=s. Define F_s(x) as the solution regular at x=0 of L F=sF, normalized F_s(1)=1. Multiplying by x and writing u=xF gives x(1−x)u''=s u. Equivalently

x(1−x)F''+2(1−x)F'−sF=0,

the hypergeometric equation with parameters a,b,2. The regular solution is

F_s(x)= _2F_1(a,b;2;x) / _2F_1(a,b;2;1).

The series is analytic around zero and extends smoothly through interior (0,1). It is continuous at 1, since 2−a−b=1>0; Gauss's evaluation gives _2F_1(a,b;2;1)=1/[Γ(2−a)Γ(2−b)]. For real s≥0, the coefficients of the series are nonnegative, either a,b∈[0,1] or they are conjugate; hence the normalized solution is real bounded in [0,1]. At s=0 it is identically 1. Using Itô on the bounded stopped interval up to 1−δ, e^{-s t}F_s(Z_t) is a martingale; start at zero and pass to the hitting time (finite by the previous argument), then δ↓0. Thus F_s(0)=E_0[e^{-s τ}] and

E_0 e^{-s τ}=Γ(2−a)Γ(2−b).

Since a+b=1, this equals Γ(1+a)Γ(1+b). The finite product
prod_{j=1}^N j(j+1)/[(j+a)(j+b)] equals Γ(1+a)Γ(1+b) times
Γ(N+1)Γ(N+2)/[Γ(N+1+a)Γ(N+1+b)], which tends to one in that last ratio by standard Gamma asymptotics. Also (j+a)(j+b)=j(j+1)+s. Therefore

E_0 e^{-s τ}=prod_{j≥1} j(j+1)/(j(j+1)+s)
 = πs/cos[(π/2)sqrt(1−4s)]                                (7)

for s>0, with continuous value 1 at zero; the last identity is Euler reflection, interpreted via complex conjugate roots when needed. This infinite product is exactly the Laplace transform of a sum of independent exponentials with rates j(j+1), whose series converges almost surely and in mean by sum of their means =1. Laplace uniqueness proves (3). Its variance is sum_j 1/[j²(j+1)²]=π²/3−3 by the elementary telescoping decomposition; all moments exist, as also shown by the diffusion tail.

## 6. Discrete updates and random graph

Conditional fixation depends on type-update choices, not the independent Poisson attempt clock. Conditional on the discrete update count T_n, σ_n is (1/n²) times a sum of T_n iid mean-one exponentials, independent of the chain choices. Jensen implies E[(T_n/n²)^m |fix]≤E[σ_n^m|fix] for m≥1, so these conditional moments are uniformly bounded. Conditional variance and higher even centered exponential-sum moment bounds as in the beneficial companion show σ_n−T_n/n²→0 in every fixed L^m under conditioning. The discrete and Poissonized mass paths also have the same diffusion limit: the independent rate-n² Poisson counting clock, divided by n², converges uniformly on compact times in probability to the identity (martingale maximal inequality); its arrival-time inverse has the same property. The discrete path is the Poissonized path composed with that inverse at update indices (including unchanged updates), and tightness with continuous limit makes the composition difference vanish in distribution in D. Independence is preserved after conditioning because the clock is independent of the update choices and their fixation event.

For G(n,p_n), choosing ε_n=C sqrt(log n/(n p_n)) and d_n=(n−1)p_n, the Chernoff bound for every cut of size k≤n/2 gives failure probability at most 2 exp(−ε_n² p_n k(n−k)/3). Union over subsets as in the beneficial companion gives simultaneous degree and cut bounds with probability tending to one. The sole assumption n p_n/log n→∞ ensures ε_n→0; connectivity follows. All deterministic convergence estimates are uniform on this good event, including initial vertex. Thus the quenched-in-probability random-graph law follows.

References and scope. Hathcock–Strogatz 2019 original neutral complete-graph result and random-graph question as cited above; standard neutral reproductive-value weighting on undirected graphs; classical Doob conditioning, diffusion martingale problems, Yamada–Watanabe uniqueness, and Gauss hypergeometric evaluation. This proof does not claim a new neutral complete-graph distribution, nor general graph degree-bounded/varying degree or fixed deleterious-fitness conditional law. It establishes the actual neutral random graph diffusion and exact absorption-time all-moment universality under the uniform quasi-regular cut hypothesis.