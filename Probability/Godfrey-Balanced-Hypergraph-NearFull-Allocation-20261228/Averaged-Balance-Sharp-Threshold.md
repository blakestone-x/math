# Sharp universal subcritical threshold for independently scheduled, cumulatively balanced allocation

**Internally independently audited theorem; external priority remains provisional.** This concerns the simple independent-arrival algorithm, not the runs model, and is not yet a claim of publication priority.

## 1. Source and theorem

Godfrey, *Balls and Bins with Structure: Balanced Allocations on Hypergraphs*, SODA 2008, §5, https://pbg.cs.illinois.edu/papers/ballsnbins.pdf#page=7, posed a near-full load-one question under per-arrival balance. Cumulative balance is a different, weaker assumption, studied in Berenbrink–Brinkmann–Friedetzky–Nagel, *Balls into bins with related random choices*, JPDC 72 (2012), 246–253, DOI https://doi.org/10.1016/j.jpdc.2011.10.006. The publisher-indexed Definition 2 of that paper gives average balance, namely for fixed candidate-set size d,
\[
 \sum_{i=1}^{m}\Pr(j\in B_i)\le m\beta d/n.
\]
The simple Algorithm 1 and separately treated runs algorithm must not be conflated. Earlier work establishes the order \(n/\Theta(\beta)\); no novelty claim is made for that order, nor for the underlying balanced allocation model. This companion establishes a sharp constant for the simple independent scheduled-laws model. The exact numerical constants in the earlier simple-algorithm theorem were not accessible in the indexed source, and independent priority review remains necessary.

Let there be n bins, m≤n arrivals, and independent random nonempty candidate sets \(B_1,\ldots,B_m\) with arbitrary, deterministic scheduled laws \(\mu_i\), possibly overlapping or different by step. Assume \(|B_i|\ge d\) almost surely. Until a collision, allocate the arriving ball uniformly among the currently empty bins in \(B_i\); if no empty bin exists, record failure (equivalently max load at least two). Define
\[
 w_{ij}=\mathbf E[\mathbf1_{\{j\in B_i\}}/|B_i|],\qquad
 \rho=\beta m/n,\qquad \sum_{i=1}^m w_{ij}\le \rho\quad(j=1,\ldots,n),
\]
where \(\beta\ge1\). For fixed size d this is precisely the source upper cumulative-balance condition.

**Theorem A.** For every fixed \(K>0\) there is a constant C such that if
\[
 \rho\le e^{-1}-\epsilon,\quad 0<\epsilon<e^{-1},\quad
 d\ge C\epsilon^{-2}\log n,
\]
then failure probability is at most \(n^{-K}\) for all sufficiently large n. The estimate is uniform in the deterministic schedule and in the possibly vanishing slack \(\epsilon\).

**Theorem B.** Fix \(\beta\ge1\) and \(0<\lambda\le1\) with \(\beta\lambda>1/e\). There are independent deterministic scheduled candidate-set laws with \(m/n\to\lambda\), all sets of exactly \(d=\Theta(\log n)\) elements, satisfying even the two-sided cumulative bounds
\[
 m/(\beta n)\le \sum_{i=1}^m w_{ij}\le \beta m/n
\]
for every bin, such that failure probability tends to one. For \(\beta=1\) the cumulative weights are exactly equal. Moreover d may be any diverging o(n) sequence after rounding by a fixed integer denominator; in particular no fixed large logarithmic choice constant can avert the obstruction. Thus the sharp strict universal threshold for averaged balance is \(\lambda=1/(e\beta)\); nothing here settles the equality case at that threshold, or the optimal choice size as slack vanishes.

The earlier per-step threshold \(1/\beta\) uses stronger assumptions, and is not contradicted. The strict distinction includes averaged exact balance at \(\beta=1\).

## 2. Subcritical upper bound

Put \(f=e^{-1}\), \(\eta=\epsilon/4\), \(c=(f-\eta)^{-1}\) and choose a fixed integer \(A>K+4\). Define deterministic rates
\[
 r_{ij}=c w_{ij}+n^{-A}.
\]
We will couple the allocation to independent internal Poisson proposal processes and compare their internal times against a deterministic time-1 cap. The processes themselves continue past internal time 1 on histories where the cap fails.

### Construction and clock concentration

On a continuous real-time clock, let \(i\) denote the next actual scheduled step and \(U\) the actual occupied set before any failure. The desired rates for the next actual event are
\[
 p_{ij}(U)=\mathbf E_{\mu_i}\left[\frac{\mathbf1_{\{j\in B_i\setminus U\}}}{|B_i\setminus U|};\, B_i\setminus U\ne\varnothing\right],\qquad
 p_{i0}(U)=\mu_i(B_i\subset U).
\]
These sum to one. Each bin j receives its own independent rate-one Poisson process \(W_j\) in internal time; while the current stage is i, run it at real-time rate \(r_{ij}\). At a proposal of bin j, mark that bin as proxy-occupied and independently accept the proposal as an actual allocation of j with probability \(\min\{p_{ij}(U),r_{ij}\}/r_{ij}\). Supply residual actual j allocations at rate \((p_{ij}(U)-r_{ij})_+\) using independent auxiliary thinning clocks, and failures at rate \(p_{i0}(U)\). Advance i by one at each actual event. After the first failure continue to stage m by dummy events at total rate one, still running the proxy clocks at their scheduled rates. Stop at the m-th actual event.

The construction can be implemented by revealing only internal exponential gaps as needed and auxiliary independent clocks/marks. Time-change rates are predictable and constant within a stage. The enlarged-filtration conditional intensities of actual channels before failure are exactly the desired p-values; their sum is one, including after failure by construction. Thus actual successive state transitions match the prescribed independent-set algorithm. The actual interarrival times \(E_1,\ldots,E_m\) are iid Exp(1): conditional on the past, the total intensity is the deterministic constant one up to the next actual event, giving the exponential survival function by its compensator. The E-values need not be independent of \(W_j\). Importantly we do not assert that independence, or condition on any future good event.

At the stopping time \(\tau_m=\sum_i E_i\), the internal time of j is
\[
 R_j=\sum_{i=1}^m r_{ij}E_i.
\]
Since \(w_{ij}\le1/d\), the maximum rate is O(1/d). Also the cumulative rate is at most
\[
 c\rho+mn^{-A}\le 1-\epsilon c_0
\]
for some absolute \(c_0>0\) for sufficiently large n. Here \(\rho\le f-\epsilon\) implies \(1-c\rho\ge(3\epsilon/4)/(f-\eta)\), and the negligible error \(mn^{-A}=o(\epsilon)\) follows from d≤n and the assumed lower bound on d. Consequently \(\sum_i r_{ij}^2=O(1/d)\), uniformly in j. For \(t=\kappa\epsilon d\) with sufficiently small positive absolute \(\kappa\), \(tr_{ij}\le1/2\); the independent exponential-gap mgf gives
\[
 \mathbf E e^{t(R_j-\mathbf ER_j)}
 =\prod_i \frac{e^{-tr_{ij}}}{1-tr_{ij}}
 \le \exp(C_1t^2/d).
\]
Chernoff's inequality yields \(\Pr(R_j>1)\le e^{-c_1\epsilon^2d}\), hence by union bound all internal clocks stay at time at most 1 through stage m, with probability at least \(1-ne^{-c_1\epsilon^2d}\).

### Terminal independent domination

Define \(Z_*=\{j:W_j(1)>0\}\), independently across bins, with each bin free with probability f. Let \(Z(t)\) be all bins marked proxy-occupied by real time t. On the event just proved, \(Z(t)\subseteq Z_*\) for all \(t\le\tau_m\).

For any deterministic B of size at least d, the count of its bins outside \(Z_*\) is binomial with mean \(f|B|\). Chernoff gives
\[
 \Pr\{|B\setminus Z_*|<(f-\eta)|B|\}\le e^{-c_2\epsilon^2d}.
\]
For a random candidate set with deterministic law \(\mu_i\), integrate this probability over that law, and apply Markov to the resulting random bad-set mass as a function of \(Z_*\). A union bound over m≤n shows that all \(\mu_i\)-bad masses for \(Z_*\) are at most \(n^{-A}\), with probability at least \(1-n^{A+1}e^{-c_2\epsilon^2d}\).

Denote the intersection of these two good events by \(\mathcal E\). It has complement probability ≤\(n^{-K}/2\) upon choosing the constant in the d assumption large enough. No conditional probability inside the coupled dynamics is computed given \(\mathcal E\).

On \(\mathcal E\), induct over successive proxy and actual events until first failure. Initially \(U=\varnothing\subseteq Z(0)\). Suppose \(U\subseteq Z(t-)\subseteq Z_*\). Good candidate sets relative to \(Z_*\) have at least \((f-\eta)|B|\) true empty bins. The bad-set mass is ≤\(n^{-A}\). Thus
\[
 p_{ij}(U)\le\frac{w_{ij}}{f-\eta}+n^{-A}=r_{ij},\qquad p_{i0}(U)\le n^{-A}.
\]
In particular residual successful allocation rates are zero; every accepted j allocation simultaneously marks j proxy-occupied. For precision, at states where this rate is identically zero no such residual event can occur, by the predictable compensator. Therefore the inclusion is preserved pathwise outside a null set up to failure or completion.

Finally count the first failure only if immediately preceding it \(U\subseteq Z(t-)\) and the bad-set mass computed relative to the *current* proxy set \(Z(t-)\) is ≤\(n^{-A}\). Both conditions are predictable. Its intensity on this set is at most \(n^{-A}\). The expected corresponding counting process stopped at \(\tau_m\) is at most \(n^{-A}\mathbf E\tau_m=m n^{-A}\). On \(\mathcal E\) any first failure is so counted, since \(Z(t-)\subseteq Z_*\) implies no greater bad-set mass. Consequently
\[
 \Pr(\text{failure})\le\Pr(\mathcal E^c)+mn^{-A}\le n^{-K}
\]
for sufficiently large n. This proves Theorem A.

## 3. A finite recursive obstruction

The lower mechanism is deterministic in scheduling and uses only uniform d-subsets of prescribed pools.

Fix rational \(a\in(0,1)\), and define
\[
 q_0(a)=a,\qquad q_{k+1}(a)=1-\exp[-a/(1-q_k(a))].
\]
For fixed k these are continuous in a and strictly below one. If \(a>1/e\), then \(q_k(a)\uparrow1\): \(q_1(a)\ge a\) follows from \(-\log(1-a)\le a/(1-a)\), the recursion is increasing in the previous q, and a limit q<1 would require \(a=-(1-q)\log(1-q)\le1/e\).

**Finite gadget lemma.** Fix a rational a in (0,1), a nonnegative integer k, a tolerance \(\zeta>0\), and a fixed positive integer D. For all d tending to infinity along multiples of a suitable fixed integer, construct a finite number of groups, each of size an integer multiple of d, including a designated target of size \(D d\). There is a deterministic scheduled sequence of independent uniform d-subsets of prescribed pools, with the following properties.

1. Every bin receives nominal cumulative weight at most a, and every target bin receives exactly a.
2. Each group has constant rational nominal cumulative weight per bin.
3. With probability tending to one, either the actual algorithm fails or at least \((q_k(a)-\zeta)D d\) target bins are occupied at the end.
4. The number and size multipliers of groups, stage count divided by d, and denominator restriction are finite and independent of d.

Here a stage consisting of M arrivals from a pool of size H assigns weight M/H to each bin of that pool: a uniform d-subset includes each bin with probability d/H, and the definition divides by d. All groups are disjoint and every prescribed pool is a union of whole groups. 

For the base k=0 use precisely \(a Dd\) arrivals from the target. On success the occupancy fraction is exactly a; d is a multiple of the denominator of a. The target size is at least d.

For the inductive step, choose a large fixed integer J≥2, put rational \(b=a/J\), and use J fresh independent disjoint donor gadgets with parameter \(a-b\), depth k, and designated donor target each of size \(L Dd\), where L is a large fixed integer. Their corresponding tolerance \(\zeta'>0\) is chosen small. The inductive hypotheses give cumulative weights ≤\(a-b\) and exact \(a-b\) on each donor target. The new main target of size \(Dd\) begins empty. Execute each donor's prefill schedule, and then its single mixed stage comprising exactly
\[
 M=b(L+1)D d
\]
arrivals from the union of that donor target and the new main target. Do this sequentially for the J donors. All candidate-set choices of all stages are independently sampled according to their prescribed laws. Choose d a multiple of the finite collection of denominators required by the recursive construction and by M. Thus all stage counts are integers. Each donor-target bin gains b in its sole mixed stage, hence nominal weight a. Each new main target bin gains Jb=a. All other donor groups have weight at most \(a-b\). The finite-size assertions follow inductively.

We prove the occupancy property with a coupling that avoids conditioning on successful completion. For an arbitrary fixed pool, given the occupied set, the actual algorithm draws a uniform d-subset. Conditional on its being successful, the allocated bin is uniform among the entire pool's empty bins, by symmetry of sampling and uniform tie-breaking. Couple to an **ideal** process that skips the candidate draw and directly selects a uniform empty bin in the prescribed pool (and fails only when none is empty). Until the first actual failure, use a common uniform empty choice and an independent success coin with the actual state-dependent success probability; when that coin fails the actual process fails while the ideal process may continue. Whenever the ideal process fails, the actual process must have failed no later. Whenever the ideal target has high occupancy, the actual either failed or has that occupancy. The ideal process obeys the same recursive lemma with no changes: the base is exact, and the proof below inducts for the ideal itself. Thus ideal donor properties may be combined by unconditional union bounds, not by conditioning on actual survival.

Write \(q_{\mathrm{low}}=q_k(a-b)-\zeta'\). Fix parameters with \(0<q_{\mathrm{low}}<1\). With probability tending to one, all J donor prefills either have failed in the ideal process or have occupancy fraction at least \(q_{\mathrm{low}}\); J is fixed and the independent donor pools are initially empty. If the ideal process fails the requisite implication is already established. Otherwise, in a mixed stage, the total empty pool count F is at most
\[
 F\le[L(1-q_{\mathrm{low}})+1]Dd.
\]
If M>F the ideal process fails in this stage. Otherwise its selected M bins form a uniform sample without replacement from the F empty bins. If \(F_B\) main-target bins were empty at the start, the remaining target-empty count is hypergeometric, with mean \(F_B(1-M/F)\) and variance at most Dd. In particular, for
\[
 r_L=1-\frac{b(L+1)}{L(1-q_{\mathrm{low}})+1},
\]
the expected remaining count is at most \(r_L F_B\), and its normalized fluctuation tends to zero in probability uniformly in the beginning state. For sufficiently large J and L, \(0<r_L<1\), as \(b\to0\), \(q_k(a-b)\to q_k(a)<1\). Iterating over the fixed J stages bounds the final free fraction, on the no-failure event, by \(r_L^J+o_{\Pr}(1)\) in the precise sense that the probability of exceeding this by any fixed positive constant without failure tends to zero.

It remains to choose constants. As \(L\to\infty\),
\[
 r_L\longrightarrow1-b/(1-q_{\mathrm{low}}).
\]
Choose \(\zeta'\) sufficiently small as J increases, so that \(q_{\mathrm{low}}\to q_k(a)\). Then as \(J\to\infty\) the limiting expression \((1-a/[J(1-q_{\mathrm{low}})])^J\) tends to \(\exp[-a/(1-q_k(a))]=1-q_{k+1}(a)\). Select fixed J, \(\zeta'\), L in this sequence so that \(r_L^J<1-q_{k+1}(a)+\zeta/2\). They are thereafter held fixed as d tends to infinity. The preceding probability bound proves the lemma at k+1.

## 4. From gadget to exactly balanced obstruction

Fix \(\beta,\lambda\) as in Theorem B, and write \(\rho_*=\beta\lambda\). Choose rationals \(a,\rho_0\) with
\[
 1/e<a<\rho_0<\min(1,\rho_*).
\]
If \(\beta>1\), also choose \(\rho_0>\lambda/\beta=\rho_*/\beta^2\). This is possible because \(\lambda/\beta<1\) and \(\lambda/\beta<\rho_*\). Since \(q_k(a)\to1\), take a fixed k and tolerance \(\zeta>0\) such that
\[
 1-q_k(a)+\zeta<\rho_0-a.
\]
Apply the lemma to, say, D=1. Append exactly \((\rho_0-a)Dd\) target-only arrivals, ensuring failure with probability tending to one: on good occupancy without prior failure there are fewer empty target bins than these extra arrivals.

Each group in the full gadget has constant rational nominal weight u≤\(\rho_0\), and the target now has weight exactly \(\rho_0\). Append further group-only stages of exactly \((\rho_0-u)\) times that group's size to bring each bin to precisely \(\rho_0\). Include these in the scheduled choice laws regardless of whether failure occurred. Round d to a multiple of the finite common denominator so these counts are integers. The full gadget consists of \(Pd\) bins for a fixed positive integer P, and exactly \(\rho_0 Pd\) balls, since every deterministic prescribed stage has total normalized weight one per ball. No group is smaller than d.

Use \(m=\lfloor\lambda n\rfloor\) (or any integral sequence with this ratio). Choose d along multiples of the fixed denominator, diverging and o(n), so the gadget occupies o(n) bins, and its completion leaves \(M=m-\rho_0 Pd>0\) arrivals for large n. Its residual pool of \(n-Pd\) bins is at least d. If \(\beta>1\), take the remaining M independent choices uniformly among d-subsets of the residual pool. Its exposure per bin is \(M/(n-Pd)\to\lambda\), strictly between \(\lambda/\beta\) and \(\beta\lambda\). Gadget exposure \(\rho_0\) is strictly between those bounds by choice. The required two-sided averaged bounds thus hold for sufficiently large n.

If \(\beta=1\), use exact cumulative equality instead. At each of the remaining M steps independently choose the entire gadget union as the prescribed pool with probability
\[
 \vartheta_n=\frac{Pd(m/n-\rho_0)}{M},
\]
and the residual pool otherwise; then take an independent uniform d-subset of the selected pool. This is a deterministic mixture law. Since \(m/n>\rho_0\) eventually and
\(M-Pd(m/n-\rho_0)=(n-Pd)m/n>0\), the probability lies in [0,1]. Each gadget bin gains exactly \(m/n-\rho_0\), and the residual bins have exactly \(M(1-\vartheta_n)/(n-Pd)=m/n\). Thus every bin's final cumulative weight equals m/n, not just a one-sided inequality. The failure event in the already executed gadget is unaffected by later stages. This proves Theorem B.

For the especially restrictive source subclass in which each arrival chooses uniformly from a specified family of distinct fixed-size candidate sets (rather than an arbitrary mixture law), the same exact-balanced obstruction is available on a subsequence even for β=1. Choose d divisible by the finite denominator, n divisible by d, d=Θ(log n), and define λ_n=⌊λd⌋/d and m=λ_n n. Such a sequence exists, for example by taking n=d⌈exp(d/C)⌉ for any fixed C>0 as d tends to infinity along the required multiples. Then λ_n→λ and m/n→λ; all integer gadget groups have sizes divisible by d. After the gadget failure-producing sequence and equalization to ρ0, append exactly (λ_n−ρ0) times each gadget group's size in group-only arrivals, and append λ_n(n−Pd) arrivals uniform over d-subsets of the residual pool. These are nonnegative integral counts for sufficiently large d, because dρ0 and dλ_n are integers. All bins receive exact exposure λ_n, and the total number of arrivals is λ_n n=m. Every individual arrival is uniform over the family of all distinct d-subsets of a single prescribed pool; no mixture law is used. The prior gadget still fails with probability tending to one. For β>1 the earlier deterministic padding construction already uses solely such uniform families. This establishes the sharp strict threshold in the literal source uniform-family subclass (a counterexample subsequence suffices), while the arbitrary-law theorem above directly gives the stronger all-n construction for β=1.

## 5. Scope and priority

The strict constant \(1/e\) emerges from a maximum of \(-x\log x\) on [0,1], equivalently the tangency of a terminal independent Poisson cap at free fraction \(e^{-1}\) and the recursion of prefilled donors. It is a universal worst-case threshold over independently scheduled set laws, not the threshold of an arbitrary particular graph or of adaptive candidate laws. It does not include the runs algorithm, and no conclusion is given at equality, nor for the sharp d requirement in a vanishing-slack averaged regime.

The earlier SODA 2008 per-step near-full conjecture, the actual 2012 cumulative-balance definition and prior order \(n/\Theta(\beta)\), and any established constants in the earlier theorem must be expressly separated from this candidate result. The exact prior status remains provisional: conventional title/author/average-balance threshold searches and live GitHub code query "Godfrey Berenbrink balanced allocation" in blakestone-x/math returned no direct exact overlap on the present search pass, but the full 2012 publisher theorem text was not accessible via the indexed source. A later Greenhill–Mans–Pourmiri JCSS paper concerns a distinct pair-visibility min-d-sample model and credits the earlier load-one order. The mathematical proof and direct prior archival status require independent verification before any claim of novelty or public release.
