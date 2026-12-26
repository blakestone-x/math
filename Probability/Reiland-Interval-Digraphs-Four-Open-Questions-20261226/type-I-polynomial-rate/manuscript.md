# Reiland type-I diameter-four theorem: polynomial lower-side failure bound

Research companion, independently internally audited. This strengthens the preceding type-I proof without a separate named-conjecture count. We use its deterministic four-case corner obstruction and the same exact uniform-endpoint model.

## Stronger independent companion: polynomial rate

The same obstruction actually gives P(diam≤3)≤C n^−c for absolute c,C>0 (not a claim about optimal c or rate of diam≠4). This is a complete variant, not a separate named solve.

Choose fixed tiny δ>0 below, and dyadic β_j=n^−1/3·2^j, α_j=δ/(nβ_j), j=0,...,K−1, K=floor(log_2 n/6)+1. Thus β_j∈[n^−1/3,n^−1/6], α_j≤δ n^−2/3. All α less than all β/2 eventually. Keep exactly the source obstruction witness rectangles U_j,V_j and forbidden F_j=A_j∪B_j, with β=β_j, α=α_j. All witness regions disjoint from each other and all forbiddens. Each has mass δ/n, each oriented forbidden rectangle mass2δ/n. Sample PPP intensity nμ, where μ density2 on triangle, as obtained by Poisson(n) iid intervals.

Write M_+(x)=Σ_j 1_{A_j}(x), M_−(x)=Σ_j 1_{B_j}(x), M(x)=Σ_j 1_{F_j}(x). For a fixed endpoint x=(l,r), membership in A_j is an interval of consecutive j: l≤β_j monotone increasingly, 1−r≤α_j monotone decreasingly; their conjunction gives a contiguous interval (possibly empty). Analogous for B_j. If M_+≥m≥1, then x is in A_j∩A_{j+m−1} for some j with j+m−1<K. Such intersection has mass 2β_jα_{j+m−1}=2δ·2^{−(m−1)}/n. Union bound gives

    n μ(M_+≥m) ≤ 2δ K 2^{−(m−1)},

and same for M_−. Bound valid all m (zero for m>K).

Fix θ=log(2)/4. Then e^{2θ}<2. Using discrete tail-sum exactly,

    n ∫(e^{2θ M_+}−1)dμ
      = Σ_{m≥1}(e^{2θm}−e^{2θ(m−1)}) n μ(M_+≥m)
      ≤ Cθ δ K,
    Cθ=2(e^{2θ}−1)/(1−e^{2θ}/2),

and similarly for M_−. Since M≤M_++M_−, AM-GM gives e^{θM}≤(e^{2θM_+}+e^{2θM_−})/2. Hence n∫(e^{θM}−1)dμ≤Cθ δ K. For PPP sample define T=Σ_{sample x} M(x)=total forbidden occupancy counted with multiplicities over all scales. From the Poisson exponential moment formula (or by conditioning total N~Pois(n) and using product expectation),

    E e^{θT} = exp(n∫(e^{θM(x)}−1)dμ) ≤ exp(Cθ δ K).

Choose δ=min(1/2,θ/(4Cθ))>0. Markov now gives P(T≥K/2)≤exp(−θ K/4). Each occupied forbidden scale contributes ≥1 to T. Thus except with that probability at least K/2 scales have no forbidden interval. Condition on the PPP restriction to the union of all forbidden regions: the good-forbidden scales are now determined, and the 2K witness counts are independent Poisson(δ), unaffected by the conditioning because regions disjoint. At each unblocked scale both witnesses exist with fixed probability pδ=(1−e^−δ)^2>0, independently for all such scales. Therefore

    P_Pois(no good scale)≤ e^{−θK/4}+(1−pδ)^{K/2}
                        ≤ 2 exp(−c0 K)

with c0=min(θ/4,pδ/2)>0. Note K approximately log n/(6 log2).

Return to fixed n by a common infinite iid sequence and its prefixes of lengths n and independent N~Pois(n). With probability at least1−n^−1/3, |N−n|≤n^{2/3}. The union W of all witnesses and forbiddens has μ(W)≤6δ K/n. Conditional on N in range, discrepancy hits W with probability ≤6δ K n^−1/3. The list of good scales agrees otherwise. Hence

    P_n(diam≤3)≤P_n(no good scale)≤2e^{−c0K}+(1+6δK)n^−1/3=O(n^−c)

for c=min(c0/(6 log 2),1/4)>0. All constants absolute; no speculation about sharp exponent. Source Thm4.23 still supplies upper bound whp. This rate is strictly stronger than O(1/log n) and O(exp(−c sqrt(log n))) and uses the same mathematical geometric obstruction. Independent internal mathematical audit passed; no priority or external-acceptance claim.