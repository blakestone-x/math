# Careless coupon collector: exact all-loss finite completion transform, Gumbel-to-immigration-death crossover, and centered exponential phase

Independent internal mathematical and source audits passed; external priority provisional. We use the post-loss convention exactly.

## 1. Source, prior, and scope

Emilio Cruciani and Aditi Dudeja, The Careless Coupon Collector's Problem, FUN 2026, https://doi.org/10.4230/LIPIcs.FUN.2026.14, arXiv:2602.20705v1 (24 Feb 2026; latest and only arXiv version queried), https://arxiv.org/html/2602.20705v1. Section 1 model: one uniformly random coupon collected, then each held coupon, INCLUDING the new coupon, independently removed with probability p. Completion checked after loss. Their §1 Future research directions asks to close expected hitting bounds believed tight at the independent marginal scale; §4.3 Prop24 and closing text explicitly leave that gap. Source §4.2 mean-field phase picture not itself a theorem of true stochastic dynamics. In particular the abstract's phase description at p=o(log n/n²) cannot be read as universally correct for the actual process, as the exact theorem below shows.

Essential prior: Christopher D. Long, Clumsy and Careless: Stationary-Entry Flux in Non-monotone Coupon Collectors, arXiv:2605.14511v1 (14 May 2026), https://arxiv.org/html/2605.14511v1, §5.1 Remark 5.1 same post-loss model, Theorem 5.13 and Corollary 5.14 prove fixed p∈(0,1) rare-entry Exp(1) and all moment limit, stationary flux asymptotic
$$\mu_n\sim (q;q)_\infty^{-1}(n!/n^n)q^{n(n+1)/2}.$$
This fixed-loss asymptotic and correction of the one-point marginal prediction are PRIOR, not claimed new. Long §6 treats combined model fixed clumsy and careless probabilities; his moving-p references concern clumsy/reset models, not the moving-p careless theorem here. Exact finite product and independent convolution, all moving-p regimes including two distinct crossover scales, and a simple direct renewal argument for them are the claimed scope for independent review. Classical coupon-collector Gumbel and immigration-death stationary return are credited ingredients. Current code search blakestone-x/math exact title returned no matches, ordinary source/author/ID and registry-indexed searches found Long above but no exact full moving-p overlap; LeftToSolve direct exact source inaccessible, not a negative priority conclusion. Priority remains provisional.

Additional direct and mandatory prior: Igor Kleiner, *The Fragile Coupon Collector: Random Deadlines, Critical Fragility, and Optimal Sampling*, Mathematics 14(20) (14 Oct 2026), 3729, https://doi.org/10.3390/math14203729, https://www.mdpi.com/2227-7390/14/20/3729. §2 Thm1 Eq3 proves exact uniform fragile-success product with survival exponent m−1 at stage m, as discovery precedes loss and discovered type is permanently safe. §2.2 Eq5 and §2.3 independent stages Eq8–10 prove the underlying exposure transform. In our backwards representation each type must also survive its acquisition round; hence pi_F=q^n P_n(p) exactly, making the static stationary product directly prior-derived. Their Thms2–3 establish the homogeneous static critical factor exp(−c) and second-order expansion for p=c/n². Our exact recurrent hit-time renewal convolution and all moving-loss Gumbel/immigration-death/centered exponential laws address the distinct dynamic CCCP hitting problem, not novelty of the static product or critical mass. We use exact products for clarity and self-contained proof.

## 2. Statement

For n≥1, 0<p<1, q=1−p, define
$$d_j=1-(1-j/n)q^j,\quad j=1,\ldots,n,\qquad
\pi_F=\prod_{j=1}^n\frac{(j/n)q^j}{d_j},\qquad
\mu=\pi_F(1-q^n).$$
The stationary mass of the full set F=[n] and stationary new-entry flux from nonfull into F are exactly pi_F and mu. Write T_0 for first full-set hit from empty, and T_pi for first full-set hit from stationarity, allowing time zero. Let C* be independent sum of geometric(d_j) variables, supported on {1,2,...}. Then the exact distribution factorization is
$$T_0\stackrel d=C^*+T_\pi,\qquad C^*\perp T_\pi.\tag{1}$$
The right side is independent in a constructed distributional representation, not a pathwise decomposition of the actual first hit into two independent stopping times.

Put m=n²p and let n→infty, with arbitrary triangular p=p_n∈[0,1). There are two regimes:

(A) If m→a∈[0,infty), then
$$T_0/n-\log n\Rightarrow G+\Theta_a,$$
where G is standard Gumbel, independent of Theta_a, and Theta_a is the first hitting time of zero of the continuous-time immigration-death chain (birth rate a, death rate k at state k), started from its stationary Poisson(a) distribution. Its exact transform for s>0 is
$$\mathbf E e^{-s\Theta_a}=\left[s\int_0^\infty e^{-st}\exp(a e^{-t})\,dt\right]^{-1},\quad \Theta_0=0.$$
All fixed absolute centered moments converge, as do ordinary moments. In particular
$$\mathbf E T_0=n\log n+n(\gamma+\mathbf E\Theta_a+o(1)),\quad
\mathbf E\Theta_a=\int_0^\infty(\exp(ae^{-t})-1)\,dt=\sum_{k\ge1}\frac{a^k}{k! k}.$$
Here gamma is Euler's constant.

(B) If m→infty, with no upper restriction on p_n<1, then
$$\mu(T_0-n\log n)\Rightarrow\mathrm{Exp}(1),\qquad
\mathbf E|\mu(T_0-n\log n)|^r\to\Gamma(r+1),\ r>0,$$
and all positive integer signed moments converge; in particular
$$\mathbf E T_0=n\log n+(1+o(1))/\mu,\qquad
\operatorname{Var}(T_0)\sim1/\mu^2.\tag{2}$$
The deterministic centering is important even when rare-phase waiting dominates or is negligible compared with the time n log n required to approach full occupation. These results and the exact product resolve the leading time scale for every sequence (by subsequences if m does not converge). p=0 is the ordinary collector, p=1 completion impossible.

When m→infty and m=O(log n), pi_F∼e^{-m}, 1−q^n∼m/n, hence
$$\mu^{-1}\sim n e^m/m.$$
Thus the calendar-time crossover with n log n occurs at m=log log n+log log log n+O(1), not log n. Precisely when m−log log n−log log log n→b∈R,
$$T_0/(n\log n)\Rightarrow 1+e^b \mathrm{Exp}(1),$$
with all moments. If m−log log n−log log log n→−infty and m→infty the ratio tends to 1; if the offset→+infty then the waiting scale dominates (for larger m use the exact product and monotonicity, see §7).

## 3. Exact finite law using backward ages

All states are coupled by same independently sampled type each round and same iid survival flags for every type. The update is monotone in initial set. For fixed n and 0<p<1, the set chain is irreducible (any set attainable by clearing and successively collecting desired coupons), aperiodic and finite. In particular hitting times have some finite exponential moments, and stationarity exists uniquely. Couple stationary state using bi-infinite iid selections and losses: each type is selected infinitely often to the past, and present status is determined by whether it survived all losses from its most recent selection inclusive to the observed post-loss time. This gives stationary law directly.

At time 0 in a bi-infinite selection sequence, let A_i∈{1,2,...} be the backward age of the last selection of type i, age one for selection in the most recent round. Conditional on selection sequence, full-set survival likelihood is q^{sum_i A_i}, since all flags of distinct types independent. Scanning backward, W_j denotes the number of consecutive draws while j types remain unseen, including the draw of one new unseen type. The W_j, j=n,...,1, are independent Geom(j/n) by iid sampling and conditional success probability depending only on number remaining. The ordinary cover time is max_i A_i=sum_j W_j and sum_i A_i=sum_j j W_j (each backward round contributes the number of types still unseen before that round). Consequently
$$\pi_F=\mathbf E q^{\sum_i A_i}=\prod_j \mathbf E q^{jW_j}
=\prod_j\frac{(j/n)q^j}{1-(1-j/n)q^j}.$$
Multiplying the independent geometric masses by q^{j W_j}, then dividing by this product, gives independent geometric(d_j) ages. The new-entry flux equals stationary departure flux by stationarity and conservation of mass, and the departure probability from F in one step is 1−q^n; a new coupon drawn when full cannot change its membership before loss. Thus mu exactly as stated, with no replacement of entry count by individual visit count.

For integer t≥0 define u_t=P_F(S_t=F). With initial full set, each type survives from last selection if within the observation time and otherwise from time zero. Conditional on a bi-infinite extension of the selections, this yields
$$u_t=\mathbf E q^{\sum_i\min(A_i,t)}.\tag{3}$$
For initial empty, full occupancy requires all types selected at least once by time t and the same survival condition, giving
$$P_0(S_t=F)=\mathbf E[q^{\sum_iA_i}1_{\{\max_iA_i\le t\}}]
=\pi_F P(C^*\le t).\tag{4}$$
In (3) the t most recent rounds have independent flags identical to the forward model. In (4) the event max age≤t means exactly that all age variables use these rounds, none from time before initial state.

For z∈[0,1), let U(z)=sum_{t≥0}u_t z^t. Renewal at first hit of F and the Markov property give, from empty and stationary respectively,
$$
\mathbf E z^{T_0}\,U(z)=\sum_{t≥0}P_0(S_t=F)z^t=\pi_F\mathbf E z^{C^*}/(1-z),\qquad
\mathbf E z^{T_\pi}\,U(z)=\pi_F/(1-z).
$$
Dividing yields (1), uniqueness of PGF and the ability to realize independent variables. Define residual Green
$$D(z)=\sum_{t≥0}(u_t-\pi_F)z^t.$$
Then
$$\mathbf E z^{T_\pi}=\frac{\pi_F}{\pi_F+(1-z)D(z)}.\tag{5}$$
This identity is valid for z∈[0,1), extends to z=1 by continuity, and extends a little beyond 1 as justified explicitly below. We never assume rare entries are independent.

## 4. Coupling bound and positive-generating-function extension

The full-start chain dominates a chain started in stationarity under common update. A given initial discrepancy survives t rounds only if its type is never selected nor lost, probability r_0^t with r_0=(1−1/n)q. By the exact source marginal probability q_* (source Lemma6 Eq3), or by solving its recurrence q_*=(1−p)(q_*+(1−q_*)/n), the expected initial discrepancy count is
$$M=n(1-q_*)=\frac{n^2p}{q+np}\le \min(n,m),$$
since q+np=1+(n−1)p≥1. Therefore
$$0\le u_t-\pi_F\le M r_0^t\le M e^{-t/n}\tag{6}$$
(for n=1 use r_0=0, trivial positive times). Also u_t is decreasing by (3), with limit pi_F by dominated convergence. D has nonnegative coefficients and analytic radius at least 1/r_0; for n=1 interpret zero-coefficient tail. Equation (5) can be used beyond 1 whenever its denominator stays positive on [1,z0] and z0<1/r_0. Indeed it is the analytic continuation of the original nonnegative-coefficient PGF for T_pi. If its series radius R≤z0, Pringsheim's theorem says there is a singularity at positive real R (finite hitting chain already gives R>1); the denominator is nonzero and D analytic in a neighborhood there, contradiction. In fact if denominator strictly positive at endpoint and R=z0 the same argument works. Thus the PGF series converges there and equals (5). We use this argument for uniform exponential-moment bounds only; weak limits use z≤1.

## 5. Bounded-loss crossover m→a<infty

By (3) and elementary occupancy estimates, for t≥0 fixed and integer L=floor(nt),
$$n^{-2}\sum_i\min(A_i,L)\xrightarrow{\mathbb P}1-e^{-t}.$$
Indeed let V_r be the number of types unseen after r backward draws, r≥0. Sum min ages is sum_{r=0}^{L−1} V_r. E V_r=n(1−1/n)^r. For distinct coupons, probability both unseen=(1−2/n)^r≤(1−1/n)^{2r}, so Var V_r≤n. By Cauchy–Schwarz, E|n^{-2}sum(V_r−E V_r)|≤L sqrt n/n²→0 for fixed t; the mean is the geometric Riemann sum. Since −n² log q→a, dominated convergence gives
$$u_{\lfloor nt\rfloor}\to e^{-a(1-e^{-t})}.\tag{7}$$
Stationary pi_F→e^{-a}. One proof uses (6) and (7): |u_floor(nt)−pi_F|≤M e^{-floor(nt)/n}, M bounded; first n→infty then t→infty. Alternatively expand product in §3.

For any real s>−1, with z=e^{-s/n}, (6), (7) and dominated Riemann sums give
$$n^{-1}D(e^{-s/n})\to\int_0^\infty e^{-st}\left(e^{-a(1-e^{-t})}-e^{-a}\right)dt.$$
The envelope C exp(−(1+s)t) holds because m bounded, with constants uniform when s in a compact subset of (−1,infty). For s>0 equation (5) yields limit
$$\frac{e^{-a}}{e^{-a}+s\int_0^\infty e^{-st}(e^{-a(1-e^{-t})}-e^{-a})dt}
=\left[s\int_0^\infty e^{-st}e^{ae^{-t}}dt\right]^{-1}.\tag{8}$$
The immigration-death process with immigration a and independent unit lifetime has stationary Poisson(a); from zero its time-t return-to-zero probability is exp(−a(1−e^{-t})) by surviving immigrants Poisson(a(1−e^{-t})). Its stationary hit time Theta_a (allowing zero) has transform (8) by continuous-time renewal at first visit to 0, Laplace integrating occupation probability over all t≥0. For a>0 irreducibility and stationarity imply a.s. eventual hit (also transform tends to one at s↓0 directly), for a=0 identically zero. Thus T_pi/n⇒Theta_a.

Uniform exponential moments follow directly: for m bounded by M0 and q close to 1, pi_F is bounded below by positive constant c (if m has a finite limit this follows immediately from above); for z=e^{b/n}, b∈(0,1/2), (6) gives D(z)≤C M0 n. Therefore choose b>0 sufficiently small that (z−1)D(z)≤pi_F/2, then (5) and §4 extension bound E exp(b T_pi/n)≤2 uniformly. Same for every smaller b. This establishes all moment convergence. Differentiating (8) at zero (or expansion of its denominator) gives E Theta_a=∫_0∞(e^{ae^{-t}}−1)dt=sum_{k≥1}a^k/(k! k).

For the C* startup, d_j≥j/n and
$$0\le d_j-j/n=(1-j/n)(1-q^j)\le jp,$$
hence d_j≤(j/n)(1+np). Couple C* below the ordinary cover C via independent monotone geometric quantiles. Comparing means,
$$0\le \mathbf E(C-C^*)\le n H_n\min(1,np).\tag{9}$$
For m bounded, E(C−C*)/n=O((log n)/n)→0; the ordinary Gumbel theorem gives C*/n−log n⇒G.

We record a uniform centered exponential-moment bound for C* in every regime, also used later. For C*=sum W_j*, E exp(θ(W_j*−E W_j* )/n) has logarithm ≤C θ²/j² for |θ|≤1/4. For a direct proof, the logarithm of geometric(d) mgf (uncentered) is x+log d−log(1−(1−d)e^x); second derivative is (1−d)e^x/[1−(1−d)e^x]^2. For |x|≤1/(4n), d≥j/n≥1/n, denominator ≥d/2 since e^{1/(4n)}−1≤1/(2n)≤d/2. Therefore second derivative≤C/d² and after centering Taylor bound≤C θ²/(n²d²)≤C θ²/j², including d=1 deterministic. Sum these bounds using independence. This yields uniform E exp(c|C*−E C*|/n)≤C for c=1/4. In bounded-m regime mean relative to n log n tends gamma by (9). Together with uniform exponential moments for T_pi/n, (1) implies the claimed independent Gumbel+Theta_a limit, all fixed absolute moments and mean correction. p=0, if present in sequence, is exactly usual C with T_pi=0 and the same limit.

## 6. Diverging loss m→infty: stationary rare-phase exponential from Green asymptotic

Let beta=−log q>0, B=beta n²≥m→infty, r=q^n=e^{-B/n}, and h=1−r. Every set of ages A_i consists of n distinct positive integers, so pi_F≤q^{n(n+1)/2}≤e^{-B/2}. Thus
$$n h\le\min(n,n^2 p)\le m\le B,\quad n\mu=n h\pi_F\le B e^{-B/2}\to0,\quad n h\to\infty.$$
The first bound uses 1−q^n≤np; the last follows from q^n≤exp(−m/n), since n→infty and m→infty. For 0≤t≤n, at most one age equals each of 1,...,t−1, so nt−t(t−1)/2≤sum_i min(A_i,t)≤nt. Thus
$$r^t\le u_t\le r^{t(1-(t-1)/(2n))}.\tag{10}$$
We show, uniformly along the arbitrary triangular p sequence, for each bounded real θ,
$$h D(e^{\theta\mu})\to1.\tag{11}$$

First, on t≤n/2 the weights e^{θ μt}=1+o(1) uniformly. Subtracting pi_F there removes at most O(n pi_F), which is o(1/h) because n h pi_F→0. Lower bound from sum r^t through n/2 is (1+o(1))/h because n h→infty. For upper bound choose δ=(n h)^{-1/2}→0 and cutoff L=floor(δ n). For t≤L, use (10) with exponent≥(1−δ/2)t, so total ≤1/(1−r^{1−δ/2})≤1/[(1−δ/2)h], by concavity of x→x^{1−δ/2}, valid all r∈(0,1). For L<t≤n/2, use u_t≤r^{t/2}, sum≤2 r^{L/2}/h=o(1/h) since L h→infty. This proves the early weighted sum asymptotic.

For t≥floor(n/2), (10) at floor(n/2) and monotonic u_t give 0≤u_t−pi_F≤e^{-c B}, e.g. any fixed c=1/4 for large n. Bound (6) also gives u_t−pi_F≤M e^{-t/n}, M≤min(n,m)≤B. For |θ|≤C, choose t cutoff J=ceil(n [2B+2 log(1+B)+2]). Then μJ≤O(n μ B)=o(1), so the weighted contribution of floor(n/2)≤t≤J is at most O(n B e^{-cB}). For t>J, since C μ n→0, weights times M e^{-t/n}≤M e^{-t/(2n)}, whose sum is ≤C'n M exp(−J/(2n))≤C'' n e^{-B}. After multiplying by h both terms vanish because n h≤B. Floors/overlap of a single t near n/2 contribute o(1/h). This proves (11), including θ negative.

Put z=e^{-s μ} in (5). For s≥0, (11) implies (1−z)D(z)/pi_F→s because μ=pi_F h and μ→0. Hence μ T_pi⇒Exp(1). Uniform exponential moments: take any b∈(0,1), z=e^{b μ}; z<1/r_0 for large n as n μ→0. Since coefficients of D nonnegative, the denominator pi_F−(z−1)D(z) is decreasing for z≥1. At z=e^{b μ} its ratio to pi_F tends to 1−b>0 by (11), so positive along entire interval from 1. The analytic PGF extension from §4 applies and gives E exp(b μ T_pi)→1/(1−b); in particular uniform UI of all moments.

By (9), absolute mean difference |E C*−n log n|≤C n+n H_n min(1,np). Multiplication by μ gives convergence to zero: μ n→0, and for m≤n,
$$\mu n H_n\min(1,np)\le m e^{-B/2}H_n\frac{m}{n}
\le [m^2 e^{-m/2}]H_n/n\to0;$$
for m>n the term is at most n e^{-n/2} H_n→0. The uniform centered exponential moments of C*/n from §5 show μ(C*−n log n)→0 in all L^r and has uniformly bounded exponential moments of its absolute value at a fixed positive parameter. Independence in (1) combines this with stationary Exp limit and all absolute and signed integer moment convergence. Variance and mean then give (2), irrespective of relative size of startup n log n and reciprocal flux.

## 7. Exact scale and source consequence

For m=O(log n) with m→infty, p=m/n². Express product as
$$\log\pi_F=\sum_{j=1}^n j\log q-\sum_{j=1}^n\log\left(1+(n/j-1)(1-q^j)\right).$$
Uniformly j≤n, 1−q^j=jp+O(j²p²), so the second summand is (n−j)p+O(n²p²) (log expansion, since np=o(1)). First sum equals −n(n+1)p/2+O(n²p²). Hence log pi_F=−m+O(n³p²)=−m+o(1), and h∼m/n. The stated crossover follows from e^m/(m log n): for m=log log n+log log log n+b+o(1), ratio→e^b. If offset→−infty with m→infty then ratio→0 (eventual m≤central scale; if m≤0.5 log log n easy; otherwise m comparable to log log n). If offset→+infty and m=O(log n), ratio→infty by same reasoning. If m/log n unbounded or m above log n, use pi_F≤e^{-B/2}, n h≤m; hence n μ log n≤m e^{-m/2}log n→0 whenever m≥log n. This covers all larger sequences, by splitting at log n. For bounded m, (A) implies T_0/(n log n)→1.

For explicit source correction: m=sqrt(log n) gives p=o(log n/n²) but E T_0∼n exp(sqrt(log n))/sqrt(log n)≫n log n, so abstract's broad classical time-scale description cannot hold literally. The source's §4.2 is a spacetime-independence heuristic; §4.3 only gives imperfect bounds and conjectures matching lower. For fixed p>0, exact product gives the Long prior constant: numerator (n!/n^n)q^{n(n+1)/2}; denominator product tends (q;q)_infty by dominated summation of −log(1−(1−j/n)q^j). Since h→1 our law recovers his fixed-p result with independent proof but no new priority claim for that regime. For p∼c/n, c>0, the full integral exponential rate is also explicit:
$$\frac1n\log \mu^{-1}\to \frac c2+1+\int_0^1\log[1-(1-x)e^{-cx}]\,dx.$$
Indeed beta n→c, Stirling −(log(n!/n^n))/n→1, and log denominator sum is a Riemann sum with integrable logarithmic singularity at 0. Domination uses d_j≥j/n, so |log d_j|≤|log(j/n)|, whose small-j average vanishes uniformly as relative cutoff decreases. h→1−e^{-c}>0. This rate is positive (pi_F≤e^{-cn/2+o(n)}). No approximation by independent individual stationary occupancies is used.

For comparison, at p fixed the source proposed lower order q_*^{-n}, already refuted as sharp by Long; here exact moving-p time scale and laws close the remaining regime issue. At p∼c log n/n², our mean is n^{1+c}/(c log n)(1+o(1)), while source heuristic independent-time factor misses clumping. No claim about different collection convention, type-dependent rates or joint path-level functional law. Source §1 other question on heterogeneous losses remains separate.

## Audit focus

Check age-one convention includes acquisition-round loss; geometric tilt W_j including discovery; entry/departure flux; renewal includes T_pi=0; analyticity beyond z=1 only via positive series and verified denominator; Green tail estimate for p arbitrarily near 0 and 1; independent distribution convolution not pathwise; bounded-m Θ immigration-death hitting, not just one-time missing count. Long fixed-p prior explicitly credited. No physical device or external priority claim.
