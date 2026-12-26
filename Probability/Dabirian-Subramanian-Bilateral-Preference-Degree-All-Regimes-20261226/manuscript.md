# Degree laws and concentration in bilateral preference random graphs

Mathematical answer, in the asymptotic regimes specified below, to two explicit questions in Hossein Dabirian and Vijay Subramanian, *Connectivity of a family of bilateral preference random graphs*, J. Appl. Probab. 63 (2026), 552–579, DOI 10.1017/jpr.2025.10051, preprint arXiv:2209.05677 §1, pp.2–3 under “Open Problems”: the limiting distribution of the standardized degree and its variance despite dependence, and conditions for concentration of vertex degrees around their mean. We determine a non-Gaussian limit throughout the growing-preference/growing-complement regime, all bounded boundary regimes, and a necessary and sufficient criterion for simultaneous relative concentration of every vertex degree. We also determine the limiting empirical degree law. The fixed-k root law is established prior (Moharrami et al., credited below); no new claim for that regime. We do not address the source's exact connectivity window or diameter questions. Independent internal mathematical audit passed; external review and publication priority remain provisional.

## 1. Model and statements

Assign independent Uniform[0,1] weights W_uv=W_vu to every unordered edge of K_n. Each vertex prefers its k lightest incident edges, and the pair is retained precisely if both endpoints prefer it. Write N=n−1, 1≤k≤N, D_i degree of vertex i in LK(n,k), D=D_1 (or equivalently degree of a uniform vertex). Let φ, Φ denote the standard normal density and CDF, and define
    
    σ² = k(1−k/N), g(z)=z Φ(z)+φ(z),
    m_*=1/√π, v_*=1/3+(√3−2)/(2π)>0.

**Main theorem, all diverging regimes.** Suppose k→∞ and N−k→∞, with no restrictions on their relative size or growth rate. Then
    
    (k−D)/σ ⇒ g(Z), Z∼N(0,1),

with convergence of every positive integer moment. In particular
    
    E D = k−m_*σ+o(σ),
    Var D = v_* σ²+o(σ²),
    (D−E D)/√Var D ⇒ (m_*−g(Z))/√v_*.

This is not Gaussian: g is strictly increasing, takes values (0,∞), and the standardized degree limit is bounded above but nondegenerate. All empirical moments of the scaled deficit (k−D_i)/σ converge in probability to the same moments, and the empirical distribution converges weakly in probability to the law of g(Z). Any fixed number of distinct vertices' scaled deficits converge jointly to independent copies.

**Boundary regimes.** If k=k_0≥1 fixed, the root degree converges with all moments to the sum of independent conditional Bernoulli variables with success probabilities q_k(Γ_j) for j=1,...,k, where Γ_j are the successive arrival times of a unit-rate Poisson process and q_k(t)=P(Poisson(t)≤k−1). This is exactly the prior Erlang Weighted Tree root degree law. If N−k=ℓ≥1 fixed, then k−D converges with all moments to a mixed Poisson variable A_ℓ having conditional mean
    
    Λ_ℓ(Γ_ℓ)=∫_{Γ_ℓ}^∞ q_ℓ(t) dt.

Both boundary limits are nondegenerate, so centered and standardized limits follow using their limiting means and variances. When k=N, the graph is complete deterministically; the centered and standardized ratio is undefined because variance zero. The statements characterize all subsequences of integer parameters: any sequence admits subsequences where each of k and N−k either tends to infinity or is fixed. No universal standardized limit across mixtures of genuinely different regimes is asserted.

**Uniform concentration theorem.** Along any sequence 1≤k≤N as n→∞,
    
    max_{i≤n} |D_i−E D| / E D → 0 in probability
       if and only if k/log n → ∞.                             (1)

The logarithm here is natural. For k≫log n, a quantitative upper bound max_i |D_i−E D|=O_P(√(k log n)) follows from the proof. No claim of uniform relative concentration at the connectivity scale k∼c log n; in fact (1) rules it out for every fixed c>0, even though a single vertex concentrates relatively when k→∞.

## 2. Exact conditional mean and covariance at one vertex

Fix vertex 1, write W_j for its N incident independent uniform weights, and W_(k) for the kth order statistic. Conditional on all W_j, the event that neighbor j does not prefer the edge to vertex 1 has probability f_n(W_j), where

    f_n(x)=P(Bin(N−1,x)≥k), q_n(x)=1−f_n(x).

Let I_j be this rejection indicator; the deficit A=k−D is exactly

    A=Σ_j 1{W_j≤W_(k)} I_j,  M=E[A| (W_j)]=Σ_j 1{W_j≤W_(k)} f_n(W_j).

For i≠j among these neighbors, the only shared random variable in I_i,I_j conditional on all star weights is the edge between neighbors i,j. Excluding this common edge leaves independent sets of N−2 edge weights in the two rank counts. Define
    
    a_n(x)=P(Bin(N−2,x)=k−1).

If the common edge has weight V, the conditional probability for I_i is a constant plus a_n(W_i)1{V<W_i}. Thus exact conditional covariance is

    Cov(I_i,I_j|star)=a_n(W_i)a_n(W_j)
                          [min(W_i,W_j)−W_i W_j] ≥0.

In particular, dropping the last bracket and enlarging the sum to all ordered i≠j (the star threshold restriction can only decrease this bound), the expectation of the added covariance sum is at most
    
    N(N−1) (∫_0^1 a_n(x) dx)^2 = N/(N−1),

because ∫_0^1 P(Bin(m,x)=r)dx=1/(m+1) for any integer 0≤r≤m, by beta integration, and is zero if r is outside that range. Each individual conditional variance is ≤ its conditional rejection probability, so

    E[(A−M)^2] = E Var(A|star) ≤ E A + 2                      (2)

for N≥2. We will show EA=O(σ). This covariance argument works even when k is a positive fraction of n or k is near N, not just sparse graphs.

There is also an exact unconditional mean identity: conditional on a particular pair's weight x, its preference events at the two ends are independent, each of probability q_n(x), since their remaining edge sets are disjoint. Thus ED=N∫ q_n(x)^2 dx, while ∫ q_n=k/N by uniform ranks (or beta integrals). Hence

    EA=N∫_0^1 q_n(x) f_n(x) dx.                                (3)

This exact integral is valid in all finite cases; the new feature is its sharp uniform asymptotics and variance law.

## 3. Diverging-regime integral estimates

Suppose k,N−k→∞. Then σ→∞, σ≤√N, and k/σ,(N−k)/σ both diverge. Define x(u)=(k+σ u)/N, valid for −k/σ≤u≤(N−k)/σ. On every bounded interval of u,

    f_n(x(u)) → Φ(u)                                           (4)

uniformly. Indeed Bin(N−1,x(u)) has mean (N−1)x(u)=k+σ u−x(u), variance asymptotic to σ², and tends to normal by the triangular-array Bernoulli CLT (Berry–Esseen bound O(1/σ) uniformly on compact u because the sum of third absolute centered moments is at most variance). The integer threshold k and the bounded shift x(u) have negligible effect. Uniformity also follows from monotonicity and continuity of Φ.

Uniform tail control needed as endpoints may diverge very unequally. For binomial with number of trials N−r, r fixed, its variance at x(u) is ≤ N x(u)(1−x(u))≤σ²+σ|u|, since x(1−x) is 1-Lipschitz on [0,1]. For u≤−2r−2, the gap between k−r+1 and mean (N−r)x(u) is
    
    k−r+1 −(N−r)x(u) = −σ u−r+1+r x(u) ≥ σ|u|/2

when σ≥1. Bernstein's upper-tail bound, using the gap and the displayed variance, shows (with universal c>0 up to dependence on fixed r)

    P(Bin(N−r,x(u))≥k−r+1)
                  ≤ exp(−c min(u²,σ|u|)) ≤ exp(−c |u|)       (5)

on that negative tail. Symmetrically for r=1 and u≥2, the failure of the ≥k event (i.e. q_n) is bounded by the same form, by the lower-tail Bernstein bound. These inequalities also hold if x is an endpoint where variance vanishes, by interpreting the deterministic trial correctly. To see the Bernstein exponent explicitly, the threshold gap is O(σ|u|+r) and ≥σ|u|/2, so the denominator in the exponent t²/(2(v+t/3)) is O(σ²+σ|u|+r), giving the stated lower exponent. For r=1, x(u) shift is ≤1 and the same argument applies to both signs.

By (3)–(5) and dominated convergence with dx=σ du/N,

    EA/σ → ∫_R Φ(u)(1−Φ(u))du = 1/√π.                         (6)

The integral equals E[(Z_2−Z_1)_+] for two independent standard normals, by Fubini over u between them, which is 1/√π. In particular (2) gives (A−M)/σ→0 in L².

## 4. Own order statistic and the random empirical integral

Let U_n=(N W_(k)−k)/σ. Then U_n⇒Z standard normal: at any fixed u the event U_n≤u is the event that Bin(N,x(u))≥k, which tends to Φ(u) by the same CLT as (4).

For real t in the transformed interval (cap at endpoints if needed), define

    S_n(t)=Σ_{j=1}^N f_n(W_j) 1{(N W_j−k)/σ≤t}.

For fixed finite t, by (4),(5),

    E S_n(t)/σ → ∫_{−∞}^t Φ(u)du = g(t),

and Var S_n(t)≤E S_n(t)=O(σ) by independence of W_j and bounded summands. Thus S_n(t)/σ→g(t) in probability at fixed t. Both S_n(t) and g(t) are nondecreasing, with g continuous, so this convergence is uniform in probability on each compact t-interval by a finite mesh argument. Since U_n is tight and M=S_n(U_n) exactly (weights distinct almost surely), we get M/σ−g(U_n)→0 in probability. Combining with (2),(6) proves A/σ⇒g(Z).

For variance and all moments, we need more than this convergence in distribution. The following moment argument avoids any smallness assumptions on k/n.

## 5. Uniform integrability of every degree-deficit moment

For t≥0 let x_t be x(t) capped at 1 and define actual rejection count at a deterministic threshold (not necessarily the root's own threshold)

    L_n(t)=Σ_{j=1}^N 1{W_j≤x_t} I_j.

For any fixed positive integer r, expand its falling factorial over ordered distinct r neighbors. Given their star weights, remove all r−1 possibly shared edges from each neighbor's rank count. If a neighbor's rank originally exceeded k, its independent remaining count is at least k−r+1. The remaining N−r incident edges excluding the root and the other r−1 selected neighbors form disjoint sets for the r vertices, so conditional joint rejection probability is at most the product of the corresponding binomial probabilities. Since the r star weights are independent uniforms,

    E[(L_n(t))_r] ≤ (N)_r
      [∫_0^{x_t} P(Bin(N−r,x)≥k−r+1)dx]^r.

All fixed r eventually satisfy k>r. Changing variables x=x(u), estimate (5) gives a uniform bound on the negative-u integral of the binomial probability; the positive-u portion has length at most t and probability at most one. Thus
    
    E[(L_n(t))_r] ≤ [σ(C_r+t)]^r, E L_n(t)^r ≤ C'_r σ^r(1+t)^r (7)

since σ≥1 eventually and ordinary powers are finite nonnegative combinations of falling factorials.

For j≥1 with x(j)<1, the kth order statistic tail satisfies

    P(U_n≥j)=P(Bin(N,x(j))≤k−1)≤exp(−c min(j²,σ j))
            ≤ exp(−c j),                                       (8)

by Bernstein with variance ≤σ²+σj. If x(j)≥1 the tail probability is zero (except a null endpoint). When U_n≤0, A≤L_n(0). When U_n∈[j,j+1), j≥0, A≤L_n(j+1). For any fixed integer r≥1, apply Cauchy–Schwarz to each such slice, using (7) with order 2r and (8):

    E(A/σ)^r ≤ C_r + Σ_{j≥0} [E(L_n(j+1)/σ)^(2r)]^(1/2)
                                      P(U_n≥j)^(1/2)
              ≤ C'_r [1+Σ_{j≥0}(j+2)^r e^(-cj/2)] <∞

uniformly in n. Thus convergence in law from §4 transfers to every positive integer moment by uniform integrability at higher fixed orders. The same estimates also permit any fixed positive real moment, although not required for the stated theorem.

To calculate the variance constant, g(Z)=E[(Z−B)_+|Z] with independent B standard normal. Then E g(Z)=1/√π as above. Its second moment is E[(Z−B_1)_+(Z−B_2)_+] for independent B_1,B_2. The two centered Gaussian differences have variance 2 and correlation 1/2. For standard correlated normals X,Y with correlation cos θ_0, polar coordinates for independent 2D normals give E[X_+Y_+]=[sin θ_0+(π−θ_0)cos θ_0]/(2π): integrate cos θ cos(θ−θ_0) over common positive angles (length π−θ_0) and use E R²=2. Here θ_0=π/3 and the differences have scale √2, so E g(Z)^2=1/3+√3/(2π). Subtract 1/π to obtain v_* above. This is positive also directly since g'(z)=Φ(z)>0 and Z nondegenerate. Standardization for D=k−A now yields the stated non-Gaussian law and variance.

## 6. Joint and empirical degree laws

For any fixed r distinct root vertices, their respective star edge sets share only the finitely many edges joining two roots; after removing those edges, each root's remaining incident weights are independent of the other roots' remaining star weights. For each fixed t, the threshold event U_{n,i}≤t is a binomial count exceeding k. The omitted at most r−1 indicators have magnitude bounded by r−1, and the remaining counts have N−r+1 trials, mean k+σ t+O(r) and variance asymptotic to σ². Thus for any prescribed finite coordinate thresholds, joint probabilities converge to the product of standard Gaussian CDFs by the CLT and sandwiching with count thresholds differing by r−1 (no independence of the discarded edges is needed). Hence the U_{n,i} converge jointly to independent normals. Sections 2–4 show each scaled deficit differs from g(U_{n,i}) by o_P(1), so the same holds simultaneously for every fixed r. Moment bounds (7)–(8) give joint polynomial moment convergence via Hölder and UI.

By exchangeability, for any bounded continuous test f the empirical integral n^-1 Σ_i f((k−D_i)/σ) has mean converging to E f(g(Z)) and variance tending to zero by the joint two-root convergence. The same is true of any positive integer moment test, by joint moment convergence. A countable separating test family and tightness from empirical first moments give empirical weak convergence in probability (alternatively apply the usual subsequence argument). This proves the empirical claims without requiring degree independence across the entire graph.

## 7. Boundary regimes

For fixed k≥1, the scaled star order statistics N W_(1),...,N W_(k) converge jointly to first k arrival times Γ_j of the unit-rate Poisson process, by the standard rare-event multinomial to Poisson limit. Conditional on these star weights and their indices, the finitely many shared edges between top-k neighbors are all above max selected star weight with probability tending to one, because max star weight=O_P(1/N). All remaining rank counts are independent and converge conditionally to Poisson variables with means equal to the limiting arrival times, uniformly for weights in bounded scaled ranges (binomial-to-Poisson limit). This gives D⇒Σ_j Bernoulli(q_k(Γ_j)) with the Bernoulli variables conditionally independent. Boundedness D≤k yields all moments. This is equivalent to Moharrami et al. EWT root law (conditioning on the (k+1)st Poisson arrival gives k iid uniform times up to it, unordered). Its distribution is nondegenerate because each finite positive Γ_j gives a success probability strictly between zero and one.

For fixed ℓ=N−k≥1 use reversed weights V=1−W. The root rejects its ℓ smallest reversed weights, so additional deficit A=k−D counts those other root edges V_j>V_(ℓ) whose neighbors reject them in the original preferences, equivalently their reverse rank is among the ℓ smallest at the neighbor. For a fixed T>0, restrict to scaled reverse weights NV_j≤T. Their number is tight and the finite point configuration converges to rate-one Poisson arrivals on [0,T]. Conditional on the root weights and on the finite candidate set of size at most M, the probability that any mutual edge among these candidates has reverse weight below T/N is at most M² T/N. Removing these internal edges leaves independent binomial rank counts, whose success probabilities converge uniformly on the bounded scaled range to q_ℓ(t). Thus the limiting reverse rejection marks on the Poisson process are independently thinned with deterministic probability q_ℓ(t), conditional on the arrival configuration. This argument first lets n→∞ for fixed M,T then M→∞ by tightness. The root's own ℓ earliest arrivals converge jointly, and on a Poisson realization with at least ℓ arrivals in [0,T] the rule keeping marked arrivals after the ℓth is continuous in the ordered times except null ties. The event of fewer than ℓ arrivals has probability tending to zero as T→∞. The omitted large scaled weights make a negligible contribution uniformly as T→∞: the expectation of the number of all neighbor reverse rejections with NV_j>T is
    
    ∫_T^N P(Bin(N−1,t/N)≤ℓ−1) dt
      ≤ C_ℓ ∫_T^∞ (1+t^(ℓ−1))e^(-t/2)dt

for N large. The inequality follows by expanding binomial terms j≤ℓ−1 and using (1−t/N)^(N−1−j)≤e^(-t/2) for N≥2(ℓ+1). Future Poisson arrivals after Γ_ℓ, conditional on that time, form an independent shifted rate-one Poisson process. Their thinning with q_ℓ gives Poisson mean Λ_ℓ(Γ_ℓ), proving the mixed-Poisson limit.

For moment convergence let J count all neighbor reverse rejections without the root exclusion. For fixed r, remove r−1 shared edges among an ordered r-tuple of selected neighbor indices. Dropping edges from rank counts can only increase the event that a reverse edge is among the first ℓ, so
    
    E(J)_r ≤ (N)_r [∫_0^1 P(Bin(N−r,x)≤ℓ−1)dx]^r
           = (N)_r [ℓ/(N−r+1)]^r

for sufficiently large N, by beta integrals. This is uniformly bounded for every fixed r, and A≤J. Hence all moments converge. The mixing mean Λ_ℓ(t) is positive and finite for finite t>0; in particular EΛ_ℓ>0 and the mixed Poisson variance EΛ_ℓ+VarΛ_ℓ is positive. Centering and standardization follow as asserted.

## 8. Necessary and sufficient simultaneous relative concentration

Sufficiency. Suppose k/log n→∞. For a sufficiently large fixed constant C define t=(k−C√(k log n))/N, eventually positive and less than 1. In the ordinary ER graph of edges with weight ≤t, each vertex's degree B_i is Bin(N,t) of mean k−C√(k log n). Chernoff/Bernstein bounds and union over n vertices imply with probability tending to one (indeed complement O(n^-2) with large C)
    
    k−2C√(k log n) ≤ B_i ≤ k     for all i.

Every edge in this ER graph belongs to each incident vertex's first k edges when all B_i≤k, so it is contained in LK(n,k). Hence all D_i between k−2C√(k log n) and k on that event. Boundedness D_i≤k plus failure probability O(n^-2) gives ED=k+O(√(k log n)) and proves the sufficient half including quantitative bound, irrespective of near-complete regimes.

Necessity. If k/log n does not diverge, pass to a subsequence k≤C_0 log n. If k is bounded, choose a fixed positive integer subsequence and use the nondegenerate fixed-k individual law, which precludes relative concentration even for one vertex (its limiting mean is positive). Otherwise pass to k→∞, still k≤C_0 log n. Choose ε∈(0,1/5) sufficiently small such that the binomial lower-deviation rate
    
    I_ε=(1+ε)−(1−ε)+(1−ε) log[(1−ε)/(1+ε)]
    
obeys C_0 I_ε<1/4; possible since I_ε→0 as ε→0. Put t=(1+ε)k/N and let B_i be the event that the i-th vertex has at most h=floor((1−ε)k) incident edges of weight ≤t. Its probability b_n=P(Bin(N,t)≤h)≥P(Bin(N,t)=h)=exp(−k I_ε+o(k)), by Stirling and k=O(log n), k→∞. For precision, log binomial mass =h log((1+ε)k)−log(h!)−(1+ε)k+O(k²/N), and Stirling gives this exponent. Thus n b_n→∞, and even b_n≥n^-1/2 eventually.

Let B_count be the number of vertices satisfying B_i. For distinct vertices their degree counts in this ER cutoff share just one Bernoulli edge. Excluding it gives independent binomials of size N−1. If b_0=P(Bin(N−1,t)≤h), conditional event probabilities differ by P(Bin(N−1,t)=h), so Cov(1_Bi,1_Bj)≤t(1−t)b_0². Since b_n≥(1−t)b_0, variance relative to squared mean is ≤1/(n b_n)+t/(1−t)→0. Hence B_count/(n b_n)→1 in probability.

At a vertex satisfying B_i, at most h of its retained mutual edges have weight ≤t. Conditional on its entire star, among its k proposed edges above t each is accepted by the opposite endpoint with probability
    
    P(Bin(N−1,w)≤k−1)≤P(Bin(N−1,t)≤k−1)≤e^(-c_ε k),

by monotonicity in w and Chernoff (mean at t asymptotic to (1+ε)k). Consequently the conditional expected number of retained late edges is at most k e^(-c_ε k), and the probability this number exceeds ε k/2 is ≤(2/ε)e^(-c_ε k). Conditioning on B_i, which depends only on its star, preserves this uniform bound. The expected number of B_i vertices with too many late edges is therefore o(n b_n); Markov and concentration of B_count imply that at least one B_i vertex has at most ε k/2 late retained edges, with high probability. Its total degree is ≤(1−ε/2)k. Since k→∞ and N−k→∞ in this subsequence, the main theorem gives ED/k→1 (σ≤√k). Hence max_i |D_i−ED|/ED is bounded below by a positive constant with probability tending to one along the subsequence. This proves necessity.

No connectivity input is used in (1); the presence of relatively low-degree vertices is distinct from isolated vertices. In particular it is not a connectivity phase-transition refinement.

## 9. Primary source, priority and limitations

The source preprint arXiv:2209.05677 §1 Open Problems explicitly asks the limiting standardized degree, variance, and degree concentration, separately from the connectivity and diameter gaps. Its Theorem 1.2 summarizes a mean correction √(k/π) in a sparse regime (k=o(n^(1/3)) for its sharper next term); our leading mean agrees there and extends to all k,N−k→∞ with variance/non-Gaussian limit. We do not improve its known next-order sparse coefficient or claim novelty for its mean correction.

Moharrami, Subramanian, Liu and Sundaresan, *The Erlang Weighted Tree, a new branching process*, arXiv:2002.03993 Theorem 5.1 and its local weak limit theory already give the fixed potential degree root law, and hence the fixed-k boundary law above. Their construction conditions on the next Poisson arrival, equivalent to our explicit conditional representation. This is credited and not claimed new. Reversal of edge weights identifies the complement with the Cooper–Frieze unilateral nearest-neighbor graph of parameter ℓ=N−k. Its degree equals ℓ+A, so the degree deficit results also give corresponding degree laws there; this is an existing model equivalence, not a separate novelty claim. The main contribution here is the all-diverging degree limit via the single-root order statistic and exact shared-edge covariance, complement-bounded limit, empirical law and exact criterion for simultaneous relative concentration. The primary source's other open questions remain outside scope.

Conventional author/title/source ID, bilateral preference degree variance/concentration and LK degree limit searches on 26 Dec 2026 found the source papers and the EWT prior, not an exact result for the all-diverging regime or concentration criterion. Exact internal repository checks 2209.05677 and author pair returned empty. Specialist priority archives not asserted checked; no exhaustive priority, formalization, external review, or accepted publication claim. 

References:
- H. Dabirian and V. Subramanian, Connectivity of a family of bilateral preference random graphs, J. Appl. Probab. 63 (2026), 552–579, DOI10.1017/jpr.2025.10051; arXiv:2209.05677, https://arxiv.org/pdf/2209.05677 .
- M. Moharrami, V. Subramanian, M. Liu and R. Sundaresan, The Erlang Weighted Tree, a new branching process, arXiv:2002.03993, https://arxiv.org/pdf/2002.03993 , Theorem 5.1.
- Classical binomial Chernoff/Bernstein and Poisson point process limits.