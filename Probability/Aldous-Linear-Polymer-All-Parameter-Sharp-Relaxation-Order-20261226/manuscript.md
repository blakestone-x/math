# Uniform relaxation scale for the Aldous linear-polymer coagulation–fragmentation chain
Independent internal mathematical audits passed, 26 December 2026. Priority provisional; no external peer review.

## 1. Exact model and theorem
Write m=(m_j)_{j=1}^n for numbers of clusters of sizes j, with Σ j m_j=n. Continuous-time fragmentation splits a cluster of size j at any one of its j−1 internal edges at rate β per edge, so for i<j/2 the rate to replace size j by sizes i,j−i is 2β m_j, and for i=j/2 it is β m_j. Coagulation merges any unordered distinct pair of clusters at rate 2/n. Thus rates for distinct sizes i,k are 2 m_i m_k/n, and for equal size i are m_i(m_i−1)/n. Both are exactly the source model; self-mergers are excluded. The chain is irreducible by splitting to singletons and merging, reversible with
\[
 \pi(m)\propto (\beta n)^{c(m)}\prod_j\frac1{m_j!},
 \quad c(m)=\sum_jm_j.
\]
Write \(\tau(n,\beta)=1/\operatorname{gap}\) for its continuous-time relaxation time, positive since n≥2 and β>0.

Theorem. There are universal constants 0<c<C<∞ such that
\[
 \boxed{\quad
 \frac{c}{\beta+\sqrt\beta+n^{-1}}
 \ \le\ \tau(n,\beta)\ \le\
 \frac{C}{\beta+\sqrt\beta+n^{-1}}\quad}                            (1)
\]
for every n≥2, β>0. In particular for β_n∼b/n with fixed b>0, \(\tau(n,\beta_n)=\Theta_b(\sqrt n)\), answering the specific order conjecture in the Aldous notes. For n^-2≪β≤1 the order is β^-1/2; for β=O(n^-2) it is n (with the displayed uniform formula valid even for β→0); and for β≥1 it is β^-1. We do not claim exact leading constants or a cutoff theorem. Our lift also has mixing time O((log n)/√β) in the intermediate regime specified below, but no direct transfer of lift total-variation mixing to the non-Markov projected path is asserted.

## 2. Circle cut lift and exact Dirichlet comparison
Let the lift range over nonempty subsets A of the n edges of a labeled circle of n items (equivalently cyclic cuts, allowing the usual two-edge circle for n=2). Each uncut edge becomes cut at rate β. Each cut edge becomes uncut at rate (s−1)/n when s=|A|, so the last cut cannot be removed. This is the source exchangeable lift. Its reversible probability law is
\[
 \widetilde\pi(A)\ \propto\ \frac{(\beta n)^{|A|}}{(|A|-1)!}.
\]
Indeed the weight ratio for adding one cut is β n/s, exactly the ratio of rates β / (s/n). The cluster multiset φ(A) is the multiset of cyclic block lengths, including one cluster size n at s=1.

For any m with c=Σm_j, the number of cut subsets with these block lengths is \(n(c-1)!/\prod_jm_j!\). To count, choose a marked cut edge among n possibilities and order the c cluster lengths along the circle in c!/∏m_j! ways. This determines a subset with marked cut, and any subset is counted exactly c times. Thus pushforward of \(\widetilde\pi\) is exactly π. Conditional on m and on a uniformly chosen one of its c cuts as starting mark, the cyclic ordered block-size list is uniformly distributed over all permutations of that multiset.

Dirichlet equality: for every real function g on cluster multisets,
\[
 \widetilde{\mathcal E}(g\circ\phi,g\circ\phi)=\mathcal E(g,g),
 \qquad \operatorname{Var}_{\widetilde\pi}(g\circ\phi)=\operatorname{Var}_{\pi}(g).
                                                               (2)
\]
To verify the energy identity, conditional on m the fragment rates of φ(A) are deterministic and the stated rates follow by cutting each of the j−1 internal edges of each size-j block, including the unique middle split. For coagulation at c≥2, a particular oriented consecutive pair in the cyclic block order has sizes distinct i,k in either order with probability \(2m_i m_k/[c(c-1)]\); for i=k the probability is \(m_i(m_i-1)/[c(c-1)]\). There are c cuts, each disappearing at rate (c−1)/n. Thus the conditional stationary averaged coagulation rates are exactly 2m_i m_k/n or m_i(m_i−1)/n, respectively. This counting includes c=2, where two cuts bound the same two blocks; their combined rate is correct. At c=1 there is no coagulation. Substitution in the reversible energy sum proves (2). We do not need a Markovian law for φ(A_t) conditional on its past; stationary averaged transition rates suffice.

By the variational characterization, (2) gives gap(cluster)≥gap(lift), or τ(cluster)≤τ(lift). Separately, the count s=c(m) is genuinely a Markov birth-death function of the cluster chain, since total cluster-count increase rate β(n−s) and decrease rate s(s−1)/n depend only on s; likewise it is the count of cuts in the lift. Its stationary law satisfies
\[
 p_s\ \propto\ {n\choose s}\frac{(\beta n)^s}{(s-1)!},\qquad
 \frac{p_{s+1}}{p_s}=\frac{\beta n(n-s)}{s(s+1)},\quad 1\le s<n.    (3)
\]
Testing cluster functions of s is enough for lower relaxation bounds.

## 3. Improved coupling for the lift
Two distinct cut configurations are called near if either one contains the other and they differ by one element (type I), or they have equal cardinality and differ by replacing one element (type II). These include a connecting graph on all nonempty cut sets, with path length at most 2n (first add elements of target, then delete unwanted elements, ensuring nonempty). We give a continuous-time coupling which starts near and stays near until meeting, then uses identical transitions.

For type I let A⊂A' with extra edge e and |A|=s.
* Births at any edge outside A' occur together at rate β. Deaths at common occupied edges occur together at rate (s−1)/n.
* Birth at e in A at rate β or death at e in A' at rate s/n causes immediate meeting.
* For each common occupied edge f, the remaining death in A' at rate 1/n gives a type-II pair differing by e and f.
All specified marginal rates are correct, and no other changes occur.

For type II let A\A'={e}, A'\A={f}, both size s. Synchronize births and deaths of edges outside the two exceptional sites whenever their occupancy agrees. Couple the birth at f in A with the birth at e in A' at common rate β; both then contain e,f and meet. Couple the death at e in A with the death at f in A' at rate (s−1)/n; both then omit e,f and meet. This death rate is zero when s=1, preserving nonempty marginals. All rates correct. Thus from any near state, until coalescence ζ the instantaneous rate of coalescing is at least
\[
 h(s)=\beta+(s-1)/n,                                             (4)
\]
where s denotes the count of the first chain A (type I is initially ordered so A is smaller and remains so until conversion; type II counts equal). In particular it is always at least β. Let the first chain continue with its ordinary marginal law after meeting; its count Q_t has rates
\[
 a_s=\beta(n-s),\qquad d_s=s(s-1)/n.                              (5)
\]
All couplings are joint Markov chains, and the bound applies to every current near pair, not only at stationarity.

For β≥1 (indeed any β), survival probability from a near pair is at most e^-βt by (4). Chaining along near paths gives any-pair TV bound ≤2n e^-βt, hence the lift spectral gap is at least β. One can see the latter without using a mixing-time inequality with stationary-mass constants: any nonzero eigenfunction f of the reversible finite lift satisfies |E_A f(A_t)−E_A' f(A_t)|=e^-λt|f(A)−f(A')|; the TV bound for any pair with unequal f forces λ≥β as t→∞. For the intermediate small-β regime we will improve this argument using the count process, not worst-case h(1).

## 4. Intermediate regime: β≤1 and n√β large
Let μ∈(0,1) solve μ²=β(1−μ), and q=nμ. For 0<β≤1, μ≤(√5−1)/2<2/3 and
\[
 \sqrt{\beta/3}\le\mu\le\sqrt\beta.
\]
Throughout this section require q≥q0 for a sufficiently large universal constant q0, to be chosen below; it can absorb all integer roundings. Put H=floor(q/4) and J=floor(H/2). These are integers with J≥2 once q0 large.

### 4.1. Hit and remain above a mesoscopic count
For s<H, from (5),
\[
 a_s-d_s\ge\beta(n-H)-H^2/n
 \ge \beta n(1-1/6-1/16)>\beta n/2,
\]
using H≤q/4≤n/6 and q²/n=β(n−q)≤βn. From any count below H, stop at the first hit of H. For initial s<H, the stopped process Q_{t∧T_H}≤H, and Dynkin's formula gives \((\beta n/2)E(t∧T_H)\le H\). Monotone convergence yields E T_H≤2H/(βn). From any count already at least H take T_H=0 (first attainment of ≥H). Hence, taking T0=8H/(βn), with probability at least 3/4 a count ≥H has been attained by T0, uniformly over any initial count.

For J<s<H the local downward/upward jump rate ratio satisfies
\[
 d_s/a_s\le H^2/[n\beta(n-H)]\le (1/16)/(5/6)<1/4.
\]
From H−1, the probability to hit J before H is at most \(4^{-(H-1-J)}\). Proof: let ρ=1/4, f(s)=ρ^s. Its generator in the interval J<s<H is \(ρ^s[a_s(ρ-1)+d_s(ρ^{-1}-1)]\le0\). Stopping this bounded supermartingale at either boundary shows \(P_{H-1}(T_J<T_H)\rho^J\le\rho^{H-1}\). Both boundaries reachable and the finite killed interval exits a.s.; optional stopping or bounded convergence applies.

After any time at which count≥H, a subsequent visit to J must be preceded by a jump H→H−1 and an excursion hitting J before returning to H. Over a deterministic total time horizon T, the expected number of jumps H→H−1 is at most \(T\,H(H-1)/n\), because their predictable rate is d_H times the indicator of being at H. By the strong Markov property at each attempt time, a union bound gives probability at most
\[
 T\frac{H(H-1)}n\,4^{-(H-1-J)}                                  (6)
\]
that any such attempted excursion starting by T succeeds, allowing its eventual success even after T. This bound is uniform in starting count; no need for a stationarity assumption. An initial count below H cannot cause a counterexample before first attaining H, because only subsequent excursions are being counted.

Take T1=4n/(J−1), T=T0+T1. The estimates μ≈√β and H,J≈q imply T≤C1/√β for a universal C1, and \(T H(H-1)/n\le C2 q\). In detail T0 scales H/(βn)≤μ/(4β)≤1/(4√β) times8; T1 ≈n/q=1/μ≤√3/√β, and \(T H^2/n\le C1 n\mu^2/\sqrt\beta\le C1 n\sqrt\beta\le \sqrt3 C1 q\). Thus (6) tends to zero uniformly as q grows, and q0 can be taken sufficiently large that it is at most1/4. With probability at least 1/2, the marginal count is ≥H at some time ≤T0 and never subsequently hits J up to T. On that event Q_t≥J for all t∈[T0,T], so the integral of h satisfies
\[
 \int_0^T h(Q_t)\,dt\ \ge\ T1(J-1)/n=4.                        (7)
\]

### 4.2. Turn the occupation estimate into a spectral bound
For a near pair before coalescence the actual conditional killing intensity is at least h(Q_t). The process
\[
 Z_t=\mathbf1_{\{\zeta>t\}}\exp\!\left(\int_0^t h(Q_u)\,du\right)
\]
is a nonnegative supermartingale from 1: while alive its deterministic compensator drift equals h minus the actual killing rate, at a kill it becomes zero forever. This can be justified directly from the finite joint generator, or by the standard compensator for the single killing counting process; h bounded for fixed n,β, so all on finite horizons integrable. Therefore
\[
 P(\zeta>T,\ \textstyle\int_0^T h(Q_u)\,du\ge4)\le e^{-4}.
\]
No independence of the count and killing is assumed. Combining with (7), the uniform noncoalescence probability at time T is at most \(1/2+e^{-4}<3/4\) for every initial near pair. The continuing marginal count is exactly (5), so (7) applies even on sample paths that meet early.

The pair stays near or identical; iterate this constant survival bound at integer multiples of T using the Markov property of the pair. For an arbitrary near starting pair the TV distance is at most \((3/4)^{\lfloor t/T\rfloor}\). By triangle inequality along paths of at most 2n near pairs, the same arbitrary-pair bound has prefactor 2n. The eigenfunction argument of Section 3 now gives gap(lift)≥\(\log(4/3)/T\ge c_1\sqrt\beta\), and also lift mixing time O((log n)/√β). By (2), cluster relaxation time ≤C_3/√β. This proves the conjectured upper bound in the source scaling β∼b/n, since q≈√bn→∞, and in the full intermediate regime.

## 5. Ultra-sparse regime: q bounded
Suppose β≤1, q<q0. From βn²=q²/(1−μ)≤3q0² we have βn²≤C0 for fixed universal C0. Conversely we will prove the stated estimates whenever βn²≤C0, even if β is not separately ≤1.

For the birth-death count (3) the adjacent ratio satisfies r_s≤C0/[s(s+1)], so for every s and every j≥s,
\[
 p_j/p_s\le C0^{j-s}/((j-s)!)^2,
 \qquad \sum_{j=s}^n p_j/p_s\le e^{C0}.
\]
The usual birth-death hitting-time formula, which follows by taking successive differences in the first-step equations, gives
\[
 E_k T_1=\sum_{s=2}^k\frac{\sum_{j=s}^n p_j}{d_s p_s}
 \le n e^{C0}\sum_{s=2}^\infty\frac1{s(s-1)}
 =n e^{C0}.                                                     (8)
\]
For completeness let e_s=E_s T1, e_1=0, δ_s=e_s−e_{s-1}. The Poisson equation gives \(d_s δ_s-a_sδ_{s+1}=1\), with a_n=0. Multiply by p_s, use detailed balance p_s a_s=p_{s+1}d_{s+1}, then sum from s to n to get δ_s=(Σ_{j=s}^n p_j)/(p_s d_s), proving the formula. Irreducible finite chain ensures hitting expectations finite; n=2 allowed.

Starting from any cluster configuration, its count hits1 by S=2n e^{C0} with probability at least 1/2 by (8). Count1 corresponds to the unique partition consisting of the single cluster of size n. At that state the only outgoing transitions are splits, total β(n−1)≤C0/n. Conditional on the hit time, by the strong Markov property probability of no subsequent transition until S is at least exp(−2C0 e^{C0}). Consequently every initial state has probability at least δ0=½ exp(−2C0 e^{C0})>0 of being at this same unique partition at time S. This is a Doeblin minorization of the actual cluster chain (not the lift). The transition P_S is a common atom of mass δ0 plus a residual kernel of mass1−δ0, so pairwise TV contracts by at most1−δ0 per step S. By the finite eigenfunction argument, its gap is at least −log(1−δ0)/S≥c_2/n. Thus cluster τ≤C_4 n in the ultra-sparse regime, even when β n² tends to zero. The lift can retain an almost frozen random singleton cut label when β is tiny, which is intentionally avoided by this direct cluster-atom argument.

## 6. Matching lower bounds
Let X be a stationary count, so E a_X=E d_X. Its count function has Dirichlet energy E a_X≤β n. From (2)'s counterpart for the genuine count process, the cluster relaxation time is at least Var(X)/(E a_X).

Large β≥1: stationarity of the squared centered count gives
\[
 E a_X=-\operatorname{Cov}(X,a_X-d_X)
 =\beta\operatorname{Var}(X)+\operatorname{Cov}(X,X(X-1)/n).
\]
Indeed the generator on squared centered count is \(2(X-EX)(a_X-d_X)+a_X+d_X\). For g(s)=s(s−1)/n, its discrete Lipschitz constant on 1,...,n is at most2. With X' independent copy, \(\operatorname{Cov}(X,g(X))=\frac12E[(X-X')(g(X)-g(X'))]\le2\operatorname{Var}(X)\). Therefore \(\tau\ge1/(\beta+2)\ge1/(3\beta)\).

Ultra-sparse β n²≤C0: from (3) the same ratio bounds with s=1 show p_1≥e^-C0 and p_2/p_1=β n(n−1)/2≥βn²/4 since n≥2. Using independent copies to write Var(X)=½E(X-X')² gives Var(X)≥p_1p_2≥e^-2C0 βn²/4. Thus τ≥e^-2C0 n/4. This bound remains valid as β→0, although both the numerator and denominator of its Rayleigh quotient vanish.

Intermediate β≤1, q≥q0: we show Var(X)≥c_3 q uniformly by a local stationary atom bound; no normal approximation required. Extend r_s in (3) to real s∈(0,n). It is strictly decreasing, and since β n(n−q)=q², r(q)=q/(q+1)<1 and r(q−1)>1 for q>1. Consequently a maximum stationary mass is attained at integer k with |k−q|≤1 (if equality of adjacent masses, choose such a mode). For |s−q|≤2√q and q≥q0 large, s≥q/2 and n−s≥n/4 (since q≤(2/3)n and 2√q≤n/12 for sufficiently large q), so
\[
 \left|\frac{d}{ds}\log r_s\right|
 =\frac1{n-s}+\frac1s+\frac1{s+1}\le C_5/q.
\]
Also |log r(q)|≤1/q. Hence for integer j with |j−q|≤√q, products of successive ratios between its probability and that of mode k have logarithms bounded in absolute value by a universal constant C6: there are at most √q+2 factors, each has |log r_s|≤(1+C5(√q+2))/q. Thus p_j≥e^-C6 p_k for at least floor(√q) indices j. Summing yields p_k≤C7/√q, an absolute bound on every atom. For q0 sufficiently large, an interval of radius \(\sqrt q/(8C_7)\) about any real number contains at most \(1+\sqrt q/(4C_7)\) integer values, so its total probability is at most1/2. Apply around EX to obtain \(\operatorname{Var}(X)\ge (\sqrt q/(8C_7))^2/2=c_3 q\). Therefore
\[
 \tau\ge c_3 q/(\beta n)=c_3\mu/\beta\ge c_3/\sqrt{3\beta}.
\]
This matches the order of the upper bound. Exact asymptotic prefactors are not asserted.

For β≥1, β+√β+n^-1 lies between β and (5/2)β for n≥2. For β≤1,q≥q0, √β≥q/n≥q0/n and β≤√β, so the sum is between √β and (2+1/q0)√β. For β≤1,q<q0, √β≤√C0/n, β≤√β, so the sum lies between n^-1 and (1+2√C0)n^-1. All regional two-sided estimates therefore combine into (1) with universal positive constants. This completes the proof.

## 7. Prior and limitations
Primary direct Aldous open-problem web page and linked notes checked Dec26 2026; the latter Proposition1 and p4 specifically suggest √n relaxation at β∼b/n, contrasting then-known upper n. Our theorem supplies that order and all scaling regimes uniformly. Source reversible distribution, cyclic lift, count chain, prior fixed-β upper and lower, and qualitative D1/D2 coupling idea credited. Key improvements are corrected explicit marginal coalescence rates, mesoscopic occupation/killing block bound, and using projected Dirichlet equality rather than claiming exact path lumpability from mere exchangeability, plus direct one-cluster atom in the ultra-sparse regime and uniform count variance estimates. The general reversible coagulation-fragmentation literature cited by Aldous (Durrett–Granovsky–Gueron, Kelly, Hingant–Yvinec) and standard finite-chain reversible variational, optional stopping, and birth-death first step techniques are prior. No result for arbitrary different coagulation or fragmentation kernels claimed; specifically constant per-pair merge rate 2/n, per-link split rate β and linear-polymer state space.

Conventional exact source-title and model searches Dec26 2026 located the source and adjacent literature, not an exact matching relaxation-scale theorem; internal exact source URL identifier search found zero. Specialist archive gate not exhaustive, novelty provisional. No external publication, repository edits, or peer-review claim.

