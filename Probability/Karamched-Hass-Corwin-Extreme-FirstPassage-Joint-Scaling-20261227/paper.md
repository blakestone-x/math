# Exact joint scaling of extreme discrete first passage: Brownian validity threshold, lattice laws, and entropic collapse

Two independent internal mathematical/source audits passed; priority provisional. Sources: B. R. Karamched, *Entropic collapse and extreme first-passage times in discrete ballistic transport*, New J. Phys. 28 (2026) 084603, DOI 10.1088/1367-2630/ae949c, arXiv:2601.03622v3 (21 July 2026). Section 2 treats N independent discrete-time symmetric walks hitting a one-sided target at integer distance d; section 5, physical p17, explicitly leaves rigorous regimes of discrete/continuum coincidence unproved. It already supplies the k=0 shortest-path entropic collapse at scale N2^(-d)→λ, and general hierarchical graph results, neither claimed new. A. Hass, I. Corwin, E. I. Corwin, Phys. Rev. E 109 (2024) 054101, arXiv:2308.01267, physical pp10–11 treats two-sided independent SSRW baseline, estimates leading behavior and uses a continuous Gumbel approximation based on the Cramér rate. At d proportional to log N this approximation cannot literally be a continuous limit with bounded time fluctuation scale. We prove precise lattice-phase correction and the exact Brownian validity criterion. Lawley arXiv:1909.09883 and 1910.12170 proves classical continuous diffusion extreme asymptotics; arXiv:2008.04496 proves fixed-graph continuous-time random-walk Weibull laws and noncommutation of limits. Those results, ordinary reflection/ballot and Stirling, and source shortest-path mechanism are credited. We study independent *discrete-time* SSRW on Z only, not shared random media or arbitrary graphs.

## 1. Unified statement for all sequences

Let d=d_N→infty, N→infty, and S a simple symmetric discrete-time walk starting at zero. Let τ_d first hit d, or alternatively first hit either ±d. Label m=1 or 2 respectively. T_j denotes the j-th fastest among N independent copies (fixed j≥1). All passage times lie on the grid d+2k, k≥0. Put ℓ=log N, and for n=d+2k≥d define F_d(n)=P(τ_d≤n). Write

I(v)=((1+v)log(1+v)+(1−v)log(1−v))/2, 0≤v≤1, I(1)=log 2.

For any sequence of such times, the following formulas classify all possible extreme-count limits:
- k fixed: F_d(d+2k)~m 2^(-d) d^k/(4^k k!).
- k→infty and d²/n→infty: F_d(n)~m sqrt(2n/π)/[d sqrt(1−d²/n²)] exp(−n I(d/n)).
- d²/n bounded (hence n≫d and k→infty): F_d(n) is bounded below away from zero.
- n<d: F_d(n)=0.

Uniformity is in the sequential sense within each regime, so subsequences classify arbitrary joint oscillations. At every threshold with NF→λ∈[0,infty], the number of arrivals is asymptotically Poisson(λ) when λ finite, and diverges in probability otherwise. Thus P(T_j>n)→exp(−λ)sum_{i=0}^{j−1}λ^i/i! (0 for λ=infty). For multiple ordered thresholds with finite intensity limits, counts in disjoint intervals are jointly independent Poisson in the limit by elementary multinomial convergence. This gives the complete grid laws even when no canonical centered limit exists.

### Diffusive extreme region ℓ/d→0

Define
H_m(t)=t I(d/t)+log[d sqrt(1−d²/t²)/sqrt(2t/π)]−log m, t>d.
Let b>d+2 solve H_m(b)=ℓ, and set v_b=d/b, a=[−(1/2)log(1−v_b²)]^(-1). This solution exists uniquely in t≥d+2 for all large N in this regime. Then
b~d²/(2ℓ), a~d²/(2ℓ²)→infty,
and the centered/scaled j-th extreme (T_j−b)/a converges to the j-th point of a Poisson process on R with intensity e^z dz, equivalently survival P_j(z)=exp(−e^z)sum_{i=0}^{j−1}e^{iz}/i!. Convergence in all positive absolute moments holds as well.

Now set b_B equal to the unique solution N m erfc(d/sqrt(2b_B))=1 and a_B=2b_B²/d². This uses the one-sided Brownian first-hit distribution or twice that for two-sided; the actual two-sided Brownian probability has negligible overlap here, so this is the correct Brownian Gumbel center. Both b_B and a_B have the leading asymptotics above. The unmodified Brownian Gumbel normalization is valid for the discrete walk **if and only if d/(log N)^(3/2)→infty**. In the critical window ℓ³/d²→r∈(0,infty), (T_j−b_B)/a_B has the j-th Poisson extreme shifted to the right by 2r/3, with all absolute moments. If ℓ³/d²→infty while ℓ/d→0, the Brownian-normalized T_j tends to +infty in probability even though T_j/b_B→1. Thus leading mean approximation and full fluctuation-law approximation have different conditions.

### Finite-speed region ℓ/d→c∈(0,log2)

The same b from H_m(b)=ℓ satisfies b/d→1/v_c, with v_c∈(0,1) the unique root I(v_c)/v_c=c. Put κ_c=−(1/2)log(1−v_c²)>0, b_grid=d+2 floor((b−d)/2), r_N=b−b_grid∈[0,2). Along each subsequence r_N→r∈[0,2], for fixed integer z
P((T_j−b_grid)/2>z)→exp(−e^{κ_c(2z−r)})sum_{i=0}^{j−1}e^{iκ_c(2z−r)}/i!.
Every absolute moment converges along these subsequences. This is lattice-valued, not literally continuous Gumbel. In particular mean time is b+O(1); the O(1) correction and variance have grid-phase dependence in general. The same leading Cramér ratio was already used by Hass et al.; the exact reflection prefactor in H_m and grid-phase law are needed for the actual O(1) fluctuations.

### Ballistic and entropic collapse ℓ/d→log 2 or larger

If N m 2^(-d)→infty, T_j−d→0 in probability and every positive moment. In particular ℓ/d→c>log2 implies this.

For every fixed k≥0, if N m 2^(-d)d^k/(4^k k!)→λ∈(0,infty), then
P(T_j=d+2k)→1−exp(−λ)sum_{i=0}^{j−1}λ^i/i!,
P(T_j=d+2k+2)→exp(−λ)sum_{i=0}^{j−1}λ^i/i!.
All other mass vanishes, with convergence of moments of T_j−d. This gives the entire fixed-delay hierarchy. k=0,j=1 is Karamched's already identified limit.

More generally in ℓ/d→log2, let k_* be the smallest integer with N F_d(d+2k_*)≥1 (exists because one-sided/ two-sided hitting a.s.). Then k_*=o(d); along every subsequence, after passing to a further subsequence if necessary, the law of (T_j−d)/2−k_* has one of the following limits:
(A) if N F_d(d+2k_*)→λ∈[1,infty), law supported on {0,1} with upper mass P_j(log λ);
(B) if N F_d(d+2k_*)→infty and N F_d(d+2(k_*−1))→η∈[0,1], law supported on {−1,0} with upper mass P_j(log η) (interpreted as 1 at η=0).
For k_*=0 set F_d(d−2)=0. Thus every limiting centered law has at most two adjacent delay values, not just the fixed shortest-path transition. All moments converge along these subsequences. Combined with the general sequential classification above, this covers all sequences of ℓ/d including oscillatory cases.

## 2. Exact reflection and uniform endpoint tail

For one-sided τ and n=d+2k, reflecting after first hit of d yields
F_d(n)=P(S_n≥d)+P(S_n>d).
Indeed paths ending below d but having hit d biject with paths ending above d. Equivalently if p=2^(-n)binom(n,k)=P(S_n=d), then
F_d(n)/p = 1+2 sum_{j=1}^k R_j,
R_j=prod_{i=0}^{j−1}(k−i)/(n−k+i+1).
For k fixed, R_j=O((k/n)^j), so F~p~2^(-d)d^k/(4^k k!). For k→infty, Stirling uniformly in both binomial counts gives
p~sqrt(2/[π n(1−v²)]) exp(−nI(v)), v=d/n.
Let r=k/(n−k)=(1−v)/(1+v). Then R_j≤r^j. If v bounded below away from zero, dominated convergence for the geometric tail gives (1+2ΣR_j)~(1+r)/(1−r)=1/v (when v→1, both sides tend to one). If v→0, n v²→infty by hypothesis. For fixed H>0 and j≤H/v, the product relative to r^j has logarithmic error O(j²/k+j²/(n−k)+j/(n−k))=O_H(1/(n v²))→0. Since k~n/2 and n v²→infty also guarantees H/v<k, all such terms exist. The rest of geometric tail relative to Σr^j is O(e^(−2H)), uniformly. Let H→infty. This proves F/p~1/v and hence stated full asymptotic prefactor. If d²/n bounded, n→infty and CLT (or reflection) gives a positive lower bound for P(S_n≥d).

For two-sided target, union of one-sided events has probability 2F minus intersection. Intersection requires reaching one boundary then the other (distance 2d); strong Markov bounds it by 2F_d(n)F_{2d}(n) using one-sided F. By Chernoff (or bounded-step mgf) F_{2d}(n)≤2 exp(−(2d)²/(2n))→0 in rare time region d²/n→infty, including fixed k; indeed overlap impossible for n<3d. Therefore factor m=2 is exact asymptotically. For all n, two-sided survival ≤one-sided survival. The general arrival count theorem follows from independent Bernoulli trials; if NF→infty then count diverges in probability by variance at most its mean and Chebyshev.

## 3. Exact centers and Brownian criterion

Derivative H_m'(t)= (1/2)log(1−v²)+(3v²−1)/(2t(1−v²)). For t≥d+2, if v²≤1/3 both terms nonpositive with strict first. Otherwise the positive log-prefactor derivative term is <v²/[t(1−v²)]≤v²/2 because t(1−v²)=(t−d)(1+v)≥2; and −log(1−v²)/2≥v²/2. Hence H strictly decreases. At t=d+2 its value=d log2−log d+O(1) by expansion; as t→infty H→−infty. For ℓ/d→0 or c∈(0,log2), unique b follows. In diffusive region comparing t~constant*d²/ℓ gives H=t v²/2+O(t v⁴)+O(logℓ), so b~d²/(2ℓ). For finite speed, comparing t/d bounded in (1,infty) gives H/d→I(v)/v, strictly increasing as a function of v because vI'(v)−I(v)=−(1/2)log(1−v²)>0; its range (0,log2). For diffusive region, scale a=1/κ(v_b)~2/v_b², a/b~1/ℓ, H'(b+O(a))=−(1+o(1))/a by derivative formula since log-prefactor derivative O(1/b)=o(1/a). Thus H(b+a z)=ℓ−z+o(1); grid rounding O(1) is o(a). Exact endpoint calculation yields NF→e^z. For finite-speed region H'(b+O(1))→−κ_c, giving the claimed ordered lattice law with r_N. No continuous interpolation is asserted at finite speed.

Brownian one-sided CDF is erfc(d/sqrt(2t)); Mills asymptotics give exp(−d²/(2t))sqrt(2t/π)/d (1+O(t/d²)). Brownian counterpart of H without nonquadratic term and sqrt(1−v²) solves the center up to o(1) of log intensity. For t=b_B+a_B z in ℓ/d→0, grid rounding is negligible and log[N m erfc(d/sqrt(2t))]=z+o(1). The ratio of discrete F to m erfc is
(1+o(1))/sqrt(1−v²) exp[−t(I(v)−v²/2)].
Use I(v)=v²/2+v⁴/12+O(v⁶), a convergent analytic series with positive coefficients. Then t(I(v)−v²/2)=(2/3)(ℓ³/d²)(1+o(1)); valid relatively even if the latter diverges. If ℓ³/d² tends finite, log NF→z−2r/3. If it diverges, log NF→−infty; hence all finite Brownian-grid thresholds are missed. For necessity without assuming ℓ/d→0, consider subsequence with d/ℓ bounded. If t<d, survival is one; otherwise Chernoff and reflection give F≤2m exp(−t I(d/t)), with I(v)≥v²/2+v⁴/12 for 0≤v≤1. The quadratic term is ℓ+O(logℓ) (at grid rounding downward it can only increase), while quartic term ≥cℓ on that subsequence (since d/ℓ bounded). Thus NF→0. If Brownian normalized law is the unshifted continuous Poisson extreme, every subsequence must therefore have ℓ/d→0 and ℓ³/d²→0. Sufficiency already proved. This establishes sharp iff d≫ℓ^(3/2), not merely leading diffusion scaling.

## 4. Ballistic hierarchy and moving quantile

One-sided ballot formula for exact first passage at d+2k is
p_k=d/(d+2k) 2^(−d−2k) binom(d+2k,k), k≥0.
It follows by cyclic ballot count or the standard first-hitting reflection identity. Ratio
p_{k+1}/p_k=(d+2k)(d+2k+1)/[4(k+1)(d+k+1)].
For k≤η_0 d with a fixed sufficiently small η_0 (e.g. 1/32), this is bounded below by a universal L_0>1 for all large d. For k=o(d) the ratio tends uniformly to infinity along such sequences, and so does ratio F(d+2k+2)/F(d+2k), by summing the inequalities p_{j+1}≥minimum ratio*p_j for j≤k. For two-sided target all these times <3d, events disjoint and F exactly twice one-sided. These inequalities and fixed-k asymptotics prove the fixed-delay law immediately; previous counts vanish and next diverge.

When ℓ/d→log2, for every fixed η>0, n≈(1+2η)d has rate nI(d/n) strictly less than d log2 by a constant multiple of d. Full endpoint asymptotic implies NF→infty at such n, so k_*=o(d). By minimality, NF at k_*−1<1 and at k_*≥1. Neighboring ratio→infty; all intensity before k_*−1 vanish and after k_*+1 diverge; depending on finite or infinite subsequential limit at k_*, either case (A) or (B) follows. If N m 2^(-d)→infty then k_*=0, no arrivals beforehand and count at d→infty. These conclusions require no limiting ratio between N and d beyond stated conditions.

## 5. Absolute-moment convergence

We give uniform integrability on centered scales, for each fixed j. For Bin(N,p) counts, P(count≥j)≤Np and P(count<j)≤C_j exp(−Np/2) whenever N≥2j and Np≥1; the latter by summing binomial probabilities using (1−p)^(N−i)≤exp(−Np+i p)≤e^j exp(−Np), then absorbing the fixed polynomial in Np into exp(−Np/2). In all regimes, the one-sided reflection identity also gives survival bound P(τ_d>n)≤C d/sqrt n for n≥d: cancellation of tails leaves the probability that S_n lies in a central interval of length O(d), and maximal binomial mass≤C/sqrt n (Stirling); parity rounding harmless. Choose constant K large so for n≥Kd² the bound is ≤1/2. The j-th extreme survival is at most C_j N^{j−1}(Cd/sqrt n)^(N−j+1) there. Integrating any fixed power over n≥Kd² gives exponentially small in N times polynomial in N times (Kd²)^q, for N sufficiently large. This controls even very large absolute d since centered scale may itself grow: relevant normalized ratios d²/a=O(ℓ²) in diffusive region; d²=O(ℓ²) in finite-speed and near-ballistic regions; and for superballistic d≤Cℓ eventually whenever N2^-d→infty.

In diffusive region, for n∈[b/2,2b], all endpoint approximations hold uniformly by the sequential estimate in §2, and −H'(n) lies between constant multiples of 1/a by formula in §3. Thus normalized early tails have bound C exp(−c|z|), late tails C_j exp(−c exp(c z)) for z≥0, on that range, with bounded grid correction. For n<b/2 probability of early T_j≤n is at most the value at b/2, exponentially small in ℓ, and possible centered negative scale has length O(ℓ). For n>2b to Kd² late survival is bounded by value at 2b, ≤C_j exp(−N^c); normalized interval length O(ℓ²). The far-tail estimate above covers beyond Kd². All normalized moments uniformly integrable. At bounded Brownian shift r, same follows from a_B/a→1 and (b−b_B)/a_B→2r/3 (monotone h and discrete center calculation), not merely weak convergence.

For finite-speed region restrict to |n−b|≤εd with fixed small ε so v remains in compact (0,1). Here −H' bounded away from zero and infinity, giving exponential early and double-exponential late centered tails; at endpoints |n−b|=εd, bounds respectively exp(−c d) and exp(−exp(c d)). Outside this interval until Kd², monotonicity and natural lower support give negligible moments; far tail as above. For near-ballistic, center at k_* (or fixed k in the fixed-delay case). For k≤k_*−1, NF≤L_0^{−(k_*−1−k)}; for k_*≤k≤η_0 d, NF≥L_0^{k−k_*}. Use count bounds to get exponential lower and double-exponential upper centered tails on these ranges. For k>η_0 d until Kd², late survival≤C_j exp(−exp(c d)), as k_*=o(d). Beyond use generic tail. If N2^-d→infty with no near-ballistic assumption, k_*=0 and same positive-delay bounds apply; far tail polynomial d²≤Cℓ². All centered moment convergence statements follow by these bounds. For fixed threshold λ at k fixed use k (rather than k_*) and intensity bounded above/below to get the same estimates. No centered Brownian moment convergence asserted in divergent-shift regime.

## 6. Priority and interpretation

Current GitHub repo code searches Karamched, entropic collapse, Hass Corwin first passage, 2601.03622 yielded no relevant internal candidate (last source query to be repeated at release). Conventional primary searches directly located August 2026 source, 2024 SSRW baseline and Lawley 2020 continuous effects, no exact all-joint-scale phase or sharp Brownian centered-law iff identified. Direct WRS/Hexagon/aiXiv query endpoints returned inaccessible in web tool; indexed site/source searches had no matching result. Priority remains provisional; author mechanism and known leading regimes credited. Karamched's discussion is answered rigorously for its motivating lattice, not for every graph family. The practical concept is a sharp limit on replacing discrete transport by continuum diffusion for earliest arrivals among many independent travelers: matching the typical extreme time requires weaker conditions than matching its fluctuation distribution. No empirical or device claim.
