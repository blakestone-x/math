# A Perron–Frobenius exponential escape argument for spatial interference queues

26 December 2026. AI-assisted mathematical manuscript addressing Sankararaman–Baccelli–Foss Conjecture 1.17 (strict supercritical instability), with a finite-network spectral escape theorem. No formal verification, external acceptance or definitive novelty claim.

## 1. Source and precise statement

Abishek Sankararaman, François Baccelli and Sergey Foss, “Interference Queueing Networks on Grids,” arXiv:1710.09797, 2017 (direct author-hosted revised PDF https://abishek90.github.io/Interference_Networks_Arxiv.pdf, printed pp.1–2 model, p.6 Conjecture 1.17, pp.10–11 Definition 3.4 and Lemma 3.3, pp.26–27 Propositions 7.1–7.2). The source assumes d≥1, finitely supported symmetric nonnegative interference coefficients a_z=a_{−z}, with a_0>0 (often normalized a_0=1). At every i∈Z^d independent rate-λ Poisson arrivals augment x_i∈N_0; departures have instantaneous rate
\[
\mu_i(x)=\frac{x_i}{\sum_{z\in\mathbb Z^d} a_z x_{i-z}},
\]
taken as zero for x_i=0. There are independent marked potential-departure Poisson processes of rate 1 if a_0=1 (rate 1/a_0 in general); accept a mark uniformly with the appropriate probability. Source establishes existence of the graphical dynamics and monotonicity, and defines stability via the increasing backward-from-empty queue length x_{0;T}(0) with limit x_{0;∞}(0). Definition 3.4 calls instability the almost-sure equality x_{0;∞}(0)=∞. Theorem 1.1 gives stability for λ Σ_z a_z<1; Theorem 1.11 proves the converse strict inequality only on the one-dimensional grid with monotone coefficients. Conjecture 1.17 asks the strict converse for arbitrary dimensions and source-allowed interference sequences.

**Theorem A (full strict supercritical conjecture).** Under the complete source model (arbitrary d≥1, finitely supported symmetric nonnegative coefficients a with a_0>0, no monotonicity and no irreducibility requirement), put A=Σ_z a_z. If λ A>1, then x_{0;∞}(0)=∞ almost surely. In fact the process started empty has almost surely at-least-linear growth at every fixed site, simultaneously over the lattice, with a deterministic common lower speed. Section 4.1 proves this strengthening; the separate exact-speed companion identifies the slope. Thus the source's stability threshold is exact off the critical equality. We make no claim about λ A=1.

The proof uses finite rectangular boxes with zero exterior, not periodic boundary conditions. The key finite theorem does not require symmetry or uniform arrivals.

**Theorem B (finite-network escape criterion).** Let W=(w_{ij}) be any finite nonnegative matrix with positive diagonal, irreducible in the Perron–Frobenius sense. At coordinates i=1,…,N, independent arrivals have rates λ_i>0 and departures have rates μ_i(x)=x_i/(Wx)_i for x_i>0, zero for x_i=0. If
\[
r=\rho(\operatorname{diag}(\lambda_i) W)>1,
\]
then from every finite starting state every queue grows at least linearly for all sufficiently large times almost surely, with deterministic positive lower speeds. Section 4.1 upgrades the positive-probability argument in Section 3. In particular the finite chain is transient and has no invariant probability. This statement allows nonsymmetric W and heterogeneous arrival rates.

The analogous strict subcritical finite-network assertion is also immediate by a dual exponential Lyapunov argument (Section 5), but known finite-network stability mechanisms are credited. Neither theorem claims a result at the spectral critical equality.

## 2. Finite positive-rate queue process and Perron direction

Let D=diag(λ_i). Since DW irreducible and nonnegative with positive diagonal, Perron–Frobenius gives a strictly positive vector v and r>0 satisfying DWv=rv. No normalization of v is necessary; choose max_i v_i=1 if desired. For any x∈N_0^N define
\[
m(x)=\min_i x_i/v_i,\qquad f(x)=\sum_{i=1}^N e^{-\theta x_i/v_i}
\]
for θ>0 chosen below. The finite continuous-time chain is nonexplosive because arrival rates are fixed and 0≤μ_i(x)≤1/w_{ii}. It has the usual generator for functions g,
\[
\mathcal Lg(x)=\sum_i \lambda_i[g(x+e_i)-g(x)]
+\sum_{i:x_i>0}\mu_i(x)[g(x-e_i)-g(x)].
\]
All states communicate: positive arrivals and positive departure rates at every finite state with x_i>0 permit any finite coordinatewise path. One can also use the explicit independent Poisson potential-departure clocks with bounded rates.

For m(x)>0, x≥m(x)v coordinatewise. Nonnegativity of W then gives (Wx)_i≥m(x)(Wv)_i=m(x)r v_i/λ_i. If coordinate i is near the minimum,
\[
x_i/v_i\le (1+\varepsilon)m(x),
\]
we obtain the uniform service bound
\[
\mu_i(x)\le \frac{(1+\varepsilon)\lambda_i}{r}.
\tag{1}
\]
Choose ε>0 such that 1+ε<r. At exactly the Perron ray x=cv, every service equals λ_i/r; (1) is its robust one-sided neighborhood bound. This is the source of escape.

## 3. Exponential Lyapunov proof of escape

For f_i(x)=exp(−θ x_i/v_i), direct generator computation (at x_i=0 the death term has zero coefficient) gives
\[
\mathcal Lf_i(x)=f_i(x)\left[\lambda_i(e^{-\theta/v_i}-1)+\mu_i(x)(e^{\theta/v_i}-1)\right].
\tag{2}
\]
Because (1) has strict slack, for every i the θ-derivative at zero of the bracket with μ_i replaced by (1+ε)λ_i/r is
\[
-\frac{\lambda_i}{v_i}\left(1-\frac{1+\varepsilon}{r}\right)<0 .
\]
There are finitely many i, so choose a single θ>0 small enough that every such bracket is strictly negative. Let b>0 be the minimum magnitude of these negative values. For arbitrary x, the bracket in (2) is bounded above by a finite nonnegative constant C, using μ_i≤1/w_{ii} and taking maximum over i and also zero.

Let I(x) be the near-minimum indices satisfying the displayed condition preceding (1), and J its complement. The sum over I contains at least one minimum, hence ≥e^{-θm}. The sum over J is bounded by N e^{-θ(1+ε)m}, so
\[
\sum_{i\in J} f_i(x)\le N e^{-\theta\varepsilon m(x)}\sum_{i\in I} f_i(x).
\]
By (2),
\[
\mathcal Lf(x)\le -b\sum_{I}f_i(x)+C\sum_J f_i(x).
\]
Choose R>0 large enough that
\(N e^{-\theta\varepsilon R}\le b/[2(C+b)]\).
Then for m(x)≥R, adding (b/2)f(x) to the right side gives at most
\[
-\frac b2\sum_I f_i+(C+\tfrac b2)\sum_J f_i\le0 .
\]
In particular
\[
\mathcal Lf(x)\le-\kappa f(x),\quad m(x)\ge R,\qquad \kappa=b/2>0.
\tag{3}
\]
No fluid-limit theorem, moment assumption, or high-dimensional unimodality is required.

Start at a deterministic x with m(x)>R, and stop at τ=inf{t≥0:m(X(t))≤R}. The positive process
\[
e^{\kappa(t\wedge\tau)}f(X(t\wedge\tau))
\]
is a supermartingale for deterministic finite t by (3), the time-dependent generator and stopped Dynkin formula. More explicitly, over any fixed time interval f≤N, and rates bounded, so the usual compensated jump martingales are integrable, and the stopped drift is nonpositive until τ. At τ<∞ one has f(X(τ))≥e^{−θR}. Thus for each t,
\[
e^{-\theta R}\mathbb P_x(\tau\le t)
\le \mathbb E_x[e^{\kappa(t\wedge\tau)}f(X(t\wedge\tau))]
\le f(x).
\]
Let t→∞. Choose x high enough that f(x)<\tfrac12 e^{−θR}, possible since f(x)≤N e^{−θm(x)}. Then
\[
\mathbb P_x(\tau=\infty)>\tfrac12 .
\tag{4}
\]

We now show linear escape on this event, not just avoidance of a finite box. On {τ>t}, the stopped value equals the unstopped value, and f(X(t))≥e^{−θm(X(t))}. Hence for any L≥0,
\[
\mathbb P_x(\tau>t,\ m(X(t))\le L)\le f(x)e^{\theta L-\kappa t}.
\tag{5}
\]
Set L=κn/(2θ) at integer time n≥1. The bounds in (5) are summable, so Borel–Cantelli gives, almost surely on {τ=∞}, eventually
\(m(X(n))>\kappa n/(2\theta)\) at all integers. In the interval [n,n+1], the total number of possible departures is dominated by a Poisson variable of mean \(\sum_i 1/w_{ii}\), using the potential-departure construction. For every fixed c>0 the probabilities that this count exceeds cn are summable, by exponential Markov inequality with, for example, exponent 1. Choose \(c=(\min_i v_i)\kappa/(4\theta)>0\). Since one actual departure changes its own normalized coordinate by 1/v_i≤1/min_i v_i and arrivals cannot decrease coordinates, eventually for every t∈[n,n+1] on {τ=∞},
\[
m(X(t))\ge m(X(n))-\frac{cn}{\min_i v_i}
>\frac{\kappa n}{4\theta}.
\]
This proves simultaneous positive linear escape of all queues as t→∞ on (4).

From any finite configuration y (in particular all zero), with positive probability during [0,1] every coordinate receives a prescribed sufficiently large finite number of arrivals and no potential departures occur anywhere in the finite network. The prescribed events have strictly positive probability by independent Poisson clocks. They place the process at a deterministic x satisfying (4). Independent future increments and the Markov property then give positive probability of simultaneous linear escape from y. In particular the irreducible chain is transient: from a high x there is positive probability never hitting the nonempty set {m≤R} (including zero) at any future time, inconsistent with recurrence. An irreducible countable-state CTMC with bounded nonexplosive rates that is transient has no invariant probability. This establishes the positive-probability finite escape assertion underlying Theorem B; the almost-sure upgrade is proved in Section 4.1.

## 4. Application to the infinite lattice and exact backward instability

Put B_n=[−n,n]^d∩Z^d, and let W_n be the finite symmetric matrix on B_n with entries (W_n)_{ij}=a_{i-j}. This corresponds to the spatially truncated queue process with exterior queues fixed to zero, rather than the torus. Its largest eigenvalue is its spectral radius because it is nonnegative and symmetric (Perron–Frobenius or spectral theorem). By the Rayleigh quotient with the all-ones vector,
\[
\rho(W_n)\ge \frac{\mathbf 1^TW_n\mathbf1}{|B_n|}
=\sum_{z} a_z \frac{|B_n\cap(B_n+z)|}{|B_n|}\longrightarrow A.
\tag{6}
\]
Indeed for each fixed z the overlap fraction tends to one, and the coefficients have finite support. The row sums are at most A, so also ρ(W_n)≤A. Thus these spectral radii tend to A. Under λ A>1 choose finite n with λρ(W_n)>1.

If W_n is irreducible it directly satisfies Theorem B with λ_i=λ. If not, symmetry gives block diagonal decomposition by connected components of the positive off-diagonal support graph. One component C has block spectral radius ρ(W_n); its submatrix is irreducible (a singleton counts), with positive diagonal. Translation of this finite component by minus any one of its vertices gives another finite set C' containing the lattice origin and exactly the same interference matrix under relabeling. The translation does not change arrival rates. Therefore there exists a finite set containing the origin whose zero-exterior queue process, started empty, has positive probability p_*>0 that all its queues, including zero, grow at least linearly for all sufficiently large times.

For the infinite source process X(t) started all zero, couple that finite process Z(t) by retaining its arrivals and marked potential departures on C', setting all exterior queues of Z permanently to zero, and using the same clocks there as X. Then
\[
X_i(t)\ge Z_i(t)\quad \text{for all }i\in C',\ t\ge0
\tag{7}
\]
almost surely. This is the source graphical monotonicity (source §3.3 and Prop. 7.1 for boxes), and follows directly from the one-step comparison: exterior coordinates of X are nonnegative, so potential departure acceptance at equal positive i-coordinate is no larger for X than for Z whenever all compared other coordinates are ordered. Common arrivals preserve equality/order; unequal integer coordinates cannot violate order by a single departure. There are finitely many clocks on C' in each bounded time interval, so induction over these times proves (7) without needing to order infinitely many exterior events. Existence of the source infinite dynamics ensures outside values are defined at these times. Consequently
\[
\liminf_{t\to\infty}\mathbb P(X_0(t)>M)\ge p_*
\quad\text{for every finite }M,
\tag{8}
\]
since on the positive escape event Z_0(t)→∞, and the same event forces X_0 growth at least as fast. One may justify (8) by Fatou on the indicator restricted to the escape event; the conclusion holds for arbitrary real t→∞.

Finally couple from the past as in the source. For T>0 let X_{0;T}(0) be the origin queue at 0 with all queues empty at −T, using a fixed two-sided realization of all clocks. Source attractiveness gives its almost surely nondecreasing limit X_{0;∞}(0)∈N_0∪{∞}. Time-homogeneity of the independent Poisson marks gives equality in law between X_{0;T}(0) and X_0(T) used in (8). Hence, for every integer M≥0,
\[
\mathbb P(X_{0;\infty}(0)>M)=\lim_{T\to\infty}\mathbb P(X_0(T)>M)\ge p_* .
\]
Let M→∞ to obtain P(X_{0;∞}(0)=∞)≥p_*>0. Source Lemma 3.3 proves this event has probability zero or one. For completeness its temporal argument is short: for any fixed real s, compare the same backward-start process at times 0 and s. The change in its queue at the origin is bounded by the total arrivals and potential departures there in that finite interval, almost surely finite and independent of T. As T increases, finiteness or infiniteness of the two monotone limits therefore coincides. The limit at s is the time-shifted version of the limit at 0. The event is invariant modulo null sets under time shifts (integer shifts already suffice); the underlying stationary family of independent Poisson clocks and marks is time-ergodic, since cylinder events supported on finite sets of clocks and finite time intervals become independent under large time separation and such cylinders generate the probability space. The invariant event thus has probability zero or one. Positive probability forces probability one. By translation invariance the same holds at each lattice site (and simultaneously at countably many sites). This is exactly Definition 3.4's instability, completing Theorem A. No inference from finite transience alone was needed; positive-probability coordinatewise linear escape is stronger and directly transfers.

### 4.1. Almost-sure forward escape

Fix a finite or countable family of designated sites and deterministic constants c_i>0 for which the event E that every designated liminf X_i(t)/t is at least c_i has positive probability p from all zero. Such an event is increasing in the path and unchanged upon deleting any finite initial interval and measuring time from its right endpoint: the ratio of shifted to original elapsed times tends to one. Therefore, given all graphical information up to an integer time n, use the common future clocks to start a hypothetical fresh all-zero process at time n. Its escape event has conditional probability p by independent future increments, and monotonicity implies the actual future path has E whenever that hypothetical path has E. Thus P(E | F_n)≥p almost surely. The event E is measurable with respect to the increasing union of these full-clock sigma-fields (right-continuous paths allow rational-time tests), so upward martingale convergence gives P(E | F_n)→1_E almost surely. Since p>0, the event has probability one. This argument does not require recurrence or stationarity of the process.

For Theorem B, use simultaneous finite linear speeds from equations (4)–(5) and the following Borel–Cantelli argument; the constants can be fixed deterministically as the Perron vector times any positive constant less than κ/(4θ). This proves the asserted almost-sure growth from any finite initial state. For Theorem A, each fixed-site escape event with a deterministic lower speed follows from the translated finite block used in (7)–(8). The same constants and positive event probability can be chosen for every site by translation. The argument upgrades each to probability one; a countable intersection gives simultaneous lower liminf bounds at all sites, with a common deterministic speed but no common time threshold. It applies from any finite-coordinate initial state for which the graphical construction is defined, since every such state dominates zero. In particular the backward divergence also follows directly from the forward distributions tending to infinity. A separate companion gives the exact deterministic slope λ−1/A and finite heterogeneous growth vector, not just the lower linear bound proved here.

## 5. Related finite strict subcritical criterion (known stability direction, short proof)

For completeness, if in the finite irreducible model r=ρ(DW)<1, let v>0 be the same Perron vector and define M(x)=max_i x_i/v_i. Since x≤Mv, a near-maximum coordinate with x_i/v_i≥(1−ε)M>0 has
\[
\mu_i(x)\ge (1-\varepsilon)\lambda_i/r
\]
for any ε∈(0,1). Choose ε so that 1−ε>r. The positive exponential function \(g_i(x)=e^{\theta x_i/v_i}\) has generator
\[
\mathcal Lg_i(x)=g_i(x)\left[\lambda_i(e^{\theta/v_i}-1)+\mu_i(x)(e^{-\theta/v_i}-1)\right].
\]
Because the service multiplier has negative coefficient, the near-maximum bound makes brackets negative for sufficiently small θ>0 uniformly over i, by the same derivative-at-zero argument. Other brackets uniformly bounded above by C. Their relative contribution to \(\sum_i g_i\) is at most N e^{-θε M} times the sum over near-maximum coordinates. As in (3), for M above a finite threshold,
\(\mathcal L g\le-\kappa g\)
where \(g=\sum_i g_i\), κ>0. Global bound \(\mathcal Lg\le-\kappa g+C_0\) follows on the finite complement. For rigor in applying Dynkin, on each finite time interval the unbounded g is dominated by sums of exponentials of initial queues plus Poisson arrival counts, with finite expectations; stopped localization and dominated convergence or the usual Foster–Lyapunov criterion gives positive recurrence for this irreducible finite CTMC. More explicitly, expectation bound \(E_x g(X_t)\le e^{-\kappa t}g(x)+C_0/\kappa\) yields tight time-averaged laws, a stationary subsequential limit by bounded transition rates and finite-set tightness, then irreducibility gives uniqueness; Fatou gives finite stationary g moment. Therefore r<1 gives a unique invariant probability with some exponential queue moments, while r>1 gives transience. We do not claim the finite stability criterion to be a novel theorem independent of the extensive prior stability and utility-maximization literature. Critical r=1 is not resolved here.

## 6. Literature and exact priority status

- Primary source Sankararaman–Baccelli–Foss, arXiv:1710.09797, author revised PDF linked in §1. Conjecture 1.17 asks exactly strict λΣa>1 instability in arbitrary d and beyond monotone kernels; source definition requires backward-from-empty almost sure divergence, not merely infinite mean or inability to identify stationary moment. Previously known Theorem 1.11 and Theorem 11.2 prove strict instability/transience for 1D monotone kernels, with fluid/unimodality arguments. The source's monotonicity, finite/infinite coupling, and ergodic 0–1 law are explicitly credited.
- Seva Shneer and Alexander Stolyar, “Stability and moment bounds under utility-maximising service allocations: finite and infinite networks,” arXiv:1812.01435, source reference [30]. Direct full text https://arxiv.org/html/1812.01435 and https://arxiv.org/pdf/1812.01435 checked for instability and transience (no matching terms). Their work supplies prior stability and second-moment results; source revised manuscript explicitly says its Conjecture 1.12 was already proved by them. This paper does not claim that separate moment conjecture.
- P. Popineau and S. Shneer, “An instability condition for queuing systems with state-dependent departure rates,” arXiv:2304.08853v1 (2023), a related finite state-dependent instability attempt including interference queue examples. The current v2 was withdrawn on 30 July 2023; the abstract explicitly reports an incorrect assumption in Theorem 3, https://arxiv.org/abs/2304.08853. It is not relied upon as an established theorem. The direct exponential near-minimum proof here avoids the disputed hypothesis.
- Perron–Frobenius theory, Rayleigh quotient and exponential Foster–Lyapunov/supermartingale techniques are classical; no novelty claim for those methods. The proposed missing step is the robust near-minimum Perron service inequality coupled with the exponential test to obtain simultaneous positive-probability coordinate escape on arbitrary finite boxes.
- Conventional focused searches on 26 December 2026 for exact title, author names, Conj.1.17, nonmonotone/higher-dimensional instability, Perron/spectral route and related Shneer–Stolyar works returned primary source and adjacent stability literature, no exact matching proof. Direct search of existing research repository by exact source arXiv ID returned no matches. Specialist archive prior review requested; no claim of first priority. The original 2017 posting and source revised PDF numbering are distinguished if they differ.
- Source assumes finitely supported symmetric a. We do not claim non-symmetric lattice theorem, infinite-range dynamics without existence assumptions, or critical equality. Finite theorem B is valid for nonsymmetric irreducible W with positive diagonal and positive heterogeneous arrival rates by its direct proof. No new assertion of stability with unbounded arbitrary initial states, spatial stationary correlations, or stationary moments in the source infinite stable regime. The latter remains a separate question.