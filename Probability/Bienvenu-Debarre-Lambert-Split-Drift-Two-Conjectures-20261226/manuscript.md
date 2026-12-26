# Sharp clique number in the near-sparse split-and-drift model: a counterexample to Conjecture 3.9

Research manuscript, December 26, 2026. Independently internally audited. Priority provisional; no external acceptance claim.

## Source and statement

François Bienvenu, Florence Débarre, Amaury Lambert, *The split-and-drift random graph, a null model for speciation*, Stochastic Processes and their Applications 129 (2019), 2010–2048, DOI 10.1016/j.spa.2018.06.009, arXiv:1706.01015v2 (17 March 2018), https://arxiv.org/abs/1706.01015.

The random graph G_(n,r) is the stationary graph of the vertex-duplication and edge-removal model of this paper. Its clique number is κ_n. Conjecture 3.9 (printed p.18 of the preprint) asserts that whenever r_n→∞ and r_n=o(n), there exist positive constants α,β such that

 P(α n/r_n ≤ κ_n ≤ β n/r_n) →1.

We disprove the assertion and give a sharp asymptotic equivalent in a whole subregime. Define f_n=n/r_n. Throughout our theorem, f_n→∞ and f_n=o(log n); equivalently n/log n=o(r_n) and r_n=o(n). Then
             κ_n log((log n)/f_n) / log n → 1 in probability.          (1)
In particular κ_n/f_n→∞ in probability. Thus the proposed upper bound fails for every fixed β, even if it may depend on the selected sequence r_n.

For example, take r_n=n/log log n for sufficiently large n. Then f_n=log log n and κ_n∼log n/log log n in probability, so κ_n/f_n∼log n/(log log n)^2→∞.

The original exact first-moment formula is credited to the source. The new lower bound uses many disjoint, exceptionally recent coalescent blocks and the independence of their internal mutation marks conditional on the genealogical tree. It does not require the joint law of overlapping cliques that the authors identify as an obstacle on p.18.

## 1. Source representation and exact first moment

Use Proposition 2.4 (v2, proof in Appendix A.1 pp.36–37) to represent G_(n,r). Let π_t be a Kingman n-coalescent partition, starting from n singleton blocks; for each unordered pair of distinct current blocks the pair-line genealogy contains one time-coordinate interval until that pair merges or changes. Precisely its points are (t,{π_t(i),π_t(j)}) for i≠j and t less than the coalescence time T_ij of i,j. Its natural measure is the sum of time lengths on distinct contemporaneous pair lines. Conditional on the complete coalescent, place a Poisson point process with intensity r times that measure. Vertices i,j are adjacent exactly when the pair-line trajectory up to T_ij has no point. Different present pair-lines may share an ancestral interval; no independent-edge assumption is made.

In the standard Kingman normalization there are independent exponential holding times of rates binomial(j,2) at j current blocks, and each merger is a uniformly chosen unordered pair independent of the holding times. This is the source normalization (single pair coalescence is Exp(1)).

Proposition 3.7 of the source gives, for every integer k∈[1,n], the expected number of k-cliques:
                  E X_(n,k)=binomial(n,k)/(1+r_n)^(k−1).             (2)
We will only use (2) for the upper bound.

## 2. Preliminary asymptotics and upper bound

Write L=log n, f=f_n, h=L/f, and a=L/log h (all defined for sufficiently large n). Then h→∞, log h→∞, a→∞, a=o(L), and a/f=h/log h→∞. For any fixed c>0 let k be either floor(ca) or ceil(ca). Since a→∞,
 k∼ca, k/f∼ch/log h,
 log(k/f)=log h−log log h+log c+o(1)∼log h,
 and k log(k/f)=(c+o(1))L.                                           (3)
Also log r_n=L−log f=L+o(L), since 1≤f≤L eventually. The floor and ceiling are valid clique sizes for all sufficiently large n.

For each fixed ε>0, take k=ceil((1+ε)a). By the standard binomial coefficient bound (en/k)^k and r_n=n/f, (2) yields
 P(κ_n≥k)≤ E X_(n,k)
         ≤ r_n (e f/k)^k,
 because replacing 1+r_n by r_n only increases the right hand side. Thus the logarithm of this upper bound is
 log r_n + k − k log(k/f)
         = −ε L+o(L),
 by (3) and k=o(L). This tends to −∞. In particular κ_n≤(1+ε+o(1))a with probability tending to one.

## 3. Uniform positive-composition law at a fixed number of ancestral blocks

Let m∈{1,...,n}. At the first time when the Kingman coalescent has m blocks, impose an independent uniformly random ordering of those blocks. Their sizes (B_1,...,B_m) are uniform on all positive integer compositions of n into m parts.

Here is a direct proof through pair-merger histories. A history has exactly n−m ordered pair merges and probability 1/∏_{j=m+1}^n binomial(j,2). For an ordered tuple of disjoint nonempty terminal blocks with prescribed sizes b_1,...,b_m summing to n, each block i contains b_i labelled leaves and has exactly b_i−1 merger steps. The number of ranked merger histories confined to that block is
 ∏_{j=2}^{b_i} binomial(j,2)= b_i!(b_i−1)!/2^(b_i−1).
The interleavings of these histories are counted by
 (n−m)!/∏_{i=1}^m(b_i−1)!.
Multiplying gives (n−m)!∏ b_i!/2^(n−m) histories producing that particular partition. There are n!/∏ b_i! ordered label allocations with these sizes. The independent random ordering contributes probability 1/m! for each ordered partition. Hence the probability of each fixed positive composition is a constant independent of its sizes; normalization gives 1/binomial(n−1,m−1). This includes m=n with its unique composition. In the regime below m tends to infinity.

Put s=n−m. Set Y_i=B_i−1, giving a uniform weak composition of s into m parts. For integer t between 0 and s,
 p_t:=P(Y_i≥t)
      =binomial(n−1−t,m−1)/binomial(n−1,m−1)
      =∏_{j=0}^{t−1}(s−j)/(n−1−j),                                (4)
with empty product 1, and p_t=0 for t>s. For distinct i,j the analogous joint probability is P(Y_i≥t,Y_j≥t)=p_(2t), by shifting both coordinates down by t. The factors in (4) are nonincreasing in j because s≤n−1, and hence p_(2t)≤p_t² (including the zero case 2t>s). Thus the indicators of coordinates exceeding any common threshold are pairwise nonpositively correlated.

## 4. Many recent large clades

Fix ε∈(0,1) and now set k=floor((1−ε)a). By (3), k→∞, k/f→∞, and log(k/f)∼log h. Define
          s=floor(n f/k),       m=n−s.
Here s→∞, s=o(n), m∼n, and s≥n/(2 log n) eventually since f≥1, k≤log n, and flooring is negligible. In addition k²/s→0. Let T be the first time when the genealogy has m current blocks. From the independent exponential holding times,
 E T=Σ_{j=m+1}^n 1/binomial(j,2)=2(1/m−1/n)=2s/(mn),
 Var T=Σ_{j=m+1}^n 1/binomial(j,2)^2=O(s/n^4)
because m∼n. Consequently
                     P(T≤4s/n²) →1                                 (5)
by Chebyshev, since E T∼2s/n² whereas the variance divided by (s/n²)² is O(1/s).

Let N_k count the blocks of size at least k at time T. By (4) with t=k−1, its mean is m p_(k−1) and its variance is at most its mean, using pairwise nonpositive correlation. For j<k−1, log(s−j)=log s+O(j/s) and log(n−1−j)=log n+O((j+1)/n) uniformly, since k/s→0. Summing these errors yields O(k²/s+k²/n)=o(1). Also s/n=(f/k)(1+O(k/(nf))), and multiplying the logarithmic flooring error by k−1 is O(k²/(nf))=o(1). Hence
 log p_(k−1)=(k−1)log(f/k)+o(1).
Using m∼n and (3), it follows that
          log E N_k=L−(k−1)log(k/f)+o(1)
                     =(ε+o(1)) L.                                  (6)
In particular E N_k≥n^(3ε/4) for sufficiently large n, and the variance bound and Chebyshev imply
                     P(N_k≥n^(ε/2))→1.                              (7)
Equations (5) and (7) hold together with probability tending to one; independence between them is not required.

## 5. Conditional independence and the lower bound

Condition on the complete coalescent realization and its block ordering at T. In each of the N_k ancestral blocks of size at least k, choose deterministically a k-set of terminal leaves, for example the k smallest labels in that block. This choice sees no Poisson drift marks.

For any one such k-set S, let A_S be the union of pair-line trajectories of its binomial(k,2) unordered leaf pairs from time zero to their pairwise coalescence times. All these coalescence times are at most T, because the leaves have merged into one block at time T. Each trajectory has time length at most T, so the union's measure satisfies
                       |A_S|≤binomial(k,2) T.
The trajectories within one S can overlap, which only reduces the measure of the union. By Proposition 2.4, S is a clique exactly when no Poisson mark falls in A_S. This gives the conditional probability exp(−r_n |A_S|)≥exp(−r_n binomial(k,2)T).

Crucially, the sets A_S and A_(S') associated with different selected ancestral blocks are disjoint. For every t<T, each current block is contained in a unique block of the coarser partition at T, by monotone merging. A pair of current blocks along any trajectory in A_S therefore consists of two subblocks of the particular T-block containing S; it cannot coincide with a pair along an A_(S') trajectory belonging to another disjoint T-block. For t≥T no trajectory remains. This establishes disjointness in the source's pair-line point space (irrelevant endpoints of interval measure zero may be ignored). The Poisson restrictions on these disjoint sets are independent conditional on the genealogy. This is why one can avoid correlations of arbitrary cliques sharing ancestry.

On the event where T≤4s/n² and N_k≥n^(ε/2), each selected k-set has conditional clique probability at least
 exp(−r_n binomial(k,2)4s/n²) ≥ exp(−2k).
Indeed r_n=n/f and s≤nf/k, so the exponent's absolute value is at most 2(k−1)≤2k. Since k=o(L), exp(−2k)=n^(−o(1)). By conditional independence, the conditional probability of no selected clique is at most
 (1−exp(−2k))^(N_k) ≤ exp(−n^(ε/2) exp(−2k))→0.
This bound is deterministic on the good genealogy event. The complement has probability o(1) by (5),(7), and integrating over the genealogy proves P(κ_n≥k)→1.

For arbitrary fixed ε∈(0,1), the lower bound is κ_n≥(1−ε+o(1))a with high probability. Together with the upper bound this proves (1).

Since a/f=h/log h→∞, for every fixed β>0, P(κ_n>β f)→1. This directly contradicts Conjecture 3.9 for all sequences satisfying our regime, not only a selected numerical example. □

## 6. Scope and significance

This resolves the yes/no universal conjecture negatively. It also replaces the broad logarithmic upper bound by a sharp asymptotic equivalent for every f→∞ with f=o(log n). It identifies the mechanism: rare rapidly formed large blocks, numerous enough to overcome the conditional mutation cost. The result does not settle the actual clique asymptotics when f is at least of order log n, nor (within this proof) Conjecture 5.4 on component count, which is answered separately in the accompanying manuscript. The source already proves O_p(f) at f at least of order log n; this is not contradicted. No assertion about biological mechanisms or empirical data follows from the theorem beyond the mathematical model.

Prior screening December 26, 2026: exact source arXiv v2 with named conjecture, Proposition 2.4 pair-line Poisson law, Proposition 3.7 first moment, and appendix checked directly. Conventional searches for exact title plus clique number/conjecture, split-and-drift clique asymptotic counterexample, and split-and-drift clique conjecture coalescent solved returned the source and related listings; current MathDB lists the conjecture as open. These are not exhaustive historical records. Specialist prior art has not been exhaustively checked; no first-priority or external acceptance claim.