# Exact stochastic clock and actual path entropy for Hanel–Thurner aging random walks

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 016ff009ab63e8353c7d5f2217273bd7b18152e1e9755798519fda4f58ca2733.

**Source comparison:** the exact displacement asymptotics and leading coefficient agree for the intended independent fair deterministic block and aging models. Actual reversal counts do not have the same leading coefficient: deterministic block reversals have mean asymptotic to N^α/2, whereas the aging walk has mean asymptotic to N^α. The growth exponent agrees. Entropy statements concern actual full path probabilities, not the source's heuristic effective free-decision volume.

## 1. Source and exact scope

R. Hanel and S. Thurner, “Generalized (c,d)-Entropy and Aging Random Walks,” Entropy 15 (2013), 5324–5337, DOI10.3390/e15125324, arXiv:1310.5959, https://arxiv.org/pdf/1310.5959. The walk is defined exactly in Eq.(16),(17) of the preprint pp.5–6: each unit decision either retains or reverses the previous direction, with odds of reversing g(k), where k is the number of earlier retain decisions. Their g(k)=α(1+k)^{α−1}, 0<α≤1, is compared numerically with the deterministic persistence-block walk Eq.(13); the first three even displacement moments and reversal-count growth exponents were compared numerically, not proved; the log-scale reversal comparison does not establish equal leading constants. Eq.(14),(15) states Gaussian-like moment powers for the deterministic block process without the nontrivial leading variance constant. Eq.(18) chooses g(k)=λ^{−k^ν}, λ>1, 0<ν≤1, and Eq.(20) is a mean-field estimate for the reversal count; the following text conjectures c=1−ν and discusses a broader (c,d) classification via n^α(log n)^β in the block rule. We treat their actual nonuniform stochastic path probabilities; we do not identify these with their heuristic “effective phase-space volume” or claim to classify arbitrary physical entropy notions. Eq.(13) itself specifies pairwise correlations; where we compare deterministic blocks we use the intended independent fair free block decisions, since mere pairwise uncorrelated signs would not entail their moment claims.

Mandatory structural prior: Engländer–Volkov, “Turning a coin over instead of tossing it,” J. Theor. Probab. 31 (2018), arXiv:1606.03281, and Engländer–Volkov–Wang, “The coin-turning walk and its scaling limit,” EJP 25 (2020), arXiv:1904.10953, https://arxiv.org/pdf/1904.10953. These prove Gaussian and critical zigzag/Beta limits for deterministic-index coin-turning walks; this includes the intrinsic sign-chain mechanism below. The new scope here is its exact geometric-time representation for the Hanel–Thurner history-dependent walk, physical-clock displacement and joint reversal fluctuations, exact coefficient comparison and actual path-probability entropy analysis. We do not claim novelty of the intrinsic coin-turning limit, generic martingale FCLT, or standard Rényi product formulas. Conventional exact source/author and topic searches found the above related work but no exact subsequent source-model resolution. Live repo searches 1310.5959, Hanel Thurner, aging random walk returned zero. No exhaustive specialist archive clearance or external acceptance claimed.

## 2. Model and main conclusions

Let η_i∈{+1,−1} denote retain/reverse decision at step i, ω_i=η_iω_{i−1}, with initial ω_0 independent fair. Let K_N be number of η_i=+1 in first N decisions, R_N=N−K_N, X_N=Σ_{i≤N}ω_i. Given K_{i−1}=k, next decision retains with probability 1/(1+g(k)), reverses with probability g(k)/(1+g(k)); assume g finite positive and nonincreasing. A finite change of starting conventions is immaterial to scaling, but our exact equations use this initialization.

For g(k)∼a k^{-b}(log k)^ℓ with a>0, 0<b<1, ℓ∈R, put
    G_m=Σ_{k<m} g(k),     V_m=Σ_{k<m}(1+1/g(k)),
    τ(m)=m+G_m,
with G and τ linearly interpolated on nonnegative real m. Let m_N(t)=τ^{-1}(Nt), and deterministic reversal center h_N(t)=Nt−m_N(t). Then
    G_N ∼ a/(1−b) N^{1−b}(log N)^ℓ,
    V_N ∼ 1/[a(1+b)] N^{1+b}(log N)^{−ℓ},
and jointly, on every compact time interval with continuous interpolation,
    (X_floor(Nt)/sqrt(V_N), [R_floor(Nt)−h_N(t)]/sqrt(G_N))
        ⇒ (B_1(t^{1+b}), B_2(t^{1−b})),                         (1)
where the two standard Brownian motions are independent. The first component's normalized fixed-time moments of every positive real order converge, and odd signed moments vanish by symmetry. Also R_N/G_N→1 in probability and E R_N∼G_N. The implicit centering h_N is important: replacing it by G_N can cause deterministic errors larger than its CLT scale.

For source g(k)=α(1+k)^{α−1}, 0<α<1, take a=α, b=1−α, ℓ=0. Thus
    X_floor(Nt)/N^{1−α/2} ⇒ B(t^{2−α})/sqrt(α(2−α)),
    E X_N^{2j} ∼ (2j−1)!! [N^{2−α}/(α(2−α))]^j,
    E R_N∼N^α.
The deterministic independent-block Eq.(13) walk has the same limiting displacement law and all moment coefficients for this normalization. Its natural log-modification has the same leading displacement law for g chosen as the asymptotic derivative of the block index function, detailed below. At α=1 the actual retention odds g=1 give independent fair raw directions, hence classical variance N. The source numerical equivalence is thereby proved in the intended independent-block model; the constant 1/[α(2−α)] corrects the literal leading coefficient in Eq.(15).

Additional regimes: if g(k)∼a/k then the physical aging walk rescaled by N converges to the known coin-turning critical zigzag process with single-time marginal X_N/N⇒2 Beta(a,a)−1. If Σg(k)<∞, only finitely many reversals occur almost surely, and X_floor(Nt)/N→S_∞ t uniformly on compact intervals almost surely, where S_∞ is fair, conditional sign bias given starting direction has exact product below. For Eq.(18) all 0<ν≤1 are in this frozen regime, with exact total reversal law and all moments.

Finally the actual path entropy: let P_N(w) be probability of the full reversal-decision path of N steps (including the fair initial sign, or omit it with only fixed factors). Define Z_N(c)=Σ_w P_N(w)^c for 0<c<1, and I_N=−log P_N(actual path), natural logs. For the above regularly varying g with 0<b<1,
    log Z_N(c) ∼ Σ_{k<N} g(k)^c,
    I_N/[a b/(1−b) N^{1−b}(log N)^{ℓ+1}] → 1
in probability and in moments of every positive order. Thus any trace entropy whose small-probability summand is asymptotic to a positive constant times p^c(log(1/p))^d grows faster than linearly for c<1 in this regime; for c=1,d>0 it has exact order N^{(1−b)d}(log N)^{(ℓ+1)d}, so is extensive (finite nonzero limit divided by N) precisely when d=1/(1−b), ℓ=−1. For Eq.(18) every such entropy with c>0 is uniformly bounded in N, so cannot be extensive for c=1−ν>0. This is a rigorous statement about the actual path distribution, not about an undefined effective volume. In particular every finite decision path still has positive probability for positive g, hence literal support is not the heuristic effective number of free decisions. Source full entropy conjecture about other notions is not declared solved.

## 3. Exact independent geometric intrinsic clock

At level k of retain count, let F_k be the number of reversals before the next retain decision. The success probability is 1/(1+g_k), g_k=g(k), constant until that retain. Independent fresh randomizations give independent variables with
    P(F_k=j)=(1−q_k)q_k^j, j≥0, q_k=g_k/(1+g_k),
    E F_k=g_k, Var F_k=g_k(1+g_k).
The kth+1 retain time is T_{k+1}=k+1+Σ_{i≤k}F_i. Thus K_N=max{m:T_m≤N}. Conditional on the initial sign S_0=ω_0, signs after completed retain blocks satisfy
    S_{k+1}=S_k(−1)^{F_k}.
Intrinsic sign transitions are independent across stages, with turn probability
    p_k=P(F_k odd)=q_k/(1+q_k)=g_k/(1+2g_k),
    a_k=E(−1)^{F_k}=1/(1+2g_k).
This is exactly a deterministic-index coin-turning walk, but coupled to its independent-geometric chronological clock through the same F variables.

During a block of F_k reversals, the alternating displacements sum to (S_{k+1}−S_k)/2. The final retain adds S_{k+1}. Consequently telescoping,
    X_{T_m}=Σ_{j=1}^m S_j+(S_m−S_0)/2.
A partial unfinished reversal block adds displacement of magnitude at most one, so pathwise for all N
    |X_N−Σ_{j=1}^{K_N}S_j|≤2.                                   (2)
The reversal count at T_m is Σ_{k<m}F_k with product PGF
    E z^{R_{T_m}}=∏_{k<m}[1+g_k(1−z)]^{-1}.
For g→0, uniformly over t≤T, K_floor(Nt)/N−t→0 in probability, simply because total reversals by N T is at most Σ_{k≤NT}F_k whose expectation is o(N). Under summable g, Σ F_k has finite expectation hence is a.s. finite; its PGF is the above infinite product (z∈[0,1], and in an open neighborhood of 1 because g bounded and summable). Conditional sign bias E(S_∞|S_0)=S_0∏_{k≥0}(1+2g_k)^{-1}; fair S_0 makes S_∞ fair. Eq.(18) exact mean reversals Σ_{k≥0}λ^{-k^ν} is finite, with finite exponential moment, rather than a deterministic maximal count. If λ↓1 with ν fixed, the source mean-field integral is its leading asymptotic: monotone sum-integral comparison bounds difference by at most one, and ∫_0∞e^{−(logλ)x^ν}dx=Γ(1+1/ν)(logλ)^{-1/ν}. Since only finitely many reversals, (2) or direct eventual constant direction proves uniform ballistic path law.

## 4. Intrinsic Gaussian and joint reversal functional limit

Let b_k'=1−a_k=2g_k/(1+2g_k), w_k=1/b_k', and D_{k+1}=S_{k+1}−a_k S_k. With filtration generated by S_0,F_0,...,F_{k−1}, D_{k+1} is a martingale difference. Its conditional variance is deterministic 1−a_k². The identity
    S_k=w_k D_{k+1}−w_k(S_{k+1}−S_k)
shows that partial sums of signs differ, up to bounded endpoint shift, from M_m=Σ_{k<m} w_k D_{k+1} by at most C w_{m−1}: summation by parts bounds the second sum by endpoints and total variation of nondecreasing w (since g nonincreasing). Thus uniformly m≤NT the deterministic error is O(w_floor(NT)). Conditional bracket of M is
    Σ_{k<m}w_k²(1−a_k²)=Σ_{k<m}(1+1/g_k)=V_m.
For regularly varying g as stated, elementary Karamata summation gives V_N and G_N above, and w_floor(NT)/sqrt(V_N)→0 because N g_N→∞. Each increment of M is bounded by 2w_k, so conditional Lindeberg holds deterministically. Uniform bracket convergence V_floor(Nt)/V_N→t^{1+b} follows from regular variation, extended to t=0 by monotonicity. Martingale FCLT gives M_floor(Nt)/sqrt(V_N)⇒B_1(t^{1+b}). The same holds for intrinsic sign sum.

For moment convergence, the martingale's conditional increments are bounded uniformly by C_T w_floor(NT) and conditional variance sum by C_T V_N. The exponential supermartingale/Bernstein inequality for bounded martingale increments gives
    P(sup_{m≤NT}|M_m|≥x sqrt(V_N))
       ≤2 exp[−x²/(C_T(1+x w_floor(NT)/sqrt(V_N)))].
Indeed the standard conditional exponential estimate follows by expanding exp(sΔ) for |Δ|≤L and summing the series, then stopping exponential supermartingale at the first crossing; no moment assumption beyond the stated deterministic bounds. The ratio w/sqrt V is bounded for large N and tends to zero, so the right side is ≤2 exp(−c_T x) for x≥1, uniformly. This provides uniform integrability of every positive-order power of the normalized sup; remainder w negligible. The initial sign fair gives exact symmetry at every time.

Let C_m=Σ_{k<m}(F_k−g_k). Its martingale bracket H_m=Σ g_k(1+g_k)∼G_m, with uniform time-profile convergence H_floor(Nt)/G_N→t^{1−b}. The q_k are bounded by q_max<1, and independent geometric tails thus give the conditional Lindeberg bound O(N exp(−c sqrt(G_N))) for any fixed compact horizon and threshold ε sqrt G_N, tending to zero. At each step the cross conditional covariance of the normalized martingale numerators before normalizations is
    E[w_k D_{k+1}(F_k−g_k)|past]=−(1+g_k)/(1+2g_k) S_k.
To verify: E[F_k(−1)^{F_k}]=−g_k/(1+2g_k)² by the geometric series, and subtracting a_k g_k then multiplying w_k yields the displayed coefficient. The deterministic coefficient is bounded and monotone as function of the nonincreasing g_k, hence bounded total variation. Summation by parts bounds its partial sums times S_k by a fixed constant times sup of intrinsic sign partial sums, O_P(sqrt V_N) by the first martingale argument. Dividing by sqrt(V_N G_N) gives uniform o_P(1), since G_N→∞. The two-dimensional martingale FCLT now gives independent B_1(t^{1+b}), B_2(t^{1−b}) for intrinsic sums and centered reversal counts; the cross quadratic covariance limit is zero and bracket limits deterministic.

## 5. Physical chronological inverse and reversal centering

For real m, τ(m)=m+G_m strictly increases, and its derivative on each unit interval is 1+g(k)≥1. T_m=τ(m)+C_m at integer m. Let k=K_floor(Nt). Since T_k≤floor(Nt)<T_{k+1},
    τ(k)−Nt = −C_k+E_N(t),       |E_N(t)|≤2+max_{j≤NT}F_j.
The independent geometric tail bound implies max F=O_P(log N), hence E_N uniformly o_P(sqrt G_N) for 0<b<1. Since τ slope≥1, |k−m_N(t)|≤|τ(k)−Nt|=O_P(sqrt G_N), uniformly over compact time using the martingale maximal inequality for C. For t≥δ>0 both k and m_N(t) are at least a constant times N with probability tending to one (the uniform clock LLN of §3). On that event, the derivative of G between them is bounded by g(floor(δN/2))→0. Therefore
    [k−m_N(t)]/sqrt G_N = −C_k/sqrt G_N+o_P(1)
uniformly on δ≤t≤T. For t≤δ, k≤δN, and the same slope bound gives sup absolute difference divided by sqrt G_N at most sup_{j≤δN}|C_j|/sqrt G_N+o_P(1). Doob and H_floor(δN)/G_N→δ^{1−b} make this small as δ↓0. Thus the approximation holds uniformly on the full compact.

By (2), displacement is intrinsic sign sum at random time k, plus bounded error. Reversals are floor(Nt)−k, so centered by h_N=Nt−m_N, their normalized difference is C_k/sqrt G_N+o_P(1). The clock k/N→t uniformly in probability, and the joint limiting processes are continuous. Random time change (no independence required) yields (1), including independence of the limiting Brownian motions. The deterministic normalized sup bounds from §4 hold for physical displacement since k≤NT; thus all positive-order displacement moments converge.

For reversal mean equivalence, R_N≤Σ_{k≤N}F_k gives E R_N≤G_{N+1}∼G_N. Meanwhile h_N(1)=G(m_N(1))∼G_N because m_N(1)/N→1 by G_N=o(N); (1) gives R_N/G_N→1 in probability. Nonnegativity and Fatou along subsequences give liminf E R_N/G_N≥1. This proves exact mean. The centering need not be G_N on fluctuation scale: h_N=G(N−h_N), and the deterministic difference has order g_N G_N for ordinary power laws, which can exceed sqrt G_N. Therefore use the inverse explicitly.

For g≡1 (the source α=1), η_i fair iid and independent of ω_0, and ω_i are themselves independent fair directions (invertible triangular sign transformation); classical Donsker and Gaussian moments apply.

## 6. Critical coin-turning transfer and independent-block comparison

At g_k∼a/k, p_k∼a/k in the intrinsic sign chain. This is the critical sign regime studied by Engländer–Volkov–Wang (including Beta marginals and zigzag functional law; their preprint §4, Theorem4). To ensure that asymptotic rather than exact p_k=a/k suffices, note directly that for any 0<ε<T, independent Bernoulli turn indicators at k/N in [ε,T] converge to the inhomogeneous Poisson process intensity a dt/t: the maximum probability tends to zero, sum of probabilities over intervals converges to the integrated density by uniform asymptotic on these compact ratios, and disjoint interval counts are independent; products of Laplace generating functions give the point-process limit. At εN the sign is independent fair even conditional on the entire turn sequence, since S_0 fair independent. Integrating the alternating signs on [ε,T] gives continuous piecewise-linear limit there; finite point realizations with distinct jump times are almost sure, and the integrated path depends continuously on those times. The contribution from [0,ε] bounded by ε uniformly. Taking ε↓0 produces the stationary-log-time zigzag process of the cited prior: sign flips at PPP times intensity a dt/t on t>0 (infinite toward zero), with symmetric sign, and path is its integral from zero. Its one-time marginal at t=1 is 2 Beta(a,a)−1 (the cited coin-turning theorem). The bounded displacement ensures moment convergence at this scaling. Physical time transfer follows from k/N→t uniformly and (2), so the same law holds for the actual aging walk. No novelty claim for zigzag/Beta itself.

For deterministic block walk, fix f(t)=t^α(log t)^ℓ for large t, 0<α<1, choose any eventually increasing continuation at small t. Let independent fair signs persist through each integer-valued block floor f(n)=j, which is the intended independent free-decision interpretation of Eq.(13). Eventually f'(t)∼α t^{α−1}(log t)^ℓ→0, so large block lengths satisfy L_j∼1/f'(t_j) at block-start t_j, by mean value theorem, regular derivative on relative o(1) windows and rounding errors o(L_j). Indeed the relative block width tends to zero since t f'(t)→∞, and the inverse of f changes by one over it. This approximation is uniform for blocks with t_j in [εN,TN], and maximum block length for t_j≤NT is O(1/f'(NT)) up to fixed initial blocks because f' eventually decreasing. The squared full block weights sum through time N to
    Σ L_j² ∼ ∫_0^N 1/f'(t) dt
          ∼ N^{2−α}(log N)^{−ℓ}/[α(2−α)].
To justify first equivalence, rewrite each L_j² as Σ over its L_j time sites of L_j, then compare the summand to 1/f'(t) uniformly on late blocks. Earlier times ≤εN have total squared weight bounded by C εN/f'(εN), negligible relative to N/f'(N) as ε→0; a partial terminal block cost at most max L_j²=o(N/f'(N)). Same estimates give variance time profile t^{2−α}. The maximum block weight divided by sqrt(total variance) tends to zero because N f'(N)→∞. Independent sign Lindeberg functional CLT (or elementary triangular array martingale with deterministic bracket) gives the time-changed Brownian limit, and bounded summand exponential tail bound gives all moments. The partial block path error is ≤max L_j and negligible uniformly on compact horizons. Choosing aging g_k∼α k^{α−1}(log k)^ℓ matches the intrinsic V_N expression exactly. Thus both walks have the same displacement functional limit and all asymptotic fixed-order moments in this log-generalized source family, not merely matching exponent or first three even moments.

## 7. Actual path-probability power sums and moments of surprisal

At each completed retain stage k, the geometric likelihood is (1−q_k)q_k^{F_k}. A finite reversal-decision path of N steps is a deterministic prefix of the first N+1 independent F variables (and initial sign). For 0<c<1, splitting an outcome into finer outcomes can only increase the sum of probabilities to power c (concavity gives (Σp_i)^c≤Σp_i^c). Define
    W_k(c)=Σ_{j≥0}[(1−q_k)q_k^j]^c
          =(1+g_k)^{−c}/(1−q_k^c).
For the convention omitting initial sign, this gives upper Z_N(c)≤∏_{k≤N} W_k(c). Including sign multiplies by fixed 2^{1−c}, immaterial. Lower: choose m=floor((1−ε)N), and consider all outcome vectors of F_0,...,F_{m−1} whose completion time T_m≤N. Each such vector specifies a cylinder of physical decision paths, the cylinders disjoint; refining to length N gives sum of P^c at least its prefix likelihood^c. Summing these yields
    Z_N(c)≥∏_{k<m}W_k(c) · P_c(T_m≤N),
where the tilted independent geometrical variables have ratio q_k^c and mean q_k^c/(1−q_k^c). Since g_k→0, their mean extra time sum is o(N), and Markov's inequality gives P_c(T_m≤N)→1. For c<1, log W_k(c)=−c log(1+g_k)−log(1−q_k^c)∼g_k^c. In the regular polynomial regime bc<1, ∑ g_k^c diverges with index 1−bc. The upper/lower and regular variation, then ε↓0, prove log Z_N(c)∼∑_{k<N}g_k^c. If instead ∑g_k^c finite, the upper product converges, so Z_N(c) bounded; it increases under extension and in fact tends to the product by selecting any fixed m in the lower bound then N→∞ followed by m→∞.

For surprisal, the full geometric block contributes
    J_k=−log[(1−q_k)q_k^{F_k}]
       =log(1+g_k)+F_k log((1+g_k)/g_k).
Write A_N=Σ_{k<N}E J_k. Its terms satisfy E J_k∼g_k log(1/g_k), hence for 0<b<1
    A_N∼ a b/(1−b) N^{1−b}(log N)^{ℓ+1}.
The variance sum is Σ g_k(1+g_k) [log((1+g_k)/g_k)]² = O(G_N (log N)²)=o(A_N²), giving Σ J_k/A_N→1 in L². For all-order uniform integrability, for k≤N the logarithmic weight L_k=log((1+g_k)/g_k)=O(log(N+2)), and q_k≤q_max<1. Uniformly for small s≥0, log E exp(s F_k)≤g_k s+C g_k s², by the geometric generating function and Taylor bound with q_max. For any fixed u≥0, use s_k=u L_k/A_N=o(1) uniformly; the total remainder Σ C g_k s_k² is o(1) from max L_k/A_N→0 and sum g_k L_k/A_N≤1. Thus E exp(u Σ_{k≤N} J_k/A_N) bounded uniformly, giving UI of all positive powers.

After N physical steps, its surprise is exactly sum of all completed block surprises plus the −log likelihood of the current partial sequence of reversals, which is nonnegative and no greater than the full next-block surprise. Hence I_N≤Σ_{k≤N}J_k plus at most fixed log2. On the event T_floor((1−ε)N)≤N, I_N≥Σ_{k<floor((1−ε)N)}J_k. This event probability tends to one by the physical clock LLN. Regular variation A_floor((1−ε)N)/A_N→(1−ε)^{1−b} and the two bounds give I_N/A_N→1 in probability as ε↓0, and upper exponential control yields convergence of every positive moment.

## 8. Extensivity statements and distinction from heuristic volume

The source uses trace-form entropies with small-probability summands proportional to p^c(log(1/p))^d (their Γ representation), with the usual continuous finite normalization on the rest of [0,1]; additive fixed or linear-in-probability terms contribute at most constants. Suppose first 0<c<1 and g has polynomial regime above. For any fixed sufficiently small ε>0 with c+ε<1, the summand for small p dominates constant times p^{c+ε}, regardless of finite d. The bounded-away-from-zero probabilities are finitely many uniformly (sum probabilities one), so their contribution can change lower bound only by O(1). Since Z_N(c+ε) grows as exp(const N^{1−b(c+ε)}(log N)^{ℓ(c+ε)}) from §7, entropy grows faster than linearly. Thus such c cannot give extensive actual path trace entropy.

For c=1,d>0, the trace sum is expectation of the summand divided by its path probability, asymptotic to constant times I_N^d for small probabilities. As I_N/A_N→1 and A_N→∞, the large-probability part is bounded and negligible; by moment convergence and the asymptotic ratio on small probabilities the entropy is asymptotic to the same positive constant times A_N^d. Its division by N has finite strictly positive limit exactly if power (1−b)d=1 and log power (ℓ+1)d=0, i.e. d=1/(1−b), ℓ=−1. For c=1,d≤0 the small-probability summand is bounded in magnitude by Cp (and the rest bounded), giving bounded entropy. In particular the exact Hanel–Thurner g=α(1+k)^{α−1} has ℓ=0; for 0<α<1 the actual path entropy in pure (1,1/α) class has order N(log N)^{1/α}, not linear. Meanwhile the independent deterministic block walk with block index t^α(log t)^ℓ has equiprobable support size 2^{f(N)+O(1)}, so for c=1,d>0 its trace entropy is order N^{α d}(log N)^{ℓ d}; actual extensivity there requires d=1/α, ℓ=0. Thus displacement equivalence does not imply equality of actual path entropy classification. For α=1, ℓ=0 deterministic and source aging are iid usual random walks.

In frozen Eq.(18), g_k=λ^{-k^ν}, every ∑g_k^c with c>0 finite. Hence every Z_N(c), 0<c<1, is bounded by its convergent product. Any small-probability summand with exponent c>0 and finite d is bounded in magnitude by C p^{c'} for some 0<c'<min(c,1), including c=1; the remaining probabilities contribute O(1). All such actual path trace entropies therefore stay bounded, including the conjectured c=1−ν for 0<ν<1. At ν=1 the source proposes c=0, outside our strictly positive c statement; no assertion about that endpoint class. At ν=0 with λ>1 fixed, g is a positive constant and the sign process diffusive with a finite correlation length (not literally independent directions unless g=1); its ordinary Shannon entropy rate is positive. These observations strictly distinguish true stochastic path probabilities from a qualitative “effective number of free decisions,” which need not be the support size or any particular entropy functional. No broad claim about generalized thermostatistics or physical measurements is made.

## 9. Status
Exact source model and numerical moment conjecture scope, prior intrinsic coin-turning theorem, independent geometric likelihood reduction, joint physical-clock CLT, exact moment coefficient and actual entropy conclusions above passed two independent cold mathematical/source audits, with the actual reversal-count distinction made explicit. No claim of first-priority on generic coin-turning or generalized entropy theory.
