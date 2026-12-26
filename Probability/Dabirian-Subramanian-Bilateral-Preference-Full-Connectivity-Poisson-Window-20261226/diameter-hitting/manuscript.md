# Diameter and exact hitting time in bilateral preference random graphs

Companion to the O(1) connectivity-window theorem for Dabirian–Subramanian LK graphs, arXiv:2209.05677 §1 Open Problems. The source also asks for diameter at newly established connectivity rates, referring to La–Kabkab's earlier theorem for k=Θ(log n) with liminf k/log n>β*≈2.4626. We establish the largest-component diameter throughout the logarithmic regime, hence answer their additional connected range and conditional critical-window case. We also strengthen La–Kabkab Conjecture 6.2 to exact equality of the two hitting times whp, rather than merely ratio convergence. No separate result-count inflation. Independent internal mathematical audit passed; publication priority and external review remain provisional.

## 1. Statements

Use the same independent uniform edge weights on K_n for all k, with an edge present in LK(n,k) iff among the k smallest incident weights at both ends.

**Diameter theorem.** For every deterministic integer sequence k=Θ(log n) (so k/log n is bounded above and bounded away from zero), with high probability LK(n,k) has a connected component of size n−o(n), which is its unique largest component, and its diameter D_g satisfies

    D_g / [log n / log log n] → 1 in probability.              (1)

If connectivity holds whp this is the ordinary graph diameter conclusion. If connectivity probability stays bounded away from zero, (1) also holds conditional on connectivity; in particular this covers the full bounded k−log n critical window, where the companion theorem gives connectivity probability exp(−n e^-k)+o(1). Below the threshold we speak only of the large component, not conditioning on an event of vanishing probability.

The original La–Kabkab Theorem 5.3 proves the same diameter scale for connected graphs with liminf k/log n>β* and k=Θ(log n); the source's stated remaining range is covered by (1) and connectivity theorem. No claim of precise additive constants or diameter of arbitrary much denser graphs.

**Hitting-time theorem.** Define κ_C=min{k: LK(n,k) connected} and κ_I=min{k: LK(n,k) has no isolated vertices}, under the common-weight nested process across integer k. Then

    P(κ_C=κ_I)→1,
    P(κ_C≤k)=exp(−n e^-k)+o(1) whenever k−log n bounded.      (2)

La–Kabkab Conj6.2 asks ratio κ_I/κ_C→1; the leading logarithmic connectivity/disconnectedness result already addresses that ratio via concentration, and (2) is its exact process strengthening.

## 2. Sandwich into two ER graphs

Write c_0 log n≤k≤c_1 log n for fixed positive constants c_0,c_1. Pick constants 0<a<1<b such that c_0(log(1/a)−1+a)>2 and c_0(b−1−log b)>2. Set p_-=a k/n and p_+=b k/n. Let G_- and G_+ be the ER graphs of edges whose weights are ≤p_- and ≤p_+, respectively. Chernoff bounds on the binomial counts at each vertex and union over n show whp that every vertex's kth order statistic is in [p_-,p_+]. Indeed the lower and upper failure rates are respectively k[log(1/a)−1+a+o(1)] and k[b−1−log b+o(1)], so the chosen constants suffice. Consequently

    G_-⊂LK(n,k)⊂G_+

whp. This is the ER sandwich mechanism already used by La–Kabkab and the source; the new point is that we do not require G_- itself to be connected.

Put λ=np_-=a k and λ_0=a c_0>0. Thus λ≥λ_0 log n and λ=Θ(log n). Choose a fixed ε>0 with 2ε<min(λ_0/3,1/2). For sufficiently large n we then have
    
    e λ exp(−λ/2)≤ n^(-2ε).

For any m≤n/2 a component of m vertices in G_- must contain a spanning tree and have no cross edge. The standard Cayley tree bound (with the size-one tree interpreted as empty) gives the expected number of vertices belonging to all such components of size m at most

    m binom(n,m) m^(m−2) p_-^(m−1) e^(-p_-m(n−m))
        ≤ [n/(λ m)] (e λ e^(-λ/2))^m.

Summing over m≤n/2 gives O(n^(1−2ε)/λ). Thus by Markov whp the total number of these vertices is ≤n^(1−ε). In particular a component of size >n/2 exists whp and is unique, since otherwise all n vertices belong to smaller components. Denote it C_-, and set S=V\C_-. Then |S|≤n^(1−ε) whp. Similarly, summing the unweighted component-count bound (or the vertex-count bound above) for m≥R up to n/2, with fixed R chosen so 2ε R>2, shows whp no such component exists. All components within S therefore have size <R on this event. This argument uses only elementary spanning-tree bounds and independent ER edges.

## 3. Outer attachments in G_+

Conditional on the entire realized graph G_-, the independent uniform weights of edges absent in G_- are independently uniform on (p_-,1). Hence each such edge is added in G_+ with probability q=(p_+−p_-)/(1−p_-)=O(log n/n), independently. This is valid even though S and its tiny components are functions of G_-: condition on the entire graph first. Contract each component of G_-|S into a label. On the preceding high-probability event there are at most n^(1−ε) labels, each containing fewer than R vertices. Two labels become adjacent in G_+|S with probability at most R² q, and such adjacency events are independent for distinct unordered label pairs, because they use disjoint sets of underlying pair weights. (All corresponding original pair edges were absent in G_-.)

For any fixed r_0 with ε r_0>2, the conditional probability of a connected set of r_0 labels is at most

    binom(n^(1−ε),r_0) r_0^(r_0−2) (R² q)^(r_0−1)
       ≤ C n^(1−ε r_0) (log n)^(r_0−1) →0,

uniformly over good G_- realizations (integer floors may be used for the size bound). If any component had ≥r_0 labels then a tree exploration provides a connected subset of exactly r_0 labels. Hence whp all components of G_+|S have size at most M=R r_0 vertices, a constant depending only on c_0,c_1. 

On the intersection of these events and the sandwich, the component C of LK containing C_- has size ≥n−n^(1−ε)>n/2 and is the unique largest. Every vertex in C outside C_- can reach C_- by an LK path of length at most M: choose a shortest such path, whose vertices before the first hit are all in a single component of G_+|S, and which does not repeat vertices. Therefore the diameter of C is at most diam(C_-)+2M.

## 4. Diameter bounds

Riordan–Wormald, *The diameter of sparse random graphs*, arXiv:0808.4067, Theorem 1.2, gives the largest finite graph distance in G(n,λ/n), whenever λ→∞ and λ≤n^(1/1000), equal whp to

    log n/log λ + 2 log n/log(1/λ*) + O(1),

where λ*<1 solves λ* e^-λ*=λ e^-λ and the error is the stated two-point concentration. Here λ=Θ(log n), meeting these hypotheses. Since λ*→0 and log(1/λ*)=λ−log λ−λ*∼λ, the second term is O(1). The first term is (1+o(1)) log n/log log n. C_- diameter is at most the largest finite graph distance, and the attachment bound above adds only a constant. This proves the required upper bound on C.

The deterministic maximum degree bound of LK is k. For k≥3, every graph ball of radius D has at most 1+k+...+k^D ≤2 k^D vertices. Since C has size >n/2 whp and diameter D_g, it follows that D_g≥log(n/4)/log k=(1+o(1))log n/log log n. This proves (1). On connected LK realizations C is the whole graph; if the connectivity probability has positive liminf, any o(1) failure probability remains o(1) conditionally. The quantitative source conclusion hence holds at every logarithmic rate where connectivity is eventually likely, and the critical-window conditional assertion follows directly.

## 5. Exact hitting-time equality

Since the same weights are used throughout the nested graphs, κ_I≤κ_C. The companion connectivity-window theorem shows that for any fixed M>0, at k_- = floor(log n−M) the probability of no isolated vertices is at most exp(−e^M)+o(1), and at k_+ = ceil(log n+M) the probability of disconnection is at most e^-M+o(1), using 1−e^-x≤x. Hence both κ_I,κ_C lie between k_- and k_+ with probability at least 1−exp(−e^M)−e^-M−o(1). For every integer k in this bounded-width interval, the same theorem says whp every component outside a unique giant is an isolated vertex. The failure probability tends to zero uniformly over sequences with |k−log n|≤M+1 (otherwise take a sequence contradicting the theorem). A union bound over at most 2M+3 integers gives this property simultaneously on the interval whp for fixed M. At κ_I in the interval, absence of isolated vertices then forces connectivity, i.e. κ_C≤κ_I. Thus equality holds on the high-probability event. First take n→∞ then M→∞, proving P(κ_I=κ_C)→1. The CDF assertion in (2) follows by monotonicity and the connectivity probability at k from the companion theorem.

## 6. Sources and priority

La and Kabkab, *A New Random Graph Model with Self-Optimizing Nodes: Connectivity and Diameter*, Internet Mathematics 11 (2015), 528–554, DOI10.1080/15427951.2015.1022626, direct primary PDF https://www.internetmathematicsjournal.com/article/1593.pdf , Theorem 5.3 and Conjecture 6.2, explicitly give diameter result for k=Θlog n with liminf k/log n>β*≈2.4626, and conjecture hitting time ratio. Dabirian–Subramanian arXiv:2209.05677 §1 explicitly asks to characterize diameter in the additional range of their connectivity theorem. The established ER sandwich technique of those papers is credited; our extension requires separately showing bounded attachments to the disconnected ER subgraph's giant, and uses Riordan–Wormald's known diameter theorem as a black box. No claim that ER diameter itself or the leading hitting-time ratio is a new result. The exact connectivity-window theorem and exact hitting time equality are candidate new contributions. Conventional current source and diameter-related searches found these prior papers, not this precise expanded LK theorem; priority provisional and no external verification asserted.

References:
- R. La and M. Kabkab, cited above.
- H. Dabirian and V. Subramanian, J. Appl. Probab. 63 (2026), 552–579, DOI10.1017/jpr.2025.10051, arXiv:2209.05677.
- O. Riordan and N. Wormald, The diameter of sparse random graphs, Combinatorics, Probability and Computing 19 (2010), 835–926, arXiv:0808.4067, Theorem 1.2.